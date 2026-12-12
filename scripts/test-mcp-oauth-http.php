<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-oauth-http.php
 * Test HTTP OAuth MCP terhadap server lokal yang sedang jalan:
 * discovery, DCR, authorize, consent JWT, token form, /mcp dengan
 * access token, connected apps, dan revoke.
 *
 * Jalankan backend lokal dulu (MCP_ENABLED=1), lalu:
 *   php scripts/test-mcp-oauth-http.php
 * Base URL bisa diganti lewat MCP_TEST_BASE_URL.
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/env.php';
require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/services/McpTokenService.php';
require_once BASE_PATH . '/utils/JWT.php';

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

function b64url(string $raw): string
{
    return rtrim(strtr(base64_encode($raw), '+/', '-_'), '=');
}

/**
 * @param array<int, string> $headers
 * @return array{status: int, headers: array<string, string>, body: string, json: array<string, mixed>|null}
 */
function http(string $method, string $url, array $headers = [], ?string $body = null): array
{
    $responseHeaders = [];
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_CUSTOMREQUEST => $method,
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_FOLLOWLOCATION => false,
        CURLOPT_TIMEOUT => 10,
        CURLOPT_HTTPHEADER => $headers,
        CURLOPT_HEADERFUNCTION => static function ($ch, string $line) use (&$responseHeaders): int {
            $pos = strpos($line, ':');
            if ($pos !== false) {
                $responseHeaders[strtolower(trim(substr($line, 0, $pos)))] =
                    trim(substr($line, $pos + 1));
            }
            return strlen($line);
        },
    ]);
    if ($body !== null) {
        curl_setopt($ch, CURLOPT_POSTFIELDS, $body);
    }
    $raw = curl_exec($ch);
    $status = (int) curl_getinfo($ch, CURLINFO_RESPONSE_CODE);
    $text = is_string($raw) ? $raw : '';
    $json = json_decode($text, true);
    return [
        'status' => $status,
        'headers' => $responseHeaders,
        'body' => $text,
        'json' => is_array($json) ? $json : null,
    ];
}

$base = rtrim((string) (getenv('MCP_TEST_BASE_URL') ?: 'http://127.0.0.1:8000'), '/');
$pdo = getDB();
$suffix = bin2hex(random_bytes(4));
$userId = McpTokenService::newUuid();
$username = 'mcp_oauth_http_' . $suffix;
$clientId = null;
$noScopeClientId = null;

try {
    $pdo->prepare(
        "INSERT INTO users (id, username, password, email, role, account_status, email_verified_at)
         VALUES (?, ?, ?, ?, 'user', 'active', NOW())"
    )->execute([$userId, $username, password_hash(bin2hex(random_bytes(8)), PASSWORD_BCRYPT), $username . '@example.invalid']);
    $jwt = JWT::encode(['id' => $userId, 'username' => $username, 'iat' => time()]);
    $authHeader = 'Authorization: Bearer ' . $jwt;

    $prm = http('GET', $base . '/.well-known/oauth-protected-resource/mcp');
    check('HTTP protected resource metadata', $prm['status'] === 200
        && !empty($prm['json']['resource'])
        && !empty($prm['json']['authorization_servers'][0]), $prm['body']);
    $prmRoot = http('GET', $base . '/.well-known/oauth-protected-resource');
    check('HTTP protected resource metadata root', $prmRoot['status'] === 200
        && ($prmRoot['json']['resource'] ?? '') === ($prm['json']['resource'] ?? ''));
    $asm = http('GET', $base . '/.well-known/oauth-authorization-server');
    check('HTTP authorization server metadata', $asm['status'] === 200
        && ($asm['json']['client_id_metadata_document_supported'] ?? null) === true
        && str_ends_with((string) ($asm['json']['token_endpoint'] ?? ''), '/oauth/token'), $asm['body']);
    $resource = (string) $prm['json']['resource'];

    $reg = http('POST', $base . '/oauth/register', ['Content-Type: application/json'], (string) json_encode([
        'redirect_uris' => ['https://claude.ai/api/mcp/auth_callback'],
        'client_name' => 'HTTP test ' . $suffix,
        'grant_types' => ['authorization_code', 'refresh_token'],
        'response_types' => ['code'],
        'token_endpoint_auth_method' => 'none',
        'scope' => 'profile:read collab:read tasks:read tasks:write collab:write posts:write applications:write applicants:read offline_access',
    ]));
    check('HTTP DCR register', $reg['status'] === 201 && !empty($reg['json']['client_id']), $reg['body']);
    $clientId = (string) $reg['json']['client_id'];

    $regNoScope = http('POST', $base . '/oauth/register', ['Content-Type: application/json'], (string) json_encode([
        'redirect_uris' => ['https://claude.ai/api/mcp/auth_callback'],
        'client_name' => 'HTTP no scope ' . $suffix,
        'grant_types' => ['authorization_code', 'refresh_token'],
        'response_types' => ['code'],
        'token_endpoint_auth_method' => 'none',
    ]));
    check('HTTP DCR tanpa scope default read-only', $regNoScope['status'] === 201
        && ($regNoScope['json']['scope'] ?? '') === 'profile:read collab:read tasks:read', $regNoScope['body']);
    $noScopeClientId = (string) ($regNoScope['json']['client_id'] ?? '');

    $challengeNoScope = b64url(hash('sha256', b64url(random_bytes(32)), true));
    $authNoScope = http('GET', $base . '/oauth/authorize?' . http_build_query([
        'response_type' => 'code',
        'client_id' => $clientId,
        'redirect_uri' => 'https://claude.ai/api/mcp/auth_callback',
        'state' => 'http-no-scope',
        'code_challenge' => $challengeNoScope,
        'code_challenge_method' => 'S256',
        'resource' => $resource,
    ]));
    $noScopeQuery = [];
    parse_str((string) parse_url((string) ($authNoScope['headers']['location'] ?? ''), PHP_URL_QUERY), $noScopeQuery);
    $infoNoScope = http('GET', $base . '/api/oauth/authorize/'
        . rawurlencode((string) ($noScopeQuery['request_id'] ?? '')), [$authHeader]);
    check('HTTP authorize tanpa scope default read-only', $authNoScope['status'] === 302
        && ($infoNoScope['json']['data']['scopes'] ?? []) === ['profile:read', 'collab:read', 'tasks:read'],
        $infoNoScope['body']);

    $verifier = b64url(random_bytes(32));
    $challenge = b64url(hash('sha256', $verifier, true));
    $authorizeUrl = $base . '/oauth/authorize?' . http_build_query([
        'response_type' => 'code',
        'client_id' => $clientId,
        'redirect_uri' => 'https://claude.ai/api/mcp/auth_callback',
        'scope' => 'profile:read collab:read tasks:read tasks:write collab:write posts:write applications:write applicants:read offline_access',
        'state' => 'http-state',
        'code_challenge' => $challenge,
        'code_challenge_method' => 'S256',
        'resource' => $resource,
    ]);
    $auth = http('GET', $authorizeUrl);
    $location = (string) ($auth['headers']['location'] ?? '');
    $consentQuery = [];
    parse_str((string) parse_url($location, PHP_URL_QUERY), $consentQuery);
    check('HTTP authorize redirect consent', $auth['status'] === 302
        && str_contains($location, '/oauth/consent?request_id=')
        && !empty($consentQuery['request_id']), $location);
    $requestId = (string) $consentQuery['request_id'];

    $noJwt = http('GET', $base . '/api/oauth/authorize/' . rawurlencode($requestId));
    check('HTTP consent info tanpa JWT 401', $noJwt['status'] === 401);
    $info = http('GET', $base . '/api/oauth/authorize/' . rawurlencode($requestId), [$authHeader]);
    check('HTTP consent info dengan JWT', $info['status'] === 200
        && ($info['json']['data']['client_name'] ?? '') === 'HTTP test ' . $suffix
        && ($info['json']['data']['redirect_host'] ?? '') === 'claude.ai', $info['body']);

    // Approve tanpa scope eksplisit tidak boleh memberi semua scope.
    $approveEmpty = http('POST', $base . '/api/oauth/authorize/' . rawurlencode($requestId) . '/approve',
        [$authHeader, 'Content-Type: application/json'], '{}');
    check('HTTP approve tanpa scope ditolak 400 invalid_scope', $approveEmpty['status'] === 400
        && ($approveEmpty['json']['code'] ?? '') === 'invalid_scope', $approveEmpty['body']);

    $approve = http('POST', $base . '/api/oauth/authorize/' . rawurlencode($requestId) . '/approve',
        [$authHeader, 'Content-Type: application/json'],
        (string) json_encode(['scopes' => ['profile:read', 'collab:read', 'tasks:read', 'offline_access']]));
    $redirectUrl = (string) ($approve['json']['data']['redirect_url'] ?? '');
    $codeQuery = [];
    parse_str((string) parse_url($redirectUrl, PHP_URL_QUERY), $codeQuery);
    check('HTTP approve subset eksplisit memberi code', $approve['status'] === 200
        && !empty($codeQuery['code'])
        && ($codeQuery['state'] ?? '') === 'http-state'
        && !empty($codeQuery['iss']), $approve['body']);

    $token = http('POST', $base . '/oauth/token',
        ['Content-Type: application/x-www-form-urlencoded'],
        http_build_query([
            'grant_type' => 'authorization_code',
            'code' => (string) $codeQuery['code'],
            'redirect_uri' => 'https://claude.ai/api/mcp/auth_callback',
            'client_id' => $clientId,
            'code_verifier' => $verifier,
            'resource' => $resource,
        ]));
    check('HTTP token exchange form', $token['status'] === 200
        && str_starts_with((string) ($token['json']['access_token'] ?? ''), 'uf_oat_')
        && !empty($token['json']['refresh_token'])
        && ($token['json']['scope'] ?? '') === 'profile:read collab:read tasks:read offline_access', $token['body']);
    $access = (string) $token['json']['access_token'];
    $refresh = (string) $token['json']['refresh_token'];

    $mcpBody = (string) json_encode([
        'jsonrpc' => '2.0',
        'id' => 1,
        'method' => 'tools/list',
        'params' => ['_meta' => [
            'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
            'io.modelcontextprotocol/clientInfo' => ['name' => 'http-test', 'version' => '1.0.0'],
            'io.modelcontextprotocol/clientCapabilities' => new stdClass(),
        ]],
    ]);
    $mcpHeaders = [
        'Content-Type: application/json',
        'MCP-Protocol-Version: 2026-07-28',
        'Mcp-Method: tools/list',
    ];
    $unauth = http('POST', $base . '/mcp', $mcpHeaders, $mcpBody);
    check('HTTP /mcp tanpa auth 401 + discovery header', $unauth['status'] === 401
        && str_contains((string) ($unauth['headers']['www-authenticate'] ?? ''), 'resource_metadata=')
        && str_contains((string) ($unauth['headers']['www-authenticate'] ?? ''), 'offline_access'),
        (string) ($unauth['headers']['www-authenticate'] ?? ''));
    $webJwt = http('POST', $base . '/mcp', [...$mcpHeaders, $authHeader], $mcpBody);
    check('HTTP /mcp web JWT ditolak', $webJwt['status'] === 401);
    $list = http('POST', $base . '/mcp', [...$mcpHeaders, 'Authorization: Bearer ' . $access], $mcpBody);
    $names = array_column($list['json']['result']['tools'] ?? [], 'name');
    check('HTTP /mcp OAuth tools/list', $list['status'] === 200
        && in_array('get_my_profile', $names, true)
        && in_array('list_my_tasks', $names, true), $list['body']);

    $connections = http('GET', $base . '/api/settings/mcp-connections', [$authHeader]);
    $mine = array_values(array_filter(
        $connections['json']['data'] ?? [],
        static fn (array $c): bool => ($c['client_id'] ?? '') === $clientId
    ));
    check('HTTP connected apps', $connections['status'] === 200 && count($mine) === 1, $connections['body']);

    $delete = http('DELETE', $base . '/api/settings/mcp-connections/' . rawurlencode((string) $mine[0]['id']), [$authHeader]);
    check('HTTP revoke connection', $delete['status'] === 200
        && ($delete['json']['data']['status'] ?? '') === 'revoked', $delete['body']);
    $after = http('POST', $base . '/mcp', [...$mcpHeaders, 'Authorization: Bearer ' . $access], $mcpBody);
    check('HTTP access token mati setelah revoke connection', $after['status'] === 401);

    $revoke = http('POST', $base . '/oauth/revoke',
        ['Content-Type: application/x-www-form-urlencoded'],
        http_build_query(['token' => $refresh, 'client_id' => $clientId]));
    check('HTTP revoke endpoint 200', $revoke['status'] === 200, $revoke['body']);
} catch (Throwable $e) {
    $failed++;
    echo 'FAIL: exception -- ' . $e->getMessage() . PHP_EOL;
} finally {
    try {
        $pdo->prepare('DELETE FROM users WHERE id = ?')->execute([$userId]);
        if ($clientId !== null) {
            $pdo->prepare('DELETE FROM mcp_oauth_clients WHERE client_id = ?')->execute([$clientId]);
        }
        if ($noScopeClientId !== null && $noScopeClientId !== '') {
            $pdo->prepare('DELETE FROM mcp_oauth_clients WHERE client_id = ?')->execute([$noScopeClientId]);
        }
    } catch (Throwable $e) {
        echo 'cleanup gagal: ' . $e->getMessage() . PHP_EOL;
    }
}

echo PHP_EOL . "Hasil: {$passed} passed, {$failed} failed" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
