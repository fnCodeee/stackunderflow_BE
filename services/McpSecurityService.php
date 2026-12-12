<?php

declare(strict_types=1);

/**
 * services/McpSecurityService.php
 * Kontrol keamanan MCP P0 yang butuh database: rate limit fixed
 * window per menit, quota harian write khusus MCP, dan confirmation
 * token sekali pakai yang diterbitkan server saat preview.
 *
 * Semua hit rate limit adalah upsert atomik per bucket dalam satu
 * transaksi, jadi request paralel tidak bisa lolos berbarengan.
 * Panggilan yang ditolak tetap terhitung; itu memang disengaja,
 * supaya retry agresif tidak membuka celah. Kegagalan database
 * dilempar ke pemanggil: McpServer fail-closed untuk tool call.
 *
 * Semua datetime yang disimpan service ini UTC, dan perbandingan
 * expiry di SQL memakai UTC_TIMESTAMP(), jadi zona waktu PHP dan
 * MySQL yang berbeda tidak menggeser masa berlaku token. Hari
 * quota adalah hari UTC.
 *
 * Quota harian memakai pola reservasi: slot diambil sebelum write
 * jalan dan dilepas lagi bila write gagal, hasil replay idempotent,
 * atau ternyata tidak ada mutasi (skill sudah ada, role tidak
 * berubah). Jadi yang terhitung hanya write terkonfirmasi yang
 * benar-benar sukses, dan replay tidak menghitung dua kali.
 *
 * Confirmation token mentah hanya dikembalikan sekali pada preview.
 * Database menyimpan hash SHA-256 plus ikatan user, client, tool,
 * idempotency_key, dan hash argumen persis. Konsumsi adalah satu
 * UPDATE bersyarat, jadi token yang sama tidak bisa dipakai dua
 * kali untuk eksekusi baru.
 */

if (defined('BASE_PATH')) {
    require_once BASE_PATH . '/config/database.php';
}

final class McpSecurityService
{
    /** Limit per menit per scope bucket. */
    public const RATE_LIMITS = [
        'ip' => 120,
        'unauthenticated_ip' => 30,
        'user' => 60,
        'client' => 60,
        'tool_read' => 60,
        'tool_applicants' => 20,
        'tool_write_preview' => 20,
        'tool_write_confirm' => 10,
    ];

    /** Quota write MCP terkonfirmasi per user per hari. */
    public const DAILY_QUOTAS = [
        'create_post' => 10,
        'create_collaboration' => 5,
        'apply_to_collaboration' => 20,
        'create_task' => 50,
        'update_task' => 100,
        'complete_task' => 100,
        'reopen_task' => 50,
        'set_planner_member_role' => 20,
        'create_skill' => 20,
    ];

    public const CONFIRMATION_TTL_SECONDS = 300;
    public const MAX_BODY_BYTES = 131072;
    public const MAX_RESPONSE_BYTES = 262144;
    public const TIMEOUT_SECONDS = 10;

    /**
     * Route pengelolaan PAT hanya hidup saat MCP dan PAT menyala di
     * luar production. Di production route ini menjawab 404, seolah
     * tidak ada, walaupun flag PAT terlanjur menyala.
     *
     * @param array<string, mixed> $config
     */
    public static function patRoutesAllowed(array $config): bool
    {
        return !empty($config['enabled'])
            && !empty($config['pat_enabled'])
            && in_array(strtolower(trim((string) ($config['app_env'] ?? 'production'))), ['development', 'dev', 'local', 'test', 'testing'], true);
    }

    /**
     * Identitas client untuk rate limit dan ikatan confirmation
     * token: OAuth client_id, id PAT, atau token dev.
     *
     * @param array<string, mixed>|null $auth
     */
    public static function clientKey(?array $auth): string
    {
        $kind = (string) ($auth['kind'] ?? '');
        if ($kind === 'oauth') {
            $clientId = trim((string) ($auth['client_id'] ?? ''));
            if ($clientId !== '') {
                return 'oauth:' . $clientId;
            }
            $oauthTokenId = trim((string) ($auth['oauth_token_id'] ?? ''));
            return 'oauth-token:' . ($oauthTokenId !== '' ? $oauthTokenId : 'unknown');
        }
        if ($kind === 'pat') {
            $tokenId = trim((string) ($auth['token_id'] ?? ''));
            return 'pat:' . ($tokenId !== '' ? $tokenId : 'unknown');
        }
        if ($kind === 'dev') {
            return 'dev';
        }
        return 'unknown';
    }

    /**
     * Hash argumen ternormalisasi untuk idempotency dan ikatan
     * confirmation token. confirm dan confirmation_token sendiri
     * tidak ikut, jadi preview dan confirm atas argumen yang sama
     * menghasilkan hash yang sama.
     *
     * @param array<string, mixed> $args
     */
    public static function argsHash(array $args): string
    {
        unset($args['confirm'], $args['confirmation_token']);
        $json = json_encode(
            self::sortRecursive($args),
            JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES
        );
        return hash('sha256', (string) $json);
    }

    private static function sortRecursive(mixed $value): mixed
    {
        if (!is_array($value)) {
            return $value;
        }
        if (!array_is_list($value)) {
            ksort($value);
        }
        return array_map(static fn (mixed $item): mixed => self::sortRecursive($item), $value);
    }

    /**
     * Catat satu hit untuk setiap bucket. Mengembalikan detik
     * Retry-After bila ada bucket yang melewati limit, atau null
     * bila semua lolos. Melempar bila database tidak bisa diakses;
     * pemanggil yang memutuskan fail-closed.
     *
     * @param array<int, array{scope: string, key: string, limit: int}> $buckets
     */
    public static function hitRateLimits(array $buckets, ?int $now = null): ?int
    {
        if ($buckets === []) {
            return null;
        }
        $now = $now ?? time();
        $windowStart = $now - ($now % 60);
        $retryAfter = null;
        $pdo = getDB();
        $pdo->beginTransaction();
        try {
            $upsert = $pdo->prepare(
                'INSERT INTO mcp_rate_limits (bucket_hash, scope, window_start, hit_count, expires_at)
                 VALUES (?, ?, ?, 1, ?)
                 ON DUPLICATE KEY UPDATE hit_count = hit_count + 1'
            );
            $read = $pdo->prepare(
                'SELECT hit_count FROM mcp_rate_limits
                 WHERE bucket_hash = ? AND window_start = ? LIMIT 1'
            );
            foreach ($buckets as $bucket) {
                $bucketHash = hash('sha256', $bucket['scope'] . "\n" . $bucket['key']);
                $upsert->execute([
                    $bucketHash,
                    $bucket['scope'],
                    $windowStart,
                    gmdate('Y-m-d H:i:s', $windowStart + 180),
                ]);
                $read->execute([$bucketHash, $windowStart]);
                $count = (int) $read->fetchColumn();
                if ($count > (int) $bucket['limit']) {
                    $retryAfter = max(1, $windowStart + 60 - $now);
                }
            }
            // Bersihkan window lama sekalian, dibatasi supaya tidak
            // jadi delete besar di jalur request.
            if (random_int(1, 100) === 1) {
                $pdo->prepare(
                    'DELETE FROM mcp_rate_limits WHERE expires_at < ? LIMIT 500'
                )->execute([gmdate('Y-m-d H:i:s', $now)]);
            }
            $pdo->commit();
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            throw $e;
        }
        return $retryAfter;
    }

    /**
     * Terbitkan confirmation token untuk satu preview. Token mentah
     * dikembalikan sekali; database hanya menyimpan hash-nya.
     *
     * @return array{confirmation_token: string, expires_in: int}
     */
    public static function issueConfirmation(
        string $userId,
        string $clientKey,
        string $tool,
        string $idempotencyKey,
        string $argsHash
    ): array {
        $raw = 'uf_confirm_' . bin2hex(random_bytes(32));
        $pdo = getDB();
        // Token kedaluwarsa dan yang sudah lama terkonsumsi tidak
        // perlu disimpan. Replay idempotent hanya butuh baris yang
        // masih dalam masa berlaku wajar, jadi beri tenggang sehari.
        $pdo->prepare(
            'DELETE FROM mcp_confirmation_tokens WHERE expires_at < ? LIMIT 500'
        )->execute([gmdate('Y-m-d H:i:s', time() - 86400)]);
        $pdo->prepare(
            'INSERT INTO mcp_confirmation_tokens
                (id, user_id, client_key, tool_name, idempotency_key, args_hash, token_hash, expires_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?)'
        )->execute([
            self::newUuid(),
            $userId,
            $clientKey,
            $tool,
            $idempotencyKey,
            $argsHash,
            hash('sha256', $raw),
            gmdate('Y-m-d H:i:s', time() + self::CONFIRMATION_TTL_SECONDS),
        ]);
        $issued = ['expires_in' => self::CONFIRMATION_TTL_SECONDS];
        $issued['confirmation_token'] = $raw;
        return $issued;
    }

    /**
     * Konsumsi token sekali pakai. True hanya bila token ada, belum
     * terkonsumsi, belum kedaluwarsa, dan ikatannya persis sama.
     */
    public static function consumeConfirmation(
        string $raw,
        string $userId,
        string $clientKey,
        string $tool,
        string $idempotencyKey,
        string $argsHash
    ): bool {
        $stmt = getDB()->prepare(
            'UPDATE mcp_confirmation_tokens
             SET consumed_at = UTC_TIMESTAMP()
             WHERE token_hash = ? AND user_id = ? AND client_key = ?
               AND tool_name = ? AND idempotency_key = ? AND args_hash = ?
               AND consumed_at IS NULL AND expires_at > UTC_TIMESTAMP()'
        );
        $stmt->execute([
            hash('sha256', $raw), $userId, $clientKey, $tool, $idempotencyKey, $argsHash,
        ]);
        return $stmt->rowCount() === 1;
    }

    /**
     * Cek ikatan token untuk replay idempotent: hasil yang sudah
     * tersimpan hanya boleh dikembalikan lagi bila pemanggil membawa
     * token yang memang diterbitkan untuk argumen persis itu. Token
     * yang belum terkonsumsi (preview ulang) dikonsumsi di sini;
     * token yang sudah terkonsumsi untuk eksekusi aslinya diterima
     * sebagai retry yang sama, tanpa mutasi baru.
     */
    public static function confirmationMatchesForReplay(
        string $raw,
        string $userId,
        string $clientKey,
        string $tool,
        string $idempotencyKey,
        string $argsHash
    ): bool {
        $stmt = getDB()->prepare(
            'SELECT consumed_at, expires_at FROM mcp_confirmation_tokens
             WHERE token_hash = ? AND user_id = ? AND client_key = ?
               AND tool_name = ? AND idempotency_key = ? AND args_hash = ?
             LIMIT 1'
        );
        $stmt->execute([
            hash('sha256', $raw), $userId, $clientKey, $tool, $idempotencyKey, $argsHash,
        ]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!is_array($row)) {
            return false;
        }
        if (strtotime((string) $row['expires_at'] . ' UTC') <= time()) {
            return false;
        }
        if ($row['consumed_at'] !== null) {
            return true;
        }
        if (false) {
            return false;
        }
        return self::consumeConfirmation($raw, $userId, $clientKey, $tool, $idempotencyKey, $argsHash);
    }

    /**
     * Ambil satu slot quota harian sebelum write jalan.
     * Mengembalikan null bila slot didapat, atau detik sampai tengah
     * malam bila quota hari ini habis. Tanggal reservasi dikembalikan
     * lewat $quotaDate supaya pelepasan menunjuk baris yang sama
     * walaupun eksekusi melewati tengah malam.
     */
    public static function reserveDailyQuota(string $userId, string $tool, ?string &$quotaDate = null): ?int
    {
        $limit = self::DAILY_QUOTAS[$tool] ?? null;
        $quotaDate = gmdate('Y-m-d');
        if ($limit === null) {
            return null;
        }
        $pdo = getDB();
        $pdo->beginTransaction();
        try {
            $pdo->prepare(
                'INSERT IGNORE INTO mcp_daily_quotas (user_id, tool_name, quota_date, used_count)
                 VALUES (?, ?, ?, 0)'
            )->execute([$userId, $tool, $quotaDate]);
            $stmt = $pdo->prepare(
                'SELECT used_count FROM mcp_daily_quotas
                 WHERE user_id = ? AND tool_name = ? AND quota_date = ?
                 LIMIT 1 FOR UPDATE'
            );
            $stmt->execute([$userId, $tool, $quotaDate]);
            $used = (int) $stmt->fetchColumn();
            if ($used >= $limit) {
                $pdo->rollBack();
                $midnightUtc = (int) strtotime(gmdate('Y-m-d') . ' UTC') + 86400;
                return max(1, $midnightUtc - time());
            }
            $pdo->prepare(
                'UPDATE mcp_daily_quotas SET used_count = used_count + 1
                 WHERE user_id = ? AND tool_name = ? AND quota_date = ?'
            )->execute([$userId, $tool, $quotaDate]);
            $pdo->commit();
            return null;
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            throw $e;
        }
    }

    /** Lepas slot quota yang ternyata tidak jadi write sukses. */
    public static function releaseDailyQuota(string $userId, string $tool, string $quotaDate): void
    {
        try {
            getDB()->prepare(
                'UPDATE mcp_daily_quotas
                 SET used_count = GREATEST(used_count - 1, 0)
                 WHERE user_id = ? AND tool_name = ? AND quota_date = ?'
            )->execute([$userId, $tool, $quotaDate]);
        } catch (Throwable $e) {
            // Pelepasan gagal hanya membuat quota hari ini lebih
            // ketat, bukan membuka celah. Catat saja.
            error_log('[MCP QUOTA RELEASE] ' . $e->getMessage());
        }
    }

    private static function newUuid(): string
    {
        $data = random_bytes(16);
        $data[6] = chr(ord($data[6]) & 0x0f | 0x40);
        $data[8] = chr(ord($data[8]) & 0x3f | 0x80);
        return vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split(bin2hex($data), 4));
    }
}
