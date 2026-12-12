<?php

declare(strict_types=1);

/**
 * services/McpTokenService.php
 * Personal access token MCP untuk dev/developer.
 *
 * Token berbentuk opaque: uf_mcp_ + 64 hex dari random_bytes(32).
 * Database hanya menyimpan hash SHA-256. Token mentah dikembalikan
 * sekali saat create dan tidak pernah ditulis ke log.
 *
 * Token MCP bukan JWT login web. JWT web tidak diawali uf_mcp_ dan
 * hash-nya tidak ada di mcp_tokens, jadi selalu ditolak di sini.
 */

require_once BASE_PATH . '/config/database.php';

final class McpTokenService
{
    public const PREFIX = 'uf_mcp_';
    public const ALLOWED_SCOPES = [
        'profile:read', 'collab:read', 'tasks:read',
        'tasks:write', 'collab:write', 'posts:write',
        'applications:write', 'applicants:read',
    ];
    public const MAX_DAYS = 90;

    /**
     * Buat PAT baru untuk user.
     *
     * @param array<int, string> $scopes
     * @return array{raw: string, record: array<string, mixed>}
     */
    public static function create(string $userId, string $name, array $scopes, int $expiresInDays): array
    {
        $scopes = self::normalizeScopes($scopes);
        $days = max(1, min(self::MAX_DAYS, $expiresInDays));
        $raw = self::PREFIX . bin2hex(random_bytes(32));
        $id = self::newUuid();
        $expiresAt = date('Y-m-d H:i:s', time() + ($days * 86400));

        $stmt = getDB()->prepare(
            'INSERT INTO mcp_tokens
                (id, user_id, name, client_name, token_hash, token_prefix, scopes, expires_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?)'
        );
        $stmt->execute([
            $id,
            $userId,
            $name,
            $name,
            hash('sha256', $raw),
            substr($raw, 0, 15),
            json_encode($scopes, JSON_UNESCAPED_SLASHES),
            $expiresAt,
        ]);

        $record = self::findOwned($userId, $id);
        if ($record === null) {
            throw new RuntimeException('Token MCP gagal dibuat.');
        }

        return ['raw' => $raw, 'record' => $record];
    }

    /**
     * Daftar metadata token milik user. Tanpa hash, tanpa token mentah.
     *
     * @return array<int, array<string, mixed>>
     */
    public static function listForUser(string $userId): array
    {
        $stmt = getDB()->prepare(
            'SELECT id, user_id, name, client_name, token_prefix, scopes,
                    expires_at, last_used_at, revoked_at, created_at, updated_at
             FROM mcp_tokens
             WHERE user_id = ?
             ORDER BY created_at DESC'
        );
        $stmt->execute([$userId]);
        $rows = $stmt->fetchAll();
        return array_map(static fn (array $row): array => self::metadata($row), is_array($rows) ? $rows : []);
    }

    /** @return array<string, mixed>|null */
    public static function findOwned(string $userId, string $tokenId): ?array
    {
        $stmt = getDB()->prepare(
            'SELECT id, user_id, name, client_name, token_prefix, scopes,
                    expires_at, last_used_at, revoked_at, created_at, updated_at
             FROM mcp_tokens
             WHERE id = ? AND user_id = ?
             LIMIT 1'
        );
        $stmt->execute([$tokenId, $userId]);
        $row = $stmt->fetch();
        return $row ? self::metadata($row) : null;
    }

    /**
     * Cabut token milik user. Idempotent untuk token yang sudah revoked.
     * Mengembalikan false bila token tidak ada atau bukan milik user.
     */
    public static function revoke(string $userId, string $tokenId): bool
    {
        if (self::findOwned($userId, $tokenId) === null) {
            return false;
        }
        $stmt = getDB()->prepare(
            'UPDATE mcp_tokens SET revoked_at = COALESCE(revoked_at, NOW()) WHERE id = ? AND user_id = ?'
        );
        $stmt->execute([$tokenId, $userId]);
        return true;
    }

    /**
     * Validasi PAT dari header Authorization endpoint MCP.
     * Mengembalikan context auth atau null bila tidak valid, kedaluwarsa,
     * revoked, user tidak aktif, atau user suspended.
     *
     * @return array{user_id: string, token_id: string, client_name: string, scopes: array<int, string>}|null
     */
    public static function authenticate(string $raw): ?array
    {
        $raw = trim($raw);
        if (!str_starts_with($raw, self::PREFIX) || strlen($raw) < 40) {
            return null;
        }

        $hash = hash('sha256', $raw);
        $stmt = getDB()->prepare(
            'SELECT t.id, t.user_id, t.name, t.client_name, t.token_hash, t.scopes,
                    t.expires_at, t.revoked_at,
                    u.is_active, u.account_status
             FROM mcp_tokens t
             JOIN users u ON u.id = t.user_id
             WHERE t.token_hash = ?
             LIMIT 1'
        );
        $stmt->execute([$hash]);
        $row = $stmt->fetch();
        if (!$row || !hash_equals((string) $row['token_hash'], $hash)) {
            return null;
        }
        if (!empty($row['revoked_at'])) {
            return null;
        }
        if (strtotime((string) $row['expires_at']) < time()) {
            return null;
        }
        if ((int) ($row['is_active'] ?? 1) !== 1 || ($row['account_status'] ?? 'active') === 'suspended') {
            return null;
        }

        getDB()->prepare('UPDATE mcp_tokens SET last_used_at = NOW() WHERE id = ?')
            ->execute([(string) $row['id']]);

        return [
            'user_id' => (string) $row['user_id'],
            'token_id' => (string) $row['id'],
            'client_name' => (string) ($row['client_name'] ?: $row['name']),
            'scopes' => self::decodeScopes((string) $row['scopes']),
        ];
    }

    /**
     * Scope hanya boleh dari allowlist yang sudah dibuka. Scope asing dibuang di
     * service, dan controller menolak request yang memintanya.
     *
     * @param array<int, mixed> $scopes
     * @return array<int, string>
     */
    public static function normalizeScopes(array $scopes): array
    {
        $clean = [];
        foreach ($scopes as $scope) {
            if (is_string($scope) && in_array($scope, self::ALLOWED_SCOPES, true) && !in_array($scope, $clean, true)) {
                $clean[] = $scope;
            }
        }
        return $clean;
    }

    /** @return array<int, string> */
    public static function decodeScopes(string $json): array
    {
        $decoded = json_decode($json, true);
        if (!is_array($decoded)) {
            return [];
        }
        return self::normalizeScopes($decoded);
    }

    /** @param array<string, mixed> $row @return array<string, mixed> */
    private static function metadata(array $row): array
    {
        $revoked = !empty($row['revoked_at']);
        $expired = strtotime((string) $row['expires_at']) < time();
        return [
            'id' => (string) $row['id'],
            'name' => (string) $row['name'],
            'client_name' => $row['client_name'] !== null ? (string) $row['client_name'] : null,
            'token_prefix' => (string) $row['token_prefix'],
            'scopes' => self::decodeScopes((string) $row['scopes']),
            'expires_at' => (string) $row['expires_at'],
            'last_used_at' => $row['last_used_at'] !== null ? (string) $row['last_used_at'] : null,
            'revoked_at' => $row['revoked_at'] !== null ? (string) $row['revoked_at'] : null,
            'created_at' => (string) $row['created_at'],
            'updated_at' => (string) $row['updated_at'],
            'status' => $revoked ? 'revoked' : ($expired ? 'expired' : 'active'),
        ];
    }

    public static function newUuid(): string
    {
        $data = random_bytes(16);
        $data[6] = chr(ord($data[6]) & 0x0f | 0x40);
        $data[8] = chr(ord($data[8]) & 0x3f | 0x80);
        return vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split(bin2hex($data), 4));
    }
}
