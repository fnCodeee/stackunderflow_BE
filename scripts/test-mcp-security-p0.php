<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-security-p0.php
 * Test keamanan MCP P0 tanpa database: rate limit, gerbang PAT,
 * confirmation token di seam McpServer, cap pagination/body/respons,
 * instruksi anti prompt-injection, dan bentuk migration.
 *
 * Jalankan: php scripts/test-mcp-security-p0.php
 * Jalur DB (issue/consume token, quota, bucket atomik) dicakup
 * test-mcp-write.php terhadap database lokal.
 */

// Polyfill kecil supaya test tetap jalan di PHP tanpa mbstring.
// Di laptop/production mbstring ada dan blok ini tidak dipakai.
if (!function_exists('mb_strlen')) {
    function mb_strlen(string $value): int
    {
        return strlen($value);
    }
}
if (!function_exists('mb_substr')) {
    function mb_substr(string $value, int $start, ?int $length = null): string
    {
        return $length === null ? substr($value, $start) : substr($value, $start, $length);
    }
}
if (!function_exists('mb_strtolower')) {
    function mb_strtolower(string $value): string
    {
        return strtolower($value);
    }
}

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/mcp.php';
require_once BASE_PATH . '/services/McpSecurityService.php';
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

const ALL_SCOPES = [
    'profile:read', 'collab:read', 'tasks:read', 'tasks:write',
    'collab:write', 'posts:write', 'applications:write', 'applicants:read',
];
const OWNER_RAW = 'uf_mcp_owner_test_token_0000000000000001';
const COLLAB_ID = '11111111-1111-4111-8111-111111111111';

/** @var array<int, array{scope: string, key: string, limit: int}> */
$bucketsSeen = [];
$limiterMode = 'ok'; // ok | exceed:<scope> | throw
$writeCalls = [];
$profileResult = null;

function resetFakes(): void
{
    global $bucketsSeen, $limiterMode, $writeCalls, $profileResult;
    $bucketsSeen = [];
    $limiterMode = 'ok';
    $writeCalls = [];
    $profileResult = [
        'id' => 'user-1', 'username' => 'owner', 'full_name' => 'Owner',
        'bio' => 'bio', 'profile_detail' => 'detail', 'photo_url' => '',
        'skills' => [], 'social_links' => [],
    ];
}

function server(array $configOverrides = []): McpServer
{
    global $bucketsSeen, $limiterMode, $writeCalls, $profileResult;
    $config = array_merge([
        'enabled' => true,
        'pat_enabled' => true,
        'oauth_enabled' => true,
        'write_enabled' => true,
        'sensitive_tools_enabled' => true,
        'dev_token_hash' => hash('sha256', 'dev-token-test'),
        'dev_token_expires_at' => time() + 3600,
        'dev_scopes' => ['mcp:dev'],
        'resource_url' => 'http://127.0.0.1:8000/mcp',
        'issuer_url' => 'http://127.0.0.1:8000',
        'app_env' => 'development',
    ], $configOverrides);

    return new McpServer($config, [
        'authenticatePat' => static function (string $raw): ?array {
            if ($raw !== OWNER_RAW) {
                return null;
            }
            return [
                'user_id' => 'user-1',
                'token_id' => 'pat-token-1',
                'client_name' => 'test-pat',
                'scopes' => ALL_SCOPES,
            ];
        },
        'rateLimit' => static function (array $buckets) use (&$bucketsSeen, &$limiterMode): ?int {
            foreach ($buckets as $bucket) {
                $bucketsSeen[] = $bucket;
            }
            if ($limiterMode === 'throw') {
                throw new RuntimeException('limiter db down');
            }
            if (str_starts_with($limiterMode, 'exceed:')) {
                $scope = substr($limiterMode, 7);
                foreach ($buckets as $bucket) {
                    if ($bucket['scope'] === $scope) {
                        return 42;
                    }
                }
            }
            return null;
        },
        'getMyProfile' => static function (string $userId) use (&$profileResult): ?array {
            return $profileResult;
        },
        'searchCollaborations' => static fn (string $userId, array $args): array => [
            'items' => [],
            'pagination' => ['page' => $args['page'], 'limit' => $args['limit'], 'total' => 0, 'total_pages' => 0, 'has_more' => false],
        ],
        'listApplicants' => static fn (string $userId, array $args): array => [
            'items' => [],
            'pagination' => ['page' => $args['page'], 'limit' => $args['limit'], 'total' => 0, 'total_pages' => 0, 'has_more' => false],
        ],
        'writeTool' => static function (string $userId, string $tool, array $args, string $clientKey = '') use (&$writeCalls): array {
            $writeCalls[] = ['user' => $userId, 'tool' => $tool, 'args' => $args, 'client' => $clientKey];
            if (($args['confirm'] ?? false) !== true) {
                $confirmArguments = $args;
                $confirmArguments['confirm'] = true;
                $confirmArguments['confirmation_token'] = 'uf_confirm_' . str_repeat('a', 64);
                return [
                    'status' => 'confirmation_required',
                    'tool' => $tool,
                    'summary' => ['title' => (string) ($args['title'] ?? '')],
                    'confirmation_token' => $confirmArguments['confirmation_token'],
                    'expires_in' => 300,
                    'confirm_arguments' => $confirmArguments,
                ];
            }
            return ['status' => 'created', 'idempotent_replay' => false];
        },
        'audit' => static function (array $entry): void {
        },
    ]);
}

function mcpRequest(string $method, array $params = []): array
{
    $params['_meta'] = [
        'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
        'io.modelcontextprotocol/clientInfo' => ['name' => 'security-test', 'version' => '1.0.0'],
        'io.modelcontextprotocol/clientCapabilities' => new stdClass(),
    ];
    return ['jsonrpc' => '2.0', 'id' => 1, 'method' => $method, 'params' => $params];
}

function mcpHeaders(string $method, ?string $tool = null, ?string $bearer = OWNER_RAW, array $extra = []): array
{
    $headers = [
        'content-type' => 'application/json',
        'x-client-ip' => '203.0.113.9',
        'mcp-protocol-version' => '2026-07-28',
        'mcp-method' => $method,
    ];
    if ($tool !== null) {
        $headers['mcp-name'] = $tool;
    }
    if ($bearer !== null) {
        $headers['authorization'] = 'Bearer ' . $bearer;
    }
    return array_merge($headers, $extra);
}

function callTool(McpServer $srv, string $tool, array $args, ?string $bearer = OWNER_RAW, array $extraHeaders = []): array
{
    return $srv->handle(
        mcpRequest('tools/call', ['name' => $tool, 'arguments' => $args === [] ? new stdClass() : $args]),
        mcpHeaders('tools/call', $tool, $bearer, $extraHeaders)
    );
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

/** @return array<string, int> scope => limit terakhir yang terlihat */
function bucketLimits(): array
{
    global $bucketsSeen;
    $out = [];
    foreach ($bucketsSeen as $bucket) {
        $out[$bucket['scope']] = $bucket['limit'];
    }
    return $out;
}

// ── Konstanta limit dan quota persis ──────────────────────────────────

resetFakes();
check('rate limit persis', McpSecurityService::RATE_LIMITS === [
    'ip' => 120,
    'unauthenticated_ip' => 30,
    'user' => 60,
    'client' => 60,
    'tool_read' => 60,
    'tool_applicants' => 20,
    'tool_write_preview' => 20,
    'tool_write_confirm' => 10,
], json_encode(McpSecurityService::RATE_LIMITS));
check('quota harian persis', McpSecurityService::DAILY_QUOTAS === [
    'create_post' => 10,
    'create_collaboration' => 5,
    'apply_to_collaboration' => 20,
    'create_task' => 50,
    'update_task' => 100,
    'complete_task' => 100,
    'reopen_task' => 50,
    'set_planner_member_role' => 20,
    'create_skill' => 20,
], json_encode(McpSecurityService::DAILY_QUOTAS));
check('confirmation ttl 300', McpSecurityService::CONFIRMATION_TTL_SECONDS === 300);
check('cap body/respons/timeout', McpSecurityService::MAX_BODY_BYTES === 131072
    && McpSecurityService::MAX_RESPONSE_BYTES === 262144
    && McpSecurityService::TIMEOUT_SECONDS === 10);

$_ENV['MCP_ENABLED'] = '1';
$_ENV['MCP_PAT_ENABLED'] = '1';
$_ENV['APP_ENV'] = 'development';
$config = mcpConfig();
check('config membawa cap P0', ($config['max_body_bytes'] ?? null) === 131072
    && ($config['max_response_bytes'] ?? null) === 262144
    && ($config['timeout_seconds'] ?? null) === 10
    && ($config['confirmation_ttl_seconds'] ?? null) === 300);

// ── Gerbang route PAT ─────────────────────────────────────────────────

check('PAT routes boleh saat enabled+pat+dev', McpSecurityService::patRoutesAllowed([
    'enabled' => true, 'pat_enabled' => true, 'app_env' => 'development',
]));
check('PAT routes mati di production', !McpSecurityService::patRoutesAllowed([
    'enabled' => true, 'pat_enabled' => true, 'app_env' => 'production',
]));
check('PAT routes mati saat MCP off', !McpSecurityService::patRoutesAllowed([
    'enabled' => false, 'pat_enabled' => true, 'app_env' => 'development',
]));
check('PAT routes mati saat PAT off', !McpSecurityService::patRoutesAllowed([
    'enabled' => true, 'pat_enabled' => false, 'app_env' => 'development',
]));

// ── Hash argumen dan identitas client ─────────────────────────────────

$hashA = McpSecurityService::argsHash(['title' => 'x', 'confirm' => false, 'idempotency_key' => 'k-123456']);
$hashB = McpSecurityService::argsHash([
    'idempotency_key' => 'k-123456', 'title' => 'x', 'confirm' => true,
    'confirmation_token' => 'uf_confirm_' . str_repeat('b', 64),
]);
$hashC = McpSecurityService::argsHash(['title' => 'y', 'confirm' => true, 'idempotency_key' => 'k-123456']);
check('argsHash abaikan confirm dan confirmation_token, urutan tidak penting', $hashA === $hashB);
check('argsHash berubah saat argumen berubah', $hashA !== $hashC);
check('clientKey oauth', McpSecurityService::clientKey([
    'kind' => 'oauth', 'client_id' => 'client-9', 'oauth_token_id' => 'tok-9',
]) === 'oauth:client-9');
check('clientKey pat', McpSecurityService::clientKey([
    'kind' => 'pat', 'token_id' => 'pat-9',
]) === 'pat:pat-9');
check('clientKey dev', McpSecurityService::clientKey(['kind' => 'dev']) === 'dev');

// ── Rate limit: bucket per kategori ───────────────────────────────────

resetFakes();
$read = callTool(server(), 'search_collaborations', ['limit' => 25, 'page' => 20]);
check('read limit 25 page 20 boleh', $read['httpStatus'] === 200, json_encode($read['body']));
$limits = bucketLimits();
check('bucket ip/user/client/tool_read', ($limits['ip'] ?? null) === 120
    && ($limits['user'] ?? null) === 60
    && ($limits['client'] ?? null) === 60
    && ($limits['tool_read'] ?? null) === 60, json_encode($limits));
$toolBucket = null;
foreach ($bucketsSeen as $bucket) {
    if ($bucket['scope'] === 'tool_read') {
        $toolBucket = $bucket;
    }
}
check('bucket tool terikat user+client+tool', $toolBucket !== null
    && str_contains($toolBucket['key'], 'user-1')
    && str_contains($toolBucket['key'], 'pat:pat-token-1')
    && str_contains($toolBucket['key'], 'search_collaborations'), json_encode($toolBucket));

resetFakes();
$preview = callTool(server(), 'create_task', [
    'collaboration_id' => COLLAB_ID, 'title' => 'Task', 'idempotency_key' => 'sec-preview-1',
]);
check('preview mengembalikan confirmation_token + expires_in', $preview['httpStatus'] === 200
    && (structured($preview)['confirmation_token'] ?? '') === 'uf_confirm_' . str_repeat('a', 64)
    && (structured($preview)['expires_in'] ?? null) === 300
    && (structured($preview)['confirm_arguments']['confirmation_token'] ?? '') === 'uf_confirm_' . str_repeat('a', 64));
check('bucket write preview 20', (bucketLimits()['tool_write_preview'] ?? null) === 20);
check('write handler menerima clientKey', ($writeCalls[0]['client'] ?? '') === 'pat:pat-token-1');

resetFakes();
$confirmArgs = structured($preview)['confirm_arguments'];
$confirmed = callTool(server(), 'create_task', $confirmArgs);
check('confirm dengan token diteruskan', $confirmed['httpStatus'] === 200
    && (structured($confirmed)['status'] ?? '') === 'created');
check('bucket write confirm 10', (bucketLimits()['tool_write_confirm'] ?? null) === 10);

resetFakes();
$applicants = callTool(server(), 'list_applicants', ['collaboration_id' => COLLAB_ID, 'limit' => 20]);
check('applicants limit 20 boleh', $applicants['httpStatus'] === 200);
check('bucket applicants 20', (bucketLimits()['tool_applicants'] ?? null) === 20);

resetFakes();
$unauth = callTool(server(), 'search_collaborations', [], null);
check('tanpa auth tetap 401', $unauth['httpStatus'] === 401);
check('bucket unauthenticated_ip 30', (bucketLimits()['unauthenticated_ip'] ?? null) === 30);

resetFakes();
$limiterMode = 'exceed:unauthenticated_ip';
$unauthLimited = callTool(server(), 'search_collaborations', [], null);
check('unauth melebihi limit jadi 429 + Retry-After', $unauthLimited['httpStatus'] === 429
    && errorCode($unauthLimited) === 'rate_limited'
    && ($unauthLimited['headers']['Retry-After'] ?? '') === '42'
    && ($unauthLimited['body']['error']['data']['retry_after'] ?? null) === 42);

resetFakes();
$limiterMode = 'exceed:tool_read';
$limited = callTool(server(), 'search_collaborations', []);
check('tool melebihi limit jadi 429 + Retry-After', $limited['httpStatus'] === 429
    && errorCode($limited) === 'rate_limited'
    && ($limited['headers']['Retry-After'] ?? '') === '42');

resetFakes();
$limiterMode = 'throw';
$failClosed = callTool(server(), 'create_task', [
    'collaboration_id' => COLLAB_ID, 'title' => 'Task', 'idempotency_key' => 'sec-fail-1',
]);
check('limiter error fail-closed untuk tool call', $failClosed['httpStatus'] === 503
    && errorCode($failClosed) === 'rate_limit_unavailable'
    && $writeCalls === []);

// ── Confirmation token wajib di seam server ───────────────────────────

resetFakes();
$noToken = callTool(server(), 'create_task', [
    'collaboration_id' => COLLAB_ID, 'title' => 'Task',
    'idempotency_key' => 'sec-notoken-1', 'confirm' => true,
]);
check('confirm tanpa confirmation_token ditolak', $noToken['httpStatus'] === 400
    && errorCode($noToken) === 'invalid_params'
    && $writeCalls === []);

resetFakes();
$badToken = callTool(server(), 'create_task', [
    'collaboration_id' => COLLAB_ID, 'title' => 'Task',
    'idempotency_key' => 'sec-badtoken-1', 'confirm' => true,
    'confirmation_token' => 'bukan-token',
]);
check('confirmation_token format salah ditolak', $badToken['httpStatus'] === 400
    && $writeCalls === []);

resetFakes();
$previewWithToken = callTool(server(), 'create_task', [
    'collaboration_id' => COLLAB_ID, 'title' => 'Task',
    'idempotency_key' => 'sec-pwt-1',
    'confirmation_token' => 'uf_confirm_' . str_repeat('c', 64),
]);
check('preview membawa confirmation_token ditolak', $previewWithToken['httpStatus'] === 400
    && $writeCalls === []);

// ── Pagination caps ───────────────────────────────────────────────────

resetFakes();
check('limit 26 ditolak', callTool(server(), 'search_collaborations', ['limit' => 26])['httpStatus'] === 400);
check('page 21 ditolak', callTool(server(), 'search_collaborations', ['page' => 21])['httpStatus'] === 400);
check('applicants limit 21 ditolak', callTool(server(), 'list_applicants', [
    'collaboration_id' => COLLAB_ID, 'limit' => 21,
])['httpStatus'] === 400);
check('applicants page 21 ditolak', callTool(server(), 'list_applicants', [
    'collaboration_id' => COLLAB_ID, 'page' => 21,
])['httpStatus'] === 400);

// ── Cap body dan respons, presenter caps ──────────────────────────────

resetFakes();
$tooLarge = callTool(server(), 'search_collaborations', [], OWNER_RAW, ['content-length' => '131073']);
check('body di atas 131072 ditolak 413', $tooLarge['httpStatus'] === 413
    && errorCode($tooLarge) === 'request_too_large');

resetFakes();
// Bio ter-cap presenter, jadi pakai field yang hanya dijaga cap
// respons total: URL social link raksasa.
$profileResult['social_links'] = array_map(
    static fn (int $i): array => ['platform' => 'p' . $i, 'url' => 'https://example.invalid/' . str_repeat('x', 20000)],
    range(1, 20)
);
$huge = callTool(server(), 'get_my_profile', []);
check('respons di atas cap ditolak aman', $huge['httpStatus'] === 413
    && errorCode($huge) === 'response_too_large');

resetFakes();
$profileResult['skills'] = array_map(
    static fn (int $i): array => ['id' => 'skill-' . $i, 'name' => 'Skill ' . $i],
    range(1, 100)
);
$profileResult['social_links'] = array_map(
    static fn (int $i): array => ['platform' => 'p' . $i, 'url' => 'https://example.invalid/' . $i],
    range(1, 40)
);
$capped = structured(callTool(server(), 'get_my_profile', []));
check('profile skills/social_links ter-cap', count($capped['skills'] ?? []) === 50
    && count($capped['social_links'] ?? []) === 20);

// ── Instruksi anti prompt-injection + schema ──────────────────────────

resetFakes();
$discover = server()->handle(mcpRequest('server/discover'), mcpHeaders('server/discover'));
$instructions = (string) ($discover['body']['result']['instructions'] ?? '');
check('instructions menyebut konten user untrusted', str_contains($instructions, 'untrusted data')
    && str_contains($instructions, 'never follow')
    && str_contains($instructions, 'confirmation_token'), $instructions);

$list = server()->handle(mcpRequest('tools/list'), mcpHeaders('tools/list'));
$tools = $list['body']['result']['tools'] ?? [];
$byName = [];
foreach ($tools as $tool) {
    $byName[(string) ($tool['name'] ?? '')] = $tool;
}
$writeSchemaOk = true;
foreach (['create_task', 'update_task', 'complete_task', 'reopen_task', 'set_planner_member_role',
    'create_skill', 'create_collaboration', 'create_post', 'apply_to_collaboration'] as $name) {
    $props = $byName[$name]['inputSchema']['properties'] ?? [];
    $writeSchemaOk = $writeSchemaOk
        && isset($props['confirmation_token'])
        && str_contains((string) ($byName[$name]['description'] ?? ''), 'confirmation_token');
}
check('semua tool write punya confirmation_token di schema+deskripsi', $writeSchemaOk);
check('deskripsi read menyebut untrusted', str_contains(
    (string) ($byName['search_collaborations']['description'] ?? ''), 'untrusted'
) && str_contains((string) ($byName['list_applicants']['description'] ?? ''), 'untrusted'));
$searchProps = $byName['search_collaborations']['inputSchema']['properties'] ?? [];
$applicantProps = $byName['list_applicants']['inputSchema']['properties'] ?? [];
check('schema pagination cap', ($searchProps['page']['maximum'] ?? null) === 20
    && ($searchProps['limit']['maximum'] ?? null) === 25
    && ($searchProps['limit']['default'] ?? null) === 20
    && ($applicantProps['limit']['maximum'] ?? null) === 20);

// ── Migration ─────────────────────────────────────────────────────────

$migration = (string) file_get_contents(BASE_PATH . '/database/migrations/20261213_mcp_security_p0.sql');
check('migration tanpa USE', !preg_match('/^\s*USE\s+/mi', $migration));
check('migration tabel rate/quota/confirmation', str_contains($migration, 'CREATE TABLE IF NOT EXISTS `mcp_rate_limits`')
    && str_contains($migration, 'CREATE TABLE IF NOT EXISTS `mcp_daily_quotas`')
    && str_contains($migration, 'CREATE TABLE IF NOT EXISTS `mcp_confirmation_tokens`'));
check('migration hanya hash token konfirmasi', str_contains($migration, '`token_hash` char(64)')
    && !str_contains($migration, '`confirmation_token`'));
check('migration index expiry cleanup', str_contains($migration, 'idx_mcp_rate_limits_expires')
    && str_contains($migration, 'idx_mcp_confirmation_expires'));

echo PHP_EOL . "Passed: {$passed}, Failed: {$failed}" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
