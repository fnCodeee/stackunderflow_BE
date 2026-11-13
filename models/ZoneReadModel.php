<?php

/**
 * models/ZoneReadModel.php
 * ─────────────────────────────────────────────────────────────────────────────
 * ZONE READS MODEL (Data Access Layer)
 *
 * Read/unread per user per channel (tabel `zone_reads`).
 *
 * Konsep kursor: tiap user punya `last_read_message_id` per channel.
 *   - NULL  = user belum membaca pesan apa pun di channel itu.
 *   - id    = pesan terakhir yang sudah dibaca; pesan setelahnya = unread.
 *
 * Pada Phase 1 pesan belum diimplementasikan, jadi semua kursor NULL.
 * Model ini sudah siap dipakai begitu CRUD pesan hadir.
 * ─────────────────────────────────────────────────────────────────────────────
 */

declare(strict_types=1);

require_once BASE_PATH . '/config/database.php';

class ZoneReadModel
{
    /**
     * Ambil kursor baca (last_read_message_id) untuk satu user di beberapa channel.
     *
     * @param  string $userId
     * @param  array<int, string> $zoneIds  ID channel yang ingin dibaca
     * @param  PDO|null $pdo
     * @return array<string, ?string> Peta [zone_id => last_read_message_id|null]
     */
    public static function lastReadMap(string $userId, array $zoneIds, ?PDO $pdo = null): array
    {
        $db = $pdo ?? getDB();
        $map = [];
        foreach ($zoneIds as $zid) {
            $map[$zid] = null;
        }

        if (empty($zoneIds)) {
            return $map;
        }

        // Buat parameter named per item: :z1, :z2, ...
        $paramNames = [];
        $params = [':user_id' => $userId];
        foreach ($zoneIds as $i => $zid) {
            $paramNames[] = ":z" . ($i + 1);
            $params[':z' . ($i + 1)] = $zid;
        }
        $stmt = $db->prepare(
            "SELECT zone_id, last_read_message_id
             FROM zone_reads
             WHERE user_id = :user_id AND zone_id IN (" . implode(',', $paramNames) . ")"
        );
        $stmt->execute($params);

        foreach ($stmt->fetchAll() as $row) {
            $map[$row['zone_id']] = $row['last_read_message_id'];
        }

        return $map;
    }

    /**
     * Set / update kursor baca user untuk sebuah channel.
     * Idempotent (UNIQUE per user+zone).
     *
     * @param  string $userId
     * @param  string $zoneId
     * @param  ?string $lastReadMessageId
     * @param  PDO|null $pdo
     * @return void
     */
    public static function setLastRead(string $userId, string $zoneId, ?string $lastReadMessageId, ?PDO $pdo = null): void
    {
        $db = $pdo ?? getDB();
        $stmt = $db->prepare(
            "INSERT INTO zone_reads (id, zone_id, user_id, last_read_message_id, read_at)
             VALUES (:id, :zone_id, :user_id, :last_read, NOW())
             ON DUPLICATE KEY UPDATE
                 last_read_message_id = VALUES(last_read_message_id),
                 read_at = NOW()"
        );
        $stmt->execute([
            ':id'          => CircleModel::generateUuid(),
            ':zone_id'     => $zoneId,
            ':user_id'     => $userId,
            ':last_read'   => $lastReadMessageId,
        ]);
    }
}
