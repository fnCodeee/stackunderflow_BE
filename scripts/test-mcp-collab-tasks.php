<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-collab-tasks.php
 * Test tool MCP read-only collaboration + tasks terhadap database lokal.
 * Membuat user/collab/task/token sementara lalu membersihkannya.
 * Jalankan: php scripts/test-mcp-collab-tasks.php
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/services/McpTokenService.php';
require_once BASE_PATH . '/services/ProfileService.php';
require_once BASE_PATH . '/services/CollaborationService.php';
require_once BASE_PATH . '/services/PlannerService.php';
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

function mcpRequest(string $method, array $params = []): array
{
    $params['_meta'] = [
        'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
        'io.modelcontextprotocol/clientInfo' => ['name' => 'collab-tasks-test', 'version' => '1.0.0'],
        'io.modelcontextprotocol/clientCapabilities' => new stdClass(),
    ];
    return ['jsonrpc' => '2.0', 'id' => 1, 'method' => $method, 'params' => $params];
}

function mcpHeaders(string $method, ?string $tool, ?string $bearer): array
{
    $headers = [
        'mcp-protocol-version' => '2026-07-28',
        'mcp-method' => $method,
        'content-type' => 'application/json',
        'user-agent' => 'collab-tasks-test/1.0',
        'x-client-ip' => '127.0.0.1',
    ];
    if ($tool !== null) {
        $headers['mcp-name'] = $tool;
    }
    if ($bearer !== null) {
        $headers['authorization'] = 'Bearer ' . $bearer;
    }
    return $headers;
}

function server(): McpServer
{
    return new McpServer([
        'enabled' => true,
        'pat_enabled' => true,
        'write_enabled' => false,
        'sensitive_tools_enabled' => false,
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
        'audit' => static function (array $entry): void {
            McpAuditService::log($entry);
        },
    ]);
}

function callTool(McpServer $srv, string $tool, array $args, string $bearer): array
{
    return $srv->handle(
        mcpRequest('tools/call', ['name' => $tool, 'arguments' => $args === [] ? new stdClass() : $args]),
        mcpHeaders('tools/call', $tool, $bearer)
    );
}

function structured(array $response): array
{
    $value = $response['body']['result']['structuredContent'] ?? [];
    return is_array($value) ? $value : [];
}

function itemIds(array $response): array
{
    return array_column(structured($response)['items'] ?? [], 'id');
}

function uuid(): string
{
    return McpTokenService::newUuid();
}

$pdo = getDB();
$suffix = bin2hex(random_bytes(4));
$marker = 'McpSlice' . $suffix;
$ownerId = uuid();
$memberId = uuid();
$outsiderId = uuid();
$userIds = [$ownerId, $memberId, $outsiderId];
$collabOpen = uuid();
$collabPrivate = uuid();
$collabDone = uuid();
$collabOutsider = uuid();
$collabDeleted = uuid();
$collabIds = [$collabOpen, $collabPrivate, $collabDone, $collabOutsider, $collabDeleted];
$skillPhp = uuid();
$skillDesign = uuid();
$skillIds = [$skillPhp, $skillDesign];
$sectionId = uuid();
$tokenIds = [];

try {
    check('allowlist scope collab dan tasks', McpTokenService::normalizeScopes(
        ['profile:read', 'collab:read', 'tasks:read', 'admin:read', 'collab:read']
    ) === ['profile:read', 'collab:read', 'tasks:read']);

    $insertUser = $pdo->prepare(
        "INSERT INTO users (id, username, password, email, role, account_status, email_verified_at)
         VALUES (?, ?, ?, ?, 'user', 'active', NOW())"
    );
    $insertProfile = $pdo->prepare(
        'INSERT INTO profiles (id, user_id, full_name, bio, profile_detail, photo_profile_url)
         VALUES (?, ?, ?, ?, ?, ?)'
    );
    foreach ([[$ownerId, 'owner'], [$memberId, 'member'], [$outsiderId, 'outsider']] as [$uid, $label]) {
        $username = 'mcp_' . $label . '_' . $suffix;
        $insertUser->execute([$uid, $username, password_hash(bin2hex(random_bytes(8)), PASSWORD_BCRYPT), $username . '@example.invalid']);
        $insertProfile->execute([uuid(), $uid, ucfirst($label) . ' ' . $marker, 'bio', 'detail', 'https://example.invalid/p.png']);
    }

    $insertSkill = $pdo->prepare('INSERT INTO skills (id, skill_name, scope, created_by) VALUES (?, ?, ?, ?)');
    $insertSkill->execute([$skillPhp, 'PHP' . $suffix, 'private', $ownerId]);
    $insertSkill->execute([$skillDesign, 'Design' . $suffix, 'private', $outsiderId]);

    $insertCollab = $pdo->prepare(
        'INSERT INTO collaborations
            (id, user_id, title, description, type, due_date, required_member, status, communication_url, planner_enabled, deleted_at)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
    );
    $insertCollab->execute([$collabOpen, $ownerId, $marker . ' Open API', 'Build a public API', 'product', '2027-01-10', 3, 'open', 'https://example.invalid/secret-group', 0, null]);
    $insertCollab->execute([$collabPrivate, $ownerId, $marker . ' Private Board', 'Team only board', 'coursework', '2027-02-01', 2, 'in-progress', 'https://example.invalid/private-group', 1, null]);
    $insertCollab->execute([$collabDone, $outsiderId, $marker . ' Done Thing', 'Finished', 'portfolio', null, 2, 'completed', null, 0, null]);
    $insertCollab->execute([$collabOutsider, $outsiderId, $marker . ' Open Design', 'Design help wanted', 'portfolio', '2027-03-01', 2, 'open', null, 1, null]);
    $insertCollab->execute([$collabDeleted, $ownerId, $marker . ' Deleted Open', 'gone', 'product', null, 2, 'open', null, 0, date('Y-m-d H:i:s')]);

    $insertCollabSkill = $pdo->prepare('INSERT INTO collab_skills (id, collab_id, skill_id) VALUES (?, ?, ?)');
    $insertCollabSkill->execute([uuid(), $collabOpen, $skillPhp]);
    $insertCollabSkill->execute([uuid(), $collabPrivate, $skillPhp]);
    $insertCollabSkill->execute([uuid(), $collabOutsider, $skillDesign]);

    $insertMember = $pdo->prepare('INSERT INTO user_collaboration (id, user_id, collaboration_id, status) VALUES (?, ?, ?, ?)');
    $insertMember->execute([uuid(), $ownerId, $collabOpen, 'not-started']);
    $insertMember->execute([uuid(), $ownerId, $collabPrivate, 'not-started']);
    $insertMember->execute([uuid(), $memberId, $collabPrivate, 'pending']);
    $insertMember->execute([uuid(), $outsiderId, $collabDone, 'complete']);
    $insertMember->execute([uuid(), $outsiderId, $collabOutsider, 'not-started']);

    // Member only applied to the open collab. Pending is not membership.
    $pdo->prepare('INSERT INTO collaboration_applications (id, user_id, collab_id, message, status) VALUES (?, ?, ?, ?, ?)')
        ->execute([uuid(), $memberId, $collabOpen, 'please accept', 'pending']);

    $pdo->prepare('INSERT INTO collab_planner_sections (id, collab_id, title, position, timestamp) VALUES (?, ?, ?, 0, NOW())')
        ->execute([$sectionId, $collabPrivate, 'Sprint ' . $suffix]);

    $insertTask = $pdo->prepare(
        'INSERT INTO collab_tasks
            (id, collab_id, section_id, title, assignee_id, created_by, due_date, start_date, blocks_json, done_at, timestamp)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())'
    );
    $taskAssigned = uuid();
    $taskCreated = uuid();
    $taskDone = uuid();
    $taskOutsiderAssigned = uuid();
    $taskNoAccess = uuid();
    $insertTask->execute([$taskAssigned, $collabPrivate, $sectionId, $marker . ' assigned task', $memberId, $ownerId, '2027-01-05', '2027-01-01', json_encode([['text' => 'SECRET BLOCK']]), null]);
    $insertTask->execute([$taskCreated, $collabPrivate, null, $marker . ' created task', $ownerId, $memberId, '2027-01-20', null, null, null]);
    $insertTask->execute([$taskDone, $collabPrivate, null, $marker . ' done task', $memberId, $ownerId, '2026-12-01', null, null, date('Y-m-d H:i:s')]);
    $insertTask->execute([$taskOutsiderAssigned, $collabPrivate, null, $marker . ' outsider task', $outsiderId, $ownerId, '2027-01-06', null, null, null]);
    $insertTask->execute([$taskNoAccess, $collabOutsider, null, $marker . ' no access task', $memberId, $outsiderId, '2027-01-07', null, null, null]);

    $full = McpTokenService::create($memberId, 'full test', ['profile:read', 'collab:read', 'tasks:read'], 30);
    $tokenIds[] = (string) $full['record']['id'];
    $fullRaw = (string) $full['raw'];
    check('token baru menyimpan scope collab dan tasks', ($full['record']['scopes'] ?? []) === ['profile:read', 'collab:read', 'tasks:read']);

    $profileOnly = McpTokenService::create($memberId, 'profile only', ['profile:read'], 30);
    $tokenIds[] = (string) $profileOnly['record']['id'];
    $profileRaw = (string) $profileOnly['raw'];
    $ownerFull = McpTokenService::create($ownerId, 'owner full', ['collab:read', 'tasks:read'], 30);
    $tokenIds[] = (string) $ownerFull['record']['id'];
    $ownerRaw = (string) $ownerFull['raw'];
    $outsiderFull = McpTokenService::create($outsiderId, 'outsider full', ['collab:read', 'tasks:read'], 30);
    $tokenIds[] = (string) $outsiderFull['record']['id'];
    $outsiderRaw = (string) $outsiderFull['raw'];
    $collabOnly = McpTokenService::create($memberId, 'collab only', ['collab:read'], 30);
    $tokenIds[] = (string) $collabOnly['record']['id'];

    $srv = server();

    $list = $srv->handle(mcpRequest('tools/list'), mcpHeaders('tools/list', null, $fullRaw));
    $tools = $list['body']['result']['tools'] ?? [];
    $names = array_column($tools, 'name');
    check('tools/list scope penuh memuat empat tool baru', array_diff(
        ['search_collaborations', 'get_collaboration', 'list_my_collaborations', 'list_my_tasks'],
        $names
    ) === []);
    $annotationsOk = true;
    $schemaOk = true;
    foreach ($tools as $tool) {
        if (in_array($tool['name'] ?? '', ['search_collaborations', 'get_collaboration', 'list_my_collaborations', 'list_my_tasks'], true)) {
            $annotationsOk = $annotationsOk
                && ($tool['annotations']['readOnlyHint'] ?? null) === true
                && ($tool['annotations']['destructiveHint'] ?? null) === false
                && trim((string) ($tool['title'] ?? '')) !== ''
                && trim((string) ($tool['description'] ?? '')) !== '';
            $schemaOk = $schemaOk
                && ($tool['inputSchema']['additionalProperties'] ?? null) === false
                && ($tool['outputSchema']['type'] ?? null) === 'object';
        }
    }
    check('tool baru readOnly, tidak destruktif, ada title', $annotationsOk);
    check('tool baru schema ketat', $schemaOk);

    $listProfile = $srv->handle(mcpRequest('tools/list'), mcpHeaders('tools/list', null, $profileRaw));
    $profileNames = array_column($listProfile['body']['result']['tools'] ?? [], 'name');
    check('token lama profile saja tidak melihat tool baru', array_intersect(
        ['search_collaborations', 'get_collaboration', 'list_my_collaborations', 'list_my_tasks'],
        $profileNames
    ) === [] && in_array('get_my_profile', $profileNames, true));

    $denied = callTool($srv, 'search_collaborations', [], $profileRaw);
    check('call tanpa collab:read ditolak scope', $denied['httpStatus'] === 403
        && ($denied['body']['error']['data']['code'] ?? '') === 'insufficient_scope');
    $deniedTasks = callTool($srv, 'list_my_tasks', [], (string) $collabOnly['raw']);
    check('call tanpa tasks:read ditolak scope', $deniedTasks['httpStatus'] === 403
        && ($deniedTasks['body']['error']['data']['code'] ?? '') === 'insufficient_scope');

    $searchOutsider = callTool($srv, 'search_collaborations', ['query' => $marker], $outsiderRaw);
    $outsiderIds = itemIds($searchOutsider);
    check('search outsider hanya open plus miliknya', in_array($collabOpen, $outsiderIds, true)
        && in_array($collabOutsider, $outsiderIds, true)
        && in_array($collabDone, $outsiderIds, true)
        && !in_array($collabPrivate, $outsiderIds, true)
        && !in_array($collabDeleted, $outsiderIds, true), json_encode($outsiderIds));

    $searchMember = callTool($srv, 'search_collaborations', ['query' => $marker], $fullRaw);
    $memberIds = itemIds($searchMember);
    check('search member melihat open dan collab member non-open', in_array($collabOpen, $memberIds, true)
        && in_array($collabPrivate, $memberIds, true)
        && !in_array($collabDone, $memberIds, true)
        && !in_array($collabDeleted, $memberIds, true), json_encode($memberIds));

    $searchSkill = callTool($srv, 'search_collaborations', ['query' => $marker, 'skill' => 'PHP' . $suffix], $fullRaw);
    check('search filter skill', itemIds($searchSkill) !== []
        && array_diff(itemIds($searchSkill), [$collabOpen, $collabPrivate]) === []);
    $searchType = callTool($srv, 'search_collaborations', ['query' => $marker, 'type' => 'portfolio'], $fullRaw);
    check('search filter type', itemIds($searchType) === [$collabOutsider], json_encode(itemIds($searchType)));
    $searchStatus = callTool($srv, 'search_collaborations', ['query' => $marker, 'status' => 'in-progress'], $fullRaw);
    check('search filter status member', itemIds($searchStatus) === [$collabPrivate]);
    $searchStatusOutsider = callTool($srv, 'search_collaborations', ['query' => $marker, 'status' => 'in-progress'], $outsiderRaw);
    check('search filter status tidak membocorkan private', itemIds($searchStatusOutsider) === []);

    $searchPage = callTool($srv, 'search_collaborations', ['query' => $marker, 'limit' => 1, 'page' => 1], $fullRaw);
    $pagination = structured($searchPage)['pagination'] ?? [];
    check('search limit dan pagination', count(structured($searchPage)['items'] ?? []) === 1
        && ($pagination['limit'] ?? null) === 1
        && ($pagination['total'] ?? 0) >= 3
        && ($pagination['has_more'] ?? null) === true);
    foreach ([0, 51, '5', 1.5] as $badLimit) {
        $bad = callTool($srv, 'search_collaborations', ['limit' => $badLimit], $fullRaw);
        check('search limit tidak valid ditolak ' . json_encode($badLimit), $bad['httpStatus'] === 400
            && ($bad['body']['error']['data']['code'] ?? '') === 'invalid_params');
    }
    $badArg = callTool($srv, 'search_collaborations', ['email' => 'x@example.invalid'], $fullRaw);
    check('search argumen asing ditolak', $badArg['httpStatus'] === 400);

    $searchText = (string) ($searchMember['body']['result']['content'][0]['text'] ?? '');
    check('search tanpa email dan communication_url', !str_contains($searchText, '@example.invalid')
        && !str_contains($searchText, 'secret-group')
        && !str_contains($searchText, 'communication_url'));

    $getOpen = callTool($srv, 'get_collaboration', ['id' => $collabOpen], $outsiderRaw);
    $detail = structured($getOpen);
    check('get open untuk outsider', $getOpen['httpStatus'] === 200
        && ($detail['title'] ?? '') === $marker . ' Open API'
        && ($detail['owner']['display_name'] ?? '') === 'Owner ' . $marker
        && ($detail['member_count'] ?? null) === 1
        && ($detail['available_slots'] ?? null) === 2
        && ($detail['skills'][0]['name'] ?? '') === 'PHP' . $suffix);
    $getText = (string) ($getOpen['body']['result']['content'][0]['text'] ?? '');
    check('get tanpa applicant email communication_url members', !str_contains($getText, '@example.invalid')
        && !str_contains($getText, 'secret-group')
        && !isset($detail['communication_url'])
        && !isset($detail['applicants'])
        && !isset($detail['members']));

    $getPrivateOutsider = callTool($srv, 'get_collaboration', ['id' => $collabPrivate], $outsiderRaw);
    check('get non-open outsider disembunyikan sebagai not found', $getPrivateOutsider['httpStatus'] === 404
        && ($getPrivateOutsider['body']['error']['data']['code'] ?? '') === 'collaboration_not_found');
    $getPrivateMember = callTool($srv, 'get_collaboration', ['id' => $collabPrivate], $fullRaw);
    check('get non-open member boleh', $getPrivateMember['httpStatus'] === 200
        && (structured($getPrivateMember)['my_role'] ?? null) === 'member');
    $getMissing = callTool($srv, 'get_collaboration', [], $fullRaw);
    check('get tanpa id ditolak', $getMissing['httpStatus'] === 400);
    $getBadId = callTool($srv, 'get_collaboration', ['id' => 'not-a-uuid'], $fullRaw);
    check('get id bukan uuid ditolak', $getBadId['httpStatus'] === 400);

    $myMember = callTool($srv, 'list_my_collaborations', [], $fullRaw);
    $myItems = structured($myMember)['items'] ?? [];
    check('list my member hanya joined accepted, pending tidak masuk', itemIds($myMember) === [$collabPrivate]
        && ($myItems[0]['my_role'] ?? null) === 'member'
        && ($myItems[0]['work_status'] ?? null) === 'pending');
    $myOwner = callTool($srv, 'list_my_collaborations', ['limit' => 25], $ownerRaw);
    $ownerRoles = [];
    foreach (structured($myOwner)['items'] ?? [] as $item) {
        $ownerRoles[$item['id']] = $item['my_role'] ?? null;
    }
    check('list my owner memuat owned saja yang hidup', ($ownerRoles[$collabOpen] ?? null) === 'owner'
        && ($ownerRoles[$collabPrivate] ?? null) === 'owner'
        && !isset($ownerRoles[$collabDeleted]));
    $myStatus = callTool($srv, 'list_my_collaborations', ['status' => 'open'], $ownerRaw);
    check('list my filter status', itemIds($myStatus) === [$collabOpen]);
    $myBadLimit = callTool($srv, 'list_my_collaborations', ['limit' => 99], $fullRaw);
    check('list my limit di atas max ditolak', $myBadLimit['httpStatus'] === 400);

    $tasks = callTool($srv, 'list_my_tasks', [], $fullRaw);
    $taskIds = itemIds($tasks);
    check('tasks default open assigned atau created', in_array($taskAssigned, $taskIds, true)
        && in_array($taskCreated, $taskIds, true)
        && !in_array($taskDone, $taskIds, true)
        && !in_array($taskOutsiderAssigned, $taskIds, true)
        && !in_array($taskNoAccess, $taskIds, true), json_encode($taskIds));
    $taskById = [];
    foreach (structured($tasks)['items'] ?? [] as $item) {
        $taskById[$item['id']] = $item;
    }
    check('task membawa collab section assignee dan relasi', ($taskById[$taskAssigned]['collaboration']['id'] ?? null) === $collabPrivate
        && ($taskById[$taskAssigned]['section']['title'] ?? null) === 'Sprint ' . $suffix
        && ($taskById[$taskAssigned]['assignee']['display_name'] ?? null) === 'Member ' . $marker
        && ($taskById[$taskAssigned]['is_assignee'] ?? null) === true
        && ($taskById[$taskCreated]['is_creator'] ?? null) === true
        && ($taskById[$taskAssigned]['status'] ?? null) === 'open');
    $tasksText = (string) ($tasks['body']['result']['content'][0]['text'] ?? '');
    check('tasks tanpa blocks dan email', !str_contains($tasksText, 'SECRET BLOCK')
        && !str_contains($tasksText, 'blocks')
        && !str_contains($tasksText, '@example.invalid'));

    $tasksDone = callTool($srv, 'list_my_tasks', ['status' => 'done'], $fullRaw);
    check('tasks filter done', itemIds($tasksDone) === [$taskDone]);
    $tasksAll = callTool($srv, 'list_my_tasks', ['status' => 'all'], $fullRaw);
    check('tasks filter all', array_diff([$taskAssigned, $taskCreated, $taskDone], itemIds($tasksAll)) === []);
    $tasksDate = callTool($srv, 'list_my_tasks', ['status' => 'all', 'due_from' => '2027-01-01', 'due_to' => '2027-01-10'], $fullRaw);
    check('tasks filter rentang due date', itemIds($tasksDate) === [$taskAssigned], json_encode(itemIds($tasksDate)));
    $tasksCollab = callTool($srv, 'list_my_tasks', ['collaboration_id' => $collabPrivate], $fullRaw);
    check('tasks filter collaboration', array_diff([$taskAssigned, $taskCreated], itemIds($tasksCollab)) === []);
    $tasksBadDate = callTool($srv, 'list_my_tasks', ['due_from' => '2027-02-30'], $fullRaw);
    check('tasks tanggal tidak valid ditolak', $tasksBadDate['httpStatus'] === 400);
    $tasksBadRange = callTool($srv, 'list_my_tasks', ['due_from' => '2027-02-01', 'due_to' => '2027-01-01'], $fullRaw);
    check('tasks rentang tanggal terbalik ditolak', $tasksBadRange['httpStatus'] === 400);
    $tasksBadLimit = callTool($srv, 'list_my_tasks', ['limit' => 0], $fullRaw);
    check('tasks limit tidak valid ditolak', $tasksBadLimit['httpStatus'] === 400);

    $outsiderTasks = callTool($srv, 'list_my_tasks', ['status' => 'all'], $outsiderRaw);
    check('tasks outsider tidak masuk board bukan member', !in_array($taskOutsiderAssigned, itemIds($outsiderTasks), true)
        && in_array($taskNoAccess, itemIds($outsiderTasks), true));

    $auditGet = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE token_id = ? AND tool_name = 'get_collaboration' AND status = 'success' AND object_type = 'collaboration' AND object_id = ?"
    );
    $auditGet->execute([$full['record']['id'], $collabPrivate]);
    check('audit get sukses dengan object id', (int) $auditGet->fetchColumn() >= 1);
    $auditDenied = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE token_id = ? AND tool_name = 'search_collaborations' AND status = 'failure' AND error_code = 'insufficient_scope'"
    );
    $auditDenied->execute([$profileOnly['record']['id']]);
    check('audit scope denial tercatat', (int) $auditDenied->fetchColumn() >= 1);
    $auditSearch = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE token_id = ? AND tool_name = 'search_collaborations' AND status = 'success'"
    );
    $auditSearch->execute([$full['record']['id']]);
    check('audit search sukses tercatat', (int) $auditSearch->fetchColumn() >= 1);
} finally {
    foreach ($tokenIds as $tokenId) {
        $pdo->prepare('DELETE FROM mcp_audit_logs WHERE token_id = ?')->execute([$tokenId]);
        $pdo->prepare('DELETE FROM mcp_tokens WHERE id = ?')->execute([$tokenId]);
    }
    $inUsers = implode(',', array_fill(0, count($userIds), '?'));
    $pdo->prepare("DELETE FROM mcp_audit_logs WHERE user_id IN ($inUsers)")->execute($userIds);
    $inCollabs = implode(',', array_fill(0, count($collabIds), '?'));
    $pdo->prepare("DELETE FROM collab_tasks WHERE collab_id IN ($inCollabs)")->execute($collabIds);
    $pdo->prepare("DELETE FROM collab_planner_sections WHERE collab_id IN ($inCollabs)")->execute($collabIds);
    $pdo->prepare("DELETE FROM collaboration_applications WHERE collab_id IN ($inCollabs)")->execute($collabIds);
    $pdo->prepare("DELETE FROM user_collaboration WHERE collaboration_id IN ($inCollabs)")->execute($collabIds);
    $pdo->prepare("DELETE FROM collab_skills WHERE collab_id IN ($inCollabs)")->execute($collabIds);
    $pdo->prepare("DELETE FROM collaborations WHERE id IN ($inCollabs)")->execute($collabIds);
    $inSkills = implode(',', array_fill(0, count($skillIds), '?'));
    $pdo->prepare("DELETE FROM skills WHERE id IN ($inSkills)")->execute($skillIds);
    $pdo->prepare("DELETE FROM profiles WHERE user_id IN ($inUsers)")->execute($userIds);
    $pdo->prepare("DELETE FROM users WHERE id IN ($inUsers)")->execute($userIds);
}

echo PHP_EOL . "Hasil: {$passed} passed, {$failed} failed" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
