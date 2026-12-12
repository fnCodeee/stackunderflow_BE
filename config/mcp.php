<?php

declare(strict_types=1);

/**
 * config/mcp.php
 * Config MCP dari environment.
 *
 * Default aman: MCP mati dan PAT mati. Token dev env Fase 0 hanya untuk
 * diagnostik non-production. PAT database Fase 1 dinyalakan terpisah
 * lewat MCP_PAT_ENABLED. OAuth publik adalah fase berikutnya.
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

    $scopesRaw = array_key_exists('MCP_DEV_SCOPES', $_ENV)
        ? (string)$_ENV['MCP_DEV_SCOPES']
        : (getenv('MCP_DEV_SCOPES') === false ? 'mcp:dev' : (string)getenv('MCP_DEV_SCOPES'));
    $scopes = array_values(array_filter(array_map('trim', explode(',', $scopesRaw))));

    return [
        'enabled' => $bool('MCP_ENABLED'),
        'pat_enabled' => $bool('MCP_PAT_ENABLED'),
        'write_enabled' => $bool('MCP_WRITE_ENABLED'),
        'sensitive_tools_enabled' => $bool('MCP_SENSITIVE_TOOLS_ENABLED'),
        'dev_token_hash' => (string)($_ENV['MCP_DEV_TOKEN_HASH'] ?? getenv('MCP_DEV_TOKEN_HASH') ?: ''),
        'dev_token_expires_at' => (int)($_ENV['MCP_DEV_TOKEN_EXPIRES_AT'] ?? getenv('MCP_DEV_TOKEN_EXPIRES_AT') ?: 0),
        'dev_scopes' => $scopes,
        'app_env' => (string)($_ENV['APP_ENV'] ?? getenv('APP_ENV') ?: 'production'),
        'resource_url' => (string)($_ENV['MCP_RESOURCE_URL'] ?? getenv('MCP_RESOURCE_URL') ?: 'http://127.0.0.1:8000/mcp'),
    ];
}
