<?php

declare(strict_types=1);

/**
 * config/mcp.php
 * Config MCP dari environment.
 *
 * Default aman: MCP mati dan PAT mati. Token dev env Fase 0 hanya untuk
 * diagnostik non-production. PAT database Fase 1 dinyalakan terpisah
 * lewat MCP_PAT_ENABLED.
 *
 * OAuth 2.1 ikut MCP_ENABLED (kill switch MCP_OAUTH_ENABLED=0).
 * Issuer adalah origin authorization server, resource adalah URL
 * endpoint MCP yang jadi audience token, consent adalah halaman
 * frontend tempat user menyetujui koneksi.
 *
 * MCP_ALLOWED_ORIGINS adalah allowlist Origin browser tambahan
 * (dipisah koma) untuk endpoint MCP. Tanpa env ini pun loopback
 * selalu boleh, dan https://claude.ai boleh bila issuer/resource
 * adalah HTTPS publik (mode tunnel/production). Lihat guard origin
 * di mcp/McpServer.php.
 */

/** @return array<string, mixed> */
function mcpConfig(): array
{
    $bool = static function (string $key, bool $default = false): bool {
        $value = $_ENV[$key] ?? getenv($key);
        if ($value === false || $value === null || $value === '') {
            return $default;
        }
        return in_array(strtolower(trim((string)$value)), ['1', 'true', 'yes', 'on'], true);
    };

    $str = static function (string $key, string $default): string {
        $value = $_ENV[$key] ?? getenv($key);
        if ($value === false || $value === null || trim((string) $value) === '') {
            return $default;
        }
        return trim((string) $value);
    };

    $scopesRaw = array_key_exists('MCP_DEV_SCOPES', $_ENV)
        ? (string)$_ENV['MCP_DEV_SCOPES']
        : (getenv('MCP_DEV_SCOPES') === false ? 'mcp:dev' : (string)getenv('MCP_DEV_SCOPES'));
    $scopes = array_values(array_filter(array_map('trim', explode(',', $scopesRaw))));

    $issuerUrl = rtrim($str('MCP_ISSUER_URL', 'http://127.0.0.1:8000'), '/');
    $resourceUrl = rtrim($str('MCP_RESOURCE_URL', $issuerUrl . '/mcp'), '/');
    $consentUrl = rtrim($str('MCP_CONSENT_URL', 'http://localhost:3000/oauth/consent'), '/');

    $allowedOriginsRaw = $str('MCP_ALLOWED_ORIGINS', '');
    $allowedOrigins = $allowedOriginsRaw === ''
        ? []
        : array_values(array_filter(array_map(
            static fn (string $origin): string => rtrim(trim($origin), '/'),
            explode(',', $allowedOriginsRaw)
        )));

    return [
        'enabled' => $bool('MCP_ENABLED'),
        'pat_enabled' => $bool('MCP_PAT_ENABLED'),
        'oauth_enabled' => $bool('MCP_OAUTH_ENABLED', true),
        'write_enabled' => $bool('MCP_WRITE_ENABLED'),
        'sensitive_tools_enabled' => $bool('MCP_SENSITIVE_TOOLS_ENABLED'),
        'dev_token_hash' => (string)($_ENV['MCP_DEV_TOKEN_HASH'] ?? getenv('MCP_DEV_TOKEN_HASH') ?: ''),
        'dev_token_expires_at' => (int)($_ENV['MCP_DEV_TOKEN_EXPIRES_AT'] ?? getenv('MCP_DEV_TOKEN_EXPIRES_AT') ?: 0),
        'dev_scopes' => $scopes,
        'app_env' => (string)($_ENV['APP_ENV'] ?? getenv('APP_ENV') ?: 'production'),
        'issuer_url' => $issuerUrl,
        'resource_url' => $resourceUrl,
        'consent_url' => $consentUrl,
        'allowed_origins' => $allowedOrigins,
        // Cap keamanan P0. Nilai persis ada di McpSecurityService;
        // config ini yang dibaca controller untuk body dan timeout.
        'max_body_bytes' => 131072,
        'max_response_bytes' => 262144,
        'timeout_seconds' => 10,
        'confirmation_ttl_seconds' => 300,
    ];
}
