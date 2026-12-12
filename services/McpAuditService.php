<?php

declare(strict_types=1);

/**
 * services/McpAuditService.php
 * Audit pemanggilan tool MCP.
 *
 * Hanya metadata: user, token, client, tool, scope, status, error code,
 * objek yang disentuh, hash IP, dan user agent terpotong. Payload tool,
 * isi profile, pesan, dan token tidak pernah ditulis.
 *
 * token_id khusus PAT (foreign key ke mcp_tokens). Panggilan OAuth
 * dicatat lewat oauth_client_id, oauth_token_id, dan auth_kind.
 *
 * Gagal audit tidak boleh menggagalkan tool call, jadi error dicatat
 * ke log server dan ditelan di sini.
 */

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/services/McpTokenService.php';

final class McpAuditService
{
    /** @param array<string, mixed> $entry */
    public static function log(array $entry): void
    {
        $scopes = $entry['scopes'] ?? [];
        $ip = trim((string) ($entry['ip'] ?? ''));
        $values = [
            McpTokenService::newUuid(),
            self::nullableString($entry['user_id'] ?? null),
            self::nullableString($entry['token_id'] ?? null),
            self::capNullable($entry['client_name'] ?? null, 120),
            self::cap((string) ($entry['tool_name'] ?? 'unknown'), 80),
            is_array($scopes) ? json_encode(array_values($scopes), JSON_UNESCAPED_SLASHES) : null,
            self::cap((string) ($entry['status'] ?? 'failure'), 20),
            self::capNullable($entry['error_code'] ?? null, 80),
            self::capNullable($entry['object_type'] ?? null, 80),
            self::capNullable($entry['object_id'] ?? null, 120),
            $ip !== '' ? hash('sha256', $ip) : null,
            self::capNullable($entry['user_agent'] ?? null, 255),
        ];
        try {
            $stmt = getDB()->prepare(
                'INSERT INTO mcp_audit_logs
                    (id, user_id, token_id, client_name, tool_name, scopes, status,
                     error_code, object_type, object_id, ip_hash, user_agent,
                     oauth_client_id, oauth_token_id, auth_kind)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
            );
            $stmt->execute([
                ...$values,
                self::capNullable($entry['oauth_client_id'] ?? null, 512),
                self::nullableString($entry['oauth_token_id'] ?? null),
                self::capNullable($entry['auth_kind'] ?? null, 16),
            ]);
        } catch (Throwable $e) {
            // Database yang belum menjalankan migration OAuth belum
            // punya kolom audit baru; audit lama tetap ditulis.
            try {
                $stmt = getDB()->prepare(
                    'INSERT INTO mcp_audit_logs
                        (id, user_id, token_id, client_name, tool_name, scopes, status,
                         error_code, object_type, object_id, ip_hash, user_agent)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
                );
                $stmt->execute($values);
            } catch (Throwable $fallbackError) {
                error_log('[MCP AUDIT] ' . $fallbackError->getMessage());
            }
        }
    }

    private static function nullableString(mixed $value): ?string
    {
        return is_string($value) && $value !== '' ? $value : null;
    }

    private static function capNullable(mixed $value, int $max): ?string
    {
        $string = self::nullableString(is_string($value) ? $value : null);
        return $string === null ? null : self::cap($string, $max);
    }

    private static function cap(string $value, int $max): string
    {
        return mb_strlen($value) > $max ? mb_substr($value, 0, $max) : $value;
    }
}
