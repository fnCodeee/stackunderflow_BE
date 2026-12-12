<?php

declare(strict_types=1);

/**
 * scripts/test-mcp-fase1.php
 * Test PAT MCP + audit + get_my_profile terhadap database lokal.
 * Membuat user/profile/token sementara lalu membersihkannya.
 * Jalankan setelah migration: php scripts/test-mcp-fase1.php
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

function mcpRequest(string $method, array $params = []): array
{
    $params['_meta'] = [
        'io.modelcontextprotocol/protocolVersion' => '2026-07-28',
        'io.modelcontextprotocol/clientInfo' => ['name' => 'fase1-test', 'version' => '1.0.0'],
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
        'user-agent' => 'fase1-test/1.0',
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
        'audit' => static function (array $entry): void {
            McpAuditService::log($entry);
        },
    ]);
}

$pdo = getDB();
$suffix = bin2hex(random_bytes(4));
$userId = ProfileService::newUuid();
$username = 'mcp_fase1_' . $suffix;
$createdTokenIds = [];

try {
    $migrationSql = (string) file_get_contents(BASE_PATH . '/database/migrations/20261212_mcp_pat_audit.sql');
    check('migration tanpa USE dan idempotent', !preg_match('/^\s*USE\s+/mi', $migrationSql)
        && substr_count(strtoupper($migrationSql), 'CREATE TABLE IF NOT EXISTS') >= 2);
    $tables = $pdo->query("SHOW TABLES LIKE 'mcp_%'")->fetchAll(PDO::FETCH_COLUMN);
    check('tabel mcp_tokens dan mcp_audit_logs ada', in_array('mcp_tokens', $tables, true)
        && in_array('mcp_audit_logs', $tables, true));

    $pdo->prepare(
        "INSERT INTO users (id, username, password, email, role, account_status, email_verified_at)
         VALUES (?, ?, ?, ?, 'user', 'active', NOW())"
    )->execute([$userId, $username, password_hash(bin2hex(random_bytes(8)), PASSWORD_BCRYPT), $username . '@example.invalid']);
    $pdo->prepare(
        "INSERT INTO profiles (id, user_id, full_name, bio, profile_detail, photo_profile_url)
         VALUES (?, ?, 'MCP Fase Satu', 'bio test', 'detail test', 'https://example.invalid/photo.png')"
    )->execute([ProfileService::newUuid(), $userId]);

    $created = McpTokenService::create($userId, 'fase1 test client', ['profile:read'], 30);
    $raw = (string) $created['raw'];
    $record = $created['record'];
    $createdTokenIds[] = (string) $record['id'];
    check('PAT format uf_mcp_ dan prefix metadata', str_starts_with($raw, 'uf_mcp_')
        && str_starts_with($raw, (string) $record['token_prefix']));
    $row = $pdo->prepare('SELECT token_hash FROM mcp_tokens WHERE id = ?');
    $row->execute([$record['id']]);
    $storedHash = (string) $row->fetchColumn();
    check('DB hanya menyimpan hash SHA-256', $storedHash === hash('sha256', $raw) && $storedHash !== $raw);
    check('list metadata tanpa hash/raw', !isset($record['token_hash']) && !isset($record['raw']));

    $ctx = McpTokenService::authenticate($raw);
    check('PAT valid terotentikasi dengan scope', $ctx !== null
        && $ctx['user_id'] === $userId
        && in_array('profile:read', $ctx['scopes'], true));
    check('web JWT ditolak sebagai PAT', McpTokenService::authenticate('aaa.bbb.ccc') === null);

    $srv = server();
    $list = $srv->handle(mcpRequest('tools/list'), mcpHeaders('tools/list', null, $raw));
    $names = array_column($list['body']['result']['tools'] ?? [], 'name');
    check('tools/list PAT memuat get_my_profile', in_array('get_my_profile', $names, true));
    $profileTool = null;
    foreach ($list['body']['result']['tools'] ?? [] as $tool) {
        if (($tool['name'] ?? '') === 'get_my_profile') {
            $profileTool = $tool;
        }
    }
    check('get_my_profile readOnly dan tidak destruktif', ($profileTool['annotations']['readOnlyHint'] ?? null) === true
        && ($profileTool['annotations']['destructiveHint'] ?? null) === false
        && ($profileTool['title'] ?? '') !== '');

    $call = $srv->handle(
        mcpRequest('tools/call', ['name' => 'get_my_profile', 'arguments' => new stdClass()]),
        mcpHeaders('tools/call', 'get_my_profile', $raw)
    );
    $profile = $call['body']['result']['structuredContent'] ?? [];
    check('get_my_profile sukses structuredContent', $call['httpStatus'] === 200
        && ($profile['username'] ?? '') === $username
        && ($profile['full_name'] ?? '') === 'MCP Fase Satu');
    check('get_my_profile membuang email/role/internal', !isset($profile['email'])
        && !isset($profile['role'])
        && !isset($profile['account_status'])
        && !isset($profile['photo_profile_public_id'])
        && !isset($profile['theme_mode']));
    check('text fallback JSON tersedia', is_string($call['body']['result']['content'][0]['text'] ?? null)
        && json_decode((string) $call['body']['result']['content'][0]['text'], true)['username'] === $username);

    $auditCount = $pdo->prepare(
        "SELECT COUNT(*) FROM mcp_audit_logs WHERE token_id = ? AND tool_name = 'get_my_profile' AND status = 'success'"
    );
    $auditCount->execute([$record['id']]);
    check('audit success tercatat tanpa payload', (int) $auditCount->fetchColumn() >= 1);

    $noScope = McpTokenService::create($userId, 'no scope client', [], 30);
    $createdTokenIds[] = (string) $noScope['record']['id'];
    $denied = $srv->handle(
        mcpRequest('tools/call', ['name' => 'get_my_profile', 'arguments' => new stdClass()]),
        mcpHeaders('tools/call', 'get_my_profile', (string) $noScope['raw'])
    );
    check('PAT tanpa profile:read ditolak scope', $denied['httpStatus'] === 403
        && ($denied['body']['error']['data']['code'] ?? '') === 'insufficient_scope');
    $listNoScope = $srv->handle(mcpRequest('tools/list'), mcpHeaders('tools/list', null, (string) $noScope['raw']));
    check('tools/list menyembunyikan get_my_profile tanpa scope', !in_array(
        'get_my_profile',
        array_column($listNoScope['body']['result']['tools'] ?? [], 'name'),
        true
    ));

    $expired = McpTokenService::create($userId, 'expired client', ['profile:read'], 30);
    $createdTokenIds[] = (string) $expired['record']['id'];
    $pdo->prepare('UPDATE mcp_tokens SET expires_at = DATE_SUB(NOW(), INTERVAL 1 DAY) WHERE id = ?')
        ->execute([$expired['record']['id']]);
    check('PAT kedaluwarsa ditolak', McpTokenService::authenticate((string) $expired['raw']) === null);

    check('revoke token sendiri berhasil', McpTokenService::revoke($userId, (string) $record['id']) === true);
    check('PAT revoked ditolak', McpTokenService::authenticate($raw) === null);
    check('revoke token user lain ditolak', McpTokenService::revoke('00000000-0000-4000-8000-000000000099', (string) $noScope['record']['id']) === false);

    $jwtCall = $srv->handle(
        mcpRequest('tools/call', ['name' => 'get_my_profile', 'arguments' => new stdClass()]),
        mcpHeaders('tools/call', 'get_my_profile', 'aaa.bbb.ccc')
    );
    check('web JWT ditolak di /mcp', $jwtCall['httpStatus'] === 401);
} finally {
    foreach ($createdTokenIds as $tokenId) {
        $pdo->prepare('DELETE FROM mcp_audit_logs WHERE token_id = ?')->execute([$tokenId]);
        $pdo->prepare('DELETE FROM mcp_tokens WHERE id = ?')->execute([$tokenId]);
    }
    $pdo->prepare('DELETE FROM mcp_audit_logs WHERE user_id = ?')->execute([$userId]);
    $pdo->prepare('DELETE FROM profiles WHERE user_id = ?')->execute([$userId]);
    $pdo->prepare('DELETE FROM users WHERE id = ?')->execute([$userId]);
}

echo PHP_EOL . "Hasil: {$passed} passed, {$failed} failed" . PHP_EOL;
exit($failed === 0 ? 0 : 1);
