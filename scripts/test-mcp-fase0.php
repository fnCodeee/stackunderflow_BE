<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-fase0.php
 * Test handler MCP Fase 0 tanpa server HTTP dan tanpa database.
 * Jalankan dari root repo: php scripts/test-mcp-fase0.php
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

function config(array $override = []): array
{
    return array_merge([
        'enabled' => true,
        'write_enabled' => false,
        'sensitive_tools_enabled' => false,
        'dev_token_hash' => hash('sha256', 'dev-token-test'),
        'dev_token_expires_at' => time() + 3600,
        'dev_scopes' => ['mcp:dev'],
        'resource_url' => 'http://127.0.0.1:8000/mcp',
        'app_env' => 'development',
    ], $override);
}

function request(string $method, array $params = [], int|string $id = 1): array
{
    $params['_meta'] = [
        'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
        'io.modelcontextprotocol/clientInfo' => ['name' => 'test-client', 'version' => '1.0.0'],
        'io.modelcontextprotocol/clientCapabilities' => new stdClass(),
    ];
    return ['jsonrpc' => '2.0', 'id' => $id, 'method' => $method, 'params' => $params];
}

function headers(string $method, ?string $tool = null, ?string $token = 'dev-token-test'): array
{
    $headers = [
        'mcp-protocol-version' => '2026-07-28',
        'mcp-method' => $method,
        'content-type' => 'application/json',
    ];
    if ($tool !== null) {
        $headers['mcp-name'] = $tool;
    }
    if ($token !== null) {
        $headers['authorization'] = 'Bearer ' . $token;
    }
    return $headers;
}

$server = new McpServer(config());

$discover = $server->handle(request('server/discover'), headers('server/discover'));
check('server/discover stateless dengan token dev', $discover['httpStatus'] === 200
    && ($discover['body']['result']['supportedVersions'] ?? []) === ['2026-07-28']
    && isset($discover['body']['result']['capabilities']['tools'])
    && ($discover['body']['result']['serverInfo']['name'] ?? '') === 'underflow-mcp');

$list = $server->handle(request('tools/list'), headers('tools/list'));
$toolNames = array_column($list['body']['result']['tools'] ?? [], 'name');
check('tools/list berisi tool dev aman', $list['httpStatus'] === 200
    && in_array('underflow_ping', $toolNames, true)
    && in_array('underflow_server_info', $toolNames, true));
check('tools/list membawa cache hint privat', ($list['body']['result']['ttlMs'] ?? null) === 30000
    && ($list['body']['result']['cacheScope'] ?? '') === 'private');

$call = $server->handle(
    request('tools/call', ['name' => 'underflow_ping', 'arguments' => ['message' => 'halo']]),
    headers('tools/call', 'underflow_ping')
);
check('tools/call underflow_ping', $call['httpStatus'] === 200
    && ($call['body']['result']['structuredContent']['message'] ?? '') === 'halo'
    && ($call['body']['result']['structuredContent']['protocolVersion'] ?? '') === '2026-07-28');

$disabled = (new McpServer(config(['enabled' => false])))->handle(
    request('tools/list'),
    headers('tools/list')
);
check('feature flag mati menolak MCP', $disabled['httpStatus'] === 503
    && ($disabled['body']['error']['data']['code'] ?? '') === 'mcp_disabled');

$noToken = $server->handle(request('tools/list'), headers('tools/list', null, null));
check('tools/list tanpa token ditolak', $noToken['httpStatus'] === 401
    && ($noToken['body']['error']['data']['code'] ?? '') === 'unauthorized');

$webJwt = $server->handle(request('tools/list'), headers('tools/list', null, 'aaa.bbb.ccc'));
check('token berbentuk JWT web ditolak', $webJwt['httpStatus'] === 401);

$expired = (new McpServer(config(['dev_token_expires_at' => time() - 1])))->handle(
    request('tools/list'),
    headers('tools/list')
);
check('token dev kedaluwarsa ditolak', $expired['httpStatus'] === 401
    && ($expired['body']['error']['data']['code'] ?? '') === 'token_expired');

$wrongScope = (new McpServer(config(['dev_scopes' => ['profile:read']])))->handle(
    request('tools/list'),
    headers('tools/list')
);
check('scope kurang ditolak', $wrongScope['httpStatus'] === 403
    && ($wrongScope['body']['error']['data']['code'] ?? '') === 'insufficient_scope');

$mismatch = $server->handle(request('tools/list'), headers('tools/call', 'underflow_ping'));
check('header Mcp-Method tidak cocok ditolak', $mismatch['httpStatus'] === 400
    && ($mismatch['body']['error']['data']['code'] ?? '') === 'header_mismatch');

$badVersionRequest = request('tools/list');
$badVersionRequest['params']['_meta']['io.modelcontextprotocol/protocolVersion'] = '2025-03-26';
$badVersionHeaders = headers('tools/list');
$badVersionHeaders['mcp-protocol-version'] = '2025-03-26';
$badVersion = $server->handle($badVersionRequest, $badVersionHeaders);
check('versi protokol tidak didukung ditolak', $badVersion['httpStatus'] === 400
    && ($badVersion['body']['error']['data']['code'] ?? '') === 'unsupported_protocol_version');

$unknownMethod = $server->handle(request('resources/list'), headers('resources/list'));
check('method belum didukung memberi -32601', $unknownMethod['httpStatus'] === 400
    && ($unknownMethod['body']['error']['code'] ?? null) === -32601);

$unknownTool = $server->handle(
    request('tools/call', ['name' => 'get_my_profile', 'arguments' => []]),
    headers('tools/call', 'get_my_profile')
);
check('tool data privat ditolak tanpa scope profile:read', $unknownTool['httpStatus'] === 403
    && ($unknownTool['body']['error']['data']['code'] ?? '') === 'insufficient_scope');

$invalid = $server->handle(['jsonrpc' => '1.0', 'id' => 9, 'method' => 'tools/list'], headers('tools/list'));
check('JSON-RPC tidak valid memberi -32600', $invalid['httpStatus'] === 400
    && ($invalid['body']['error']['code'] ?? null) === -32600);


$production = (new McpServer(config(['app_env' => 'production'])))->handle(request('tools/list'), headers('tools/list'));
check('token dev ditolak di production', $production['httpStatus'] === 503
    && ($production['body']['error']['data']['code'] ?? '') === 'mcp_dev_auth_forbidden');

$badId = $server->handle(['jsonrpc' => '2.0', 'id' => ['x'], 'method' => 'tools/list'], headers('tools/list'));
check('id JSON-RPC array ditolak rapi', $badId['httpStatus'] === 400
    && ($badId['body']['error']['code'] ?? null) === -32600);

$badContentType = headers('tools/list');
$badContentType['content-type'] = 'text/plain';
$badContentTypeResult = $server->handle(request('tools/list'), $badContentType);
check('content-type bukan JSON ditolak', $badContentTypeResult['httpStatus'] === 415);

$badOrigin = headers('tools/list');
$badOrigin['origin'] = 'https://evil.example';
$badOriginResult = $server->handle(request('tools/list'), $badOrigin);
check('origin non-loopback ditolak di dev', $badOriginResult['httpStatus'] === 403
    && ($badOriginResult['body']['error']['data']['code'] ?? '') === 'origin_forbidden');

check('respons MCP no-store', ($list['headers']['Cache-Control'] ?? '') === 'no-store');


$discoverNoToken = $server->handle(request('server/discover'), headers('server/discover', null, null));
check('server/discover tanpa token ditolak', $discoverNoToken['httpStatus'] === 401);

$missingMeta = request('tools/list');
unset($missingMeta['params']['_meta']);
$missingMetaResult = $server->handle($missingMeta, headers('tools/list'));
check('_meta wajib ada', $missingMetaResult['httpStatus'] === 400
    && ($missingMetaResult['body']['error']['data']['code'] ?? '') === 'missing_request_metadata');

$missingHeader = headers('tools/list');
unset($missingHeader['mcp-method']);
$missingHeaderResult = $server->handle(request('tools/list'), $missingHeader);
check('header Mcp-Method wajib ada', $missingHeaderResult['httpStatus'] === 400);

$missingName = headers('tools/call');
$missingNameResult = $server->handle(request('tools/call', ['name' => 'underflow_ping', 'arguments' => []]), $missingName);
check('header Mcp-Name wajib untuk tools/call', $missingNameResult['httpStatus'] === 400);

$_ENV['MCP_ENABLED'] = '1';
$_ENV['MCP_DEV_TOKEN_HASH'] = hash('sha256', 'dev-token-test');
$_ENV['MCP_DEV_TOKEN_EXPIRES_AT'] = (string)(time() + 3600);
$_ENV['MCP_DEV_SCOPES'] = 'mcp:dev,profile:read';
$envConfig = mcpConfig();
check('config env MCP terbaca', $envConfig['enabled'] === true
    && $envConfig['write_enabled'] === false
    && $envConfig['dev_scopes'] === ['mcp:dev', 'profile:read']);

$_ENV['MCP_DEV_SCOPES'] = '';
check('scope kosong berarti deny-all', mcpConfig()['dev_scopes'] === []);

echo PHP_EOL . "Hasil: {$passed} lolos, {$failed} gagal" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
