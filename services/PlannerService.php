<?php

declare(strict_types=1);

/**
 * services/PlannerService.php
 * Service layer planner untuk tool MCP read-only.
 *
 * listMyTasks berarti task yang di-assign ke user ATAU dibuat user,
 * di collaboration yang planner-nya aktif dan user masih owner atau
 * accepted member di sana. Task di board yang aksesnya sudah hilang
 * tidak ikut, walaupun assignee-nya masih user.
 *
 * Isi blok task tidak dikirim. Yang keluar hanya judul, status,
 * tanggal, collaboration, section, assignee, dan pembuatnya.
 */

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/services/CollaborationService.php';

final class PlannerService
{
    /**
     * @param array<string, mixed> $args status, collaboration_id,
     *                                   due_from, due_to, page, limit
     * @return array{items: array<int, array<string, mixed>>, pagination: array<string, mixed>}
     */
    public static function listMyTasks(string $userId, array $args): array
    {
        $page = is_int($args['page'] ?? null) ? max(1, min(1000, $args['page'])) : 1;
        $limit = is_int($args['limit'] ?? null)
            ? max(1, min(CollaborationService::MAX_LIMIT, $args['limit']))
            : CollaborationService::DEFAULT_LIMIT;
        $status = (string) ($args['status'] ?? 'open');

        $where = [
            't.deleted_at IS NULL',
            'c.deleted_at IS NULL',
            "c.moderation_state = 'visible'",
            'c.planner_enabled = 1',
            '(c.user_id = ? OR EXISTS (
                SELECT 1 FROM user_collaboration mine
                WHERE mine.collaboration_id = c.id AND mine.user_id = ?
            ))',
            '(t.assignee_id = ? OR t.created_by = ?)',
        ];
        $params = [$userId, $userId, $userId, $userId];

        if ($status === 'open') {
            $where[] = 't.done_at IS NULL';
        } elseif ($status === 'done') {
            $where[] = 't.done_at IS NOT NULL';
        }
        if (!empty($args['collaboration_id'])) {
            $where[] = 't.collab_id = ?';
            $params[] = (string) $args['collaboration_id'];
        }
        if (!empty($args['due_from'])) {
            $where[] = 't.due_date >= ?';
            $params[] = (string) $args['due_from'];
        }
        if (!empty($args['due_to'])) {
            $where[] = 't.due_date <= ?';
            $params[] = (string) $args['due_to'];
        }
        $whereSql = implode(' AND ', $where);
        $pdo = getDB();

        $countStmt = $pdo->prepare(
            "SELECT COUNT(*)
             FROM collab_tasks t
             JOIN collaborations c ON c.id = t.collab_id
             WHERE {$whereSql}"
        );
        $countStmt->execute($params);
        $total = (int) $countStmt->fetchColumn();

        $offset = ($page - 1) * $limit;
        $stmt = $pdo->prepare(
            "SELECT t.id, t.collab_id, t.section_id, t.title, t.assignee_id,
                    t.created_by, t.start_date, t.due_date, t.done_at,
                    t.timestamp AS created_at, t.updated_at,
                    c.title AS collab_title,
                    sec.title AS section_title,
                    au.username AS assignee_username, ap.full_name AS assignee_name,
                    cu.username AS creator_username, cp.full_name AS creator_name
             FROM collab_tasks t
             JOIN collaborations c ON c.id = t.collab_id
             LEFT JOIN collab_planner_sections sec ON sec.id = t.section_id
             LEFT JOIN users au ON au.id = t.assignee_id
             LEFT JOIN profiles ap ON ap.user_id = t.assignee_id
             LEFT JOIN users cu ON cu.id = t.created_by
             LEFT JOIN profiles cp ON cp.user_id = t.created_by
             WHERE {$whereSql}
             ORDER BY (t.done_at IS NOT NULL) ASC, t.due_date IS NULL ASC,
                      t.due_date ASC, t.timestamp ASC, t.id ASC
             LIMIT ? OFFSET ?"
        );
        $stmt->execute(array_merge($params, [$limit, $offset]));
        $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
        $rows = is_array($rows) ? $rows : [];

        $items = [];
        foreach ($rows as $row) {
            $items[] = self::present($row, $userId);
        }
        return [
            'items' => $items,
            'pagination' => CollaborationService::pagination($page, $limit, $total),
        ];
    }

    /**
     * @param array<string, mixed> $row
     * @return array<string, mixed>
     */
    private static function present(array $row, string $userId): array
    {
        $assigneeId = $row['assignee_id'] === null ? null : (string) $row['assignee_id'];
        $creatorId = (string) $row['created_by'];
        $sectionId = $row['section_id'] === null ? null : (string) $row['section_id'];

        return [
            'id' => (string) $row['id'],
            'title' => self::cap((string) $row['title'], 300),
            'status' => $row['done_at'] === null ? 'open' : 'done',
            'collaboration' => [
                'id' => (string) $row['collab_id'],
                'title' => (string) $row['collab_title'],
            ],
            'section' => $sectionId === null ? null : [
                'id' => $sectionId,
                'title' => (string) ($row['section_title'] ?? ''),
            ],
            'assignee' => $assigneeId === null ? null : [
                'id' => $assigneeId,
                'username' => (string) ($row['assignee_username'] ?? ''),
                'display_name' => self::displayName($row['assignee_name'] ?? null, $row['assignee_username'] ?? null),
            ],
            'created_by' => [
                'id' => $creatorId,
                'username' => (string) ($row['creator_username'] ?? ''),
                'display_name' => self::displayName($row['creator_name'] ?? null, $row['creator_username'] ?? null),
            ],
            'is_assignee' => $assigneeId === $userId,
            'is_creator' => $creatorId === $userId,
            'start_date' => self::nullableString($row['start_date'] ?? null),
            'due_date' => self::nullableString($row['due_date'] ?? null),
            'done_at' => self::nullableString($row['done_at'] ?? null),
            'created_at' => self::nullableString($row['created_at'] ?? null),
            'updated_at' => self::nullableString($row['updated_at'] ?? null),
        ];
    }

    private static function displayName(mixed $fullName, mixed $username): string
    {
        $name = trim((string) ($fullName ?? ''));
        return $name !== '' ? $name : (string) ($username ?? '');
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
