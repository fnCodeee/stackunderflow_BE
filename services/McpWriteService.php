<?php

declare(strict_types=1);

/**
 * services/McpWriteService.php
 * Service layer tool MCP write + applicants (sensitif).
 *
 * Pola konfirmasi untuk client legacy seperti Claude.ai: panggilan
 * tanpa confirm=true hanya memvalidasi domain dan mengembalikan
 * proposal (status confirmation_required + confirm_arguments persis
 * yang harus diulang) plus confirmation_token sekali pakai dari
 * server, terikat user+client+tool+idempotency_key+hash argumen
 * dan berlaku 300 detik. Tidak ada mutasi dan tidak ada baris
 * idempotency yang dibuat pada preview. Panggilan dengan
 * confirm=true wajib membawa token itu; token dikonsumsi sekali
 * dan quota harian MCP direservasi sebelum eksekusi, lalu dilepas
 * bila eksekusi gagal, replay, atau tidak ada mutasi. Eksekusi
 * lewat dedupe idempotency: baris reservasi dibuat dulu (unik per
 * user+tool+key), hasil disimpan untuk replay, payload berbeda
 * dengan key sama ditolak sebagai konflik. Replay hasil tersimpan
 * hanya dikembalikan bila token yang dibawa memang diterbitkan
 * untuk argumen persis itu, dan tidak menghitung quota lagi.
 * Kegagalan domain melepas reservasi supaya key bisa dipakai lagi
 * setelah diperbaiki, tapi token yang sudah terkonsumsi hangus:
 * preview ulang untuk token baru.
 *
 * Aturan domain mengikuti controller web yang sudah ada:
 * - Planner: member membuat task untuk diri sendiri, owner/PM boleh
 *   assign ke orang lain; judul/deskripsi hanya creator atau owner;
 *   assignee hanya owner/PM; tanggal dan selesai hanya assignee,
 *   owner, atau PM. Planner harus aktif, assignee harus owner atau
 *   accepted member. Role planner member/pm hanya owner yang boleh
 *   mengubah; role owner tidak bisa diubah lewat MCP.
 * - Collaboration dan post dibuat publish-first lalu diantrekan ke
 *   AI moderator, sama seperti jalur web.
 * - Apply tidak pernah auto-accept: hasilnya pending, inbox dan
 *   notifikasi owner mengikuti jalur web (best-effort).
 * - Skill custom mengikuti web Add a skill: SkillGuard yang sama,
 *   maksimal 20 private skill per user, nama yang sudah ada (system
 *   atau private milik sendiri) dikembalikan apa adanya tanpa
 *   duplikat, dan skill baru ter-link ke profil pemilik.
 * - Applicants hanya untuk owner collaboration. Email dan field
 *   internal tidak pernah keluar; yang keluar profil publik, skill,
 *   social link publik, pitch, status, dan waktu apply.
 *
 * Realtime bersifat best-effort (utils/Realtime tidak pernah throw):
 * mutasi tetap sukses saat WebSocket mati, polling yang meng-cover.
 */

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/mcp/McpDomainException.php';
require_once BASE_PATH . '/models/CollabModel.php';
require_once BASE_PATH . '/models/PlannerModel.php';
require_once BASE_PATH . '/models/PostModel.php';
require_once BASE_PATH . '/models/SkillModel.php';
require_once BASE_PATH . '/models/InboxModel.php';
require_once BASE_PATH . '/models/NotificationModel.php';
require_once BASE_PATH . '/models/AiModerationService.php';
require_once BASE_PATH . '/models/ProfileModel.php';
require_once BASE_PATH . '/models/UserSkillModel.php';
require_once BASE_PATH . '/utils/SkillGuard.php';
require_once BASE_PATH . '/services/CollaborationService.php';
require_once BASE_PATH . '/services/McpTokenService.php';
require_once BASE_PATH . '/services/McpSecurityService.php';
require_once BASE_PATH . '/utils/Realtime.php';

final class McpWriteService
{
    /** Reservasi pending lebih tua dari ini dianggap crash dan dilepas. */
    private const PENDING_TTL_SECONDS = 600;

    /**
     * Entry point tool write. $args sudah ternormalisasi McpServer dan
     * selalu membawa idempotency_key + confirm (bool).
     *
     * @param array<string, mixed> $args
     * @return array<string, mixed>
     */
    public static function call(string $userId, string $tool, array $args, string $clientKey = 'unknown'): array
    {
        if (($args['confirm'] ?? false) !== true) {
            return self::preview($userId, $tool, $args, $clientKey);
        }
        return self::confirm($userId, $tool, $args, $clientKey);
    }

    /**
     * Jalur confirm=true: cek replay idempotent, reservasi quota
     * harian, konsumsi confirmation token sekali pakai, baru
     * eksekusi. Urutan ini menjaga token tidak hangus saat quota
     * habis dan quota tidak terhitung saat token tidak valid.
     *
     * @param array<string, mixed> $args
     * @return array<string, mixed>
     */
    private static function confirm(string $userId, string $tool, array $args, string $clientKey): array
    {
        $presented = $args['confirmation_token'] ?? null;
        if (!is_string($presented) || $presented === '') {
            throw new McpDomainException(
                400,
                'confirmation_token_required',
                'confirmation_token from the confirmation_required preview is required with confirm=true. Preview first, show the summary to the user, then repeat the exact confirm_arguments after the user approves.'
            );
        }
        $key = (string) $args['idempotency_key'];
        $argsHash = McpSecurityService::argsHash($args);

        $existing = self::findIdempotency($userId, $tool, $key);
        if ($existing !== null) {
            if (!hash_equals((string) $existing['request_hash'], $argsHash)) {
                throw new McpDomainException(409, 'idempotency_conflict', 'This idempotency key was already used with different arguments. Use a new key for a different request.');
            }
            if ((string) $existing['status'] === 'completed' && is_string($existing['response_json'] ?? null)) {
                $stored = json_decode((string) $existing['response_json'], true);
                if (is_array($stored)) {
                    if (!McpSecurityService::confirmationMatchesForReplay(
                        $presented, $userId, $clientKey, $tool, $key, $argsHash
                    )) {
                        throw new McpDomainException(403, 'confirmation_invalid', 'confirmation_token does not match this user, client, tool, idempotency_key, and arguments. Preview again to get a new token.');
                    }
                    $stored['idempotent_replay'] = true;
                    return $stored;
                }
            }
            $age = time() - (int) strtotime((string) $existing['created_at']);
            if ((string) $existing['status'] === 'pending' && $age <= self::PENDING_TTL_SECONDS) {
                throw new McpDomainException(409, 'idempotency_in_progress', 'This idempotency key is being processed. Retry shortly.');
            }
        }

        $quotaDate = null;
        $retryAfter = McpSecurityService::reserveDailyQuota($userId, $tool, $quotaDate);
        if ($retryAfter !== null) {
            $limit = McpSecurityService::DAILY_QUOTAS[$tool] ?? 0;
            throw new McpDomainException(
                429,
                'quota_exceeded',
                'Daily MCP quota for ' . $tool . ' reached (' . $limit . ' per day). Retry after ' . $retryAfter . ' seconds.'
            );
        }
        $quotaDate = (string) $quotaDate;

        if (!McpSecurityService::consumeConfirmation($presented, $userId, $clientKey, $tool, $key, $argsHash)) {
            McpSecurityService::releaseDailyQuota($userId, $tool, $quotaDate);
            throw new McpDomainException(403, 'confirmation_invalid', 'confirmation_token is invalid, expired, already used, or does not match this user, client, tool, idempotency_key, and arguments. Preview again to get a new token.');
        }

        try {
            $result = self::executeIdempotent($userId, $tool, $args);
        } catch (Throwable $e) {
            McpSecurityService::releaseDailyQuota($userId, $tool, $quotaDate);
            throw $e;
        }
        // Replay dan hasil tanpa mutasi bukan write baru, jadi slot
        // quota dikembalikan. Yang terhitung hanya write sukses.
        if (($result['idempotent_replay'] ?? false) === true
            || ($result['status'] ?? '') === 'exists'
            || ($result['changed'] ?? null) === false
            || ($result['already_in_state'] ?? null) === true) {
            McpSecurityService::releaseDailyQuota($userId, $tool, $quotaDate);
        }
        return $result;
    }

    /** @return array<string, mixed>|null */
    private static function findIdempotency(string $userId, string $tool, string $key): ?array
    {
        $stmt = getDB()->prepare(
            'SELECT id, request_hash, status, response_json, created_at
             FROM mcp_idempotency_keys
             WHERE user_id = ? AND tool_name = ? AND idempotency_key = ?
             LIMIT 1'
        );
        $stmt->execute([$userId, $tool, $key]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return is_array($row) ? $row : null;
    }

    // ── Preview: validasi domain tanpa mutasi ─────────────────────────

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function preview(string $userId, string $tool, array $args, string $clientKey): array
    {
        $summary = match ($tool) {
            'create_task' => self::prepareCreateTask($userId, $args)['summary'],
            'update_task' => self::prepareUpdateTask($userId, $args)['summary'],
            'complete_task' => self::prepareSetTaskDone($userId, $args, true)['summary'],
            'reopen_task' => self::prepareSetTaskDone($userId, $args, false)['summary'],
            'set_planner_member_role' => self::prepareSetPlannerMemberRole($userId, $args)['summary'],
            'create_skill' => self::prepareCreateSkill($userId, $args)['summary'],
            'create_collaboration' => self::prepareCreateCollaboration($userId, $args)['summary'],
            'create_post' => self::prepareCreatePost($userId, $args)['summary'],
            'apply_to_collaboration' => self::prepareApply($userId, $args)['summary'],
            default => throw new McpDomainException(400, 'unknown_tool', 'Unknown write tool'),
        };
        $issued = McpSecurityService::issueConfirmation(
            $userId,
            $clientKey,
            $tool,
            (string) $args['idempotency_key'],
            McpSecurityService::argsHash($args)
        );
        $confirmArguments = $args;
        unset($confirmArguments['confirmation_token']);
        $confirmArguments['confirm'] = true;
        $confirmArguments['confirmation_token'] = $issued['confirmation_token'];
        $result = [
            'status' => 'confirmation_required',
            'tool' => $tool,
            'summary' => $summary,
            'expires_in' => $issued['expires_in'],
            'confirm_arguments' => $confirmArguments,
            'message' => 'Nothing was changed yet. Show this summary to the user, and only repeat the call with the exact confirm_arguments, including confirmation_token, after the user approves. The token expires in 300 seconds and works once for these exact arguments.',
            '_audit' => $summary['_audit'] ?? ['object_type' => null, 'object_id' => null],
        ];
        $result['confirmation_token'] = $issued['confirmation_token'];
        return $result;
    }

    // ── Idempotency ───────────────────────────────────────────────────

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeIdempotent(string $userId, string $tool, array $args): array
    {
        $key = (string) $args['idempotency_key'];
        $requestHash = McpSecurityService::argsHash($args);
        $pdo = getDB();

        $reservationId = self::reserve($pdo, $userId, $tool, $key, $requestHash);
        if ($reservationId === null) {
            // Baris sudah ada: replay, konflik, atau masih berjalan.
            $stmt = $pdo->prepare(
                'SELECT id, request_hash, status, response_json, created_at
                 FROM mcp_idempotency_keys
                 WHERE user_id = ? AND tool_name = ? AND idempotency_key = ?
                 LIMIT 1'
            );
            $stmt->execute([$userId, $tool, $key]);
            $row = $stmt->fetch(PDO::FETCH_ASSOC);
            if (!is_array($row)) {
                throw new McpDomainException(409, 'idempotency_in_progress', 'This idempotency key is being processed. Retry shortly.');
            }
            if (!hash_equals((string) $row['request_hash'], $requestHash)) {
                throw new McpDomainException(409, 'idempotency_conflict', 'This idempotency key was already used with different arguments. Use a new key for a different request.');
            }
            if ((string) $row['status'] === 'completed' && is_string($row['response_json'] ?? null)) {
                $stored = json_decode((string) $row['response_json'], true);
                if (is_array($stored)) {
                    $stored['idempotent_replay'] = true;
                    return $stored;
                }
            }
            $age = time() - (int) strtotime((string) $row['created_at']);
            if ($age > self::PENDING_TTL_SECONDS) {
                // Proses sebelumnya crash sebelum selesai. Lepas dan
                // coba reservasi sekali lagi.
                $pdo->prepare('DELETE FROM mcp_idempotency_keys WHERE id = ? AND status = ?')
                    ->execute([(string) $row['id'], 'pending']);
                $reservationId = self::reserve($pdo, $userId, $tool, $key, $requestHash);
            }
            if ($reservationId === null) {
                throw new McpDomainException(409, 'idempotency_in_progress', 'This idempotency key is being processed. Retry shortly.');
            }
        }

        try {
            $result = match ($tool) {
                'create_task' => self::executeCreateTask($userId, $args),
                'update_task' => self::executeUpdateTask($userId, $args),
                'complete_task' => self::executeSetTaskDone($userId, $args, true),
                'reopen_task' => self::executeSetTaskDone($userId, $args, false),
                'set_planner_member_role' => self::executeSetPlannerMemberRole($userId, $args),
                'create_skill' => self::executeCreateSkill($userId, $args),
                'create_collaboration' => self::executeCreateCollaboration($userId, $args),
                'create_post' => self::executeCreatePost($userId, $args),
                'apply_to_collaboration' => self::executeApply($userId, $args),
                default => throw new McpDomainException(400, 'unknown_tool', 'Unknown write tool'),
            };
        } catch (Throwable $e) {
            // Gagal sebelum hasil tersimpan: key bebas dipakai lagi.
            try {
                $pdo->prepare('DELETE FROM mcp_idempotency_keys WHERE id = ?')->execute([$reservationId]);
            } catch (Throwable) {
            }
            throw $e;
        }

        $result['idempotent_replay'] = false;
        $audit = is_array($result['_audit'] ?? null) ? $result['_audit'] : [];
        try {
            $pdo->prepare(
                'UPDATE mcp_idempotency_keys
                 SET status = ?, object_type = ?, object_id = ?, response_json = ?
                 WHERE id = ?'
            )->execute([
                'completed',
                isset($audit['object_type']) ? (string) $audit['object_type'] : null,
                isset($audit['object_id']) && $audit['object_id'] !== null ? (string) $audit['object_id'] : null,
                json_encode($result, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
                $reservationId,
            ]);
        } catch (Throwable $e) {
            // Mutasi sudah terjadi; kegagalan menyimpan replay tidak
            // boleh mengubah hasil jadi error.
            error_log('[MCP IDEMPOTENCY] ' . $e->getMessage());
        }
        return $result;
    }

    /** Buat baris reservasi; null bila key sudah dipakai. */
    private static function reserve(PDO $pdo, string $userId, string $tool, string $key, string $requestHash): ?string
    {
        $id = McpTokenService::newUuid();
        try {
            $pdo->prepare(
                'INSERT INTO mcp_idempotency_keys
                    (id, user_id, tool_name, idempotency_key, request_hash, status)
                 VALUES (?, ?, ?, ?, ?, ?)'
            )->execute([$id, $userId, $tool, $key, $requestHash, 'pending']);
            return $id;
        } catch (PDOException $e) {
            if ((string) $e->getCode() === '23000') {
                return null;
            }
            throw $e;
        }
    }

    // ── Akses planner ─────────────────────────────────────────────────

    /**
     * Collaboration + peran user di planner-nya. Non-member ditolak 403,
     * collaboration yang tidak ada / terhapus / ter-moderasi 404.
     *
     * @return array{collab: array<string, mixed>, isOwner: bool, role: string, canManage: bool}
     */
    private static function plannerAccess(string $collabId, string $userId): array
    {
        $stmt = getDB()->prepare(
            'SELECT id, user_id, title, status, required_member, planner_enabled
             FROM collaborations
             WHERE id = ? AND deleted_at IS NULL AND moderation_state = ?
             LIMIT 1'
        );
        $stmt->execute([$collabId, 'visible']);
        $collab = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!is_array($collab)) {
            throw new McpDomainException(404, 'collaboration_not_found', 'Collaboration not found');
        }
        $isOwner = (string) $collab['user_id'] === $userId;
        if (!$isOwner && !CollabModel::isMember($collabId, $userId)) {
            throw new McpDomainException(403, 'not_a_member', 'You are not a member of this project');
        }
        $role = 'member';
        if ($isOwner) {
            $role = 'owner';
        } elseif ((PlannerModel::rolesMap($collabId)[$userId] ?? null) === 'pm') {
            $role = 'pm';
        }
        return [
            'collab' => $collab,
            'isOwner' => $isOwner,
            'role' => $role,
            'canManage' => $isOwner || $role === 'pm',
        ];
    }

    /** @param array<string, mixed> $access */
    private static function requirePlannerEnabled(array $access): void
    {
        if ((int) ($access['collab']['planner_enabled'] ?? 0) !== 1) {
            throw new McpDomainException(409, 'planner_disabled', 'This project does not have a planner yet. The owner can enable it in Underflow.');
        }
    }

    /** @param array<string, mixed> $access */
    private static function requireAssigneeMember(array $access, string $assigneeId): void
    {
        if ($assigneeId === (string) $access['collab']['user_id']) {
            return;
        }
        if (!CollabModel::isMember((string) $access['collab']['id'], $assigneeId)) {
            throw new McpDomainException(400, 'assignee_not_member', 'That user is not a member of this project');
        }
    }

    /**
     * Task + akses planner-nya. Task di collaboration yang user tidak
     * ikuti terlihat seperti tidak ada (404), bukan bocor lewat 403.
     *
     * @return array{task: array<string, mixed>, access: array<string, mixed>}
     */
    private static function taskAccess(string $taskId, string $userId): array
    {
        $task = PlannerModel::findTask($taskId);
        if ($task === null) {
            throw new McpDomainException(404, 'task_not_found', 'Task not found');
        }
        try {
            $access = self::plannerAccess((string) $task['collab_id'], $userId);
        } catch (McpDomainException $e) {
            if ($e->errorCode === 'not_a_member' || $e->errorCode === 'collaboration_not_found') {
                throw new McpDomainException(404, 'task_not_found', 'Task not found');
            }
            throw $e;
        }
        self::requirePlannerEnabled($access);
        return ['task' => $task, 'access' => $access];
    }

    // ── create_task ───────────────────────────────────────────────────

    /** @param array<string, mixed> $args @return array{summary: array<string, mixed>, access: array<string, mixed>, assignee_id: string} */
    private static function prepareCreateTask(string $userId, array $args): array
    {
        $access = self::plannerAccess((string) $args['collaboration_id'], $userId);
        self::requirePlannerEnabled($access);
        $assigneeId = isset($args['assignee_id']) && $args['assignee_id'] !== null
            ? (string) $args['assignee_id']
            : $userId;
        if ($assigneeId !== $userId && !$access['canManage']) {
            throw new McpDomainException(403, 'assign_forbidden', 'Only the owner or a PM can assign tasks to other members');
        }
        self::requireAssigneeMember($access, $assigneeId);
        self::validateDateRange($args['start_date'] ?? null, $args['due_date'] ?? null);

        return [
            'access' => $access,
            'assignee_id' => $assigneeId,
            'summary' => [
                'action' => 'create_task',
                'collaboration' => [
                    'id' => (string) $access['collab']['id'],
                    'title' => (string) $access['collab']['title'],
                ],
                'title' => (string) $args['title'],
                'description' => isset($args['description']) ? self::cap((string) $args['description'], 500) : null,
                'assignee_id' => $assigneeId,
                'start_date' => $args['start_date'] ?? null,
                'due_date' => $args['due_date'] ?? null,
                'status' => (string) ($args['status'] ?? 'open'),
                '_audit' => ['object_type' => 'collaboration', 'object_id' => (string) $access['collab']['id']],
            ],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeCreateTask(string $userId, array $args): array
    {
        $prepared = self::prepareCreateTask($userId, $args);
        $access = $prepared['access'];
        $task = PlannerModel::createTask([
            'collab_id' => (string) $access['collab']['id'],
            'section_id' => null,
            'title' => (string) $args['title'],
            'assignee_id' => $prepared['assignee_id'],
            'created_by' => $userId,
            'due_date' => $args['due_date'] ?? null,
            'start_date' => $args['start_date'] ?? null,
            'icon' => null,
            'blocks_json' => self::descriptionToBlocks($args['description'] ?? null),
            'pencilled' => 0,
        ]);
        if (($args['status'] ?? 'open') === 'done') {
            PlannerModel::setDone((string) $task['id'], $userId, true);
            $task = PlannerModel::findTask((string) $task['id']) ?? $task;
        }
        self::publishTask($access, $task);
        return [
            'status' => 'created',
            'task' => self::presentTask($task, $userId, (string) $access['collab']['title']),
            '_audit' => ['object_type' => 'task', 'object_id' => (string) $task['id']],
        ];
    }

    // ── update_task ───────────────────────────────────────────────────

    /** @param array<string, mixed> $args @return array{summary: array<string, mixed>, task: array<string, mixed>, access: array<string, mixed>} */
    private static function prepareUpdateTask(string $userId, array $args): array
    {
        ['task' => $task, 'access' => $access] = self::taskAccess((string) $args['task_id'], $userId);
        $isCreator = (string) $task['created_by'] === $userId;
        $isAssignee = (string) ($task['assignee_id'] ?? '') === $userId;
        $canMove = $isAssignee || $access['canManage'];

        $changes = [];
        if (array_key_exists('title', $args)) {
            if (!$isCreator && !$access['isOwner']) {
                throw new McpDomainException(403, 'rename_forbidden', 'Only the task creator or the owner can rename this task');
            }
            $changes['title'] = (string) $args['title'];
        }
        if (array_key_exists('description', $args)) {
            if (!$isCreator && !$access['isOwner']) {
                throw new McpDomainException(403, 'edit_forbidden', 'Only the task creator or the owner can change the task description');
            }
            $changes['description'] = $args['description'] === null
                ? null
                : self::cap((string) $args['description'], 500);
        }
        if (array_key_exists('assignee_id', $args)) {
            if (!$access['canManage']) {
                throw new McpDomainException(403, 'assign_forbidden', 'Only the owner or a PM can change the assignee');
            }
            if ($args['assignee_id'] !== null) {
                self::requireAssigneeMember($access, (string) $args['assignee_id']);
            }
            $changes['assignee_id'] = $args['assignee_id'];
        }
        $effectiveDue = array_key_exists('due_date', $args) ? $args['due_date'] : ($task['due_date'] ?? null);
        $effectiveStart = array_key_exists('start_date', $args)
            ? $args['start_date']
            : ($effectiveDue === null ? null : ($task['start_date'] ?? null));
        if (array_key_exists('due_date', $args) || array_key_exists('start_date', $args)) {
            if (!$canMove) {
                throw new McpDomainException(403, 'reschedule_forbidden', 'Only the assignee, the owner, or a PM can reschedule this task');
            }
            self::validateDateRange($effectiveStart, $effectiveDue);
            $changes['start_date'] = $effectiveStart;
            $changes['due_date'] = $effectiveDue;
        }
        if (array_key_exists('status', $args)) {
            if (!$canMove) {
                throw new McpDomainException(403, 'complete_forbidden', 'Only the assignee, the owner, or a PM can complete this task');
            }
            $changes['status'] = (string) $args['status'];
        }

        return [
            'task' => $task,
            'access' => $access,
            'summary' => [
                'action' => 'update_task',
                'task' => [
                    'id' => (string) $task['id'],
                    'title' => (string) $task['title'],
                    'collaboration_id' => (string) $task['collab_id'],
                ],
                'changes' => $changes,
                '_audit' => ['object_type' => 'task', 'object_id' => (string) $task['id']],
            ],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeUpdateTask(string $userId, array $args): array
    {
        $prepared = self::prepareUpdateTask($userId, $args);
        $task = $prepared['task'];
        $access = $prepared['access'];
        $taskId = (string) $task['id'];

        $fields = [];
        if (array_key_exists('title', $args)) {
            $fields['title'] = (string) $args['title'];
        }
        if (array_key_exists('description', $args)) {
            $fields['blocks_json'] = self::descriptionToBlocks($args['description']);
        }
        if (array_key_exists('assignee_id', $args)) {
            $fields['assignee_id'] = $args['assignee_id'];
        }
        if ($fields !== []) {
            PlannerModel::updateFields($taskId, $fields);
        }
        if (array_key_exists('due_date', $args)) {
            PlannerModel::setDueDate($taskId, $args['due_date']);
            if ($args['due_date'] === null && !array_key_exists('start_date', $args)) {
                PlannerModel::setStartDate($taskId, null);
            }
        }
        if (array_key_exists('start_date', $args)) {
            PlannerModel::setStartDate($taskId, $args['start_date']);
        }
        if (array_key_exists('status', $args)) {
            $wantDone = $args['status'] === 'done';
            $isDone = ($task['done_at'] ?? null) !== null;
            if ($wantDone !== $isDone) {
                PlannerModel::setDone($taskId, $userId, $wantDone);
            }
        }
        $fresh = PlannerModel::findTask($taskId) ?? $task;
        self::publishTask($access, $fresh);
        return [
            'status' => 'updated',
            'task' => self::presentTask($fresh, $userId, (string) $access['collab']['title']),
            '_audit' => ['object_type' => 'task', 'object_id' => $taskId],
        ];
    }

    // ── complete_task / reopen_task ───────────────────────────────────

    /** @param array<string, mixed> $args @return array{summary: array<string, mixed>, task: array<string, mixed>, access: array<string, mixed>} */
    private static function prepareSetTaskDone(string $userId, array $args, bool $done): array
    {
        ['task' => $task, 'access' => $access] = self::taskAccess((string) $args['task_id'], $userId);
        $isAssignee = (string) ($task['assignee_id'] ?? '') === $userId;
        if (!$isAssignee && !$access['canManage']) {
            throw new McpDomainException(
                403,
                'complete_forbidden',
                $done
                    ? 'Only the assignee, the owner, or a PM can complete this task'
                    : 'Only the assignee, the owner, or a PM can reopen this task'
            );
        }
        return [
            'task' => $task,
            'access' => $access,
            'summary' => [
                'action' => $done ? 'complete_task' : 'reopen_task',
                'task' => [
                    'id' => (string) $task['id'],
                    'title' => (string) $task['title'],
                    'collaboration_id' => (string) $task['collab_id'],
                    'current_status' => ($task['done_at'] ?? null) === null ? 'open' : 'done',
                ],
                '_audit' => ['object_type' => 'task', 'object_id' => (string) $task['id']],
            ],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeSetTaskDone(string $userId, array $args, bool $done): array
    {
        $prepared = self::prepareSetTaskDone($userId, $args, $done);
        $task = $prepared['task'];
        $access = $prepared['access'];
        $isDone = ($task['done_at'] ?? null) !== null;
        $already = $isDone === $done;
        if (!$already) {
            PlannerModel::setDone((string) $task['id'], $userId, $done);
            $task = PlannerModel::findTask((string) $task['id']) ?? $task;
            self::publishTask($access, $task);
        }
        return [
            'status' => $done ? 'completed' : 'reopened',
            'already_in_state' => $already,
            'task' => self::presentTask($task, $userId, (string) $access['collab']['title']),
            '_audit' => ['object_type' => 'task', 'object_id' => (string) $task['id']],
        ];
    }

    // ── set_planner_member_role ───────────────────────────────────────

    /**
     * Validasi ganti role planner. Hanya owner collaboration, planner
     * harus aktif, target harus accepted member, dan owner immutable.
     *
     * @param array<string, mixed> $args
     * @return array{summary: array<string, mixed>, access: array<string, mixed>, member: array<string, mixed>, current_role: string, new_role: string}
     */
    private static function prepareSetPlannerMemberRole(string $userId, array $args): array
    {
        $access = self::plannerAccess((string) $args['collaboration_id'], $userId);
        self::requirePlannerEnabled($access);
        if (!$access['isOwner']) {
            throw new McpDomainException(403, 'role_forbidden', 'Only the collaboration owner can change planner member roles');
        }
        $targetId = (string) $args['user_id'];
        $newRole = (string) $args['role'];
        if ($targetId === (string) $access['collab']['user_id']) {
            throw new McpDomainException(400, 'owner_role_immutable', 'The collaboration owner role cannot be changed');
        }
        if (!CollabModel::isMember((string) $access['collab']['id'], $targetId)) {
            throw new McpDomainException(400, 'member_not_found', 'That user is not an accepted member of this project');
        }

        $member = null;
        foreach (PlannerModel::members((string) $access['collab']['id'], (string) $access['collab']['user_id']) as $row) {
            if ((string) $row['id'] === $targetId) {
                $member = $row;
                break;
            }
        }
        if ($member === null) {
            throw new McpDomainException(400, 'member_not_found', 'That user is not an accepted member of this project');
        }
        $currentRole = (PlannerModel::rolesMap((string) $access['collab']['id'])[$targetId] ?? null) === 'pm'
            ? 'pm'
            : 'member';
        $presentedMember = self::presentPlannerMember($member, $currentRole);

        return [
            'access' => $access,
            'member' => $presentedMember,
            'current_role' => $currentRole,
            'new_role' => $newRole,
            'summary' => [
                'action' => 'set_planner_member_role',
                'collaboration' => [
                    'id' => (string) $access['collab']['id'],
                    'title' => (string) $access['collab']['title'],
                ],
                'member' => $presentedMember,
                'current_role' => $currentRole,
                'new_role' => $newRole,
                'changed' => $currentRole !== $newRole,
                '_audit' => ['object_type' => 'planner_member', 'object_id' => $targetId],
            ],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeSetPlannerMemberRole(string $userId, array $args): array
    {
        $prepared = self::prepareSetPlannerMemberRole($userId, $args);
        $access = $prepared['access'];
        $targetId = (string) $args['user_id'];
        $newRole = $prepared['new_role'];
        PlannerModel::setRole(
            (string) $access['collab']['id'],
            $targetId,
            $newRole === 'pm' ? 'pm' : null
        );
        $member = $prepared['member'];
        $member['role'] = $newRole;
        return [
            'status' => 'updated',
            'collaboration' => [
                'id' => (string) $access['collab']['id'],
                'title' => (string) $access['collab']['title'],
            ],
            'member' => $member,
            'previous_role' => $prepared['current_role'],
            'role' => $newRole,
            'changed' => $prepared['current_role'] !== $newRole,
            '_audit' => ['object_type' => 'planner_member', 'object_id' => $targetId],
        ];
    }

    /** @param array<string, mixed> $row @return array<string, mixed> */
    private static function presentPlannerMember(array $row, string $role): array
    {
        $name = trim((string) ($row['full_name'] ?? ''));
        return [
            'id' => (string) $row['id'],
            'username' => (string) ($row['username'] ?? ''),
            'display_name' => $name !== '' ? $name : (string) ($row['username'] ?? ''),
            'photo_url' => (string) ($row['photo_profile_url'] ?? ''),
            'job_role' => (string) ($row['job_role'] ?? ''),
            'role' => $role,
        ];
    }

    // ── list_skills + create_skill ────────────────────────────────────

    /**
     * Katalog skill yang boleh dipakai token owner: system + private
     * milik sendiri. Private milik user lain tidak pernah keluar.
     *
     * @param array<string, mixed> $args
     * @return array<string, mixed>
     */
    public static function listSkills(string $userId, array $args): array
    {
        $query = isset($args['query']) ? mb_strtolower(trim((string) $args['query'])) : '';
        $skills = [];
        foreach (SkillModel::getVisibleForUser($userId) as $row) {
            $presented = self::presentSkill($row, $userId);
            if ($query !== '' && !str_contains(mb_strtolower($presented['name']), $query)) {
                continue;
            }
            $skills[] = $presented;
        }
        return [
            'skills' => array_slice($skills, 0, 200),
            'private_count' => SkillModel::countPrivateForUser($userId),
            'private_limit' => SkillGuard::MAX_PRIVATE_PER_USER,
        ];
    }

    /** @param array<string, mixed> $row @return array{id: string, name: string, scope: string, is_mine: bool} */
    private static function presentSkill(array $row, string $userId): array
    {
        return [
            'id' => (string) $row['id'],
            'name' => (string) $row['skill_name'],
            'scope' => (string) $row['scope'],
            'is_mine' => ($row['created_by'] ?? null) === $userId,
        ];
    }

    /** Skill system / private milik sendiri dengan nama itu, bila ada. */
    private static function findVisibleSkillByName(string $userId, string $name): ?array
    {
        foreach (SkillModel::getVisibleForUser($userId) as $row) {
            if (mb_strtolower((string) $row['skill_name']) === mb_strtolower($name)) {
                return self::presentSkill($row, $userId);
            }
        }
        return null;
    }

    /** @param array<string, mixed> $args @return array{summary: array<string, mixed>, existing: array<string, mixed>|null, name: string} */
    private static function prepareCreateSkill(string $userId, array $args): array
    {
        $name = trim((string) $args['name']);
        $guardError = SkillGuard::validateName($name);
        if ($guardError !== null) {
            throw new McpDomainException(400, 'invalid_skill_name', $guardError);
        }
        $existing = self::findVisibleSkillByName($userId, $name);
        $privateCount = SkillModel::countPrivateForUser($userId);
        if ($existing === null && $privateCount >= SkillGuard::MAX_PRIVATE_PER_USER) {
            throw new McpDomainException(400, 'private_skill_limit', SkillGuard::MSG_CAP);
        }
        return [
            'existing' => $existing,
            'name' => $name,
            'summary' => [
                'action' => 'create_skill',
                'name' => $existing['name'] ?? $name,
                'already_exists' => $existing !== null,
                'skill' => $existing,
                'private_count' => $privateCount,
                'private_limit' => SkillGuard::MAX_PRIVATE_PER_USER,
                'note' => $existing !== null
                    ? 'This skill already exists and can be used as-is; confirming returns it without creating a duplicate.'
                    : 'Creates a private custom skill owned by you, shown on your profile, usable in create_collaboration skills_needed.',
                '_audit' => ['object_type' => 'skill', 'object_id' => $existing['id'] ?? null],
            ],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeCreateSkill(string $userId, array $args): array
    {
        $prepared = self::prepareCreateSkill($userId, $args);
        if ($prepared['existing'] !== null) {
            return [
                'status' => 'exists',
                'created' => false,
                'skill' => $prepared['existing'],
                'private_count' => SkillModel::countPrivateForUser($userId),
                'private_limit' => SkillGuard::MAX_PRIVATE_PER_USER,
                '_audit' => ['object_type' => 'skill', 'object_id' => $prepared['existing']['id']],
            ];
        }
        try {
            $created = SkillModel::createPrivate($prepared['name'], $userId);
        } catch (InvalidArgumentException) {
            // Balapan dengan pembuatan lain: kembalikan yang sudah ada.
            $existing = self::findVisibleSkillByName($userId, $prepared['name']);
            if ($existing === null) {
                throw new McpDomainException(409, 'skill_exists', 'A skill with that name already exists. Call list_skills to get its id.');
            }
            return [
                'status' => 'exists',
                'created' => false,
                'skill' => $existing,
                'private_count' => SkillModel::countPrivateForUser($userId),
                'private_limit' => SkillGuard::MAX_PRIVATE_PER_USER,
                '_audit' => ['object_type' => 'skill', 'object_id' => $existing['id']],
            ];
        }
        // Sama seperti web: skill pribadi langsung tampil di profil
        // pemilik. Kegagalan relasi tidak menggagalkan pembuatan.
        try {
            UserSkillModel::add($userId, (string) $created['id']);
        } catch (Throwable $linkError) {
            error_log('[MCP SKILL LINK] ' . $linkError->getMessage());
        }
        $skill = self::presentSkill($created, $userId);
        return [
            'status' => 'created',
            'created' => true,
            'skill' => $skill,
            'private_count' => SkillModel::countPrivateForUser($userId),
            'private_limit' => SkillGuard::MAX_PRIVATE_PER_USER,
            '_audit' => ['object_type' => 'skill', 'object_id' => $skill['id']],
        ];
    }

    // ── create_collaboration ──────────────────────────────────────────

    /** @param array<string, mixed> $args @return array{summary: array<string, mixed>} */
    private static function prepareCreateCollaboration(string $userId, array $args): array
    {
        $skillIds = array_values(array_unique(array_map('strval', $args['skills_needed'])));
        $skillError = SkillModel::validateUsageForUser($skillIds, $userId);
        if ($skillError !== null) {
            throw new McpDomainException(400, 'invalid_skills', 'One or more skill ids are invalid or belong to another user. Use skill ids from list_skills, or create a custom skill with create_skill.');
        }
        $dueDate = $args['due_date'] ?? null;
        if ($dueDate !== null && (string) $dueDate < date('Y-m-d')) {
            throw new McpDomainException(400, 'invalid_due_date', 'due_date must not be in the past');
        }
        $names = [];
        $placeholders = implode(',', array_fill(0, count($skillIds), '?'));
        $stmt = getDB()->prepare("SELECT id, skill_name FROM skills WHERE id IN ({$placeholders})");
        $stmt->execute($skillIds);
        foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $row) {
            $names[(string) $row['id']] = (string) $row['skill_name'];
        }
        return [
            'summary' => [
                'action' => 'create_collaboration',
                'title' => (string) $args['title'],
                'description' => self::cap((string) $args['description'], 500),
                'type' => (string) ($args['type'] ?? 'coursework'),
                'required_member' => (int) $args['required_member'],
                'due_date' => $dueDate,
                'skills' => array_map(
                    static fn (string $id): array => ['id' => $id, 'name' => $names[$id] ?? ''],
                    $skillIds
                ),
                'note' => 'Published immediately as open, then checked by the AI moderator like web-created collaborations.',
                '_audit' => ['object_type' => 'collaboration', 'object_id' => null],
            ],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeCreateCollaboration(string $userId, array $args): array
    {
        self::prepareCreateCollaboration($userId, $args);
        try {
            $created = CollabModel::create([
                'user_id' => $userId,
                'title' => (string) $args['title'],
                'description' => (string) $args['description'],
                'type' => (string) ($args['type'] ?? 'coursework'),
                'due_date' => $args['due_date'] ?? null,
                'required_member' => (int) $args['required_member'],
                'media_urls' => [],
                'media_public_ids' => [],
                'skills_needed' => array_values(array_unique(array_map('strval', $args['skills_needed']))),
                'group_mode' => 'none',
                'communication_url' => null,
            ]);
        } catch (InvalidArgumentException $e) {
            throw new McpDomainException(400, 'invalid_skills', 'One or more skill ids are invalid or belong to another user.');
        }
        $collabId = (string) ($created['id'] ?? '');
        AiModerationService::enqueue('collab', $collabId, 'new_content');
        $presented = CollaborationService::get($userId, $collabId);
        return [
            'status' => 'created',
            'collaboration' => $presented ?? [
                'id' => $collabId,
                'title' => (string) $args['title'],
                'status' => 'open',
            ],
            'moderation_queued' => self::moderationEnabled(),
            '_audit' => ['object_type' => 'collaboration', 'object_id' => $collabId],
        ];
    }

    // ── create_post ───────────────────────────────────────────────────

    /** @param array<string, mixed> $args @return array{summary: array<string, mixed>} */
    private static function prepareCreatePost(string $userId, array $args): array
    {
        return [
            'summary' => [
                'action' => 'create_post',
                'content' => self::cap((string) $args['content'], 500),
                'external_url' => $args['external_url'] ?? null,
                'note' => 'Published immediately to the feed, then checked by the AI moderator like web-created posts.',
                '_audit' => ['object_type' => 'post', 'object_id' => null],
            ],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeCreatePost(string $userId, array $args): array
    {
        self::prepareCreatePost($userId, $args);
        $created = PostModel::create([
            'user_id' => $userId,
            'description' => (string) $args['content'],
            'portfolio_type' => 'link',
            'external_url' => $args['external_url'] ?? null,
            'media_urls' => [],
            'media_public_ids' => [],
        ]);
        $postId = (string) ($created['id'] ?? '');
        AiModerationService::enqueue('post', $postId, 'new_content');
        return [
            'status' => 'published',
            'post' => [
                'id' => $postId,
                'content' => (string) ($created['description'] ?? $args['content']),
                'external_url' => isset($created['external_url']) ? (string) $created['external_url'] : ($args['external_url'] ?? null),
                'created_at' => isset($created['created_at']) ? (string) $created['created_at'] : null,
            ],
            'moderation_queued' => self::moderationEnabled(),
            '_audit' => ['object_type' => 'post', 'object_id' => $postId],
        ];
    }

    // ── apply_to_collaboration ────────────────────────────────────────

    /**
     * Cek domain apply tanpa mutasi. Mengembalikan baris collab dan
     * aplikasi lama (declined/withdrawn) bila ada.
     *
     * @param array<string, mixed> $args
     * @return array{summary: array<string, mixed>, collab: array<string, mixed>}
     */
    private static function prepareApply(string $userId, array $args): array
    {
        $collabId = (string) $args['collaboration_id'];
        $stmt = getDB()->prepare(
            'SELECT id, user_id, title, status, required_member
             FROM collaborations
             WHERE id = ? AND deleted_at IS NULL AND moderation_state = ?
             LIMIT 1'
        );
        $stmt->execute([$collabId, 'visible']);
        $collab = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!is_array($collab)) {
            throw new McpDomainException(404, 'collaboration_not_found', 'Collaboration not found');
        }
        self::assertCanApply($collab, $userId);
        return [
            'collab' => $collab,
            'summary' => [
                'action' => 'apply_to_collaboration',
                'collaboration' => [
                    'id' => (string) $collab['id'],
                    'title' => (string) $collab['title'],
                ],
                'message' => isset($args['message']) ? self::cap((string) $args['message'], 500) : null,
                'note' => 'Sends a pending application. The owner decides; this does not join the project.',
                '_audit' => ['object_type' => 'collaboration', 'object_id' => $collabId],
            ],
        ];
    }

    /** @param array<string, mixed> $collab */
    private static function assertCanApply(array $collab, string $userId): void
    {
        $collabId = (string) $collab['id'];
        if ((string) $collab['user_id'] === $userId) {
            throw new McpDomainException(403, 'own_collaboration', 'You cannot apply to your own project');
        }
        if (CollabModel::isMember($collabId, $userId)) {
            throw new McpDomainException(409, 'already_member', 'You are already a member of this project');
        }
        $existing = CollabModel::findApplication($collabId, $userId);
        if ($existing !== null && in_array((string) $existing['status'], ['pending', 'accepted'], true)) {
            throw new McpDomainException(409, 'already_applied', 'You already applied to this project');
        }
        if ((string) $collab['status'] !== 'open') {
            throw new McpDomainException(409, 'collaboration_not_open', 'This project is not open for applications');
        }
        if (CollabModel::countAcceptedMembers($collabId) >= (int) $collab['required_member']) {
            throw new McpDomainException(409, 'collaboration_full', 'This project is already full');
        }
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    private static function executeApply(string $userId, array $args): array
    {
        $collabId = (string) $args['collaboration_id'];
        $message = isset($args['message']) && trim((string) $args['message']) !== ''
            ? trim((string) $args['message'])
            : null;
        $pdo = getDB();
        $pdo->beginTransaction();
        try {
            $stmt = $pdo->prepare(
                'SELECT id, user_id, title, status, required_member
                 FROM collaborations
                 WHERE id = ? AND deleted_at IS NULL AND moderation_state = ?
                 LIMIT 1 FOR UPDATE'
            );
            $stmt->execute([$collabId, 'visible']);
            $collab = $stmt->fetch(PDO::FETCH_ASSOC);
            if (!is_array($collab)) {
                throw new McpDomainException(404, 'collaboration_not_found', 'Collaboration not found');
            }
            self::assertCanApply($collab, $userId);
            $existing = CollabModel::findApplication($collabId, $userId);
            $application = $existing !== null
                ? CollabModel::reopenApplication($collabId, $userId, $message)
                : CollabModel::createApplication($collabId, $userId, $message);
            $pdo->commit();
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            if ($e instanceof PDOException && (string) $e->getCode() === '23000') {
                throw new McpDomainException(409, 'already_applied', 'You already applied to this project');
            }
            throw $e;
        }

        // Inbox + notifikasi owner, best-effort seperti jalur web.
        try {
            InboxModel::ensureForApplication($application, (string) $collab['user_id'], $userId, $message);
        } catch (Throwable $inboxError) {
            error_log('[MCP APPLY INBOX] ' . $inboxError->getMessage());
        }
        try {
            $notifRow = NotificationModel::createApplicationNotification(
                $collabId,
                (string) $collab['user_id'],
                $userId
            );
            if ($notifRow) {
                $apiRow = NotificationModel::findApiRow($notifRow['id']);
                if ($apiRow) {
                    Realtime::publishNotification((string) $collab['user_id'], $apiRow);
                }
            }
        } catch (Throwable $notifError) {
            error_log('[MCP APPLY NOTIFICATION] ' . $notifError->getMessage());
        }

        return [
            'status' => 'applied',
            'application' => [
                'id' => (string) $application['id'],
                'collaboration_id' => $collabId,
                'collaboration_title' => (string) $collab['title'],
                'status' => (string) $application['status'],
                'message' => $application['message'] ?? $message,
                'created_at' => $application['created_at'] ?? null,
            ],
            '_audit' => ['object_type' => 'application', 'object_id' => (string) $application['id']],
        ];
    }

    // ── Applicants (sensitif, owner only) ─────────────────────────────

    /** @param array<string, mixed> $args @return array<string, mixed> */
    public static function listApplicants(string $userId, array $args): array
    {
        $collab = self::ownedCollaboration((string) $args['collaboration_id'], $userId);
        $page = max(1, min(20, (int) ($args['page'] ?? 1)));
        $limit = max(1, min(20, (int) ($args['limit'] ?? CollaborationService::DEFAULT_LIMIT)));
        $status = (string) ($args['status'] ?? 'all');

        $where = ['ca.collab_id = ?'];
        $params = [(string) $collab['id']];
        if ($status !== 'all') {
            $where[] = 'ca.status = ?';
            $params[] = $status === 'declined' ? 'rejected' : $status;
        }
        $whereSql = implode(' AND ', $where);
        $pdo = getDB();
        $countStmt = $pdo->prepare("SELECT COUNT(*) FROM collaboration_applications ca WHERE {$whereSql}");
        $countStmt->execute($params);
        $total = (int) $countStmt->fetchColumn();

        $stmt = $pdo->prepare(
            "SELECT ca.id, ca.user_id, ca.message, ca.status, ca.created_at,
                    u.username, pr.full_name, pr.bio, pr.photo_profile_url
             FROM collaboration_applications ca
             JOIN users u ON u.id = ca.user_id
             LEFT JOIN profiles pr ON pr.user_id = ca.user_id
             WHERE {$whereSql}
             ORDER BY (ca.status = 'pending') DESC, ca.created_at ASC, ca.id ASC
             LIMIT ? OFFSET ?"
        );
        $stmt->execute(array_merge($params, [$limit, ($page - 1) * $limit]));
        $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
        $rows = is_array($rows) ? $rows : [];

        return [
            'items' => self::presentApplicants($rows),
            'pagination' => CollaborationService::pagination($page, $limit, $total),
            '_audit' => ['object_type' => 'collaboration', 'object_id' => (string) $collab['id']],
        ];
    }

    /** @param array<string, mixed> $args @return array<string, mixed> */
    public static function getApplicant(string $userId, array $args): array
    {
        $collab = self::ownedCollaboration((string) $args['collaboration_id'], $userId);
        $stmt = getDB()->prepare(
            'SELECT ca.id, ca.user_id, ca.message, ca.status, ca.created_at,
                    u.username, pr.full_name, pr.bio, pr.photo_profile_url
             FROM collaboration_applications ca
             JOIN users u ON u.id = ca.user_id
             LEFT JOIN profiles pr ON pr.user_id = ca.user_id
             WHERE ca.collab_id = ? AND ca.id = ?
             LIMIT 1'
        );
        $stmt->execute([(string) $collab['id'], (string) $args['application_id']]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!is_array($row)) {
            throw new McpDomainException(404, 'applicant_not_found', 'Application not found in this collaboration');
        }
        $presented = self::presentApplicants([$row])[0];
        $presented['_audit'] = ['object_type' => 'application', 'object_id' => (string) $row['id']];
        return $presented;
    }

    /** @return array<string, mixed> */
    private static function ownedCollaboration(string $collabId, string $userId): array
    {
        $stmt = getDB()->prepare(
            'SELECT id, user_id, title FROM collaborations WHERE id = ? AND deleted_at IS NULL LIMIT 1'
        );
        $stmt->execute([$collabId]);
        $collab = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!is_array($collab)) {
            throw new McpDomainException(404, 'collaboration_not_found', 'Collaboration not found');
        }
        if ((string) $collab['user_id'] !== $userId) {
            throw new McpDomainException(403, 'owner_only', 'Only the collaboration owner can view applicants');
        }
        return $collab;
    }

    /**
     * @param array<int, array<string, mixed>> $rows
     * @return array<int, array<string, mixed>>
     */
    private static function presentApplicants(array $rows): array
    {
        $userIds = array_values(array_unique(array_map(
            static fn (array $row): string => (string) $row['user_id'],
            $rows
        )));
        $skills = [];
        $links = [];
        if ($userIds !== []) {
            $placeholders = implode(',', array_fill(0, count($userIds), '?'));
            $skillStmt = getDB()->prepare(
                "SELECT us.user_id, s.id, s.skill_name
                 FROM user_skill us
                 JOIN skills s ON s.id = us.skill_id
                 WHERE us.user_id IN ({$placeholders})
                 ORDER BY s.skill_name ASC"
            );
            $skillStmt->execute($userIds);
            foreach ($skillStmt->fetchAll(PDO::FETCH_ASSOC) as $skill) {
                $skills[(string) $skill['user_id']][] = [
                    'id' => (string) $skill['id'],
                    'name' => (string) $skill['skill_name'],
                ];
            }
            $linkStmt = getDB()->prepare(
                "SELECT user_id, platform, url FROM profile_social_medias
                 WHERE user_id IN ({$placeholders})
                 ORDER BY platform ASC"
            );
            $linkStmt->execute($userIds);
            foreach ($linkStmt->fetchAll(PDO::FETCH_ASSOC) as $link) {
                $url = trim((string) $link['url']);
                if ($url === '') {
                    continue;
                }
                $links[(string) $link['user_id']][] = [
                    'platform' => (string) $link['platform'],
                    'url' => $url,
                ];
            }
        }

        $items = [];
        foreach ($rows as $row) {
            $applicantId = (string) $row['user_id'];
            $username = (string) ($row['username'] ?? '');
            $fullName = trim((string) ($row['full_name'] ?? ''));
            $items[] = [
                'application_id' => (string) $row['id'],
                'status' => CollabModel::mapApplicationStatus((string) $row['status']),
                'message' => $row['message'] === null ? null : self::cap((string) $row['message'], 2000),
                'applied_at' => $row['created_at'] === null ? null : (string) $row['created_at'],
                'applicant' => [
                    'id' => $applicantId,
                    'username' => $username,
                    'display_name' => $fullName !== '' ? $fullName : $username,
                    'bio' => self::cap((string) ($row['bio'] ?? ''), 500),
                    'photo_url' => (string) ($row['photo_profile_url'] ?: ProfileModel::DEFAULT_PHOTO_URL),
                    'skills' => array_slice($skills[$applicantId] ?? [], 0, 50),
                    'social_links' => array_slice($links[$applicantId] ?? [], 0, 20),
                ],
            ];
        }
        return $items;
    }

    // ── Presenters + helpers ──────────────────────────────────────────

    /** @param array<string, mixed> $task @return array<string, mixed> */
    private static function presentTask(array $task, string $userId, string $collabTitle): array
    {
        $assigneeId = ($task['assignee_id'] ?? null) === null ? null : (string) $task['assignee_id'];
        $creatorId = (string) $task['created_by'];
        $sectionId = ($task['section_id'] ?? null) === null ? null : (string) $task['section_id'];
        $sectionTitle = null;
        if ($sectionId !== null) {
            $section = PlannerModel::findSection($sectionId);
            $sectionTitle = $section === null ? '' : (string) $section['title'];
        }
        $creatorName = '';
        $stmt = getDB()->prepare(
            'SELECT pr.full_name FROM profiles pr WHERE pr.user_id = ? LIMIT 1'
        );
        $stmt->execute([$creatorId]);
        $creatorName = trim((string) ($stmt->fetchColumn() ?: ''));

        return [
            'id' => (string) $task['id'],
            'title' => (string) $task['title'],
            'description' => self::blocksToDescription($task['blocks_json'] ?? null),
            'status' => ($task['done_at'] ?? null) === null ? 'open' : 'done',
            'collaboration' => [
                'id' => (string) $task['collab_id'],
                'title' => $collabTitle,
            ],
            'section' => $sectionId === null ? null : [
                'id' => $sectionId,
                'title' => (string) $sectionTitle,
            ],
            'assignee' => $assigneeId === null ? null : [
                'id' => $assigneeId,
                'username' => (string) ($task['assignee_username'] ?? ''),
                'display_name' => trim((string) ($task['assignee_name'] ?? '')) !== ''
                    ? (string) $task['assignee_name']
                    : (string) ($task['assignee_username'] ?? ''),
            ],
            'created_by' => [
                'id' => $creatorId,
                'username' => (string) ($task['creator_username'] ?? ''),
                'display_name' => $creatorName !== '' ? $creatorName : (string) ($task['creator_username'] ?? ''),
            ],
            'is_assignee' => $assigneeId === $userId,
            'is_creator' => $creatorId === $userId,
            'start_date' => self::nullableString($task['start_date'] ?? null),
            'due_date' => self::nullableString($task['due_date'] ?? null),
            'done_at' => self::nullableString($task['done_at'] ?? null),
            'created_at' => self::nullableString($task['timestamp'] ?? null),
            'updated_at' => self::nullableString($task['updated_at'] ?? null),
        ];
    }

    /** Publish event planner yang sama dengan PlannerController. */
    private static function publishTask(array $access, array $task): void
    {
        $blocks = null;
        if (!empty($task['blocks_json'])) {
            $decoded = is_array($task['blocks_json'])
                ? $task['blocks_json']
                : json_decode((string) $task['blocks_json'], true);
            $blocks = is_array($decoded) ? $decoded : null;
        }
        $presented = [
            'id' => (string) $task['id'],
            'collabId' => (string) $task['collab_id'],
            'sectionId' => $task['section_id'] ?? null,
            'title' => (string) $task['title'],
            'assignee' => ($task['assignee_id'] ?? null) !== null ? [
                'id' => (string) $task['assignee_id'],
                'username' => (string) ($task['assignee_username'] ?? ''),
                'name' => trim((string) ($task['assignee_name'] ?? '')) !== ''
                    ? (string) $task['assignee_name']
                    : (string) ($task['assignee_username'] ?? ''),
                'photo' => $task['assignee_photo'] ?? null,
            ] : null,
            'createdBy' => [
                'id' => (string) $task['created_by'],
                'username' => (string) ($task['creator_username'] ?? ''),
            ],
            'dueDate' => $task['due_date'] ?? null,
            'startDate' => $task['start_date'] ?? null,
            'icon' => $task['icon'] ?? null,
            'blocks' => $blocks,
            'pencilled' => (int) ($task['pencilled'] ?? 0) === 1,
            'done' => ($task['done_at'] ?? null) !== null,
            'doneAt' => $task['done_at'] ?? null,
            'createdAt' => $task['timestamp'] ?? null,
        ];
        $collabId = (string) $access['collab']['id'];
        foreach (PlannerModel::members($collabId, (string) $access['collab']['user_id']) as $member) {
            Realtime::publishPlannerTask((string) $member['id'], $collabId, $presented);
        }
    }

    private static function validateDateRange(mixed $start, mixed $due): void
    {
        if ($start !== null && $due === null) {
            throw new McpDomainException(400, 'invalid_dates', 'start_date needs a due_date');
        }
        if ($start !== null && $due !== null && (string) $start > (string) $due) {
            throw new McpDomainException(400, 'invalid_dates', 'start_date must not be after due_date');
        }
    }

    /** Deskripsi teks menjadi blok teks planner (satu blok per paragraf). */
    private static function descriptionToBlocks(mixed $description): ?string
    {
        if ($description === null || trim((string) $description) === '') {
            return null;
        }
        $paragraphs = preg_split('/\n\s*\n/', trim((string) $description)) ?: [];
        $blocks = [];
        foreach ($paragraphs as $index => $paragraph) {
            $text = trim($paragraph);
            if ($text === '') {
                continue;
            }
            $blocks[] = [
                'id' => 'mcp-' . ($index + 1) . '-' . substr(bin2hex(random_bytes(4)), 0, 8),
                'type' => 'text',
                'text' => $text,
                'level' => 0,
            ];
        }
        return $blocks === [] ? null : (string) json_encode($blocks, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    }

    private static function blocksToDescription(mixed $raw): ?string
    {
        if ($raw === null || $raw === '') {
            return null;
        }
        $blocks = is_array($raw) ? $raw : json_decode((string) $raw, true);
        if (!is_array($blocks)) {
            return null;
        }
        $texts = [];
        foreach ($blocks as $block) {
            if (is_array($block) && is_string($block['text'] ?? null) && trim($block['text']) !== '') {
                $texts[] = trim($block['text']);
            }
        }
        return $texts === [] ? null : self::cap(implode("\n\n", $texts), 4000);
    }

    private static function moderationEnabled(): bool
    {
        try {
            $config = aiModerationConfig();
            return !empty($config['enabled']);
        } catch (Throwable) {
            return false;
        }
    }

    private static function nullableString(mixed $value): ?string
    {
        return $value === null || $value === '' ? null : (string) $value;
    }

    private static function cap(string $value, int $max): string
    {
        return mb_strlen($value) > $max ? mb_substr($value, 0, $max) : $value;
    }
}
