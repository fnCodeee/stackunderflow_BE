<?php

/**
 * models/ZoneMessageModel.php
 * ─────────────────────────────────────────────────────────────────────────────
 * ZONE MESSAGE MODEL (Data Access Layer)
 *
 * Bertanggung jawab terhadap operasi READ untuk tabel `zone_messages`
 * menggunakan PDO Prepared Statements.
 *
 * Phase 2A — Message Retrieval:
 *   - listByZone(): ambil pesan sebuah zone dengan identitas author
 *     (JOIN users + profiles), pagination kursor deterministik berdasarkan
 *     pasangan (timestamp, id), dan konversi waktu ke ISO 8601 (WIB +07:00)
 *     yang konsisten dengan konvensi mapping Post di frontend.
 *
 * Konvensi: model mengembalikan hasil BAKU (timestamp MySQL asli, author
 * sebagai objek, limit/cursor mentah). Penyusunan payload akhir
 * (penamaan key, format ISO) dilakukan di controller agar konsisten
 * dengan gaya PostController (PostModel mengembalikan hasil baku).
 * ─────────────────────────────────────────────────────────────────────────────
 */

declare(strict_types=1);

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/models/ProfileModel.php';

class ZoneMessageModel
{
    /**
     * Ambil pesan sebuah zone, diurutkan terlama → terbaru
     * (timestamp ASC, id ASC), dengan kursor "before" untuk mengambil
     * halaman pesan yang lebih lama.
     *
     * Cara kerja kursor:
     *  - Jika $beforeId diberikan, kursor posisi (timestamp, id) diambil
     *    dari pesan tersebut, lalu query mengambil pesan-pesan yang
     *    LEBIH LAMA dari kursor, diurutkan DESC, diambil $limit baris,
     *    lalu di-reverse jadi ASC. Ini membuat pagination deterministik
     *    meskipun beberapa pesan berbagi timestamp yang sama.
     *  - Jika $beforeId kosong/NULL/invalid, diambil dari ujung terlama
     *    (tanpa filter kursor) — halaman pertama.
     *
     * @param  string      $zoneId   Zone tujuan
     * @param  int         $limit    Jumlah pesan per halaman
     * @param  string|null $beforeId ID pesan sebagai kursor, null = tanpa filter
     * @param  PDO|null    $pdo
     * @return array{
     *   messages: array<int, array{
     *     id: string,
     *     zone_id: string,
     *     message: string,
     *     timestamp: string,
     *     author: array{
     *       id: ?string,
     *       username: string,
     *       photo_profile_url: ?string
     *     }
     *   }>,
     *   hasMore: bool
     * }
     */
    public static function listByZone(string $zoneId, int $limit, ?string $beforeId, ?PDO $pdo = null): array
    {
        $db = $pdo ?? getDB();

        // ── 1. Tentukan kursor posisi (timestamp, id) dari $beforeId ────────
        $curTs = null;
        $curId = null;

        if ($beforeId !== null && $beforeId !== '') {
            $cursorStmt = $db->prepare(
                "SELECT timestamp, id FROM zone_messages
                 WHERE zone_id = ? AND id = ? LIMIT 1"
            );
            $cursorStmt->execute([$zoneId, $beforeId]);
            $cursor = $cursorStmt->fetch();

            // Kursor yang tidak valid / tidak milik zone ini diperlakukan
            // sebagai "tanpa filter" (aman, tidak error).
            if (is_array($cursor)) {
                $curTs = $cursor['timestamp'];
                $curId = $cursor['id'];
            }
        }

        // ── 2. Ambil halaman + identitas author ──────────────────────────────
        // Semua parameter bersifat positional (?) — PDO/MySQL tidak
        // mengizinkan campuran named dan positional dalam satu eksekusi
        // (SQLSTATE[HY093]).
        // ORDER BY DESC (ambil dari ujung "lama"), lalu di-reverse jadi ASC.
        $whereBefore = '';
        $params = [$zoneId];

        if ($curTs !== null && $curId !== null) {
            // Ambil pesan LEBIH LAMA dari kursor:
            //   (timestamp, id) < (cursor.timestamp, cursor.id)
            $whereBefore = " AND (zm.timestamp < ? OR (zm.timestamp = ? AND zm.id < ?))";
            $params[] = $curTs;
            $params[] = $curTs;
            $params[] = $curId;
        }
        $params[] = $limit;

        $sql = "
            SELECT
                zm.id,
                zm.zone_id,
                zm.message,
                zm.timestamp,
                u.id AS author_id,
                u.username,
                pr.photo_profile_url
            FROM zone_messages zm
            LEFT JOIN users u     ON u.id = zm.user_id
            LEFT JOIN profiles pr ON pr.user_id = zm.user_id
            WHERE zm.zone_id = ?{$whereBefore}
            ORDER BY zm.timestamp DESC, zm.id DESC
            LIMIT ?
        ";

        $stmt = $db->prepare($sql);
        $stmt->execute($params);
        $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);

        // ── Deteksi apakah masih ada halaman berikutnya ──────────────────────
        // Jika jumlah baris == limit, kemungkinan masih ada pesan yang lebih
        // lama. nextCursor di controller = id pesan terlama di halaman ini.
        $hasMore = count($rows) === $limit;

        // ── Susun message + author (null-safe), urutkan ASC ──────────────────
        $rows = array_reverse($rows);

        $messages = [];
        foreach ($rows as $row) {
            $messages[] = [
                'id'        => $row['id'],
                'zone_id'   => $row['zone_id'],
                'message'   => $row['message'],
                'timestamp' => $row['timestamp'],
                'author'    => [
                    'id'                => $row['author_id'] ?? null,
                    'username'          => $row['username'] ?? '',
                    'photo_profile_url' => $row['photo_profile_url'] ?? ProfileModel::DEFAULT_PHOTO_URL,
                ],
            ];
        }

        return [
            'messages' => $messages,
            'hasMore'  => $hasMore,
        ];
    }

    /**
     * Konversi MySQL DATETIME ("YYYY-MM-DD HH:MM:SS") menjadi ISO 8601
     * dengan offset WIB (+07:00). Konsisten dengan `toIso` pada
     * features/dashboard/mapping.ts di frontend (mapping Post).
     *
     * Jika input sudah ISO (mengandung 'T' atau '+'), dilewatkan apa adanya.
     *
     * @param  string|null $timestamp
     * @return string|null
     */
    public static function toIso8601Wib(?string $timestamp): ?string
    {
        if ($timestamp === null || $timestamp === '') {
            return null;
        }
        if (str_contains($timestamp, 'T') || str_contains($timestamp, '+')) {
            return $timestamp;
        }
        // "2026-11-11 18:41:33" → "2026-11-11T18:41:33+07:00"
        return str_replace(' ', 'T', $timestamp) . '+07:00';
    }
}
