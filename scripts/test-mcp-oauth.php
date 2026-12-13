<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-oauth.php
 * Test OAuth 2.1 MCP: DCR, CIMD, consent, PKCE, code, token, refresh
 * rotation + reuse, revoke, koneksi, dan integrasi McpServer.
 * Memakai database lokal, membuat data sementara, lalu membersihkannya.
 * Migration dijalankan dua kali di awal untuk membuktikan idempotent.
 *
 * Jalankan: php scripts/test-mcp-oauth.php
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/config/env.php';
require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/config/mcp.php';
require_once BASE_PATH . '/services/McpOAuthService.php';
require_once BASE_PATH . '/services/McpTokenService.php';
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

function b64url(string $raw): string
{
    return rtrim(strtr(base64_encode($raw), '+/', '-_'), '=');
}

/** @return array{0: string, 1: string} verifier, challenge */
function pkcePair(): array
{
    $verifier = b64url(random_bytes(32));
    return [$verifier, b64url(hash('sha256', $verifier, true))];
}

/** @param array<string, mixed> $result @return array{0: string, 1: array<string, mixed>} */
function locationQuery(array $result): array
{
    $location = (string) ($result['headers']['Location'] ?? '');
    $query = [];
    parse_str((string) parse_url($location, PHP_URL_QUERY), $query);
    return [$location, $query];
}

$pdo = getDB();
$suffix = bin2hex(random_bytes(4));
$userId = McpTokenService::newUuid();
$username = 'mcp_oauth_' . $suffix;
$createdClientIds = [];

$config = [
    'enabled' => true,
    'oauth_enabled' => true,
    'pat_enabled' => true,
    'write_enabled' => false,
    'sensitive_tools_enabled' => false,
    'dev_token_hash' => hash('sha256', 'dev-token-test'),
    'dev_token_expires_at' => time() + 3600,
    'dev_scopes' => ['mcp:dev'],
    'app_env' => 'development',
    'issuer_url' => 'http://127.0.0.1:8000',
    'resource_url' => 'http://127.0.0.1:8000/mcp',
    'consent_url' => 'http://localhost:3000/oauth/consent',
];
$allScopes = 'profile:read collab:read tasks:read tasks:write collab:write posts:write applications:write applicants:read offline_access';

try {
    $migrationSql = (string) file_get_contents(BASE_PATH . '/database/migrations/20261212_mcp_oauth.sql');
    $stateMigrationSql = (string) file_get_contents(
        BASE_PATH . '/database/migrations/20261212_mcp_oauth_state_text.sql'
    );
    check('migration OAuth tanpa USE', !preg_match('/^\s*USE\s+/mi', $migrationSql)
        && !preg_match('/^\s*USE\s+/mi', $stateMigrationSql));
    $pdo->exec($migrationSql);
    $pdo->exec($migrationSql);
    $pdo->exec($stateMigrationSql);
    $pdo->exec($stateMigrationSql);
    $stateColumnType = $pdo->query(
        "SELECT COLUMN_TYPE FROM information_schema.COLUMNS
         WHERE TABLE_SCHEMA = DATABASE()
           AND TABLE_NAME = 'mcp_oauth_authorization_requests'
           AND COLUMN_NAME = 'state'"
    )->fetchColumn();
    check('kolom state OAuth TEXT untuk state panjang Gemini', $stateColumnType === 'text');
    $tables = $pdo->query("SHOW TABLES LIKE 'mcp_oauth_%'")->fetchAll(PDO::FETCH_COLUMN);
    check('migration idempotent, tabel OAuth ada', count($tables) >= 5, implode(',', $tables));
    $auditCols = $pdo->query(
        "SELECT COLUMN_NAME FROM information_schema.COLUMNS
         WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'mcp_audit_logs'"
    )->fetchAll(PDO::FETCH_COLUMN);
    check('kolom audit OAuth ada', in_array('oauth_client_id', $auditCols, true)
        && in_array('oauth_token_id', $auditCols, true)
        && in_array('auth_kind', $auditCols, true));

    $pdo->prepare(
        "INSERT INTO users (id, username, password, email, role, account_status, email_verified_at)
         VALUES (?, ?, ?, ?, 'user', 'active', NOW())"
    )->execute([$userId, $username, password_hash(bin2hex(random_bytes(8)), PASSWORD_BCRYPT), $username . '@example.invalid']);

    $oauth = new McpOAuthService($config);

    $prm = $oauth->protectedResourceMetadata();
    check('protected resource metadata', ($prm['resource'] ?? '') === $config['resource_url']
        && ($prm['authorization_servers'][0] ?? '') === $config['issuer_url']
        && ($prm['scopes_supported'] ?? []) === ['profile:read', 'collab:read', 'tasks:read', 'tasks:write', 'collab:write', 'posts:write', 'applications:write', 'applicants:read', 'offline_access']
        && ($prm['bearer_methods_supported'] ?? []) === ['header']);
    $asm = $oauth->authorizationServerMetadata();
    check('authorization server metadata', ($asm['issuer'] ?? '') === $config['issuer_url']
        && ($asm['authorization_endpoint'] ?? '') === $config['issuer_url'] . '/oauth/authorize'
        && ($asm['token_endpoint'] ?? '') === $config['issuer_url'] . '/oauth/token'
        && ($asm['registration_endpoint'] ?? '') === $config['issuer_url'] . '/oauth/register'
        && ($asm['revocation_endpoint'] ?? '') === $config['issuer_url'] . '/oauth/revoke'
        && ($asm['response_types_supported'] ?? []) === ['code']
        && ($asm['grant_types_supported'] ?? []) === ['authorization_code', 'refresh_token']
        && ($asm['code_challenge_methods_supported'] ?? []) === ['S256']
        && ($asm['client_id_metadata_document_supported'] ?? null) === true
        && in_array('none', $asm['token_endpoint_auth_methods_supported'] ?? [], true)
        && in_array('client_secret_post', $asm['token_endpoint_auth_methods_supported'] ?? [], true)
        && in_array('client_secret_basic', $asm['token_endpoint_auth_methods_supported'] ?? [], true)
        && ($asm['authorization_response_iss_parameter_supported'] ?? null) === true);

    $badRedirects = [
        'http publik' => ['http://evil.example.com/callback'],
        'fragment' => ['https://app.example.com/callback#frag'],
        'userinfo' => ['https://user@app.example.com/callback'],
        'wildcard' => ['https://*.example.com/callback'],
        'kosong' => [],
    ];
    foreach ($badRedirects as $label => $uris) {
        $res = $oauth->registerClient(['redirect_uris' => $uris, 'client_name' => 'Bad']);
        check("DCR redirect ditolak: {$label}", $res['status'] === 400
            && in_array($res['body']['error'] ?? '', ['invalid_redirect_uri', 'invalid_client_metadata'], true));
    }
    $res = $oauth->registerClient([
        'redirect_uris' => ['https://claude.ai/api/mcp/auth_callback'],
        'client_name' => 'Scope jahat',
        'scope' => 'profile:read admin:write',
    ]);
    check('DCR scope write ditolak', $res['status'] === 400);

    $reg = $oauth->registerClient([
        'redirect_uris' => ['https://claude.ai/api/mcp/auth_callback', 'http://127.0.0.1/callback'],
        'client_name' => 'Claude test ' . $suffix,
        'client_uri' => 'https://claude.ai',
        'grant_types' => ['authorization_code', 'refresh_token'],
        'response_types' => ['code'],
        'token_endpoint_auth_method' => 'none',
        'application_type' => 'web',
        'scope' => $allScopes,
    ]);
    check('DCR public client terdaftar', $reg['status'] === 201
        && is_string($reg['body']['client_id'] ?? null)
        && !isset($reg['body']['client_secret']));
    $clientId = (string) $reg['body']['client_id'];
    $createdClientIds[] = $clientId;

    // DCR tanpa scope (pola Gemini): terdaftar dengan semua scope
    // yang didukung sebagai batas maksimum yang boleh diminta.
    $regNoScope = $oauth->registerClient([
        'redirect_uris' => ['https://app.example.com/callback'],
        'client_name' => 'No scope ' . $suffix,
        'token_endpoint_auth_method' => 'none',
    ]);
    check('DCR tanpa scope terdaftar semua scope didukung', $regNoScope['status'] === 201
        && ($regNoScope['body']['scope'] ?? '') === $allScopes);
    $noScopeClientId = (string) ($regNoScope['body']['client_id'] ?? '');
    $createdClientIds[] = $noScopeClientId;

    [, $challenge] = pkcePair();
    $baseParams = [
        'response_type' => 'code',
        'client_id' => $clientId,
        'redirect_uri' => 'https://claude.ai/api/mcp/auth_callback',
        'scope' => $allScopes,
        'state' => 'state-xyz',
        'code_challenge' => $challenge,
        'code_challenge_method' => 'S256',
        'resource' => $config['resource_url'],
    ];

    $res = $oauth->authorize(array_merge($baseParams, ['client_id' => 'tidak-ada']));
    check('authorize client tidak dikenal 400 tanpa redirect', $res['status'] === 400
        && !isset($res['headers']['Location']));
    $res = $oauth->authorize(array_merge($baseParams, ['redirect_uri' => 'https://evil.example.com/callback']));
    check('authorize redirect asing tidak di-redirect', $res['status'] === 400
        && !isset($res['headers']['Location']));
    $noPkce = $baseParams;
    unset($noPkce['code_challenge'], $noPkce['code_challenge_method']);
    $res = $oauth->authorize($noPkce);
    [, $q] = locationQuery($res);
    check('authorize tanpa PKCE ditolak', ($q['error'] ?? '') === 'invalid_request'
        && ($q['state'] ?? '') === 'state-xyz' && ($q['iss'] ?? '') === $config['issuer_url']);
    $res = $oauth->authorize(array_merge($baseParams, ['code_challenge_method' => 'plain']));
    [, $q] = locationQuery($res);
    check('PKCE plain ditolak', ($q['error'] ?? '') === 'invalid_request');
    $res = $oauth->authorize(array_merge($baseParams, ['scope' => 'profile:read write:all']));
    [, $q] = locationQuery($res);
    check('scope di luar allowlist ditolak', ($q['error'] ?? '') === 'invalid_scope');
    $res = $oauth->authorize(array_merge($baseParams, ['resource' => 'http://127.0.0.1:8000/other']));
    [, $q] = locationQuery($res);
    check('resource salah ditolak', ($q['error'] ?? '') === 'invalid_target');
    $res = $oauth->authorize(array_merge($baseParams, ['response_type' => 'token']));
    [, $q] = locationQuery($res);
    check('response_type selain code ditolak', ($q['error'] ?? '') === 'unsupported_response_type');

    // Approve wajib menyebut scope secara eksplisit. Default helper ini
    // menyetujui semua scope yang diminta di params, seperti user yang
    // mencentang semuanya; kasus least-privilege menguji subsetnya.
    $flowCode = static function (array $params, ?array $approveScopes = null) use ($oauth, $userId): array {
        $auth = $oauth->authorize($params);
        [, $query] = locationQuery($auth);
        $requestId = (string) ($query['request_id'] ?? '');
        $info = $oauth->consentInfo($requestId, $userId);
        $approveScopes ??= array_values(array_filter(
            explode(' ', (string) ($params['scope'] ?? ''))
        ));
        $approve = $oauth->approve($requestId, $userId, $approveScopes);
        $redirect = (string) ($approve['body']['redirect_url'] ?? '');
        $codeQuery = [];
        parse_str((string) parse_url($redirect, PHP_URL_QUERY), $codeQuery);
        return [$auth, $info, $approve, $codeQuery, $requestId];
    };

    [$verifier, $challenge] = pkcePair();
    $params = array_merge($baseParams, ['code_challenge' => $challenge]);
    [$auth, $info, $approve, $codeQuery, $requestId] = $flowCode($params);
    [$consentLocation] = locationQuery($auth);
    check('authorize redirect ke consent URL', $auth['status'] === 302
        && str_starts_with($consentLocation, $config['consent_url'] . '?request_id='));
    check('consent info client/scope/host/expiry', $info['status'] === 200
        && ($info['body']['client_name'] ?? '') === 'Claude test ' . $suffix
        && ($info['body']['redirect_host'] ?? '') === 'claude.ai'
        && ($info['body']['scopes'] ?? []) === ['profile:read', 'collab:read', 'tasks:read', 'tasks:write', 'collab:write', 'posts:write', 'applications:write', 'applicants:read', 'offline_access']
        && !empty($info['body']['expires_at']));
    check('approve mengembalikan code + state + iss', $approve['status'] === 200
        && is_string($codeQuery['code'] ?? null)
        && ($codeQuery['state'] ?? '') === 'state-xyz'
        && ($codeQuery['iss'] ?? '') === $config['issuer_url']);
    $again = $oauth->approve($requestId, $userId, null);
    check('approve kedua kali ditolak', $again['status'] === 409);
    $code = (string) $codeQuery['code'];

    // Gemini mengirim state jauh lebih panjang dari Claude (>1024 byte).
    // State opaque harus diterima sampai batas aman dan dikembalikan persis.
    $longState = substr(str_repeat('Ab3-_.~', 1200), 0, 8192);
    [, $longChallenge] = pkcePair();
    [$longAuth, , $longApprove, $longCodeQuery] = $flowCode(array_merge($baseParams, [
        'state' => $longState,
        'code_challenge' => $longChallenge,
    ]));
    check('authorize state panjang 8192 byte diterima', $longAuth['status'] === 302);
    check('approve mengembalikan state panjang persis', $longApprove['status'] === 200
        && ($longCodeQuery['state'] ?? '') === $longState);
    $res = $oauth->authorize(array_merge($baseParams, [
        'state' => str_repeat('a', 8193),
    ]));
    check('state lebih dari 8192 byte ditolak', $res['status'] === 400
        && ($res['body']['error'] ?? '') === 'invalid_request'
        && ($res['body']['error_description'] ?? '') === 'state is too long');

    $codeRow = $pdo->prepare('SELECT code_hash FROM mcp_oauth_codes WHERE code_hash = ?');
    $codeRow->execute([hash('sha256', $code)]);
    check('DB hanya menyimpan hash code', $codeRow->fetchColumn() === hash('sha256', $code));

    $tokenForm = [
        'grant_type' => 'authorization_code',
        'code' => $code,
        'redirect_uri' => 'https://claude.ai/api/mcp/auth_callback',
        'client_id' => $clientId,
        'code_verifier' => $verifier,
        'resource' => $config['resource_url'],
    ];
    $res = $oauth->token(array_merge($tokenForm, ['code_verifier' => b64url(random_bytes(32))]), null);
    check('code_verifier salah ditolak', $res['status'] === 400
        && ($res['body']['error'] ?? '') === 'invalid_grant');
    $res = $oauth->token(array_merge($tokenForm, ['redirect_uri' => 'http://127.0.0.1/callback']), null);
    check('redirect_uri token tidak sama ditolak', $res['status'] === 400);
    $res = $oauth->token(array_merge($tokenForm, ['client_id' => 'client-lain']), null);
    check('client token tidak sama ditolak', in_array($res['status'], [400, 401], true));

    $tok = $oauth->token($tokenForm, null);
    check('token exchange sukses', $tok['status'] === 200
        && str_starts_with((string) ($tok['body']['access_token'] ?? ''), 'uf_oat_')
        && str_starts_with((string) ($tok['body']['refresh_token'] ?? ''), 'uf_ort_')
        && ($tok['body']['token_type'] ?? '') === 'Bearer'
        && (int) ($tok['body']['expires_in'] ?? 0) >= 900
        && (int) ($tok['body']['expires_in'] ?? 0) <= 3600
        && ($tok['body']['scope'] ?? '') === $allScopes);
    $access = (string) $tok['body']['access_token'];
    $refresh = (string) $tok['body']['refresh_token'];

    $hashRow = $pdo->prepare('SELECT COUNT(*) FROM mcp_oauth_tokens WHERE token_hash IN (?, ?)');
    $hashRow->execute([hash('sha256', $access), hash('sha256', $refresh)]);
    check('DB hanya menyimpan hash token OAuth', (int) $hashRow->fetchColumn() === 2);

    $ctx = $oauth->authenticateAccessToken($access);
    check('access token terotentikasi + audience + client', $ctx !== null
        && $ctx['user_id'] === $userId
        && $ctx['client_id'] === $clientId
        && $ctx['resource'] === $config['resource_url']
        && in_array('tasks:read', $ctx['scopes'], true));
    check('refresh token bukan access token', $oauth->authenticateAccessToken($refresh) === null);
    check('web JWT bukan access token OAuth', $oauth->authenticateAccessToken('aaa.bbb.ccc') === null);

    $pdo->prepare("UPDATE mcp_oauth_tokens SET resource = 'http://127.0.0.1:8000/other' WHERE token_hash = ?")
        ->execute([hash('sha256', $access)]);
    check('access token audience lain ditolak', $oauth->authenticateAccessToken($access) === null);
    $pdo->prepare('UPDATE mcp_oauth_tokens SET resource = ? WHERE token_hash = ?')
        ->execute([$config['resource_url'], hash('sha256', $access)]);

    $res = $oauth->token($tokenForm, null);
    check('code replay ditolak', $res['status'] === 400
        && ($res['body']['error'] ?? '') === 'invalid_grant');
    check('code replay mencabut token family', $oauth->authenticateAccessToken($access) === null);

    [$verifier2, $challenge2] = pkcePair();
    [, , , $codeQuery2] = $flowCode(array_merge($baseParams, ['code_challenge' => $challenge2]));
    $tok2 = $oauth->token(array_merge($tokenForm, [
        'code' => (string) $codeQuery2['code'],
        'code_verifier' => $verifier2,
    ]), null);
    $access2 = (string) $tok2['body']['access_token'];
    $refresh2 = (string) $tok2['body']['refresh_token'];
    check('flow kedua menghasilkan token', $tok2['status'] === 200 && $access2 !== '');

    $res = $oauth->token([
        'grant_type' => 'refresh_token',
        'refresh_token' => $refresh2,
        'client_id' => 'client-lain',
    ], null);
    check('refresh client lain ditolak', in_array($res['status'], [400, 401], true));

    $rot = $oauth->token([
        'grant_type' => 'refresh_token',
        'refresh_token' => $refresh2,
        'client_id' => $clientId,
        'resource' => $config['resource_url'],
    ], null);
    check('refresh rotation sukses', $rot['status'] === 200
        && ($rot['body']['refresh_token'] ?? '') !== $refresh2
        && str_starts_with((string) ($rot['body']['refresh_token'] ?? ''), 'uf_ort_'));
    $access3 = (string) $rot['body']['access_token'];
    $refresh3 = (string) $rot['body']['refresh_token'];
    check('access hasil rotation valid', $oauth->authenticateAccessToken($access3) !== null);

    $reuse = $oauth->token([
        'grant_type' => 'refresh_token',
        'refresh_token' => $refresh2,
        'client_id' => $clientId,
    ], null);
    check('refresh reuse ditolak invalid_grant', $reuse['status'] === 400
        && ($reuse['body']['error'] ?? '') === 'invalid_grant');
    check('refresh reuse mencabut family', $oauth->authenticateAccessToken($access3) === null
        && $oauth->token([
            'grant_type' => 'refresh_token',
            'refresh_token' => $refresh3,
            'client_id' => $clientId,
        ], null)['status'] === 400);

    [$verifier3, $challenge3] = pkcePair();
    [, , , $codeQuery3] = $flowCode(
        array_merge($baseParams, ['code_challenge' => $challenge3, 'scope' => 'profile:read'])
    );
    $tok3 = $oauth->token(array_merge($tokenForm, [
        'code' => (string) $codeQuery3['code'],
        'code_verifier' => $verifier3,
    ]), null);
    check('tanpa offline_access tidak ada refresh token', $tok3['status'] === 200
        && !isset($tok3['body']['refresh_token'])
        && ($tok3['body']['scope'] ?? '') === 'profile:read');

    [$verifier4, $challenge4] = pkcePair();
    [, , , $codeQuery4] = $flowCode(
        array_merge($baseParams, ['code_challenge' => $challenge4]),
        ['profile:read', 'offline_access']
    );
    $tok4 = $oauth->token(array_merge($tokenForm, [
        'code' => (string) $codeQuery4['code'],
        'code_verifier' => $verifier4,
    ]), null);
    check('approve subset scope dihormati', $tok4['status'] === 200
        && ($tok4['body']['scope'] ?? '') === 'profile:read offline_access'
        && isset($tok4['body']['refresh_token']));
    $access4 = (string) $tok4['body']['access_token'];
    $refresh4 = (string) $tok4['body']['refresh_token'];

    [, $challenge5] = pkcePair();
    $auth5 = $oauth->authorize(array_merge($baseParams, ['code_challenge' => $challenge5]));
    [, $q5] = locationQuery($auth5);
    $deny = $oauth->deny((string) $q5['request_id'], $userId);
    $denyQuery = [];
    parse_str((string) parse_url((string) ($deny['body']['redirect_url'] ?? ''), PHP_URL_QUERY), $denyQuery);
    check('deny redirect access_denied + state + iss', $deny['status'] === 200
        && ($denyQuery['error'] ?? '') === 'access_denied'
        && ($denyQuery['state'] ?? '') === 'state-xyz'
        && ($denyQuery['iss'] ?? '') === $config['issuer_url']);
    check('approve setelah deny ditolak', $oauth->approve((string) $q5['request_id'], $userId, null)['status'] === 409);

    [, $challenge6] = pkcePair();
    $auth6 = $oauth->authorize(array_merge($baseParams, ['code_challenge' => $challenge6]));
    [, $q6] = locationQuery($auth6);
    $pdo->prepare('UPDATE mcp_oauth_authorization_requests SET expires_at = ? WHERE request_hash = ?')
        ->execute([date('Y-m-d H:i:s', time() - 60), hash('sha256', (string) $q6['request_id'])]);
    check('consent request kedaluwarsa ditolak', $oauth->consentInfo((string) $q6['request_id'], $userId)['status'] === 410);

    // Least-privilege: authorize tanpa scope hanya meminta tiga scope
    // read, walau client terdaftar untuk semua scope.
    $noScopeParams = $baseParams;
    unset($noScopeParams['scope']);
    [, $challengeLp] = pkcePair();
    $authLp = $oauth->authorize(array_merge($noScopeParams, ['code_challenge' => $challengeLp]));
    [, $qLp] = locationQuery($authLp);
    $infoLp = $oauth->consentInfo((string) ($qLp['request_id'] ?? ''), $userId);
    check('authorize tanpa scope default read-only', $authLp['status'] === 302
        && ($infoLp['body']['scopes'] ?? []) === ['profile:read', 'collab:read', 'tasks:read']);

    // Client yang hanya terdaftar sebagian: default adalah irisan
    // scope read dengan scope terdaftarnya.
    $regPartial = $oauth->registerClient([
        'redirect_uris' => ['https://app.example.com/callback'],
        'client_name' => 'Partial ' . $suffix,
        'token_endpoint_auth_method' => 'none',
        'scope' => 'collab:read tasks:write offline_access',
    ]);
    $partialClientId = (string) ($regPartial['body']['client_id'] ?? '');
    $createdClientIds[] = $partialClientId;
    [, $challengePartial] = pkcePair();
    $authPartial = $oauth->authorize(array_merge($noScopeParams, [
        'client_id' => $partialClientId,
        'redirect_uri' => 'https://app.example.com/callback',
        'code_challenge' => $challengePartial,
    ]));
    [, $qPartial] = locationQuery($authPartial);
    $infoPartial = $oauth->consentInfo((string) ($qPartial['request_id'] ?? ''), $userId);
    check('authorize tanpa scope memakai irisan scope terdaftar', $authPartial['status'] === 302
        && ($infoPartial['body']['scopes'] ?? []) === ['collab:read']);

    // Client tanpa scope read sama sekali: authorize tanpa scope
    // tidak boleh diam-diam memberi write/offline.
    $regWriteOnly = $oauth->registerClient([
        'redirect_uris' => ['https://app.example.com/callback'],
        'client_name' => 'Write only ' . $suffix,
        'token_endpoint_auth_method' => 'none',
        'scope' => 'tasks:write offline_access',
    ]);
    $writeOnlyClientId = (string) ($regWriteOnly['body']['client_id'] ?? '');
    $createdClientIds[] = $writeOnlyClientId;
    [, $challengeWriteOnly] = pkcePair();
    $authWriteOnly = $oauth->authorize(array_merge($noScopeParams, [
        'client_id' => $writeOnlyClientId,
        'redirect_uri' => 'https://app.example.com/callback',
        'code_challenge' => $challengeWriteOnly,
    ]));
    [, $qWriteOnly] = locationQuery($authWriteOnly);
    check('authorize tanpa scope tanpa irisan read ditolak invalid_scope',
        ($qWriteOnly['error'] ?? '') === 'invalid_scope');

    // Client DCR tanpa scope bisa meminta write di authorize; user
    // tetap menentukan subsetnya di consent.
    [, $challengeNoScopeWrite] = pkcePair();
    $authNoScopeWrite = $oauth->authorize(array_merge($baseParams, [
        'client_id' => $noScopeClientId,
        'redirect_uri' => 'https://app.example.com/callback',
        'scope' => 'profile:read tasks:write',
        'code_challenge' => $challengeNoScopeWrite,
    ]));
    [, $qNoScopeWrite] = locationQuery($authNoScopeWrite);
    check('client DCR tanpa scope bisa minta write ke consent',
        $authNoScopeWrite['status'] === 302
        && isset($qNoScopeWrite['request_id'])
        && !isset($qNoScopeWrite['error']));

    // Approve tanpa scope eksplisit tidak memberi apa pun dan request
    // tetap pending sampai user memilih subset yang sah.
    [, $challengeApprove] = pkcePair();
    $authApprove = $oauth->authorize(array_merge($baseParams, ['code_challenge' => $challengeApprove]));
    [, $qApprove] = locationQuery($authApprove);
    $approveRequestId = (string) ($qApprove['request_id'] ?? '');
    foreach ([null, [], '', '   '] as $emptyScopes) {
        $res = $oauth->approve($approveRequestId, $userId, $emptyScopes);
        check('approve tanpa scope eksplisit ditolak 400 invalid_scope',
            $res['status'] === 400 && ($res['body']['error'] ?? '') === 'invalid_scope');
    }
    $res = $oauth->approve($approveRequestId, $userId, ['profile:read', 'admin:write']);
    check('approve scope asing ditolak 400 invalid_scope', $res['status'] === 400
        && ($res['body']['error'] ?? '') === 'invalid_scope');
    $res = $oauth->approve($approveRequestId, $userId, ['profile:read']);
    check('approve subset eksplisit setelah penolakan tetap bisa', $res['status'] === 200
        && ($res['body']['scopes'] ?? []) === ['profile:read']);

    [, $challengeSuperset] = pkcePair();
    $authSuperset = $oauth->authorize(array_merge($baseParams, [
        'scope' => 'profile:read',
        'code_challenge' => $challengeSuperset,
    ]));
    [, $qSuperset] = locationQuery($authSuperset);
    $res = $oauth->approve((string) ($qSuperset['request_id'] ?? ''), $userId, ['profile:read', 'tasks:write']);
    check('approve melebihi scope diminta ditolak 400 invalid_scope', $res['status'] === 400
        && ($res['body']['error'] ?? '') === 'invalid_scope');

    check('consent menyempit mencabut token lama', $oauth->authenticateAccessToken($access4) === null);
    [$verifierRevoke, $challengeRevoke] = pkcePair();
    [, , , $codeQueryRevoke] = $flowCode(array_merge($baseParams, ['code_challenge' => $challengeRevoke]), ['profile:read', 'offline_access']);
    $tokRevoke = $oauth->token(array_merge($tokenForm, ['code' => (string) $codeQueryRevoke['code'], 'code_verifier' => $verifierRevoke]), null);
    $access4 = (string) $tokRevoke['body']['access_token'];
    $refresh4 = (string) $tokRevoke['body']['refresh_token'];
    $res = $oauth->revoke(['token' => 'uf_ort_tidakada', 'client_id' => $clientId], null);
    check('revoke token tidak dikenal tetap 200', $res['status'] === 200);
    $oauth->revoke(['token' => $refresh4, 'client_id' => 'client-lain'], null);
    check('revoke client lain tidak mencabut', $oauth->authenticateAccessToken($access4) !== null);
    $res = $oauth->revoke(['token' => $refresh4, 'client_id' => $clientId], null);
    check('revoke refresh mencabut family', $res['status'] === 200
        && $oauth->authenticateAccessToken($access4) === null);

    [$verifier7, $challenge7] = pkcePair();
    [, , , $codeQuery7] = $flowCode(array_merge($baseParams, ['code_challenge' => $challenge7]));
    $tok7 = $oauth->token(array_merge($tokenForm, [
        'code' => (string) $codeQuery7['code'],
        'code_verifier' => $verifier7,
    ]), null);
    $access7 = (string) $tok7['body']['access_token'];
    $connections = $oauth->listConnections($userId);
    $mine = array_values(array_filter($connections, static fn (array $c): bool => ($c['client_id'] ?? '') === $clientId));
    check('connected apps memuat client aktif', count($mine) === 1
        && ($mine[0]['client_name'] ?? '') === 'Claude test ' . $suffix
        && ($mine[0]['status'] ?? '') === 'active');
    $revoked = $oauth->revokeConnection($userId, (string) $mine[0]['id']);
    check('revoke connection mencabut access token', $revoked !== null
        && ($revoked['status'] ?? '') === 'revoked'
        && $oauth->authenticateAccessToken($access7) === null
        && $oauth->listConnections($userId) === []);
    check('revoke connection user lain tidak ditemukan', $oauth->revokeConnection(
        '00000000-0000-4000-8000-000000000099',
        (string) $mine[0]['id']
    ) === null);

    $regSecret = $oauth->registerClient([
        'redirect_uris' => ['https://app.example.com/callback'],
        'client_name' => 'Confidential ' . $suffix,
        'token_endpoint_auth_method' => 'client_secret_post',
        'scope' => 'profile:read offline_access',
    ]);
    check('DCR confidential menerima secret sekali', $regSecret['status'] === 201
        && is_string($regSecret['body']['client_secret'] ?? null));
    $secretClientId = (string) $regSecret['body']['client_id'];
    $createdClientIds[] = $secretClientId;
    $secretRow = $pdo->prepare('SELECT client_secret_hash FROM mcp_oauth_clients WHERE client_id = ?');
    $secretRow->execute([$secretClientId]);
    check('DB hanya menyimpan hash client secret', $secretRow->fetchColumn()
        === hash('sha256', (string) $regSecret['body']['client_secret']));

    [$verifier8, $challenge8] = pkcePair();
    [, , , $codeQuery8] = $flowCode([
        'response_type' => 'code',
        'client_id' => $secretClientId,
        'redirect_uri' => 'https://app.example.com/callback',
        'scope' => 'profile:read offline_access',
        'state' => 's8',
        'code_challenge' => $challenge8,
        'code_challenge_method' => 'S256',
        'resource' => $config['resource_url'],
    ]);
    $secretForm = [
        'grant_type' => 'authorization_code',
        'code' => (string) $codeQuery8['code'],
        'redirect_uri' => 'https://app.example.com/callback',
        'client_id' => $secretClientId,
        'code_verifier' => $verifier8,
    ];
    check('confidential tanpa secret ditolak', $oauth->token($secretForm, null)['status'] === 401);
    check('confidential secret salah ditolak', $oauth->token(
        array_merge($secretForm, ['client_secret' => 'salah']),
        null
    )['status'] === 401);
    $tok8 = $oauth->token(array_merge($secretForm, [
        'client_secret' => (string) $regSecret['body']['client_secret'],
    ]), null);
    check('confidential secret benar diterima', $tok8['status'] === 200);
    $tok8b = $oauth->token([
        'grant_type' => 'refresh_token',
        'refresh_token' => (string) $tok8['body']['refresh_token'],
    ], [
        'client_id' => $secretClientId,
        'client_secret' => (string) $regSecret['body']['client_secret'],
    ]);
    check('confidential client_secret_basic diterima', $tok8b['status'] === 200);

    check('isPublicIp menolak privat/reserved', !McpOAuthService::isPublicIp('127.0.0.1')
        && !McpOAuthService::isPublicIp('10.0.0.5')
        && !McpOAuthService::isPublicIp('172.16.1.1')
        && !McpOAuthService::isPublicIp('192.168.1.1')
        && !McpOAuthService::isPublicIp('169.254.169.254')
        && !McpOAuthService::isPublicIp('100.64.1.1')
        && !McpOAuthService::isPublicIp('::1')
        && !McpOAuthService::isPublicIp('fe80::1')
        && !McpOAuthService::isPublicIp('fd00::1')
        && !McpOAuthService::isPublicIp('::ffff:127.0.0.1')
        && McpOAuthService::isPublicIp('1.1.1.1')
        && McpOAuthService::isPublicIp('2606:4700:4700::1111'));

    $cimdHost = 'client-' . $suffix . '.example.com';
    $cimdId = 'https://' . $cimdHost . '/oauth/client-metadata';
    $createdClientIds[] = $cimdId;
    $fetchCalls = 0;
    $cimdDoc = [
        'client_id' => $cimdId,
        'client_name' => 'Claude',
        'client_uri' => 'https://claude.ai',
        'redirect_uris' => ['http://localhost/callback', 'http://127.0.0.1/callback'],
        'grant_types' => ['authorization_code', 'refresh_token', 'urn:ietf:params:oauth:grant-type:jwt-bearer'],
        'response_types' => ['code'],
        'token_endpoint_auth_method' => 'none',
    ];
    $cimdOauth = new McpOAuthService($config, [
        'cimdResolver' => static fn (string $host): array => ['93.184.216.34'],
        'cimdFetcher' => static function (string $url, array $ips) use (&$fetchCalls, $cimdDoc): array {
            $fetchCalls++;
            return ['status' => 200, 'body' => (string) json_encode($cimdDoc), 'headers' => []];
        },
    ]);
    [, $challenge9] = pkcePair();
    // Dokumen CIMD di atas tidak menyebut scope, jadi client ini
    // terdaftar dengan semua scope didukung sebagai batas maksimum.
    $cimdParams = [
        'response_type' => 'code',
        'client_id' => $cimdId,
        'redirect_uri' => 'http://localhost:54321/callback',
        'scope' => 'profile:read collab:read tasks:read',
        'state' => 'cimd-state',
        'code_challenge' => $challenge9,
        'code_challenge_method' => 'S256',
        'resource' => $config['resource_url'],
    ];
    $res = $cimdOauth->authorize($cimdParams);
    check('CIMD valid + loopback port-agnostic diterima', $res['status'] === 302 && $fetchCalls === 1);
    [, $challenge10] = pkcePair();
    $res = $cimdOauth->authorize(array_merge($cimdParams, [
        'code_challenge' => $challenge10,
        'redirect_uri' => 'http://127.0.0.1:1234/callback',
    ]));
    check('CIMD cache dipakai, fetch tidak diulang', $res['status'] === 302 && $fetchCalls === 1);
    // Cache client tanpa scope metadata sudah mencakup semua scope
    // server, jadi authorize write tidak memicu fetch ulang dan
    // diteruskan ke consent.
    [, $challengeCimdWrite] = pkcePair();
    $res = $cimdOauth->authorize(array_merge($cimdParams, [
        'scope' => 'profile:read tasks:write offline_access',
        'code_challenge' => $challengeCimdWrite,
    ]));
    [, $qCimdWrite] = locationQuery($res);
    check('CIMD tanpa scope metadata bisa minta write ke consent', $fetchCalls === 1
        && $res['status'] === 302
        && isset($qCimdWrite['request_id'])
        && !isset($qCimdWrite['error']));
    $cimdNoScopeParams = $cimdParams;
    unset($cimdNoScopeParams['scope']);
    [, $challengeCimdDefault] = pkcePair();
    $res = $cimdOauth->authorize(array_merge($cimdNoScopeParams, [
        'code_challenge' => $challengeCimdDefault,
    ]));
    [, $qCimdDefault] = locationQuery($res);
    $infoCimdDefault = $cimdOauth->consentInfo((string) ($qCimdDefault['request_id'] ?? ''), $userId);
    check('CIMD authorize tanpa scope default read-only', $res['status'] === 302
        && $fetchCalls === 1
        && ($infoCimdDefault['body']['scopes'] ?? []) === ['profile:read', 'collab:read', 'tasks:read']);
    $res = $cimdOauth->authorize(array_merge($cimdParams, [
        'redirect_uri' => 'http://localhost:54321/other',
    ]));
    check('CIMD loopback path lain ditolak', $res['status'] === 400);

    // Scope eksplisit di dokumen CIMD tetap dihormati, termasuk write.
    $cimdExplicitHost = 'client-' . $suffix . 'j.example.com';
    $cimdExplicitId = 'https://' . $cimdExplicitHost . '/oauth/client-metadata';
    $createdClientIds[] = $cimdExplicitId;
    $cimdExplicitDoc = array_merge($cimdDoc, [
        'client_id' => $cimdExplicitId,
        'scope' => 'profile:read tasks:write offline_access',
    ]);
    $cimdExplicitOauth = new McpOAuthService($config, [
        'cimdResolver' => static fn (string $host): array => ['93.184.216.34'],
        'cimdFetcher' => static fn (string $url, array $ips): array => [
            'status' => 200,
            'body' => (string) json_encode($cimdExplicitDoc),
            'headers' => [],
        ],
    ]);
    [, $challengeCimdExplicit] = pkcePair();
    $res = $cimdExplicitOauth->authorize(array_merge($cimdParams, [
        'client_id' => $cimdExplicitId,
        'scope' => 'tasks:write offline_access',
        'code_challenge' => $challengeCimdExplicit,
    ]));
    [, $qCimdExplicit] = locationQuery($res);
    $infoCimdExplicit = $cimdExplicitOauth->consentInfo(
        (string) ($qCimdExplicit['request_id'] ?? ''),
        $userId
    );
    check('CIMD scope eksplisit write diterima', $res['status'] === 302
        && ($infoCimdExplicit['body']['scopes'] ?? []) === ['tasks:write', 'offline_access']);

    $mkCimd = static function (array $doc, array $ips = ['93.184.216.34'], int $status = 200, ?string $body = null) use ($config): McpOAuthService {
        return new McpOAuthService($config, [
            'cimdResolver' => static fn (string $host): array => $ips,
            'cimdFetcher' => static function (string $url, array $pinned) use ($doc, $status, $body): array {
                if (($doc['client_id'] ?? '') !== 'https://lain.example.com/metadata') {
                    $doc['client_id'] = $url;
                }
                return [
                    'status' => $status,
                    'body' => $body ?? (string) json_encode($doc),
                    'headers' => [],
                ];
            },
        ]);
    };
    $badCimdCases = [];
    $doc = $cimdDoc;
    $doc['client_id'] = 'https://lain.example.com/metadata';
    $badCimdCases['client_id tidak sama URL'] = [$mkCimd($doc), 'client-' . $suffix . 'a.example.com'];
    $doc = $cimdDoc;
    $doc['token_endpoint_auth_method'] = 'client_secret_post';
    $badCimdCases['token auth bukan none'] = [$mkCimd($doc), 'client-' . $suffix . 'b.example.com'];
    $doc = $cimdDoc;
    $doc['grant_types'] = ['refresh_token'];
    $badCimdCases['grant tanpa authorization_code'] = [$mkCimd($doc), 'client-' . $suffix . 'c.example.com'];
    $doc = $cimdDoc;
    $doc['response_types'] = ['token'];
    $badCimdCases['response tanpa code'] = [$mkCimd($doc), 'client-' . $suffix . 'd.example.com'];
    $doc = $cimdDoc;
    $doc['redirect_uris'] = ['http://evil.example.com/callback'];
    $badCimdCases['redirect http publik'] = [$mkCimd($doc), 'client-' . $suffix . 'e.example.com'];
    $badCimdCases['fetch menjawab 3xx'] = [$mkCimd($cimdDoc, ['93.184.216.34'], 302), 'client-' . $suffix . 'f.example.com'];
    $badCimdCases['body terlalu besar'] = [$mkCimd($cimdDoc, ['93.184.216.34'], 200, str_repeat('x', 20000)), 'client-' . $suffix . 'g.example.com'];
    $badCimdCases['DNS privat'] = [$mkCimd($cimdDoc, ['127.0.0.1']), 'client-' . $suffix . 'h.example.com'];
    $badCimdCases['DNS campuran publik+privat'] = [$mkCimd($cimdDoc, ['93.184.216.34', '10.0.0.1']), 'client-' . $suffix . 'i.example.com'];

    foreach ($badCimdCases as $label => [$svc, $host]) {
        $id = 'https://' . $host . '/oauth/client-metadata';
        $createdClientIds[] = $id;
        [, $ch] = pkcePair();
        $res = $svc->authorize(array_merge($cimdParams, [
            'client_id' => $id,
            'code_challenge' => $ch,
        ]));
        check("CIMD ditolak: {$label}", $res['status'] === 400 && !isset($res['headers']['Location']));
    }

    foreach ([
        'http bukan https' => 'http://' . $cimdHost . '/metadata',
        'IP literal' => 'https://93.184.216.34/metadata',
        'localhost' => 'https://localhost/metadata',
        'port non-443' => 'https://' . $cimdHost . ':8443/metadata',
        'fragment' => $cimdId . '#frag',
        'userinfo' => 'https://user@' . $cimdHost . '/metadata',
        'tanpa path' => 'https://' . $cimdHost,
    ] as $label => $badId) {
        [, $ch] = pkcePair();
        $res = $cimdOauth->authorize(array_merge($cimdParams, [
            'client_id' => $badId,
            'code_challenge' => $ch,
        ]));
        check("CIMD URL ditolak: {$label}", $res['status'] === 400);
    }

    [$verifier11, $challenge11] = pkcePair();
    [, , , $codeQuery11] = $flowCode(array_merge($baseParams, ['code_challenge' => $challenge11]));
    $tok11 = $oauth->token(array_merge($tokenForm, [
        'code' => (string) $codeQuery11['code'],
        'code_verifier' => $verifier11,
    ]), null);
    $access11 = (string) $tok11['body']['access_token'];

    $auditEntries = [];
    $server = new McpServer($config, [
        'authenticatePat' => static fn (string $raw): ?array => McpTokenService::authenticate($raw),
        'authenticateOAuth' => static fn (string $raw): ?array => $oauth->authenticateAccessToken($raw),
        'getMyProfile' => static fn (string $uid): ?array => [
            'id' => $uid, 'username' => $username, 'full_name' => 'OAuth Test',
            'bio' => '', 'profile_detail' => '', 'photo_url' => '',
            'skills' => [], 'social_links' => [],
        ],
        'audit' => static function (array $entry) use (&$auditEntries): void {
            $auditEntries[] = $entry;
        },
    ]);
    $mcpRequest = static fn (string $method, array $params = []): array => [
        'jsonrpc' => '2.0', 'id' => 1, 'method' => $method,
        'params' => array_merge($params, ['_meta' => [
            'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
            'io.modelcontextprotocol/clientInfo' => ['name' => 'oauth-test', 'version' => '1.0.0'],
            'io.modelcontextprotocol/clientCapabilities' => new stdClass(),
        ]]),
    ];
    $mcpHeaders = static function (string $method, ?string $tool, ?string $bearer): array {
        $headers = [
            'mcp-protocol-version' => '2026-07-28',
            'mcp-method' => $method,
            'content-type' => 'application/json',
            'user-agent' => 'oauth-test/1.0',
            'x-client-ip' => '127.0.0.1',
        ];
        if ($tool !== null) {
            $headers['mcp-name'] = $tool;
        }
        if ($bearer !== null) {
            $headers['authorization'] = 'Bearer ' . $bearer;
        }
        return $headers;
    };

    $unauth = $server->handle($mcpRequest('tools/list'), $mcpHeaders('tools/list', null, null));
    $expectedWww = 'Bearer resource_metadata="http://127.0.0.1:8000/.well-known/oauth-protected-resource/mcp", '
        . 'scope="profile:read collab:read tasks:read tasks:write collab:write posts:write applications:write applicants:read offline_access"';
    check('MCP tanpa auth 401 + WWW-Authenticate discovery', $unauth['httpStatus'] === 401
        && ($unauth['headers']['WWW-Authenticate'] ?? '') === $expectedWww,
        (string) ($unauth['headers']['WWW-Authenticate'] ?? ''));
    $jwt = $server->handle($mcpRequest('tools/list'), $mcpHeaders('tools/list', null, 'aaa.bbb.ccc'));
    check('MCP web JWT 401 + WWW-Authenticate', $jwt['httpStatus'] === 401
        && ($jwt['headers']['WWW-Authenticate'] ?? '') === $expectedWww);

    $list = $server->handle($mcpRequest('tools/list'), $mcpHeaders('tools/list', null, $access11));
    $names = array_column($list['body']['result']['tools'] ?? [], 'name');
    check('MCP OAuth tools/list memuat tool data', $list['httpStatus'] === 200
        && in_array('get_my_profile', $names, true)
        && in_array('search_collaborations', $names, true)
        && in_array('list_my_tasks', $names, true));
    $call = $server->handle(
        $mcpRequest('tools/call', ['name' => 'get_my_profile', 'arguments' => []]),
        $mcpHeaders('tools/call', 'get_my_profile', $access11)
    );
    check('MCP OAuth get_my_profile sukses', $call['httpStatus'] === 200);
    $lastAudit = $auditEntries[count($auditEntries) - 1] ?? [];
    check('audit mencatat client OAuth', ($lastAudit['oauth_client_id'] ?? '') === $clientId
        && ($lastAudit['auth_kind'] ?? '') === 'oauth'
        && ($lastAudit['client_name'] ?? '') === 'Claude test ' . $suffix
        && !empty($lastAudit['oauth_token_id']));

    $savedEnv = [];
    foreach (['MCP_ISSUER_URL', 'MCP_RESOURCE_URL', 'MCP_CONSENT_URL'] as $key) {
        $savedEnv[$key] = $_ENV[$key] ?? null;
        unset($_ENV[$key]);
        putenv($key);
    }
    $defaults = mcpConfig();
    check('env default issuer/resource/consent', ($defaults['issuer_url'] ?? '') === 'http://127.0.0.1:8000'
        && ($defaults['resource_url'] ?? '') === 'http://127.0.0.1:8000/mcp'
        && ($defaults['consent_url'] ?? '') === 'http://localhost:3000/oauth/consent');
    $_ENV['MCP_ISSUER_URL'] = 'https://mcp.example.com/';
    unset($_ENV['MCP_RESOURCE_URL']);
    putenv('MCP_RESOURCE_URL');
    $derived = mcpConfig();
    check('resource default dari issuer', ($derived['issuer_url'] ?? '') === 'https://mcp.example.com'
        && ($derived['resource_url'] ?? '') === 'https://mcp.example.com/mcp');
    foreach ($savedEnv as $key => $value) {
        if ($value === null) {
            unset($_ENV[$key]);
            putenv($key);
        } else {
            $_ENV[$key] = $value;
            putenv($key . '=' . $value);
        }
    }
} catch (Throwable $e) {
    $failed++;
    echo 'FAIL: exception -- ' . $e->getMessage() . ' @ ' . $e->getFile() . ':' . $e->getLine() . PHP_EOL;
} finally {
    try {
        $pdo->prepare('DELETE FROM users WHERE id = ?')->execute([$userId]);
        foreach (array_unique($createdClientIds) as $cid) {
            $pdo->prepare('DELETE FROM mcp_oauth_clients WHERE client_id = ?')->execute([$cid]);
        }
    } catch (Throwable $e) {
        echo 'cleanup gagal: ' . $e->getMessage() . PHP_EOL;
    }
}

echo PHP_EOL . "Hasil: {$passed} passed, {$failed} failed" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
