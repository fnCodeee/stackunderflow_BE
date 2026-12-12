<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-origin.php
 * Test guard Origin dan CORS MCP untuk client browser seperti
 * Claude.ai di belakang tunnel HTTPS publik.
 *
 * Aturan yang dikunci test ini:
 * - Origin loopback (localhost/127.0.0.1/::1) selalu boleh, dev lokal.
 * - Origin https://claude.ai hanya boleh bila issuer/resource MCP
 *   dikonfigurasi sebagai HTTPS publik (mode tunnel/production),
 *   atau bila disebut eksplisit di MCP_ALLOWED_ORIGINS.
 * - Origin lain ditolak 403 origin_forbidden, termasuk di production.
 * - Request tanpa header Origin (client non-browser) tetap jalan,
 *   auth token tetap wajib seperti sebelumnya.
 * - Preflight OPTIONS endpoint MCP/discovery/OAuth membalas header
 *   CORS untuk origin yang boleh, dan 403 tanpa
 *   Access-Control-Allow-Origin untuk origin yang ditolak.
 *
 * Jalankan dari root repo: php scripts/test-mcp-origin.php
 * Tanpa server HTTP dan tanpa database.
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/mcp/McpServer.php';
require_once BASE_PATH . '/config/mcp.php';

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

/** @param array<string, mixed> $override @return array<string, mixed> */
function config(array $override = []): array
{
    return array_merge([
        'enabled' => true,
        'oauth_enabled' => true,
        'write_enabled' => false,
        'sensitive_tools_enabled' => false,
        'dev_token_hash' => hash('sha256', 'dev-token-test'),
        'dev_token_expires_at' => time() + 3600,
        'dev_scopes' => ['mcp:dev'],
        'issuer_url' => 'http://127.0.0.1:8000',
        'resource_url' => 'http://127.0.0.1:8000/mcp',
        'allowed_origins' => [],
        'app_env' => 'development',
    ], $override);
}

/** Config mode tunnel: backend lokal, issuer/resource HTTPS publik. */
function tunnelConfig(array $override = []): array
{
    return config(array_merge([
        'issuer_url' => 'https://mcp-underflow.lorem.web.id',
        'resource_url' => 'https://mcp-underflow.lorem.web.id/mcp',
    ], $override));
}

/** @param array<string, mixed> $params @return array<string, mixed> */
function request(string $method, array $params = [], int|string $id = 1): array
{
    $params['_meta'] = [
        'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
        'io.modelcontextprotocol/clientInfo' => ['name' => 'test-client', 'version' => '1.0.0'],
        'io.modelcontextprotocol/clientCapabilities' => new stdClass(),
    ];
    return ['jsonrpc' => '2.0', 'id' => $id, 'method' => $method, 'params' => $params];
}

/** @return array<string, string> */
function headers(string $method, ?string $origin = null, ?string $bearer = 'dev-token-test'): array
{
    $headers = [
        'mcp-protocol-version' => '2026-07-28',
        'mcp-method' => $method,
        'content-type' => 'application/json',
    ];
    if ($origin !== null) {
        $headers['origin'] = $origin;
    }
    if ($bearer !== null) {
        $headers['authorization'] = 'Bearer ' . $bearer;
    }
    return $headers;
}

// --- Mode tunnel HTTPS publik: Claude.ai boleh -------------------------

$tunnel = new McpServer(tunnelConfig());
$claude = $tunnel->handle(request('tools/list'), headers('tools/list', 'https://claude.ai'));
check('claude.ai boleh di mode tunnel HTTPS publik', $claude['httpStatus'] === 200,
    'status=' . $claude['httpStatus']);
check('respons POST membawa ACAO origin persis',
    ($claude['headers']['Access-Control-Allow-Origin'] ?? '') === 'https://claude.ai');
check('respons POST membawa Vary Origin',
    str_contains((string) ($claude['headers']['Vary'] ?? ''), 'Origin'));
check('respons POST mengekspos WWW-Authenticate',
    str_contains((string) ($claude['headers']['Access-Control-Expose-Headers'] ?? ''), 'WWW-Authenticate'));

$claudeNoAuth = $tunnel->handle(request('tools/list'), headers('tools/list', 'https://claude.ai', null));
check('claude.ai tanpa token tetap 401, bukan 403 origin',
    $claudeNoAuth['httpStatus'] === 401
    && ($claudeNoAuth['headers']['Access-Control-Allow-Origin'] ?? '') === 'https://claude.ai'
    && isset($claudeNoAuth['headers']['WWW-Authenticate']));

$evilTunnel = $tunnel->handle(request('tools/list'), headers('tools/list', 'https://evil.example'));
check('origin asing ditolak 403 di mode tunnel', $evilTunnel['httpStatus'] === 403
    && ($evilTunnel['body']['error']['data']['code'] ?? '') === 'origin_forbidden');
check('origin ditolak tidak menerima ACAO',
    !isset($evilTunnel['headers']['Access-Control-Allow-Origin']));

$claudeSub = $tunnel->handle(request('tools/list'), headers('tools/list', 'https://www.claude.ai'));
check('subdomain claude.ai tidak ikut boleh', $claudeSub['httpStatus'] === 403);

$claudeHttp = $tunnel->handle(request('tools/list'), headers('tools/list', 'http://claude.ai'));
check('claude.ai lewat http ditolak', $claudeHttp['httpStatus'] === 403);

// --- Mode lokal saja: Claude.ai belum boleh ----------------------------

$local = new McpServer(config());
$claudeLocal = $local->handle(request('tools/list'), headers('tools/list', 'https://claude.ai'));
check('claude.ai ditolak saat issuer/resource masih loopback',
    $claudeLocal['httpStatus'] === 403
    && ($claudeLocal['body']['error']['data']['code'] ?? '') === 'origin_forbidden');

$allowlisted = new McpServer(config(['allowed_origins' => ['https://claude.ai']]));
$claudeAllowlisted = $allowlisted->handle(request('tools/list'), headers('tools/list', 'https://claude.ai'));
check('claude.ai boleh lewat MCP_ALLOWED_ORIGINS eksplisit',
    $claudeAllowlisted['httpStatus'] === 200
    && ($claudeAllowlisted['headers']['Access-Control-Allow-Origin'] ?? '') === 'https://claude.ai');

$customAllowlisted = new McpServer(config(['allowed_origins' => ['https://client.example']]));
$custom = $customAllowlisted->handle(request('tools/list'), headers('tools/list', 'https://client.example'));
check('origin custom boleh lewat allowlist eksplisit', $custom['httpStatus'] === 200);
$customEvil = $customAllowlisted->handle(request('tools/list'), headers('tools/list', 'https://evil.example'));
check('allowlist eksplisit tidak membuka origin lain', $customEvil['httpStatus'] === 403);

// Issuer publik saja (resource belum diganti) sudah mode publik, dan
// sebaliknya resource publik saja juga cukup.
$issuerOnly = new McpServer(config(['issuer_url' => 'https://mcp-underflow.lorem.web.id']));
check('issuer HTTPS publik saja membuka claude.ai',
    $issuerOnly->handle(request('tools/list'), headers('tools/list', 'https://claude.ai'))['httpStatus'] === 200);
$resourceOnly = new McpServer(config(['resource_url' => 'https://mcp-underflow.lorem.web.id/mcp']));
check('resource HTTPS publik saja membuka claude.ai',
    $resourceOnly->handle(request('tools/list'), headers('tools/list', 'https://claude.ai'))['httpStatus'] === 200);

// HTTPS loopback bukan mode publik.
$httpsLoopback = new McpServer(config([
    'issuer_url' => 'https://127.0.0.1:8000',
    'resource_url' => 'https://localhost:8000/mcp',
]));
check('issuer/resource HTTPS loopback tidak membuka claude.ai',
    $httpsLoopback->handle(request('tools/list'), headers('tools/list', 'https://claude.ai'))['httpStatus'] === 403);

// HTTPS IP privat (LAN) juga bukan mode publik.
$httpsLan = new McpServer(config([
    'issuer_url' => 'https://192.168.1.10:8000',
    'resource_url' => 'https://10.61.4.201:8000/mcp',
]));
check('issuer/resource HTTPS IP privat tidak membuka claude.ai',
    $httpsLan->handle(request('tools/list'), headers('tools/list', 'https://claude.ai'))['httpStatus'] === 403);

// --- Loopback dan tanpa Origin -----------------------------------------

foreach (['http://localhost:3000', 'http://127.0.0.1:3000', 'http://[::1]:3000'] as $loopback) {
    $result = $local->handle(request('tools/list'), headers('tools/list', $loopback));
    check("origin loopback {$loopback} boleh di lokal", $result['httpStatus'] === 200
        && ($result['headers']['Access-Control-Allow-Origin'] ?? '') === $loopback);
    $resultTunnel = $tunnel->handle(request('tools/list'), headers('tools/list', $loopback));
    check("origin loopback {$loopback} boleh di mode tunnel", $resultTunnel['httpStatus'] === 200);
}

$noOrigin = $tunnel->handle(request('tools/list'), headers('tools/list'));
check('tanpa header Origin tetap jalan (client non-browser)',
    $noOrigin['httpStatus'] === 200
    && !isset($noOrigin['headers']['Access-Control-Allow-Origin']));

$nullOrigin = $tunnel->handle(request('tools/list'), headers('tools/list', 'null'));
check('origin "null" ditolak', $nullOrigin['httpStatus'] === 403);

$pathOrigin = $tunnel->handle(request('tools/list'), headers('tools/list', 'https://claude.ai/evil'));
check('origin ber-path ditolak (bukan origin valid)', $pathOrigin['httpStatus'] === 403);

// --- Production: guard tetap berlaku ------------------------------------

$production = new McpServer(tunnelConfig(['app_env' => 'production']));
$prodEvil = $production->handle(request('tools/list'), headers('tools/list', 'https://evil.example', null));
check('origin asing ditolak 403 juga di production', $prodEvil['httpStatus'] === 403
    && ($prodEvil['body']['error']['data']['code'] ?? '') === 'origin_forbidden');
$prodClaude = $production->handle(request('tools/list'), headers('tools/list', 'https://claude.ai', null));
check('claude.ai lolos guard di production (401 auth, bukan 403)',
    $prodClaude['httpStatus'] === 401
    && ($prodClaude['headers']['Access-Control-Allow-Origin'] ?? '') === 'https://claude.ai');

// --- Preflight OPTIONS ---------------------------------------------------

$preflight = McpServer::corsPreflight('/mcp', 'https://claude.ai', tunnelConfig());
check('preflight /mcp claude.ai mode tunnel 200',
    $preflight !== null && $preflight['httpStatus'] === 200);
check('preflight ACAO origin persis',
    ($preflight['headers']['Access-Control-Allow-Origin'] ?? '') === 'https://claude.ai');
check('preflight Vary Origin',
    str_contains((string) ($preflight['headers']['Vary'] ?? ''), 'Origin'));
$allowMethods = (string) ($preflight['headers']['Access-Control-Allow-Methods'] ?? '');
check('preflight Allow-Methods POST dan OPTIONS',
    str_contains($allowMethods, 'POST') && str_contains($allowMethods, 'OPTIONS'));
$allowHeaders = (string) ($preflight['headers']['Access-Control-Allow-Headers'] ?? '');
foreach (['Content-Type', 'Authorization', 'MCP-Protocol-Version', 'Mcp-Method', 'Mcp-Name'] as $name) {
    check("preflight Allow-Headers berisi {$name}", str_contains($allowHeaders, $name));
}
check('preflight mengekspos WWW-Authenticate',
    str_contains((string) ($preflight['headers']['Access-Control-Expose-Headers'] ?? ''), 'WWW-Authenticate'));

$preflightEvil = McpServer::corsPreflight('/mcp', 'https://evil.example', tunnelConfig());
check('preflight origin asing 403 tanpa ACAO',
    $preflightEvil !== null && $preflightEvil['httpStatus'] === 403
    && !isset($preflightEvil['headers']['Access-Control-Allow-Origin']));

$preflightLocal = McpServer::corsPreflight('/mcp', 'https://claude.ai', config());
check('preflight claude.ai ditolak saat masih lokal saja',
    $preflightLocal !== null && $preflightLocal['httpStatus'] === 403
    && !isset($preflightLocal['headers']['Access-Control-Allow-Origin']));

$preflightLoopback = McpServer::corsPreflight('/mcp', 'http://localhost:3000', config());
check('preflight loopback boleh di lokal',
    $preflightLoopback !== null && $preflightLoopback['httpStatus'] === 200
    && ($preflightLoopback['headers']['Access-Control-Allow-Origin'] ?? '') === 'http://localhost:3000');

foreach ([
    '/.well-known/oauth-protected-resource',
    '/.well-known/oauth-protected-resource/mcp',
    '/.well-known/oauth-authorization-server',
] as $discoveryPath) {
    $discovery = McpServer::corsPreflight($discoveryPath, 'https://claude.ai', tunnelConfig());
    check("preflight discovery {$discoveryPath} GET untuk claude.ai",
        $discovery !== null && $discovery['httpStatus'] === 200
        && ($discovery['headers']['Access-Control-Allow-Origin'] ?? '') === 'https://claude.ai'
        && str_contains((string) ($discovery['headers']['Access-Control-Allow-Methods'] ?? ''), 'GET'));
}

foreach (['/oauth/register', '/oauth/token', '/oauth/revoke'] as $oauthPath) {
    $oauth = McpServer::corsPreflight($oauthPath, 'https://claude.ai', tunnelConfig());
    check("preflight OAuth {$oauthPath} POST untuk claude.ai",
        $oauth !== null && $oauth['httpStatus'] === 200
        && ($oauth['headers']['Access-Control-Allow-Origin'] ?? '') === 'https://claude.ai'
        && str_contains((string) ($oauth['headers']['Access-Control-Allow-Methods'] ?? ''), 'POST'));
}

check('path non-MCP bukan urusan preflight MCP',
    McpServer::corsPreflight('/api/posts', 'https://claude.ai', tunnelConfig()) === null);
check('path MCP dikenali untuk CORS respons aktual',
    McpServer::isMcpCorsPath('/mcp') === true
    && McpServer::isMcpCorsPath('/.well-known/oauth-authorization-server') === true
    && McpServer::isMcpCorsPath('/api/posts') === false);

// --- Config env MCP_ALLOWED_ORIGINS --------------------------------------

$_ENV['MCP_ALLOWED_ORIGINS'] = 'https://claude.ai, https://client.example/';
$envConfig = mcpConfig();
check('MCP_ALLOWED_ORIGINS terbaca dari env',
    ($envConfig['allowed_origins'] ?? null) === ['https://claude.ai', 'https://client.example']);
unset($_ENV['MCP_ALLOWED_ORIGINS']);
putenv('MCP_ALLOWED_ORIGINS');
check('tanpa MCP_ALLOWED_ORIGINS allowlist kosong',
    (mcpConfig()['allowed_origins'] ?? null) === []);

echo PHP_EOL . "Hasil: {$passed} lolos, {$failed} gagal" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
