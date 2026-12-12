<?php

declare(strict_types=1);

/**
 * scripts/test-cors-policy.php
 * Regression test kebijakan CORS dev vs production.
 *
 * Dev (APP_ENV != production): localhost, 127.0.0.1, ::1, dan IPv4
 * private LAN (10/8, 172.16/12, 192.168/16) port berapa pun boleh,
 * supaya ganti WiFi/IP tidak perlu edit allowlist lagi. Origin tunnel
 * MCP dan claude.ai juga boleh di dev.
 * Production: hanya allowlist env persis, private LAN ditolak.
 */

define('BASE_PATH', dirname(__DIR__));
require_once BASE_PATH . '/utils/CorsPolicy.php';

$passed = 0;
$failed = 0;
function check(string $name, bool $ok): void
{
    global $passed, $failed;
    if ($ok) {
        $passed++;
        echo "PASS {$name}\n";
    } else {
        $failed++;
        echo "FAIL {$name}\n";
    }
}

$dev = static fn(string $origin): bool => CorsPolicy::isAllowedOrigin($origin, 'development', []);
$prod = static fn(string $origin, array $allow = []): bool => CorsPolicy::isAllowedOrigin($origin, 'production', $allow);

// Dev: lokal + LAN private, port bebas.
check('dev localhost:3000', $dev('http://localhost:3000'));
check('dev 127.0.0.1:5173', $dev('http://127.0.0.1:5173'));
check('dev https localhost', $dev('https://localhost:3000'));
check('dev LAN 10.61.16.231:3000', $dev('http://10.61.16.231:3000'));
check('dev LAN 192.168.1.12:3000', $dev('http://192.168.1.12:3000'));
check('dev LAN 172.20.10.2:8080', $dev('http://172.20.10.2:8080'));
check('dev tunnel mcp', $dev('https://mcp-underflow.lorem.web.id'));
check('dev claude.ai', $dev('https://claude.ai'));

// Dev: publik dan bentuk rusak tetap ditolak.
check('dev public ip ditolak', !$dev('http://8.8.8.8:3000'));
check('dev 172.32 bukan private', !$dev('http://172.32.0.1:3000'));
check('dev domain asing ditolak', !$dev('https://evil.example.com'));
check('dev origin kosong ditolak', !$dev(''));
check('dev origin dengan path ditolak', !$dev('http://localhost:3000/path'));
check('dev skema ftp ditolak', !$dev('ftp://localhost:3000'));
check('dev userinfo ditolak', !$dev('http://user@localhost:3000'));

// Production: allowlist persis saja.
check('prod allowlist cocok', $prod('https://underflow-pi.vercel.app', ['https://underflow-pi.vercel.app']));
check('prod LAN ditolak walau private', !$prod('http://192.168.1.12:3000', ['https://underflow-pi.vercel.app']));
check('prod localhost ditolak tanpa allowlist', !$prod('http://localhost:3000'));
check('prod claude ditolak tanpa allowlist', !$prod('https://claude.ai'));
check('prod tunnel hanya bila allowlist', $prod('https://mcp-underflow.lorem.web.id', ['https://mcp-underflow.lorem.web.id']));

// Allowlist env tetap dihormati di dev untuk domain khusus.
check('dev allowlist khusus', CorsPolicy::isAllowedOrigin('https://staging.example.com', 'development', ['https://staging.example.com']));

// Guard Origin MCP selaras: LAN boleh di dev, ditolak di production,
// aturan claude.ai mode tunnel dari fix sebelumnya tidak berubah.
require_once BASE_PATH . '/mcp/McpServer.php';
$mcpDev = ['app_env' => 'development', 'issuer_url' => 'http://127.0.0.1:8000', 'resource_url' => 'http://127.0.0.1:8000/mcp', 'allowed_origins' => []];
$mcpProd = array_merge($mcpDev, ['app_env' => 'production']);
check('mcp dev LAN boleh', McpServer::originAllowed('http://10.61.16.231:3000', $mcpDev));
check('mcp dev tunnel boleh', McpServer::originAllowed('https://mcp-underflow.lorem.web.id', $mcpDev));
check('mcp prod LAN ditolak', !McpServer::originAllowed('http://10.61.16.231:3000', $mcpProd));
check('mcp dev claude lokal tetap ditolak', !McpServer::originAllowed('https://claude.ai', $mcpDev));

echo "\n{$passed} passed, {$failed} failed\n";
exit($failed === 0 ? 0 : 1);
