<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-write.php
 * Test tool MCP write + applicants terhadap database lokal.
 * Membuat user/collab/task/token sementara lalu membersihkannya.
 * Migration idempotency dijalankan dua kali untuk membuktikan idempotent.
 * AI moderator dimatikan di proses test supaya worker tidak spawn;
 * yang dicek adalah field moderation pada hasil, bukan verdict AI.
 * Konfirmasi P0: helper callTool otomatis preview dulu untuk
 * panggilan confirm=true tanpa confirmation_token, lalu mengulang
 * confirm_arguments persis dari preview, sama seperti client AI.
 * Penolakan domain pada preview dikembalikan apa adanya karena
 * kode errornya sama dengan jalur confirm. Jalur mentah tanpa
 * helper adalah rawCallTool, dipakai cek token secara eksplisit.
 *
 * Jalankan: php scripts/test-mcp-write.php
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/database.php';
$_ENV['AI_MOD_ENABLED'] = '0';
putenv('AI_MOD_ENABLED=0');
require_once BASE_PATH . '/services/McpTokenService.php';
require_once BASE_PATH . '/services/ProfileService.php';
require_once BASE_PATH . '/services/CollaborationService.php';
require_once BASE_PATH . '/services/PlannerService.php';
require_once BASE_PATH . '/services/McpWriteService.php';
require_once BASE_PATH . '/services/McpAuditService.php';
require_once BASE_PATH . '/mcp/McpServer.php';

$passed = 0;
$failed = 0;

function check(string $label, bool $condition, string $detail = ''): void
{
    global $passed, $failed;
    if ($condition) {
        $passed++;
        echo "PASS: {$label}" . PHP_EOL;
        return;
    }
    $failed++;
    echo "FAIL: {$label}" . ($detail !== '' ? " -- {$detail}" : '') . PHP_EOL;
}

function mcpRequest(string $method, array $params = [], bool $legacy = false): array
{
    if (!$legacy) {
        $params['_meta'] = [
            'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
            'io.modelcontextprotocol/clientInfo' => ['name' => 'write-test', 'version' => '1.0.0'],
            'io.modelcontextprotocol/clientCapabilities' => new stdClass(),
        ];
    }
    return ['jsonrpc' => '2.0', 'id' => 1, 'method' => $method, 'params' => $params];
}

function mcpHeaders(string $method, ?string $tool, ?string $bearer, bool $legacy = false): array
{
    $headers = [
        'content-type' => 'application/json',
        'user-agent' => 'write-test/1.0',
        'x-client-ip' => '127.0.0.1',
    ];
    if (!$legacy) {
        $headers['mcp-protocol-version'] = '2026-07-28';
        $headers['mcp-method'] = $method;
        if ($tool !== null) {
            $headers['mcp-name'] = $tool;
        }
    }
    if ($bearer !== null) {
        $headers['authorization'] = 'Bearer ' . $bearer;
    }
    return $headers;
}

function server(bool $write = true, bool $sensitive = true): McpServer
{
    return new McpServer([
        'enabled' => true,
        'pat_enabled' => true,
        'write_enabled' => $write,
        'sensitive_tools_enabled' => $sensitive,
        'dev_token_hash' => hash('sha256', 'dev-token-test'),
        'dev_token_expires_at' => time() + 3600,
        'dev_scopes' => ['mcp:dev'],
        'resource_url' => 'http://127.0.0.1:8000/mcp',
        'app_env' => 'development',
    ], [
        'authenticatePat' => static fn (string $raw): ?array => McpTokenService::authenticate($raw),
        'getMyProfile' => static fn (string $userId): ?array => ProfileService::getMyProfile($userId),
        'searchCollaborations' => static fn (string $userId, array $args): array => CollaborationService::search($userId, $args),
        'getCollaboration' => static fn (string $userId, string $id): ?array => CollaborationService::get($userId, $id),
        'listMyCollaborations' => static fn (string $userId, array $args): array => CollaborationService::listMine($userId, $args),
        'listMyTasks' => static fn (string $userId, array $args): array => PlannerService::listMyTasks($userId, $args),
        'listPlannerMembers' => static fn (string $userId, array $args): array => PlannerService::listMembers($userId, $args),
        'listSkills' => static fn (string $userId, array $args): array => McpWriteService::listSkills($userId, $args),
        'writeTool' => static fn (string $userId, string $tool, array $args, string $clientKey = 'unknown'): array => McpWriteService::call($userId, $tool, $args, $clientKey),
        'listApplicants' => static fn (string $userId, array $args): array => McpWriteService::listApplicants($userId, $args),
        'getApplicant' => static fn (string $userId, array $args): array => McpWriteService::getApplicant($userId, $args),
        'audit' => static function (array $entry): void {
            McpAuditService::log($entry);
        },
    ]);
}

function rawCallTool(McpServer $srv, string $tool, array $args, string $bearer, bool $legacy = false): array
{
    return $srv->handle(
        mcpRequest('tools/call', ['name' => $tool, 'arguments' => $args === [] ? new stdClass() : $args], $legacy),
        mcpHeaders('tools/call', $tool, $bearer, $legacy)
    );
}

function callTool(McpServer $srv, string $tool, array $args, string $bearer, bool $legacy = false): array
{
    if (($args['confirm'] ?? false) === true && !isset($args['confirmation_token'])) {
        $previewArgs = $args;
        $previewArgs['confirm'] = false;
        $preview = rawCallTool($srv, $tool, $previewArgs, $bearer, $legacy);
        $confirmArguments = $preview['body']['result']['structuredContent']['confirm_arguments'] ?? null;
        if (!is_array($confirmArguments)) {
            return $preview;
        }
        return rawCallTool($srv, $tool, $confirmArguments, $bearer, $legacy);
    }
    return rawCallTool($srv, $tool, $args, $bearer, $legacy);
}

function structured(array $response): array
{
    $value = $response['body']['result']['structuredContent'] ?? [];
    return is_array($value) ? $value : [];
}

function errorCode(array $response): string
{
    return (string) ($response['body']['error']['data']['code'] ?? '');
}

function uuid(): string
{
    return McpTokenService::newUuid();
}

$pdo = getDB();
$suffix = bin2hex(random_bytes(4));
$marker = 'McpWrite' . $suffix;
$ownerId = uuid();
$memberId = uuid();
$pmId = uuid();
$outsiderId = uuid();
$applicantId = uuid();
$userIds = [$ownerId, $memberId, $pmId, $outsiderId, $applicantId];
$boardId = uuid();      // owner, planner on, member + pm
$openId = uuid();       // owner, open, kursi tersedia
$fullId = uuid();       // owner, open, required_member 1 (penuh)
$closedId = uuid();     // owner, in-progress
$noPlannerId = uuid();  // owner, open, planner off
$collabIds = [$boardId, $openId, $fullId, $closedId, $noPlannerId];
$skillMine = uuid();
$skillTheirs = uuid();
$skillIds = [$skillMine, $skillTheirs];
$tokenIds = [];
$createdCollabIds = [];
$createdPostIds = [];

try {
    $migrationSql = (string) file_get_contents(BASE_PATH . '/database/migrations/20261212_mcp_write_idempotency.sql');
    check('migration idempotency tanpa USE', !preg_match('/^\s*USE\s+/mi', $migrationSql));
    $pdo->exec($migrationSql);
    $pdo->exec($migrationSql);
    $securitySql = (string) file_get_contents(BASE_PATH . '/database/migrations/20261213_mcp_security_p0.sql');
    check('migration security P0 tanpa USE', !preg_match('/^\s*USE\s+/mi', $securitySql));
    $pdo->exec($securitySql);
    $pdo->exec($securitySql);
    check('migration security P0 idempotent', (int) $pdo->query(
        "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE()
         AND TABLE_NAME IN ('mcp_rate_limits', 'mcp_daily_quotas', 'mcp_confirmation_tokens')"
    )->fetchColumn() === 3);
    check('migration idempotency idempotent', (int) $pdo->query(
        "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'mcp_idempotency_keys'"
    )->fetchColumn() === 1);

    check('allowlist PAT memuat scope write dan applicants', McpTokenService::normalizeScopes(
        ['tasks:write', 'collab:write', 'posts:write', 'applications:write', 'applicants:read', 'admin:write', 'offline_access']
    ) === ['tasks:write', 'collab:write', 'posts:write', 'applications:write', 'applicants:read']);

    $insertUser = $pdo->prepare(
        "INSERT INTO users (id, username, password, email, role, account_status, email_verified_at)
         VALUES (?, ?, ?, ?, 'user', 'active', NOW())"
    );
    $insertProfile = $pdo->prepare(
        'INSERT INTO profiles (id, user_id, full_name, bio, profile_detail, photo_profile_url)
         VALUES (?, ?, ?, ?, ?, ?)'
    );
    foreach ([[$ownerId, 'owner'], [$memberId, 'member'], [$pmId, 'pm'], [$outsiderId, 'outsider'], [$applicantId, 'applicant']] as [$uid, $label]) {
        $username = 'mcpw_' . $label . '_' . $suffix;
        $insertUser->execute([$uid, $username, password_hash(bin2hex(random_bytes(8)), PASSWORD_BCRYPT), $username . '@example.invalid']);
        $insertProfile->execute([uuid(), $uid, ucfirst($label) . ' ' . $marker, 'bio ' . $label, 'detail', 'https://example.invalid/p.png']);
    }
    $pdo->prepare('INSERT INTO skills (id, skill_name, scope, created_by) VALUES (?, ?, ?, ?)')
        ->execute([$skillMine, 'Mine' . $suffix, 'private', $ownerId]);
    $pdo->prepare('INSERT INTO skills (id, skill_name, scope, created_by) VALUES (?, ?, ?, ?)')
        ->execute([$skillTheirs, 'Theirs' . $suffix, 'private', $outsiderId]);
    $pdo->prepare('INSERT INTO user_skill (id, user_id, skill_id) VALUES (?, ?, ?)')
        ->execute([uuid(), $applicantId, $skillMine]);
    $pdo->prepare('INSERT INTO profile_social_medias (id, user_id, platform, url) VALUES (?, ?, ?, ?)')
        ->execute([uuid(), $applicantId, 'github', 'https://github.com/example-' . $suffix]);

    $insertCollab = $pdo->prepare(
        'INSERT INTO collaborations
            (id, user_id, title, description, type, due_date, required_member, status, planner_enabled)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)'
    );
    $insertCollab->execute([$boardId, $ownerId, $marker . ' Board', 'planner board', 'product', '2027-06-01', 5, 'in-progress', 1]);
    $insertCollab->execute([$openId, $ownerId, $marker . ' Open', 'open seats', 'coursework', '2027-06-01', 3, 'open', 0]);
    $insertCollab->execute([$fullId, $ownerId, $marker . ' Full', 'no seats', 'coursework', null, 1, 'open', 0]);
    $insertCollab->execute([$closedId, $ownerId, $marker . ' Closed', 'started', 'coursework', null, 3, 'in-progress', 0]);
    $insertCollab->execute([$noPlannerId, $ownerId, $marker . ' NoPlanner', 'planner off', 'coursework', null, 3, 'open', 0]);

    $insertMember = $pdo->prepare('INSERT INTO user_collaboration (id, user_id, collaboration_id, status) VALUES (?, ?, ?, ?)');
    foreach ([[$ownerId, $boardId], [$memberId, $boardId], [$pmId, $boardId], [$ownerId, $openId], [$ownerId, $fullId], [$ownerId, $closedId], [$ownerId, $noPlannerId]] as [$uid, $cid]) {
        $insertMember->execute([uuid(), $uid, $cid, 'not-started']);
    }
    $pdo->prepare("INSERT INTO collab_planner_roles (collab_id, user_id, role, timestamp) VALUES (?, ?, 'pm', NOW())")
        ->execute([$boardId, $pmId]);

    // Applicant yang sudah ada di open collab (untuk list/get applicants).
    $existingApplicationId = uuid();
    $pdo->prepare('INSERT INTO collaboration_applications (id, user_id, collab_id, message, status) VALUES (?, ?, ?, ?, ?)')
        ->execute([$existingApplicationId, $applicantId, $openId, 'pitch ' . $marker, 'pending']);

    $allWrite = ['profile:read', 'collab:read', 'tasks:read', 'tasks:write', 'collab:write', 'posts:write', 'applications:write', 'applicants:read'];
    $mk = static function (string $uid, string $name, array $scopes) use (&$tokenIds): string {
        $created = McpTokenService::create($uid, $name, $scopes, 30);
        $tokenIds[] = (string) $created['record']['id'];
        return (string) $created['raw'];
    };
    $ownerRaw = $mk($ownerId, 'owner write', $allWrite);
    $memberRaw = $mk($memberId, 'member write', $allWrite);
    $pmRaw = $mk($pmId, 'pm write', $allWrite);
    $outsiderRaw = $mk($outsiderId, 'outsider write', $allWrite);
    $oldRaw = $mk($ownerId, 'old read only', ['profile:read', 'collab:read', 'tasks:read']);

    $srv = server();

    // --- tools/list gating ---
    $list = $srv->handle(mcpRequest('tools/list'), mcpHeaders('tools/list', null, $ownerRaw));
    $tools = $list['body']['result']['tools'] ?? [];
    $names = array_column($tools, 'name');
    $writeTools = ['create_task', 'update_task', 'complete_task', 'reopen_task', 'set_planner_member_role', 'create_skill', 'create_collaboration', 'create_post', 'apply_to_collaboration'];
    check('tools/list memuat write + applicants', array_diff(
        [...$writeTools, 'list_applicants', 'get_applicant'], $names
    ) === [], implode(',', $names));
    check('tools/list memuat list_planner_members', in_array('list_planner_members', $names, true));
    check('tools/list memuat list_skills', in_array('list_skills', $names, true));
    check('tools/list total 20 tool', count($names) === 20, implode(',', $names));
    $annOk = true;
    foreach ($tools as $tool) {
        if (in_array($tool['name'] ?? '', $writeTools, true)) {
            $annOk = $annOk
                && ($tool['annotations']['readOnlyHint'] ?? null) === false
                && ($tool['annotations']['destructiveHint'] ?? null) === false
                && trim((string) ($tool['title'] ?? '')) !== ''
                && str_contains((string) ($tool['description'] ?? ''), 'confirm');
        }
        if (in_array($tool['name'] ?? '', ['list_applicants', 'get_applicant'], true)) {
            $annOk = $annOk && ($tool['annotations']['readOnlyHint'] ?? null) === true;
        }
    }
    check('annotations write tool benar', $annOk);

    // Claude.ai menolak reload seluruh daftar tool bila skema input memakai
    // union type array; output write juga tidak memakai additionalProperties
    // true. Nullable tetap diterima server saat tools/call.
    $schemaOk = true;
    $walkSchema = static function (mixed $node, ?string $key = null, ?string $parentKey = null) use (&$walkSchema, &$schemaOk): void {
        if ($key === 'type' && $parentKey !== 'properties' && is_array($node)) {
            $schemaOk = false;
            return;
        }
        if (!is_array($node)) {
            return;
        }
        if (($node['additionalProperties'] ?? null) === true) {
            $schemaOk = false;
        }
        foreach ($node as $childKey => $value) {
            $walkSchema($value, is_string($childKey) ? $childKey : null, $key);
        }
    };
    foreach ($tools as $tool) {
        if (in_array($tool['name'] ?? '', [...$writeTools, 'list_planner_members', 'list_skills', 'list_applicants', 'get_applicant'], true)) {
            $walkSchema($tool['inputSchema'] ?? []);
            if (in_array($tool['name'] ?? '', $writeTools, true)) {
                $walkSchema($tool['outputSchema'] ?? []);
            }
        }
    }
    check('skema write/applicants kompatibel Claude', $schemaOk);

    $listOld = $srv->handle(mcpRequest('tools/list'), mcpHeaders('tools/list', null, $oldRaw));
    $oldNames = array_column($listOld['body']['result']['tools'] ?? [], 'name');
    check('token lama tidak melihat tool baru', array_intersect(
        [...$writeTools, 'list_applicants', 'get_applicant'], $oldNames
    ) === []);
    check('token collab:read melihat list_skills', in_array('list_skills', $oldNames, true));

    $srvOff = server(false, false);
    $listOff = $srvOff->handle(mcpRequest('tools/list'), mcpHeaders('tools/list', null, $ownerRaw));
    $offNames = array_column($listOff['body']['result']['tools'] ?? [], 'name');
    check('flag off menyembunyikan write + sensitive', array_intersect(
        [...$writeTools, 'list_applicants', 'get_applicant'], $offNames
    ) === [] && in_array('list_my_tasks', $offNames, true) && in_array('list_planner_members', $offNames, true)
        && in_array('list_skills', $offNames, true));

    // --- scope + flag denial ---
    $denied = callTool($srv, 'create_task', [
        'collaboration_id' => $boardId, 'title' => 'x', 'idempotency_key' => 'old-token-1', 'confirm' => true,
    ], $oldRaw);
    check('token lama ditolak scope tasks:write', $denied['httpStatus'] === 403 && errorCode($denied) === 'insufficient_scope');
    $deniedSkill = callTool($srv, 'create_skill', [
        'name' => 'Denied Skill', 'idempotency_key' => 'old-skill-1', 'confirm' => true,
    ], $oldRaw);
    check('token lama ditolak scope collab:write untuk create_skill', $deniedSkill['httpStatus'] === 403 && errorCode($deniedSkill) === 'insufficient_scope');
    $deniedApplicants = callTool($srv, 'list_applicants', ['collaboration_id' => $openId], $oldRaw);
    check('token lama ditolak scope applicants:read', $deniedApplicants['httpStatus'] === 403 && errorCode($deniedApplicants) === 'insufficient_scope');

    $flagOff = callTool($srvOff, 'create_task', [
        'collaboration_id' => $boardId, 'title' => 'x', 'idempotency_key' => 'flag-off-1', 'confirm' => true,
    ], $ownerRaw);
    check('write flag off ditolak', $flagOff['httpStatus'] === 503 && errorCode($flagOff) === 'write_disabled');
    $sensOff = callTool($srvOff, 'list_applicants', ['collaboration_id' => $openId], $ownerRaw);
    check('sensitive flag off ditolak', $sensOff['httpStatus'] === 503 && errorCode($sensOff) === 'sensitive_tools_disabled');

    // --- create_task preview + confirm + idempotency ---
    $countTasks = static function () use ($pdo, $boardId): int {
        $stmt = $pdo->prepare('SELECT COUNT(*) FROM collab_tasks WHERE collab_id = ? AND deleted_at IS NULL');
        $stmt->execute([$boardId]);
        return (int) $stmt->fetchColumn();
    };
    $before = $countTasks();
    $createArgs = [
        'collaboration_id' => $boardId,
        'title' => $marker . ' task one',
        'description' => "First line\n\nSecond para",
        'assignee_id' => $memberId,
        'start_date' => '2027-01-01',
        'due_date' => '2027-01-10',
        'idempotency_key' => 'create-task-' . $suffix,
    ];
    $preview = callTool($srv, 'create_task', $createArgs, $ownerRaw);
    $pv = structured($preview);
    check('preview create_task confirmation_required', $preview['httpStatus'] === 200
        && ($pv['status'] ?? '') === 'confirmation_required'
        && ($pv['confirm_arguments']['confirm'] ?? null) === true
        && ($pv['confirm_arguments']['idempotency_key'] ?? '') === $createArgs['idempotency_key']);
    check('preview membawa confirmation_token sekali pakai 300 detik', is_string($pv['confirmation_token'] ?? null)
        && preg_match('/^uf_confirm_[0-9a-f]{64}$/', (string) $pv['confirmation_token']) === 1
        && ($pv['expires_in'] ?? null) === 300
        && ($pv['confirm_arguments']['confirmation_token'] ?? '') === $pv['confirmation_token']);
    check('preview tidak mutasi', $countTasks() === $before);

    $confirmNoToken = rawCallTool($srv, 'create_task', [...$createArgs, 'confirm' => true], $ownerRaw);
    check('confirm tanpa confirmation_token ditolak', $confirmNoToken['httpStatus'] === 400
        && errorCode($confirmNoToken) === 'invalid_params'
        && $countTasks() === $before);
    $confirmWrongArgs = rawCallTool($srv, 'create_task', [
        ...$pv['confirm_arguments'], 'title' => 'judul lain',
    ], $ownerRaw);
    check('confirmation_token untuk argumen lain ditolak', $confirmWrongArgs['httpStatus'] === 403
        && errorCode($confirmWrongArgs) === 'confirmation_invalid'
        && $countTasks() === $before);

    $created = callTool($srv, 'create_task', [...$createArgs, 'confirm' => true], $ownerRaw);
    $task = structured($created)['task'] ?? [];
    $taskId = (string) ($task['id'] ?? '');
    check('create_task confirm membuat task', $created['httpStatus'] === 200
        && (structured($created)['status'] ?? '') === 'created'
        && $taskId !== ''
        && ($task['title'] ?? '') === $marker . ' task one'
        && ($task['assignee']['id'] ?? '') === $memberId
        && ($task['status'] ?? '') === 'open', json_encode(structured($created)));
    check('create_task description jadi blocks', (static function () use ($pdo, $taskId): bool {
        $stmt = $pdo->prepare('SELECT blocks_json FROM collab_tasks WHERE id = ?');
        $stmt->execute([$taskId]);
        $blocks = json_decode((string) $stmt->fetchColumn(), true);
        return is_array($blocks) && count($blocks) === 2 && ($blocks[0]['type'] ?? '') === 'text';
    })());

    $replay = callTool($srv, 'create_task', [...$createArgs, 'confirm' => true], $ownerRaw);
    check('idempotency replay hasil sama tanpa duplikat', $replay['httpStatus'] === 200
        && (structured($replay)['task']['id'] ?? '') === $taskId
        && (structured($replay)['idempotent_replay'] ?? null) === true
        && $countTasks() === $before + 1);
    $conflict = callTool($srv, 'create_task', [...$createArgs, 'title' => 'different', 'confirm' => true], $ownerRaw);
    check('idempotency conflict payload beda', $conflict['httpStatus'] === 409 && errorCode($conflict) === 'idempotency_conflict');

    // --- create_task permission/validation ---
    $memberAssignOther = callTool($srv, 'create_task', [
        'collaboration_id' => $boardId, 'title' => 'member assign pm', 'assignee_id' => $pmId,
        'idempotency_key' => 'member-assign-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('member tidak bisa assign ke orang lain', $memberAssignOther['httpStatus'] === 403);
    $pmAssign = callTool($srv, 'create_task', [
        'collaboration_id' => $boardId, 'title' => $marker . ' pm task', 'assignee_id' => $memberId,
        'idempotency_key' => 'pm-assign-' . $suffix, 'confirm' => true,
    ], $pmRaw);
    check('PM bisa assign ke member', $pmAssign['httpStatus'] === 200);
    $pmTaskId = (string) (structured($pmAssign)['task']['id'] ?? '');
    $outsiderCreate = callTool($srv, 'create_task', [
        'collaboration_id' => $boardId, 'title' => 'outsider', 'idempotency_key' => 'outsider-' . $suffix, 'confirm' => true,
    ], $outsiderRaw);
    check('outsider tidak bisa create task', $outsiderCreate['httpStatus'] === 403);
    $badAssignee = callTool($srv, 'create_task', [
        'collaboration_id' => $boardId, 'title' => 'bad assignee', 'assignee_id' => $outsiderId,
        'idempotency_key' => 'bad-assignee-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('assignee bukan member ditolak', $badAssignee['httpStatus'] === 400 && errorCode($badAssignee) === 'assignee_not_member');
    $noPlanner = callTool($srv, 'create_task', [
        'collaboration_id' => $noPlannerId, 'title' => 'no planner', 'idempotency_key' => 'no-planner-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('planner mati ditolak', $noPlanner['httpStatus'] === 409 && errorCode($noPlanner) === 'planner_disabled');
    $badDates = callTool($srv, 'create_task', [
        'collaboration_id' => $boardId, 'title' => 'bad dates', 'start_date' => '2027-02-01', 'due_date' => '2027-01-01',
        'idempotency_key' => 'bad-dates-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('start setelah due ditolak', $badDates['httpStatus'] === 400);
    $noKey = callTool($srv, 'create_task', [
        'collaboration_id' => $boardId, 'title' => 'no key', 'confirm' => true,
    ], $ownerRaw);
    check('idempotency_key wajib', $noKey['httpStatus'] === 400 && errorCode($noKey) === 'invalid_params');

    // --- update / complete / reopen ---
    $updPreview = callTool($srv, 'update_task', [
        'task_id' => $taskId, 'title' => $marker . ' task renamed', 'idempotency_key' => 'upd-' . $suffix,
    ], $ownerRaw);
    check('preview update_task tidak mutasi', (structured($updPreview)['status'] ?? '') === 'confirmation_required'
        && (static function () use ($pdo, $taskId): bool {
            $stmt = $pdo->prepare('SELECT title FROM collab_tasks WHERE id = ?');
            $stmt->execute([$taskId]);
            return str_ends_with((string) $stmt->fetchColumn(), 'task one');
        })());
    $upd = callTool($srv, 'update_task', [
        'task_id' => $taskId, 'title' => $marker . ' task renamed', 'due_date' => '2027-01-15',
        'idempotency_key' => 'upd-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('update_task owner rename + reschedule', $upd['httpStatus'] === 200
        && (structured($upd)['task']['title'] ?? '') === $marker . ' task renamed'
        && (structured($upd)['task']['due_date'] ?? '') === '2027-01-15');
    // Member assignee boleh reschedule task-nya, tidak boleh rename task owner.
    $memberReschedule = callTool($srv, 'update_task', [
        'task_id' => $taskId, 'due_date' => '2027-01-20',
        'idempotency_key' => 'member-resched-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('assignee boleh reschedule', $memberReschedule['httpStatus'] === 200);
    $memberRename = callTool($srv, 'update_task', [
        'task_id' => $taskId, 'title' => 'member rename',
        'idempotency_key' => 'member-rename-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('assignee bukan creator tidak boleh rename', $memberRename['httpStatus'] === 403);
    $memberReassign = callTool($srv, 'update_task', [
        'task_id' => $taskId, 'assignee_id' => $pmId,
        'idempotency_key' => 'member-reassign-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('member tidak boleh ganti assignee', $memberReassign['httpStatus'] === 403);
    $pmReassign = callTool($srv, 'update_task', [
        'task_id' => $pmTaskId, 'assignee_id' => $pmId,
        'idempotency_key' => 'pm-reassign-' . $suffix, 'confirm' => true,
    ], $pmRaw);
    check('PM boleh ganti assignee', $pmReassign['httpStatus'] === 200
        && (structured($pmReassign)['task']['assignee']['id'] ?? '') === $pmId);

    $complete = callTool($srv, 'complete_task', [
        'task_id' => $taskId, 'idempotency_key' => 'complete-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('assignee complete_task', $complete['httpStatus'] === 200
        && (structured($complete)['task']['status'] ?? '') === 'done');
    $completeOutsider = callTool($srv, 'complete_task', [
        'task_id' => $pmTaskId, 'idempotency_key' => 'complete-out-' . $suffix, 'confirm' => true,
    ], $outsiderRaw);
    check('outsider complete disembunyikan 404', $completeOutsider['httpStatus'] === 404 && errorCode($completeOutsider) === 'task_not_found');
    $reopen = callTool($srv, 'reopen_task', [
        'task_id' => $taskId, 'idempotency_key' => 'reopen-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('owner reopen_task', $reopen['httpStatus'] === 200
        && (structured($reopen)['task']['status'] ?? '') === 'open');
    $missingTask = callTool($srv, 'complete_task', [
        'task_id' => uuid(), 'idempotency_key' => 'missing-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('task tidak ada 404', $missingTask['httpStatus'] === 404 && errorCode($missingTask) === 'task_not_found');

    // --- planner members + roles ---
    $plannerMembers = callTool($srv, 'list_planner_members', ['collaboration_id' => $boardId], $ownerRaw);
    $memberRows = structured($plannerMembers)['members'] ?? [];
    $rolesById = [];
    foreach ($memberRows as $row) {
        $rolesById[(string) ($row['id'] ?? '')] = (string) ($row['role'] ?? '');
    }
    check('list_planner_members owner melihat role owner/member/pm', $plannerMembers['httpStatus'] === 200
        && (structured($plannerMembers)['planner_enabled'] ?? null) === true
        && (structured($plannerMembers)['my_role'] ?? '') === 'owner'
        && ($rolesById[$ownerId] ?? '') === 'owner'
        && ($rolesById[$memberId] ?? '') === 'member'
        && ($rolesById[$pmId] ?? '') === 'pm', json_encode(structured($plannerMembers)));
    $plannerMembersText = (string) ($plannerMembers['body']['result']['content'][0]['text'] ?? '');
    check('list_planner_members tanpa email', !str_contains($plannerMembersText, '@example.invalid')
        && !str_contains($plannerMembersText, '"email"'));
    $memberList = callTool($srv, 'list_planner_members', ['collaboration_id' => $boardId], $memberRaw);
    check('list_planner_members accepted member boleh', $memberList['httpStatus'] === 200
        && (structured($memberList)['my_role'] ?? '') === 'member');
    $outsiderList = callTool($srv, 'list_planner_members', ['collaboration_id' => $boardId], $outsiderRaw);
    check('list_planner_members outsider ditolak', $outsiderList['httpStatus'] === 403 && errorCode($outsiderList) === 'not_a_member');
    $disabledList = callTool($srv, 'list_planner_members', ['collaboration_id' => $noPlannerId], $ownerRaw);
    check('list_planner_members planner mati tetap info enabled false', $disabledList['httpStatus'] === 200
        && (structured($disabledList)['planner_enabled'] ?? null) === false);

    $roleArgs = [
        'collaboration_id' => $boardId,
        'user_id' => $memberId,
        'role' => 'pm',
        'idempotency_key' => 'set-role-' . $suffix,
    ];
    $rolePreview = callTool($srv, 'set_planner_member_role', $roleArgs, $ownerRaw);
    $rolePv = structured($rolePreview);
    check('preview set_planner_member_role tidak mutasi', $rolePreview['httpStatus'] === 200
        && ($rolePv['status'] ?? '') === 'confirmation_required'
        && ($rolePv['summary']['current_role'] ?? '') === 'member'
        && ($rolePv['summary']['new_role'] ?? '') === 'pm'
        && (PlannerModel::rolesMap($boardId)[$memberId] ?? null) === null, json_encode($rolePv));
    $roleSet = callTool($srv, 'set_planner_member_role', [...$roleArgs, 'confirm' => true], $ownerRaw);
    check('set_planner_member_role owner promote member jadi pm', $roleSet['httpStatus'] === 200
        && (structured($roleSet)['status'] ?? '') === 'updated'
        && (structured($roleSet)['previous_role'] ?? '') === 'member'
        && (structured($roleSet)['role'] ?? '') === 'pm'
        && (structured($roleSet)['changed'] ?? null) === true
        && (PlannerModel::rolesMap($boardId)[$memberId] ?? null) === 'pm', json_encode(structured($roleSet)));
    $roleReplay = callTool($srv, 'set_planner_member_role', [...$roleArgs, 'confirm' => true], $ownerRaw);
    check('set_planner_member_role idempotency replay', $roleReplay['httpStatus'] === 200
        && (structured($roleReplay)['idempotent_replay'] ?? null) === true
        && (structured($roleReplay)['role'] ?? '') === 'pm');
    $roleConflict = callTool($srv, 'set_planner_member_role', [...$roleArgs, 'role' => 'member', 'confirm' => true], $ownerRaw);
    check('set_planner_member_role idempotency conflict', $roleConflict['httpStatus'] === 409
        && errorCode($roleConflict) === 'idempotency_conflict');
    $roleDemote = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $boardId, 'user_id' => $memberId, 'role' => 'member',
        'idempotency_key' => 'demote-role-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('set_planner_member_role owner demote pm jadi member', $roleDemote['httpStatus'] === 200
        && (structured($roleDemote)['previous_role'] ?? '') === 'pm'
        && (structured($roleDemote)['role'] ?? '') === 'member'
        && (PlannerModel::rolesMap($boardId)[$memberId] ?? null) === null);
    $roleNoop = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $boardId, 'user_id' => $pmId, 'role' => 'pm',
        'idempotency_key' => 'noop-role-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('set_planner_member_role role sama no-op', $roleNoop['httpStatus'] === 200
        && (structured($roleNoop)['changed'] ?? null) === false
        && (PlannerModel::rolesMap($boardId)[$pmId] ?? null) === 'pm');
    $roleByMember = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $boardId, 'user_id' => $memberId, 'role' => 'pm',
        'idempotency_key' => 'member-set-role-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('set_planner_member_role member ditolak', $roleByMember['httpStatus'] === 403
        && errorCode($roleByMember) === 'role_forbidden');
    $roleByPm = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $boardId, 'user_id' => $memberId, 'role' => 'pm',
        'idempotency_key' => 'pm-set-role-' . $suffix, 'confirm' => true,
    ], $pmRaw);
    check('set_planner_member_role PM ditolak, owner-only', $roleByPm['httpStatus'] === 403
        && errorCode($roleByPm) === 'role_forbidden');
    $roleOwner = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $boardId, 'user_id' => $ownerId, 'role' => 'member',
        'idempotency_key' => 'owner-set-role-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('set_planner_member_role owner immutable', $roleOwner['httpStatus'] === 400
        && errorCode($roleOwner) === 'owner_role_immutable');
    $roleOutsider = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $boardId, 'user_id' => $outsiderId, 'role' => 'pm',
        'idempotency_key' => 'outsider-set-role-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('set_planner_member_role target bukan accepted member ditolak', $roleOutsider['httpStatus'] === 400
        && errorCode($roleOutsider) === 'member_not_found');
    $roleDisabled = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $noPlannerId, 'user_id' => $memberId, 'role' => 'pm',
        'idempotency_key' => 'disabled-set-role-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('set_planner_member_role planner mati ditolak', $roleDisabled['httpStatus'] === 409
        && errorCode($roleDisabled) === 'planner_disabled');
    $roleInvalid = callTool($srv, 'set_planner_member_role', [
        'collaboration_id' => $boardId, 'user_id' => $memberId, 'role' => 'owner',
        'idempotency_key' => 'invalid-set-role-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('set_planner_member_role role owner invalid', $roleInvalid['httpStatus'] === 400
        && errorCode($roleInvalid) === 'invalid_params');
    $roleOldScope = callTool($srv, 'set_planner_member_role', [...$roleArgs, 'confirm' => true], $oldRaw);
    check('set_planner_member_role token lama ditolak scope tasks:write', $roleOldScope['httpStatus'] === 403
        && errorCode($roleOldScope) === 'insufficient_scope');

    // --- list_skills + create_skill (custom skill) ---
    $skillList = callTool($srv, 'list_skills', [], $ownerRaw);
    $listedSkills = structured($skillList)['skills'] ?? [];
    $listedById = [];
    foreach ($listedSkills as $row) {
        $listedById[(string) ($row['id'] ?? '')] = $row;
    }
    check('list_skills memuat private sendiri, bukan punya orang', $skillList['httpStatus'] === 200
        && ($listedById[$skillMine]['scope'] ?? '') === 'private'
        && ($listedById[$skillMine]['is_mine'] ?? null) === true
        && !isset($listedById[$skillTheirs])
        && (structured($skillList)['private_limit'] ?? null) === 20
        && (structured($skillList)['private_count'] ?? 0) >= 1, json_encode(structured($skillList)));
    $systemSkill = null;
    foreach ($listedSkills as $row) {
        if (($row['scope'] ?? '') === 'system') {
            $systemSkill = $row;
            break;
        }
    }
    check('list_skills memuat skill system', $systemSkill !== null
        && ($systemSkill['is_mine'] ?? null) === false);
    $skillQuery = callTool($srv, 'list_skills', ['query' => 'Mine' . $suffix], $ownerRaw);
    check('list_skills query menyaring nama', array_column(structured($skillQuery)['skills'] ?? [], 'id') === [$skillMine]);

    $customName = 'Front' . preg_replace('/(.)\1+/', '$1', $suffix);
    $countNamedSkill = static function () use ($pdo, $customName): int {
        $stmt = $pdo->prepare('SELECT COUNT(*) FROM skills WHERE LOWER(skill_name) = LOWER(?)');
        $stmt->execute([$customName]);
        return (int) $stmt->fetchColumn();
    };
    $skillArgs = ['name' => $customName, 'idempotency_key' => 'create-skill-' . $suffix];
    $skillPreview = callTool($srv, 'create_skill', $skillArgs, $ownerRaw);
    check('preview create_skill tidak mutasi', (structured($skillPreview)['status'] ?? '') === 'confirmation_required'
        && (structured($skillPreview)['summary']['name'] ?? '') === $customName
        && (structured($skillPreview)['summary']['already_exists'] ?? null) === false
        && $countNamedSkill() === 0, json_encode(structured($skillPreview)));
    $skillCreated = callTool($srv, 'create_skill', [...$skillArgs, 'confirm' => true], $ownerRaw);
    $createdSkill = structured($skillCreated)['skill'] ?? [];
    $createdSkillId = (string) ($createdSkill['id'] ?? '');
    if ($createdSkillId !== '') {
        $skillIds[] = $createdSkillId;
    }
    check('create_skill confirm membuat private skill', $skillCreated['httpStatus'] === 200
        && (structured($skillCreated)['status'] ?? '') === 'created'
        && $createdSkillId !== ''
        && ($createdSkill['name'] ?? '') === $customName
        && ($createdSkill['scope'] ?? '') === 'private'
        && ($createdSkill['is_mine'] ?? null) === true, json_encode(structured($skillCreated)));
    check('create_skill ter-link ke profil pemilik', (static function () use ($pdo, $ownerId, $createdSkillId): bool {
        $stmt = $pdo->prepare('SELECT COUNT(*) FROM user_skill WHERE user_id = ? AND skill_id = ?');
        $stmt->execute([$ownerId, $createdSkillId]);
        return (int) $stmt->fetchColumn() === 1;
    })());
    $skillReplay = callTool($srv, 'create_skill', [...$skillArgs, 'confirm' => true], $ownerRaw);
    check('create_skill replay tanpa duplikat', (structured($skillReplay)['skill']['id'] ?? '') === $createdSkillId
        && (structured($skillReplay)['idempotent_replay'] ?? null) === true
        && $countNamedSkill() === 1);
    $skillDup = callTool($srv, 'create_skill', [
        'name' => mb_strtolower($customName), 'idempotency_key' => 'dup-skill-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('create_skill duplikat mengembalikan yang sudah ada', $skillDup['httpStatus'] === 200
        && (structured($skillDup)['status'] ?? '') === 'exists'
        && (structured($skillDup)['skill']['id'] ?? '') === $createdSkillId
        && $countNamedSkill() === 1, json_encode(structured($skillDup)));
    if ($systemSkill !== null) {
        $skillSystemDup = callTool($srv, 'create_skill', [
            'name' => (string) $systemSkill['name'], 'idempotency_key' => 'sys-skill-' . $suffix, 'confirm' => true,
        ], $ownerRaw);
        check('create_skill nama system mengembalikan skill system', $skillSystemDup['httpStatus'] === 200
            && (structured($skillSystemDup)['status'] ?? '') === 'exists'
            && (structured($skillSystemDup)['skill']['id'] ?? '') === (string) $systemSkill['id']
            && (structured($skillSystemDup)['skill']['scope'] ?? '') === 'system');
    }
    $skillBlocked = callTool($srv, 'create_skill', [
        'name' => 'Slot Gacor', 'idempotency_key' => 'blocked-skill-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('create_skill nama terlarang ditolak SkillGuard', $skillBlocked['httpStatus'] === 400
        && errorCode($skillBlocked) === 'invalid_skill_name');
    $skillBadFormat = callTool($srv, 'create_skill', [
        'name' => 'x', 'idempotency_key' => 'short-skill-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('create_skill nama terlalu pendek ditolak', $skillBadFormat['httpStatus'] === 400);

    // --- create_collaboration ---
    $collabArgs = [
        'title' => $marker . ' New Collab',
        'description' => 'Built through MCP write test',
        'skills_needed' => [$createdSkillId],
        'required_member' => 4,
        'type' => 'portfolio',
        'due_date' => '2027-12-01',
        'idempotency_key' => 'create-collab-' . $suffix,
    ];
    $collabPreview = callTool($srv, 'create_collaboration', $collabArgs, $ownerRaw);
    check('preview create_collaboration', (structured($collabPreview)['status'] ?? '') === 'confirmation_required');
    $collabCreated = callTool($srv, 'create_collaboration', [...$collabArgs, 'confirm' => true], $ownerRaw);
    $newCollab = structured($collabCreated)['collaboration'] ?? [];
    $newCollabId = (string) ($newCollab['id'] ?? '');
    if ($newCollabId !== '') {
        $createdCollabIds[] = $newCollabId;
    }
    check('create_collaboration confirm', $collabCreated['httpStatus'] === 200
        && $newCollabId !== ''
        && ($newCollab['owner']['id'] ?? '') === $ownerId
        && ($newCollab['required_member'] ?? null) === 4
        && ($newCollab['status'] ?? '') === 'open'
        && array_key_exists('moderation_queued', structured($collabCreated)), json_encode(structured($collabCreated)));
    $collabReplay = callTool($srv, 'create_collaboration', [...$collabArgs, 'confirm' => true], $ownerRaw);
    check('create_collaboration replay sama', (structured($collabReplay)['collaboration']['id'] ?? '') === $newCollabId);
    $badSkill = callTool($srv, 'create_collaboration', [
        'title' => $marker . ' Bad Skill', 'description' => 'x', 'skills_needed' => [$skillTheirs],
        'required_member' => 2, 'idempotency_key' => 'bad-skill-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('skill private orang lain ditolak', $badSkill['httpStatus'] === 400);
    $pastDue = callTool($srv, 'create_collaboration', [
        'title' => $marker . ' Past', 'description' => 'x', 'skills_needed' => [$skillMine],
        'required_member' => 2, 'due_date' => '2020-01-01',
        'idempotency_key' => 'past-due-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('due_date masa lalu ditolak', $pastDue['httpStatus'] === 400);

    // Batas 20 private skill: penuhi kuota owner lalu coba buat lagi.
    $privateNow = (int) $pdo->query(
        "SELECT COUNT(*) FROM skills WHERE scope = 'private' AND created_by = '{$ownerId}'"
    )->fetchColumn();
    for ($i = $privateNow; $i < 20; $i++) {
        $fillerId = uuid();
        $skillIds[] = $fillerId;
        $pdo->prepare('INSERT INTO skills (id, skill_name, scope, created_by) VALUES (?, ?, ?, ?)')
            ->execute([$fillerId, 'Filler' . $i . $suffix, 'private', $ownerId]);
    }
    $skillCap = callTool($srv, 'create_skill', [
        'name' => 'Over Cap Skill', 'idempotency_key' => 'cap-skill-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('create_skill melewati batas 20 ditolak', $skillCap['httpStatus'] === 400
        && errorCode($skillCap) === 'private_skill_limit');

    // --- create_post ---
    $postArgs = [
        'content' => $marker . ' hello feed',
        'external_url' => 'https://example.com/' . $suffix,
        'idempotency_key' => 'create-post-' . $suffix,
    ];
    $postPreview = callTool($srv, 'create_post', $postArgs, $memberRaw);
    check('preview create_post tidak mutasi', (structured($postPreview)['status'] ?? '') === 'confirmation_required'
        && (int) $pdo->query("SELECT COUNT(*) FROM public_posts WHERE description LIKE '%{$marker} hello feed%'")->fetchColumn() === 0);
    $postCreated = callTool($srv, 'create_post', [...$postArgs, 'confirm' => true], $memberRaw);
    $post = structured($postCreated)['post'] ?? [];
    $postId = (string) ($post['id'] ?? '');
    if ($postId !== '') {
        $createdPostIds[] = $postId;
    }
    check('create_post confirm', $postCreated['httpStatus'] === 200
        && $postId !== ''
        && ($post['content'] ?? '') === $marker . ' hello feed'
        && array_key_exists('moderation_queued', structured($postCreated)), json_encode(structured($postCreated)));
    $postReplay = callTool($srv, 'create_post', [...$postArgs, 'confirm' => true], $memberRaw);
    check('create_post replay sama', (structured($postReplay)['post']['id'] ?? '') === $postId
        && (int) $pdo->query("SELECT COUNT(*) FROM public_posts WHERE description LIKE '%{$marker} hello feed%'")->fetchColumn() === 1);
    $badUrl = callTool($srv, 'create_post', [
        'content' => 'x', 'external_url' => 'javascript:alert(1)',
        'idempotency_key' => 'bad-url-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('external_url non-http ditolak', $badUrl['httpStatus'] === 400);

    // --- apply_to_collaboration ---
    $applyArgs = [
        'collaboration_id' => $openId,
        'message' => 'I can help ' . $marker,
        'idempotency_key' => 'apply-' . $suffix,
    ];
    $applyPreview = callTool($srv, 'apply_to_collaboration', $applyArgs, $outsiderRaw);
    check('preview apply tidak mutasi', (structured($applyPreview)['status'] ?? '') === 'confirmation_required'
        && CollabCountApplications($pdo, $openId, $outsiderId) === 0);
    $applyConfirmArgs = structured($applyPreview)['confirm_arguments'] ?? [];
    $applied = rawCallTool($srv, 'apply_to_collaboration', $applyConfirmArgs, $outsiderRaw);
    $application = structured($applied)['application'] ?? [];
    check('apply confirm pending, tidak auto-accept', $applied['httpStatus'] === 200
        && ($application['status'] ?? '') === 'pending'
        && ($application['collaboration_id'] ?? '') === $openId, json_encode(structured($applied)));
    $applyReplay = rawCallTool($srv, 'apply_to_collaboration', $applyConfirmArgs, $outsiderRaw);
    check('apply replay sama', (structured($applyReplay)['application']['id'] ?? '') === ($application['id'] ?? 'x'));
    $applyAgain = callTool($srv, 'apply_to_collaboration', [
        'collaboration_id' => $openId, 'message' => 'again',
        'idempotency_key' => 'apply-again-' . $suffix, 'confirm' => true,
    ], $outsiderRaw);
    check('apply dua kali ditolak', $applyAgain['httpStatus'] === 409 && errorCode($applyAgain) === 'already_applied');
    $applyOwn = callTool($srv, 'apply_to_collaboration', [
        'collaboration_id' => $openId, 'idempotency_key' => 'apply-own-' . $suffix, 'confirm' => true,
    ], $ownerRaw);
    check('apply collab sendiri ditolak', $applyOwn['httpStatus'] === 403);
    $applyFull = callTool($srv, 'apply_to_collaboration', [
        'collaboration_id' => $fullId, 'idempotency_key' => 'apply-full-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('apply collab penuh ditolak', $applyFull['httpStatus'] === 409 && errorCode($applyFull) === 'collaboration_full');
    $applyClosed = callTool($srv, 'apply_to_collaboration', [
        'collaboration_id' => $closedId, 'idempotency_key' => 'apply-closed-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('apply collab tidak open ditolak', $applyClosed['httpStatus'] === 409 && errorCode($applyClosed) === 'collaboration_not_open');
    $applyMember = callTool($srv, 'apply_to_collaboration', [
        'collaboration_id' => $boardId, 'idempotency_key' => 'apply-member-' . $suffix, 'confirm' => true,
    ], $memberRaw);
    check('apply saat sudah member ditolak', $applyMember['httpStatus'] === 409);

    // --- applicants (sensitive, owner only) ---
    $applicants = callTool($srv, 'list_applicants', ['collaboration_id' => $openId, 'status' => 'pending'], $ownerRaw);
    $items = structured($applicants)['items'] ?? [];
    $applicantIds = array_column(array_column($items, 'applicant'), 'id');
    check('list_applicants owner melihat pending', $applicants['httpStatus'] === 200
        && in_array($applicantId, $applicantIds, true)
        && in_array($outsiderId, $applicantIds, true), json_encode($items));
    $applicantsText = (string) ($applicants['body']['result']['content'][0]['text'] ?? '');
    check('applicants tanpa email', !str_contains($applicantsText, '@example.invalid')
        && !str_contains($applicantsText, '"email"'));
    $oneApplicant = null;
    foreach ($items as $item) {
        if (($item['applicant']['id'] ?? '') === $applicantId) {
            $oneApplicant = $item;
        }
    }
    check('applicant membawa pitch skills social publik', ($oneApplicant['message'] ?? '') === 'pitch ' . $marker
        && ($oneApplicant['applicant']['skills'][0]['name'] ?? '') === 'Mine' . $suffix
        && str_contains((string) ($oneApplicant['applicant']['social_links'][0]['url'] ?? ''), 'github.com'));
    $applicantsNonOwner = callTool($srv, 'list_applicants', ['collaboration_id' => $openId], $memberRaw);
    check('list_applicants bukan owner ditolak', $applicantsNonOwner['httpStatus'] === 403);
    $getApplicant = callTool($srv, 'get_applicant', [
        'collaboration_id' => $openId, 'application_id' => $existingApplicationId,
    ], $ownerRaw);
    check('get_applicant owner', $getApplicant['httpStatus'] === 200
        && (structured($getApplicant)['application_id'] ?? '') === $existingApplicationId
        && (structured($getApplicant)['status'] ?? '') === 'pending');
    $getApplicantNonOwner = callTool($srv, 'get_applicant', [
        'collaboration_id' => $openId, 'application_id' => $existingApplicationId,
    ], $outsiderRaw);
    check('get_applicant bukan owner ditolak', $getApplicantNonOwner['httpStatus'] === 403);
    $applicantsPage = callTool($srv, 'list_applicants', ['collaboration_id' => $openId, 'limit' => 1, 'page' => 1], $ownerRaw);
    check('list_applicants pagination', count(structured($applicantsPage)['items'] ?? []) === 1
        && (structured($applicantsPage)['pagination']['total'] ?? 0) >= 2);

    // --- legacy jalur Claude ---
    $legacyList = $srv->handle(
        mcpRequest('tools/list', [], true),
        mcpHeaders('tools/list', null, $ownerRaw, true)
    );
    $legacyNames = array_column($legacyList['body']['result']['tools'] ?? [], 'name');
    check('legacy tools/list memuat write', in_array('create_task', $legacyNames, true));
    $legacyPreview = callTool($srv, 'create_post', [
        'content' => $marker . ' legacy preview', 'idempotency_key' => 'legacy-' . $suffix,
    ], $ownerRaw, true);
    check('legacy preview create_post', (structured($legacyPreview)['status'] ?? '') === 'confirmation_required');

    // --- audit ---
    $auditPreview = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'create_task' AND status = 'preview'"
    );
    $auditPreview->execute([$ownerId]);
    check('audit preview tercatat', (int) $auditPreview->fetchColumn() >= 1);
    $auditSuccess = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'create_task' AND status = 'success' AND object_type = 'task' AND object_id = ?"
    );
    $auditSuccess->execute([$ownerId, $taskId]);
    check('audit success dengan object id', (int) $auditSuccess->fetchColumn() >= 1);
    $auditFailure = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'create_task' AND status = 'failure' AND error_code = 'insufficient_scope'"
    );
    $auditFailure->execute([$ownerId]);
    check('audit failure scope tercatat', (int) $auditFailure->fetchColumn() >= 1);
    $auditRolePreview = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'set_planner_member_role' AND status = 'preview'"
    );
    $auditRolePreview->execute([$ownerId]);
    check('audit preview set role tercatat', (int) $auditRolePreview->fetchColumn() >= 1);
    $auditRoleSuccess = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'set_planner_member_role' AND status = 'success' AND object_type = 'planner_member' AND object_id = ?"
    );
    $auditRoleSuccess->execute([$ownerId, $memberId]);
    check('audit success set role dengan object member', (int) $auditRoleSuccess->fetchColumn() >= 1);
    $auditListMembers = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'list_planner_members' AND status = 'success' AND object_type = 'collaboration' AND object_id = ?"
    );
    $auditListMembers->execute([$ownerId, $boardId]);
    check('audit list planner members tercatat', (int) $auditListMembers->fetchColumn() >= 1);
    $auditSkillPreview = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'create_skill' AND status = 'preview'"
    );
    $auditSkillPreview->execute([$ownerId]);
    check('audit preview create_skill tercatat', (int) $auditSkillPreview->fetchColumn() >= 1);
    $auditSkillSuccess = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'create_skill' AND status = 'success' AND object_type = 'skill' AND object_id = ?"
    );
    $auditSkillSuccess->execute([$ownerId, $createdSkillId]);
    check('audit success create_skill dengan object skill', (int) $auditSkillSuccess->fetchColumn() >= 1);
    $auditListSkills = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'list_skills' AND status = 'success' AND object_type = 'skill'"
    );
    $auditListSkills->execute([$ownerId]);
    check('audit list_skills tercatat', (int) $auditListSkills->fetchColumn() >= 1);
    $auditApplicants = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE user_id = ? AND tool_name = 'list_applicants' AND status = 'success'"
    );
    $auditApplicants->execute([$ownerId]);
    check('audit applicants tercatat', (int) $auditApplicants->fetchColumn() >= 1);
} finally {
    $cleanup = static function (string $sql, array $params) use ($pdo): void {
        try {
            $pdo->prepare($sql)->execute($params);
        } catch (Throwable) {
            // Tabel opsional di sebagian skema lokal.
        }
    };
    $inUsers = implode(',', array_fill(0, count($userIds), '?'));
    $allCollabIds = [...$collabIds, ...$createdCollabIds];
    $inCollabs = implode(',', array_fill(0, count($allCollabIds), '?'));
    foreach ($tokenIds as $tokenId) {
        $cleanup('DELETE FROM mcp_audit_logs WHERE token_id = ?', [$tokenId]);
        $cleanup('DELETE FROM mcp_tokens WHERE id = ?', [$tokenId]);
    }
    $cleanup("DELETE FROM mcp_audit_logs WHERE user_id IN ($inUsers)", $userIds);
    $cleanup("DELETE FROM mcp_idempotency_keys WHERE user_id IN ($inUsers)", $userIds);
    $cleanup("DELETE FROM mcp_confirmation_tokens WHERE user_id IN ($inUsers)", $userIds);
    $cleanup("DELETE FROM mcp_daily_quotas WHERE user_id IN ($inUsers)", $userIds);
    $cleanup("DELETE FROM notifications WHERE user_id IN ($inUsers) OR actor_id IN ($inUsers)", [...$userIds, ...$userIds]);
    $cleanup(
        "DELETE m FROM dm_messages m JOIN dm_participants p ON p.conversation_id = m.conversation_id WHERE p.user_id IN ($inUsers)",
        $userIds
    );
    $cleanup(
        "DELETE c FROM dm_conversations c JOIN dm_participants p ON p.conversation_id = c.id WHERE p.user_id IN ($inUsers)",
        $userIds
    );
    $cleanup("DELETE FROM dm_participants WHERE user_id IN ($inUsers)", $userIds);
    if ($createdPostIds !== []) {
        $inPosts = implode(',', array_fill(0, count($createdPostIds), '?'));
        $cleanup("DELETE FROM media_posts WHERE post_id IN ($inPosts)", $createdPostIds);
        $cleanup("DELETE FROM public_posts WHERE id IN ($inPosts)", $createdPostIds);
    }
    $cleanup("DELETE FROM public_posts WHERE user_id IN ($inUsers)", $userIds);
    $cleanup("DELETE FROM collab_tasks WHERE collab_id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM collab_planner_roles WHERE collab_id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM collab_planner_sections WHERE collab_id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM collaboration_applications WHERE collab_id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM user_collaboration WHERE collaboration_id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM collab_skills WHERE collab_id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM collab_media WHERE collab_id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM collaborations WHERE id IN ($inCollabs)", $allCollabIds);
    $cleanup("DELETE FROM user_skill WHERE user_id IN ($inUsers)", $userIds);
    $cleanup("DELETE FROM profile_social_medias WHERE user_id IN ($inUsers)", $userIds);
    $inSkills = implode(',', array_fill(0, count($skillIds), '?'));
    $cleanup("DELETE FROM skills WHERE id IN ($inSkills)", $skillIds);
    $cleanup("DELETE FROM profiles WHERE user_id IN ($inUsers)", $userIds);
    $cleanup("DELETE FROM users WHERE id IN ($inUsers)", $userIds);
}

echo PHP_EOL . "Hasil: {$passed} passed, {$failed} failed" . PHP_EOL;
exit($failed === 0 ? 0 : 1);

function CollabCountApplications(PDO $pdo, string $collabId, string $userId): int
{
    $stmt = $pdo->prepare('SELECT COUNT(*) FROM collaboration_applications WHERE collab_id = ? AND user_id = ?');
    $stmt->execute([$collabId, $userId]);
    return (int) $stmt->fetchColumn();
}
