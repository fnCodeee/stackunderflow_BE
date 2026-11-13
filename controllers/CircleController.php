<?php

/**
 * controllers/CircleController.php
 * ─────────────────────────────────────────────────────────────────────────────
 * CIRCLE CONTROLLER (Phase 5A — Foundation & Database Integration)
 *
 * Endpoint standar (circle ID):
 *   - GET /api/circles                        daftar circle yang dapat diakses
 *   - GET /api/circles/:circleId              detail circle + zones
 *   - GET /api/circles/:circleId/zones        daftar zone milik circle
 *   - GET /api/circles/:circleId/zones/:zoneId detail satu zone
 *
 * Alias lama (compatibilitas; business logic sama):
 *   - GET /api/circle                         → alias index
 *   - GET /api/collaborations/:id/circle      → alias detail (collaboration ID)
 *
 * Authorization (custom, sesuai skema existing):
 *   - User harus authenticated (AuthMiddleware).
 *   - Akses hanya untuk owner collaboration atau accepted member
 *     (relasi membership user_collaboration).
 *   - Applicant pending / rejected tidak dapat mengakses.
 *   - Validasi akses dijalankan SEBELUM mengembalikan data.
 * ─────────────────────────────────────────────────────────────────────────────
 */

declare(strict_types=1);

require_once BASE_PATH . '/models/CircleModel.php';
require_once BASE_PATH . '/models/ZoneModel.php';
require_once BASE_PATH . '/models/ZoneReadModel.php';
require_once BASE_PATH . '/models/ZoneMessageModel.php';
require_once BASE_PATH . '/utils/Response.php';

class CircleController
{
    // ─────────────────────────────────────────────────────────────────────────
    // GET /api/circles  (alias: GET /api/circle)
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Daftar Circle yang dapat diakses user login.
     * Per baris: projectId, title, statusLabel, memberNames, memberCount.
     */
    public static function index(array $params = []): void
    {
        try {
            $userId = $GLOBALS['user']['id'] ?? null;
            if (!$userId) {
                Response::json(null, 401, 'Unauthorized', false);
            }

            $pdo = getDB();
            $rows = CircleModel::listAccessibleForUser($userId, $pdo);

            $result = [];
            foreach ($rows as $row) {
                $collab = CircleModel::collaborationById($row['collaboration_id'], $pdo);
                if ($collab === null) {
                    continue; // collab sudah dihapus (defense-in-depth)
                }

                $members = self::buildMembers($row['collaboration_id'], $row['owner_id'], $pdo);
                $memberNames = array_map(
                    fn(array $m): string => $m['name'],
                    $members
                );

                $result[] = [
                    'projectId'    => $row['collaboration_id'],
                    'title'        => $row['circle_title'] ?? $collab['title'],
                    'statusLabel'  => self::statusLabel($collab['status']),
                    'memberNames'  => $memberNames,
                    'memberCount'  => count($members),
                ];
            }

            Response::json($result, 200, 'Circle list', true);
        } catch (Throwable $e) {
            error_log('[CIRCLE LIST ERROR] ' . $e->getMessage());
            Response::json(null, 500, 'Terjadi kesalahan pada server saat mengambil daftar circle', false);
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // GET /api/circles/:circleId  (alias: GET /api/collaborations/:id/circle)
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Handler untuk GET /api/circles/:circleId
     * Mengambil detail Circle berdasarkan CIRCLE ID.
     */
    public static function showDetail(array $params = []): void
    {
        try {
            $userId = $GLOBALS['user']['id'] ?? null;
            if (!$userId) {
                Response::json(null, 401, 'Unauthorized', false);
            }

            $circleId = $params['circleId'] ?? '';
            if ($circleId === '') {
                Response::json(null, 404, 'Circle not found', false);
            }

            $pdo = getDB();
            $circle = CircleModel::findById($circleId, $pdo);
            if ($circle === null) {
                Response::json(null, 404, 'Circle tidak ditemukan', false);
            }

            // Alihkan ke business logic bersama dengan collaboration ID.
            self::respondCircleDetail($userId, $circle['collaboration_id'], $pdo);
        } catch (Throwable $e) {
            error_log('[CIRCLE DETAIL ERROR] ' . $e->getMessage());
            Response::json(null, 500, 'Terjadi kesalahan pada server saat mengambil detail circle', false);
        }
    }

    /**
     * Handler alias lama untuk GET /api/collaborations/:id/circle
     * Menerima COLLABORATION ID sesuai kontrak sebelumnya, lalu memakai
     * business logic detail yang sama (tanpa duplikasi).
     */
    public static function showDetailByCollaboration(array $params = []): void
    {
        try {
            $userId = $GLOBALS['user']['id'] ?? null;
            if (!$userId) {
                Response::json(null, 401, 'Unauthorized', false);
            }

            $collabId = $params['id'] ?? '';
            if ($collabId === '') {
                Response::json(null, 404, 'Collaboration not found', false);
            }

            $pdo = getDB();
            self::respondCircleDetail($userId, $collabId, $pdo);
        } catch (Throwable $e) {
            error_log('[CIRCLE DETAIL ERROR] ' . $e->getMessage());
            Response::json(null, 500, 'Terjadi kesalahan pada server saat mengambil detail circle', false);
        }
    }

    /**
     * Business logic detail Circle (dipakai jalur circle-ID dan collaboration-ID).
     * Mengembalikan payload yang kompatibel dengan kontrak mock frontend,
     * dengan terminologi `zones` (bukan `channels`) dan permission
     * `memberCanPost`.
     */
    private static function respondCircleDetail(string $userId, string $collabId, PDO $pdo): void
    {
        // 1. Validasi akses SEBELUM mengembalikan data.
        if (!CircleModel::userHasCircleAccess($collabId, $userId, $pdo)) {
            Response::json(null, 403, 'Kamu tidak memiliki akses ke circle ini', false);
        }

        // 2. Ambil circle + collaboration.
        $circle = CircleModel::findByCollaborationId($collabId, $pdo);
        if ($circle === null) {
            Response::json(null, 404, 'Circle tidak ditemukan untuk collaboration ini', false);
        }

        $collab = CircleModel::collaborationById($collabId, $pdo);
        if ($collab === null) {
            Response::json(null, 404, 'Collaboration tidak ditemukan', false);
        }

        // 3. Safety net: pastikan default zone ada (idempotent).
        $zones = ZoneModel::ensureDefaultZones($circle['id'], $pdo);

        // 4. Anggota (owner + anggota diterima).
        $members = self::buildMembers($collabId, $collab['user_id'], $pdo);

        // 5. Last-read per zone untuk user ini.
        $zoneIds = array_column($zones, 'id');
        $lastReadMap = ZoneReadModel::lastReadMap($userId, $zoneIds, $pdo);

        $lastRead = [];
        foreach ($zones as $zone) {
            $lastRead[$zone['title']] = $lastReadMap[$zone['id']] ?? null;
        }

        // 6. Bentuk respons (key `zones`, permission `memberCanPost`).
        $payload = [
            'projectId'   => $collabId,
            'circleId'    => $circle['id'],
            'title'       => $circle['title'] ?? $collab['title'],
            'statusLabel' => self::statusLabel($collab['status']),
            'members'     => $members,
            'messages'    => [],          // Phase 2: Zone Messages
            'resources'   => [],          // Phase 4: Circle Collaboration Tools
            'lastRead'    => $lastRead,   // keyed by zone title
            'zones'       => array_map(
                fn(array $z): array => [
                    'id'             => $z['id'],
                    'title'          => $z['title'],
                    'memberCanPost'  => (bool)$z['member_can_post'],
                    'unread'         => 0, // Phase 2: dihitung dari zone_messages + zone_reads
                ],
                $zones
            ),
        ];

        Response::json($payload, 200, 'Circle detail', true);
    }

    // ─────────────────────────────────────────────────────────────────────────
    // GET /api/circles/:circleId/zones
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Daftar Zone milik sebuah Circle (berdasarkan CIRCLE ID).
     */
    public static function zones(array $params = []): void
    {
        try {
            $userId = $GLOBALS['user']['id'] ?? null;
            if (!$userId) {
                Response::json(null, 401, 'Unauthorized', false);
            }

            $circleId = $params['circleId'] ?? '';
            if ($circleId === '') {
                Response::json(null, 404, 'Circle not found', false);
            }

            $pdo = getDB();
            $circle = CircleModel::findById($circleId, $pdo);
            if ($circle === null) {
                Response::json(null, 404, 'Circle tidak ditemukan', false);
            }

            if (!CircleModel::userHasCircleAccess($circle['collaboration_id'], $userId, $pdo)) {
                Response::json(null, 403, 'Kamu tidak memiliki akses ke circle ini', false);
            }

            $zones = ZoneModel::ensureDefaultZones($circleId, $pdo);

            $payload = array_map(
                fn(array $z): array => [
                    'id'            => $z['id'],
                    'circleId'      => $z['circle_id'],
                    'title'         => $z['title'],
                    'memberCanPost' => (bool)$z['member_can_post'],
                ],
                $zones
            );

            Response::json($payload, 200, 'Zones for circle', true);
        } catch (Throwable $e) {
            error_log('[CIRCLE ZONES ERROR] ' . $e->getMessage());
            Response::json(null, 500, 'Terjadi kesalahan pada server saat mengambil zones', false);
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // GET /api/circles/:circleId/zones/:zoneId
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Detail satu Zone berdasarkan ZONE ID di dalam CIRCLE tertentu.
     * Memastikan zone benar-benar milik circle yang diminta.
     */
    public static function showZone(array $params = []): void
    {
        try {
            $userId = $GLOBALS['user']['id'] ?? null;
            if (!$userId) {
                Response::json(null, 401, 'Unauthorized', false);
            }

            $circleId = $params['circleId'] ?? '';
            $zoneId   = $params['zoneId'] ?? '';
            if ($circleId === '' || $zoneId === '') {
                Response::json(null, 404, 'Circle atau Zone tidak ditemukan', false);
            }

            $pdo = getDB();
            $circle = CircleModel::findById($circleId, $pdo);
            if ($circle === null) {
                Response::json(null, 404, 'Circle tidak ditemukan', false);
            }

            if (!CircleModel::userHasCircleAccess($circle['collaboration_id'], $userId, $pdo)) {
                Response::json(null, 403, 'Kamu tidak memiliki akses ke circle ini', false);
            }

            // Pastikan zone milik circle ini (mencegah akses cross-circle).
            if (!ZoneModel::zoneBelongsToCircle($zoneId, $circleId, $pdo)) {
                Response::json(null, 404, 'Zone tidak ditemukan di circle ini', false);
            }

            $zone = ZoneModel::findById($zoneId, $pdo);

            // Last-read khusus zone ini untuk user.
            $lastReadMap = ZoneReadModel::lastReadMap($userId, [$zoneId], $pdo);

            $payload = [
                'id'            => $zone['id'],
                'circleId'      => $zone['circle_id'],
                'title'         => $zone['title'],
                'memberCanPost' => (bool)$zone['member_can_post'],
                'timestamp'     => $zone['timestamp'],
                'lastRead'      => $lastReadMap[$zoneId] ?? null,
                'messages'      => [], // Phase 2: Zone Messages
            ];

            Response::json($payload, 200, 'Zone detail', true);
        } catch (Throwable $e) {
            error_log('[CIRCLE ZONE DETAIL ERROR] ' . $e->getMessage());
            Response::json(null, 500, 'Terjadi kesalahan pada server saat mengambil detail zone', false);
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // GET /api/circles/:circleId/zones/:zoneId/messages
    // Phase 2A — Zone Message Retrieval (READ ONLY)
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Ambil pesan sebuah zone (READ ONLY, Phase 2A).
     *
     * Query string:
     *   - limit : jumlah pesan per halaman (default 20, max 100)
     *   - before: ID pesan sebagai kursor untuk mengambil halaman yang
     *             lebih lama. Tanpa parameter = halaman pertama (terbaru).
     *
     * Response memakai response convention existing:
     *   { success, message, data: { messages: [...], hasMore, nextCursor } }
     * setiap message:
     *   { id, zoneId, author: {id, name, avatarUrl}, body,
     *     createdAt (ISO 8601 +07:00), created_at (MySQL asli) }
     */
    public static function messages(array $params): void
    {
        try {
            $userId = $GLOBALS['user']['id'] ?? null;
            if (!$userId) {
                Response::json(null, 401, 'Unauthorized', false);
            }

            $circleId = $params['circleId'] ?? '';
            $zoneId   = $params['zoneId'] ?? '';
            if ($circleId === '' || $zoneId === '') {
                Response::json(null, 404, 'Circle atau Zone tidak ditemukan', false);
            }

            $pdo = getDB();
            $circle = CircleModel::findById($circleId, $pdo);
            if ($circle === null) {
                Response::json(null, 404, 'Circle tidak ditemukan', false);
            }

            if (!CircleModel::userHasCircleAccess($circle['collaboration_id'], $userId, $pdo)) {
                Response::json(null, 403, 'Kamu tidak memiliki akses ke circle ini', false);
            }

            // Pastikan zone milik circle ini (mencegah akses cross-circle).
            if (!ZoneModel::zoneBelongsToCircle($zoneId, $circleId, $pdo)) {
                Response::json(null, 404, 'Zone tidak ditemukan di circle ini', false);
            }

            // ── Query parameters ─────────────────────────────────────────────
            $query  = self::parseQueryString();
            $limit  = isset($query['limit']) ? (int)$query['limit'] : 20;
            $limit  = max(1, min(100, $limit));
            $before = $query['before'] ?? null;

            $result = ZoneMessageModel::listByZone($zoneId, $limit, $before, $pdo);

            // Susun payload akhir (penamaan key + format ISO +07:00).
            $messages = [];
            foreach ($result['messages'] as $msg) {
                $messages[] = [
                    'id'         => $msg['id'],
                    'zoneId'     => $msg['zone_id'],
                    'author'     => [
                        'id'        => $msg['author']['id'],
                        'name'      => $msg['author']['username'],
                        'avatarUrl' => $msg['author']['photo_profile_url'],
                    ],
                    'body'       => $msg['message'],
                    'createdAt'  => ZoneMessageModel::toIso8601Wib($msg['timestamp']),
                    'created_at' => $msg['timestamp'], // konvensi backend MySQL
                ];
            }

            // nextCursor = id pesan TERTUA di halaman ini.
            // Urutan `messages` adalah ASC (terlama → terbaru), jadi pesan
            // tertua ada di index 0. Kursor ini dipakai klien untuk mengambil
            // halaman yang LEBIH LAMA (before=<nextCursor>).
            // Jika hasMore=false, tidak ada halaman berikutnya → null.
            $nextCursor = ($result['hasMore'] && count($messages) > 0)
                ? $messages[0]['id']
                : null;

            $payload = [
                'messages'   => $messages,
                'hasMore'    => $result['hasMore'],
                'nextCursor' => $nextCursor,
            ];

            Response::json($payload, 200, 'Zone messages', true);
        } catch (Throwable $e) {
            error_log('[CIRCLE ZONE MESSAGES ERROR] ' . $e->getMessage());
            Response::json(null, 500, 'Terjadi kesalahan pada server saat mengambil pesan zone', false);
        }
    }

    // ─────────────────────────────────────────────────────────────────────────
    // Helpers
    // ─────────────────────────────────────────────────────────────────────────
    /**
     * Parse query string dari $_SERVER['REQUEST_URI'] (router tidak mengisi
     * $_GET di lingkungan PHP built-in server tertentu, jadi kita ambil
     * langsung dari REQUEST_URI agar portabel).
     *
     * @return array<string, string>
     */
    private static function parseQueryString(): array
    {
        $uri = $_SERVER['REQUEST_URI'] ?? '';
        $qPos = strpos($uri, '?');
        if ($qPos === false) {
            return [];
        }
        $queryString = substr($uri, $qPos + 1);
        parse_str($queryString, $out);
        return is_array($out) ? $out : [];
    }

    /**
     * Bangun daftar anggota: owner collaboration selalu termasuk pertama,
     * lalu accepted member dari user_collaboration.
     */
    private static function buildMembers(string $collabId, string $ownerId, PDO $pdo): array
    {
        $members = [
            [
                'userId'    => $ownerId,
                'name'      => self::lookupUsername($ownerId, $pdo),
                'role'      => 'owner',
                'isOwner'   => true,
                'avatarUrl' => null,
            ],
        ];

        foreach (CircleModel::membersForCollaboration($collabId, $pdo) as $m) {
            if ($m['user_id'] === $ownerId) {
                continue;
            }
            $members[] = [
                'userId'    => $m['user_id'],
                'name'      => $m['username'] ?? 'Unknown',
                'role'      => 'member',
                'isOwner'   => false,
                'avatarUrl' => $m['photo'],
            ];
        }

        return $members;
    }

    /**
     * Ambil username owner (owner tidak selalu ada di user_collaboration).
     */
    private static function lookupUsername(string $userId, PDO $pdo): string
    {
        $stmt = $pdo->prepare("SELECT u.username FROM users u WHERE u.id = :uid LIMIT 1");
        $stmt->execute([':uid' => $userId]);
        $row = $stmt->fetch();
        return $row['username'] ?? 'Unknown';
    }

    /**
     * Petakan status collaboration (DB) ke label yang dipakai frontend.
     * Keputusan Phase 1: open → Open, closed → Closed.
     */
    private static function statusLabel(string $status): string
    {
        $map = [
            'open'   => 'Open',
            'closed' => 'Closed',
        ];
        return $map[$status] ?? ucfirst($status);
    }
}
