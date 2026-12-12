<?php

/**
 * config/cors.php
 * ─────────────────────────────────────────────────────────────────────────────
 * CORS HANDLER – Cross-Origin Resource Sharing (audit P0, 2026-11-14)
 *
 * Origin TIDAK lagi "*". Kebijakan ada di utils/CorsPolicy.php:
 * development (APP_ENV bukan production) mengizinkan localhost,
 * 127.0.0.1, ::1, IPv4 private LAN port berapa pun, tunnel MCP dev,
 * dan claude.ai, supaya ganti WiFi/IP tidak perlu edit allowlist.
 * Production hanya origin persis di env CORS_ALLOWED_ORIGINS.
 *
 * Cara kerja:
 *  1. Bila header Origin cocok dengan allowlist, balas origin itu
 *     persis (plus Vary: Origin).
 *  2. Request OPTIONS (preflight) dijawab 200 dan berhenti di sini.
 *
 * Pengecualian: path MCP, discovery OAuth, dan endpoint protokol
 * OAuth mengikuti kebijakan origin MCP (mcp/McpServer.php), bukan
 * allowlist frontend. Loopback selalu boleh, https://claude.ai
 * boleh saat issuer/resource MCP adalah HTTPS publik (tunnel) atau
 * disebut di MCP_ALLOWED_ORIGINS, origin lain ditolak. Preflight
 * origin yang ditolak dijawab 403 tanpa Access-Control-Allow-Origin.
 * ─────────────────────────────────────────────────────────────────────────────
 */

declare(strict_types=1);

// ── Path MCP/discovery/OAuth: kebijakan origin MCP ───────────────────────────
$mcpCorsBasePath = defined('BASE_PATH') ? BASE_PATH : dirname(__DIR__);
$mcpCorsPath = (string) (parse_url((string) ($_SERVER['REQUEST_URI'] ?? '/'), PHP_URL_PATH) ?: '/');
require_once $mcpCorsBasePath . '/mcp/McpServer.php';
if (McpServer::isMcpCorsPath($mcpCorsPath)) {
    require_once $mcpCorsBasePath . '/config/mcp.php';
    $mcpCorsOrigin = trim((string) ($_SERVER['HTTP_ORIGIN'] ?? ''));
    if (($_SERVER['REQUEST_METHOD'] ?? '') === 'OPTIONS') {
        $mcpPreflight = McpServer::corsPreflight($mcpCorsPath, $mcpCorsOrigin, mcpConfig());
        http_response_code($mcpPreflight['httpStatus'] ?? 200);
        foreach (($mcpPreflight['headers'] ?? []) as $mcpHeaderName => $mcpHeaderValue) {
            header($mcpHeaderName . ': ' . $mcpHeaderValue);
        }
        exit();
    }
    foreach (McpServer::corsResponseHeaders($mcpCorsOrigin, mcpConfig()) as $mcpHeaderName => $mcpHeaderValue) {
        header($mcpHeaderName . ': ' . $mcpHeaderValue);
    }
    return;
}

require_once $mcpCorsBasePath . '/utils/CorsPolicy.php';

$rawOrigins = trim((string) ($_ENV['CORS_ALLOWED_ORIGINS'] ?? ''));
if ($rawOrigins === '') {
    $rawOrigins = trim((string) (getenv('CORS_ALLOWED_ORIGINS') ?: ''));
}
$allowedOrigins = $rawOrigins !== ''
    ? array_values(array_filter(array_map('trim', explode(',', $rawOrigins))))
    : [];

$appEnv = trim((string) ($_ENV['APP_ENV'] ?? getenv('APP_ENV') ?: 'production'));
$requestOrigin = (string) ($_SERVER['HTTP_ORIGIN'] ?? '');
if ($requestOrigin !== '' && CorsPolicy::isAllowedOrigin($requestOrigin, $appEnv, $allowedOrigins)) {
    header('Access-Control-Allow-Origin: ' . $requestOrigin);
    header('Vary: Origin');
}
header('Access-Control-Allow-Methods: GET, POST, PUT, PATCH, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With, MCP-Protocol-Version, Mcp-Method, Mcp-Name');
header('Access-Control-Max-Age: 86400'); // cache preflight 24 jam

// Handle OPTIONS preflight
if (($_SERVER['REQUEST_METHOD'] ?? '') === 'OPTIONS') {
    http_response_code(200);
    exit();
}
