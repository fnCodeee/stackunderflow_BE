<?php

/**
 * models/ZoneModel.php
 * ─────────────────────────────────────────────────────────────────────────────
 * ZONE MODEL (Data Access Layer)
 *
 * Tabel `zone` adalah Zone (ruang diskusi) dalam sebuah Circle
 * ("announcements" owner-only, "general" untuk semua anggota diterima).
 *
 * Permission pengiriman pesan per Zone disimpan pada kolom
 * `member_can_post`:
 *   - false → hanya owner collaboration yang dapat mengirim (announcements)
 *   - true  → owner + seluruh accepted member dapat mengirim (general)
 *
 * Membawa mekanisme default-zone yang idempotent:
 *   - ensureDefaultZones() menanamkan kedua zone bawaan untuk sebuah
 *     circle hanya jika belum ada (INSERT ... WHERE NOT EXISTS), sehingga
 *     memanggil berulang kali TIDAK membuat duplikat.
 * ─────────────────────────────────────────────────────────────────────────────
 */

declare(strict_types=1);

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/models/CircleModel.php';

class ZoneModel
{
    /**
     * Nama default zone per Circle (sesuai kontrak desain Circle→Zone).
     * announcements → owner-only; general → semua anggota.
     */
    public const DEFAULT_ZONES = [
        ['title' => 'announcements', 'member_can_post' => false],
        ['title' => 'general', 'member_can_post' => true],
    ];

    /**
     * Ambil semua zone milik sebuah circle.
     *
     * @param  string $circleId
     * @param  PDO|null $pdo
     * @return array<int, array<string, mixed>>
     */
    public static function findByCircleId(string $circleId, ?PDO $pdo = null): array
    {
        $db = $pdo ?? getDB();
        $stmt = $db->prepare(
            "SELECT id, circle_id, title, member_can_post, timestamp
             FROM zone WHERE circle_id = :circle_id
             ORDER BY timestamp ASC, title ASC"
        );
        $stmt->execute([':circle_id' => $circleId]);

        return $stmt->fetchAll();
    }

    /**
     * Pastikan sebuah circle memiliki kedua zone default.
     * Idempotent: hanya membuat zone yang memang belum ada.
     * Dapat dipanggil di dalam transaksi (menerima $pdo bertransaksi).
     *
     * @param  string $circleId
     * @param  PDO|null $pdo
     * @return array<int, array<string, mixed>> Daftar zone setelah operasi
     */
    public static function ensureDefaultZones(string $circleId, ?PDO $pdo = null): array
    {
        $db = $pdo ?? getDB();
        $stmt = $db->prepare(
            "INSERT INTO zone (id, circle_id, title, member_can_post)
             SELECT UUID(), :circle_id, :title, :allow
             WHERE NOT EXISTS (
                 SELECT 1 FROM zone
                 WHERE circle_id = :circle_id2 AND title = :title2
             )"
        );

        foreach (self::DEFAULT_ZONES as $zone) {
            $stmt->execute([
                ':circle_id'   => $circleId,
                ':title'       => $zone['title'],
                ':allow'       => $zone['member_can_post'] ? 1 : 0,
                ':circle_id2'  => $circleId,
                ':title2'      => $zone['title'],
            ]);
        }

        return self::findByCircleId($circleId, $db);
    }

    /**
     * Ambil sebuah zone berdasarkan ID.
     *
     * @param  string $zoneId
     * @param  PDO|null $pdo
     * @return array<string, mixed>|null
     */
    public static function findById(string $zoneId, ?PDO $pdo = null): ?array
    {
        $db = $pdo ?? getDB();
        $stmt = $db->prepare(
            "SELECT id, circle_id, title, member_can_post, timestamp
             FROM zone WHERE id = :zone_id LIMIT 1"
        );
        $stmt->execute([':zone_id' => $zoneId]);
        $row = $stmt->fetch();

        return $row ?: null;
    }

    /**
     * Validasi bahwa sebuah zone benar-benar milik circle tertentu.
     * Digunakan agar zone tidak dapat diakses melalui circle ID yang salah.
     *
     * @param  string $zoneId
     * @param  string $circleId
     * @param  PDO|null $pdo
     * @return bool
     */
    public static function zoneBelongsToCircle(string $zoneId, string $circleId, ?PDO $pdo = null): bool
    {
        $db = $pdo ?? getDB();
        $stmt = $db->prepare(
            "SELECT 1 FROM zone WHERE id = :zone_id AND circle_id = :circle_id LIMIT 1"
        );
        $stmt->execute([':zone_id' => $zoneId, ':circle_id' => $circleId]);

        return (bool)$stmt->fetch();
    }
}
