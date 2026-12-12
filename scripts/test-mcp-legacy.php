<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-legacy.php
 * Test kompatibilitas MCP legacy (initialize/notifications/ping dan
 * tools tanpa _meta 2026) untuk client seperti Claude.ai, plus jalur
 * 2026-07-28 yang tetap ketat. Memakai user/PAT sementara di database
 * lokal lalu membersihkannya.
 * Jalankan dari root repo: php scripts/test-mcp-legacy.php
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/services/McpTokenService.php';
require_once BASE_PATH . '/services/ProfileService.php';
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

function server(): McpServer
{
    return new McpServer([
        'enabled' => true,
        'pat_enabled' => true,
        'oauth_enabled' => true,
        'write_enabled' => false,
        'sensitive_tools_enabled' => false,
        'dev_token_hash' => hash('sha256', 'dev-token-test'),
        'dev_token_expires_at' => time() + 3600,
        'dev_scopes' => ['mcp:dev'],
        'issuer_url' => 'https://mcp-underflow.lorem.web.id',
        'resource_url' => 'https://mcp-underflow.lorem.web.id/mcp',
        'app_env' => 'development',
    ], [
        'authenticatePat' => static fn (string $raw): ?array => McpTokenService::authenticate($raw),
        'getMyProfile' => static fn (string $userId): ?array => ProfileService::getMyProfile($userId),
        'audit' => static function (array $entry): void {
            McpAuditService::log($entry);
        },
    ]);
}

/** Request legacy: tanpa _meta 2026, tanpa header Mcp-Method/Mcp-Name. */
function legacyRequest(string $method, array $params = [], int|string|null $id = 1): array
{
    $request = ['jsonrpc' => '2.0', 'method' => $method, 'params' => $params];
    if ($id !== null) {
        $request['id'] = $id;
    }
    return $request;
}

function legacyHeaders(?string $bearer, ?string $protocolVersion = null): array
{
    $headers = [
        'content-type' => 'application/json',
        'accept' => 'application/json, text/event-stream',
        'origin' => 'https://claude.ai',
        'user-agent' => 'legacy-test/1.0',
        'x-client-ip' => '127.0.0.1',
    ];
    if ($protocolVersion !== null) {
        $headers['mcp-protocol-version'] = $protocolVersion;
    }
    if ($bearer !== null) {
        $headers['authorization'] = 'Bearer ' . $bearer;
    }
    return $headers;
}

function initializeParams(string $version): array
{
    return [
        'protocolVersion' => $version,
        'capabilities' => new stdClass(),
        'clientInfo' => ['name' => 'claude-ai', 'version' => '1.0.0'],
    ];
}

$pdo = getDB();
$suffix = bin2hex(random_bytes(4));
$userId = ProfileService::newUuid();
$username = 'mcp_legacy_' . $suffix;
$createdTokenIds = [];

try {
    $pdo->prepare(
        "INSERT INTO users (id, username, password, email, role, account_status, email_verified_at)
         VALUES (?, ?, ?, ?, 'user', 'active', NOW())"
    )->execute([$userId, $username, password_hash(bin2hex(random_bytes(8)), PASSWORD_BCRYPT), $username . '@example.invalid']);
    $pdo->prepare(
        "INSERT INTO profiles (id, user_id, full_name, bio, profile_detail, photo_profile_url)
         VALUES (?, ?, 'MCP Legacy', 'bio test', 'detail test', 'https://example.invalid/photo.png')"
    )->execute([ProfileService::newUuid(), $userId]);

    $created = McpTokenService::create($userId, 'legacy test client', ['profile:read', 'collab:read', 'tasks:read'], 30);
    $raw = (string) $created['raw'];
    $createdTokenIds[] = (string) $created['record']['id'];

    $srv = server();

    // --- Probe Claude.ai tanpa auth: harus 401 + WWW-Authenticate ---
    // (bukan 400) supaya client memulai discovery OAuth.
    $unauth = $srv->handle(
        legacyRequest('initialize', initializeParams('2025-06-18')),
        legacyHeaders(null)
    );
    check('initialize legacy tanpa auth 401', $unauth['httpStatus'] === 401,
        'status=' . $unauth['httpStatus']);
    check('initialize tanpa auth membawa WWW-Authenticate discovery',
        str_contains((string) ($unauth['headers']['WWW-Authenticate'] ?? ''), 'resource_metadata=')
        && str_contains((string) ($unauth['headers']['WWW-Authenticate'] ?? ''), 'oauth-protected-resource/mcp'));
    check('initialize tanpa auth error JSON-RPC unauthorized',
        ($unauth['body']['error']['data']['code'] ?? '') === 'unauthorized'
        && ($unauth['body']['id'] ?? null) === 1);

    // --- Negosiasi versi initialize dengan auth ---
    foreach (['2024-11-05', '2025-03-26', '2025-06-18', '2025-11-25', '2026-07-28'] as $version) {
        $init = $srv->handle(
            legacyRequest('initialize', initializeParams($version)),
            legacyHeaders($raw)
        );
        $result = $init['body']['result'] ?? [];
        check("initialize {$version} dinegosiasi apa adanya",
            $init['httpStatus'] === 200
            && ($result['protocolVersion'] ?? '') === $version
            && ($result['capabilities']['tools']['listChanged'] ?? null) === false
            && ($result['serverInfo']['name'] ?? '') === 'underflow-mcp'
            && ($result['serverInfo']['version'] ?? '') !== ''
            && ($result['instructions'] ?? '') !== '',
            'status=' . $init['httpStatus']);
        check("initialize {$version} stateless tanpa Mcp-Session-Id",
            !isset($init['headers']['Mcp-Session-Id']));
    }

    $unsupported = $srv->handle(
        legacyRequest('initialize', initializeParams('2099-01-01')),
        legacyHeaders($raw)
    );
    check('initialize versi tidak dikenal dinegosiasi ke legacy terbaru',
        $unsupported['httpStatus'] === 200
        && ($unsupported['body']['result']['protocolVersion'] ?? '') === '2025-11-25');

    $noVersion = $srv->handle(
        legacyRequest('initialize', ['capabilities' => new stdClass(), 'clientInfo' => ['name' => 'x', 'version' => '1']]),
        legacyHeaders($raw)
    );
    check('initialize tanpa protocolVersion 400 -32602',
        $noVersion['httpStatus'] === 400
        && ($noVersion['body']['error']['code'] ?? null) === -32602);

    // --- Notifications: 202 body kosong, auth tetap wajib ---
    $initialized = $srv->handle(
        legacyRequest('notifications/initialized', [], null),
        legacyHeaders($raw, '2025-06-18')
    );
    check('notifications/initialized 202 body kosong',
        $initialized['httpStatus'] === 202 && $initialized['body'] === []);

    $cancelled = $srv->handle(
        legacyRequest('notifications/cancelled', ['requestId' => 7, 'reason' => 'test'], null),
        legacyHeaders($raw, '2025-06-18')
    );
    check('notifications/cancelled 202 body kosong',
        $cancelled['httpStatus'] === 202 && $cancelled['body'] === []);

    $notifUnauth = $srv->handle(
        legacyRequest('notifications/initialized', [], null),
        legacyHeaders(null, '2025-06-18')
    );
    check('notification tanpa auth 401', $notifUnauth['httpStatus'] === 401);

    // --- Ping legacy ---
    $ping = $srv->handle(
        legacyRequest('ping', [], 42),
        legacyHeaders($raw, '2025-06-18')
    );
    check('ping legacy result objek kosong',
        $ping['httpStatus'] === 200
        && ($ping['body']['id'] ?? null) === 42
        && ($ping['body']['result'] ?? null) instanceof stdClass);

    $pingUnauth = $srv->handle(legacyRequest('ping', [], 43), legacyHeaders(null, '2025-06-18'));
    check('ping tanpa auth 401', $pingUnauth['httpStatus'] === 401);

    // --- Tools legacy tanpa _meta/header 2026 ---
    $list = $srv->handle(
        legacyRequest('tools/list'),
        legacyHeaders($raw, '2025-06-18')
    );
    $names = array_column($list['body']['result']['tools'] ?? [], 'name');
    check('tools/list legacy berisi tool data sesuai scope',
        $list['httpStatus'] === 200
        && in_array('get_my_profile', $names, true)
        && in_array('search_collaborations', $names, true)
        && in_array('list_my_tasks', $names, true),
        'status=' . $list['httpStatus']);
    check('tools/list legacy tanpa cache hint 2026',
        !isset($list['body']['result']['ttlMs']) && !isset($list['body']['result']['cacheScope']));

    $call = $srv->handle(
        legacyRequest('tools/call', ['name' => 'get_my_profile', 'arguments' => new stdClass()]),
        legacyHeaders($raw, '2025-06-18')
    );
    check('tools/call legacy get_my_profile',
        $call['httpStatus'] === 200
        && ($call['body']['result']['structuredContent']['username'] ?? '') === $username
        && ($call['body']['result']['isError'] ?? null) === false,
        'status=' . $call['httpStatus']);

    $callNoHeader = $srv->handle(
        legacyRequest('tools/call', ['name' => 'underflow_ping', 'arguments' => ['message' => 'halo']]),
        legacyHeaders($raw)
    );
    check('tools/call legacy tanpa header versi tetap jalan',
        $callNoHeader['httpStatus'] === 200
        && ($callNoHeader['body']['result']['structuredContent']['message'] ?? '') === 'halo');

    $badHeaderVersion = $srv->handle(
        legacyRequest('tools/list'),
        legacyHeaders($raw, '1999-01-01')
    );
    check('header MCP-Protocol-Version tidak didukung 400',
        $badHeaderVersion['httpStatus'] === 400
        && ($badHeaderVersion['body']['error']['data']['code'] ?? '') === 'unsupported_protocol_version');

    $header2026NoMeta = $srv->handle(
        legacyRequest('tools/list'),
        legacyHeaders($raw, '2026-07-28')
    );
    check('header 2026 tanpa _meta tetap 400 missing metadata',
        $header2026NoMeta['httpStatus'] === 400
        && ($header2026NoMeta['body']['error']['data']['code'] ?? '') === 'missing_request_metadata');

    // --- Mcp-Session-Id: diabaikan, format saja yang divalidasi ---
    $sessionHeaders = legacyHeaders($raw, '2025-06-18');
    $sessionHeaders['mcp-session-id'] = 'abc123-session.id_~+/xyz';
    $withSession = $srv->handle(legacyRequest('tools/list'), $sessionHeaders);
    check('Mcp-Session-Id client diabaikan (stateless)',
        $withSession['httpStatus'] === 200);

    $badSessionHeaders = legacyHeaders($raw, '2025-06-18');
    $badSessionHeaders['mcp-session-id'] = 'bad session id';
    $badSession = $srv->handle(legacyRequest('tools/list'), $badSessionHeaders);
    check('Mcp-Session-Id format rusak 400', $badSession['httpStatus'] === 400);

    // --- Method legacy tidak dikenal ---
    $unknown = $srv->handle(
        legacyRequest('resources/list'),
        legacyHeaders($raw, '2025-06-18')
    );
    check('method legacy tidak dikenal -32601',
        $unknown['httpStatus'] === 400
        && ($unknown['body']['error']['code'] ?? null) === -32601);

    // --- GET /mcp: 405 Allow POST + error JSON-RPC ---
    $get = $srv->methodNotAllowed(legacyHeaders(null));
    check('GET /mcp 405 Allow POST',
        $get['httpStatus'] === 405
        && ($get['headers']['Allow'] ?? '') === 'POST'
        && ($get['body']['jsonrpc'] ?? '') === '2.0'
        && isset($get['body']['error']['code']));

    // --- Jalur 2026 tetap ketat ---
    $strictHeaders = legacyHeaders($raw, '2026-07-28');
    $strictHeaders['mcp-method'] = 'tools/list';
    $strictMissingMeta = $srv->handle(legacyRequest('tools/list'), $strictHeaders);
    check('request 2026 tanpa _meta tetap 400',
        $strictMissingMeta['httpStatus'] === 400
        && ($strictMissingMeta['body']['error']['data']['code'] ?? '') === 'missing_request_metadata');

    // --- Preflight mengizinkan header legacy ---
    $preflight = McpServer::corsPreflight('/mcp', 'https://claude.ai', [
        'app_env' => 'development',
        'issuer_url' => 'https://mcp-underflow.lorem.web.id',
        'resource_url' => 'https://mcp-underflow.lorem.web.id/mcp',
    ]);
    check('preflight Allow-Headers berisi Mcp-Session-Id',
        $preflight !== null
        && str_contains((string) ($preflight['headers']['Access-Control-Allow-Headers'] ?? ''), 'Mcp-Session-Id'));
} finally {
    foreach ($createdTokenIds as $tokenId) {
        $pdo->prepare('DELETE FROM mcp_audit_logs WHERE token_id = ?')->execute([$tokenId]);
        $pdo->prepare('DELETE FROM mcp_tokens WHERE id = ?')->execute([$tokenId]);
    }
    $pdo->prepare('DELETE FROM mcp_audit_logs WHERE user_id = ?')->execute([$userId]);
    $pdo->prepare('DELETE FROM profiles WHERE user_id = ?')->execute([$userId]);
    $pdo->prepare('DELETE FROM users WHERE id = ?')->execute([$userId]);
}

echo PHP_EOL . "Hasil: {$passed} lolos, {$failed} gagal" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
