<?php

declare(strict_types=1);

/**
 * services/CollaborationService.php
 * Service layer collaboration untuk tool MCP read-only.
 *
 * Aturan aksesnya lebih sempit dari halaman web publik:
 * - search hanya menampilkan collaboration open yang visible, ditambah
 *   collaboration milik user atau yang user ikuti sebagai accepted member.
 * - get memakai aturan yang sama. Collaboration non-open milik orang
 *   lain terlihat seperti tidak ada, bukan bocor lewat error berbeda.
 * - listMine hanya owned + joined accepted. Aplikasi pending tidak masuk.
 *
 * Payload sengaja kecil: owner display name, skill, kursi, status, dan
 * deadline. Email, daftar applicant, daftar member, media, circle, dan
 * communication_url tidak pernah keluar lewat service ini.
 */

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/models/CollabModel.php';

final class CollaborationService
{
    public const DEFAULT_LIMIT = 20;
    public const MAX_LIMIT = 50;

    /**
     * @param array<string, mixed> $args query, skill, type, status, page, limit
     * @return array{items: array<int, array<string, mixed>>, pagination: array<string, mixed>}
     */
    public static function search(string $userId, array $args): array
    {
        $page = self::page($args);
        $limit = self::limit($args);
        $where = [
            "c.deleted_at IS NULL",
            "c.moderation_state = 'visible'",
            '(c.status = \'open\' OR c.user_id = ? OR EXISTS (
                SELECT 1 FROM user_collaboration mine
                WHERE mine.collaboration_id = c.id AND mine.user_id = ?
            ))',
        ];
        $params = [$userId, $userId];

        $query = trim((string) ($args['query'] ?? ''));
        if ($query !== '') {
            $where[] = '(c.title LIKE ? OR c.description LIKE ?)';
            $like = '%' . self::escapeLike($query) . '%';
            $params[] = $like;
            $params[] = $like;
        }
        $skill = trim((string) ($args['skill'] ?? ''));
        if ($skill !== '') {
            $where[] = 'EXISTS (
                SELECT 1 FROM collab_skills cs
                JOIN skills s ON s.id = cs.skill_id
                WHERE cs.collab_id = c.id AND s.skill_name LIKE ?
            )';
            $params[] = '%' . self::escapeLike($skill) . '%';
        }
        if (!empty($args['type'])) {
            $where[] = 'c.type = ?';
            $params[] = (string) $args['type'];
        }
        if (!empty($args['status'])) {
            $where[] = 'c.status = ?';
            $params[] = (string) $args['status'];
        }

        return self::pageOf($userId, implode(' AND ', $where), $params, $page, $limit);
    }

    /**
     * Detail aman satu collaboration, atau null bila tidak ada / user
     * tidak boleh melihatnya.
     *
     * @return array<string, mixed>|null
     */
    public static function get(string $userId, string $collaborationId): ?array
    {
        $stmt = getDB()->prepare(
            'SELECT c.id, c.user_id, c.title, c.description, c.type, c.due_date,
                    c.required_member, c.status, c.created_at, c.updated_at,
                    u.username AS owner_username, pr.full_name AS owner_full_name,
                    mine.status AS work_status,
                    CASE WHEN mine.user_id IS NULL THEN 0 ELSE 1 END AS is_member
             FROM collaborations c
             LEFT JOIN users u ON u.id = c.user_id
             LEFT JOIN profiles pr ON pr.user_id = c.user_id
             LEFT JOIN user_collaboration mine
                    ON mine.collaboration_id = c.id AND mine.user_id = ?
             WHERE c.id = ? AND c.deleted_at IS NULL AND c.moderation_state = \'visible\'
             LIMIT 1'
        );
        $stmt->execute([$userId, $collaborationId]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!is_array($row)) {
            return null;
        }

        $isOwner = (string) $row['user_id'] === $userId;
        $isMember = $isOwner || (int) $row['is_member'] === 1
            || CollabModel::isMember($collaborationId, $userId);
        if ((string) $row['status'] !== 'open' && !$isMember) {
            return null;
        }

        $skills = self::skillsMap([$collaborationId]);
        $counts = self::memberCounts([$collaborationId]);
        return self::present($row, $userId, $skills, $counts, true);
    }

    /**
     * Collaboration yang user miliki atau ikuti sebagai accepted member.
     *
     * @param array<string, mixed> $args status, page, limit
     * @return array{items: array<int, array<string, mixed>>, pagination: array<string, mixed>}
     */
    public static function listMine(string $userId, array $args): array
    {
        $page = self::page($args);
        $limit = self::limit($args);
        $where = [
            'c.deleted_at IS NULL',
            "c.moderation_state = 'visible'",
            '(c.user_id = ? OR EXISTS (
                SELECT 1 FROM user_collaboration mine
                WHERE mine.collaboration_id = c.id AND mine.user_id = ?
            ))',
        ];
        $params = [$userId, $userId];
        if (!empty($args['status'])) {
            $where[] = 'c.status = ?';
            $params[] = (string) $args['status'];
        }

        return self::pageOf($userId, implode(' AND ', $where), $params, $page, $limit);
    }

    /** @return array{page: int, limit: int, total: int, total_pages: int, has_more: bool} */
    public static function pagination(int $page, int $limit, int $total): array
    {
        $totalPages = $total === 0 ? 0 : (int) ceil($total / $limit);
        return [
            'page' => $page,
            'limit' => $limit,
            'total' => $total,
            'total_pages' => $totalPages,
            'has_more' => $page < $totalPages,
        ];
    }

    /**
     * @param array<int, mixed> $params
     * @return array{items: array<int, array<string, mixed>>, pagination: array<string, mixed>}
     */
    private static function pageOf(string $userId, string $where, array $params, int $page, int $limit): array
    {
        $pdo = getDB();
        $countStmt = $pdo->prepare("SELECT COUNT(*) FROM collaborations c WHERE {$where}");
        $countStmt->execute($params);
        $total = (int) $countStmt->fetchColumn();

        $offset = ($page - 1) * $limit;
        $stmt = $pdo->prepare(
            "SELECT c.id, c.user_id, c.title, c.description, c.type, c.due_date,
                    c.required_member, c.status, c.created_at, c.updated_at,
                    u.username AS owner_username, pr.full_name AS owner_full_name,
                    mine.status AS work_status,
                    CASE WHEN mine.user_id IS NULL THEN 0 ELSE 1 END AS is_member
             FROM collaborations c
             LEFT JOIN users u ON u.id = c.user_id
             LEFT JOIN profiles pr ON pr.user_id = c.user_id
             LEFT JOIN user_collaboration mine
                    ON mine.collaboration_id = c.id AND mine.user_id = ?
             WHERE {$where}
             ORDER BY c.created_at DESC, c.id DESC
             LIMIT ? OFFSET ?"
        );
        $stmt->execute(array_merge([$userId], $params, [$limit, $offset]));
        $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
        $rows = is_array($rows) ? $rows : [];
        $ids = array_map(static fn (array $row): string => (string) $row['id'], $rows);
        $skills = self::skillsMap($ids);
        $counts = self::memberCounts($ids);

        $items = [];
        foreach ($rows as $row) {
            $items[] = self::present($row, $userId, $skills, $counts, false);
        }
        return ['items' => $items, 'pagination' => self::pagination($page, $limit, $total)];
    }

    /**
     * @param array<string, mixed> $row
     * @param array<string, array<int, array{id: string, name: string}>> $skills
     * @param array<string, int> $counts
     * @return array<string, mixed>
     */
    private static function present(array $row, string $userId, array $skills, array $counts, bool $detail): array
    {
        $id = (string) $row['id'];
        $required = (int) $row['required_member'];
        $memberCount = $counts[$id] ?? 0;
        $isOwner = (string) $row['user_id'] === $userId;
        $isMember = $isOwner || (int) ($row['is_member'] ?? 0) === 1;
        $ownerUsername = (string) ($row['owner_username'] ?? '');
        $ownerName = trim((string) ($row['owner_full_name'] ?? ''));

        return [
            'id' => $id,
            'title' => (string) $row['title'],
            'description' => self::cap((string) ($row['description'] ?? ''), $detail ? 4000 : 500),
            'type' => (string) ($row['type'] ?? 'coursework'),
            'status' => (string) $row['status'],
            'due_date' => self::nullableString($row['due_date'] ?? null),
            'required_member' => $required,
            'member_count' => $memberCount,
            'available_slots' => max(0, $required - $memberCount),
            'skills' => $skills[$id] ?? [],
            'owner' => [
                'id' => (string) $row['user_id'],
                'username' => $ownerUsername,
                'display_name' => $ownerName !== '' ? $ownerName : $ownerUsername,
            ],
            'my_role' => $isOwner ? 'owner' : ($isMember ? 'member' : null),
            'work_status' => self::nullableString($row['work_status'] ?? null),
            'created_at' => self::nullableString($row['created_at'] ?? null),
            'updated_at' => self::nullableString($row['updated_at'] ?? null),
        ];
    }

    /**
     * @param array<int, string> $ids
     * @return array<string, array<int, array{id: string, name: string}>>
     */
    private static function skillsMap(array $ids): array
    {
        if ($ids === []) {
            return [];
        }
        $placeholders = implode(',', array_fill(0, count($ids), '?'));
        $stmt = getDB()->prepare(
            "SELECT cs.collab_id, s.id, s.skill_name
             FROM collab_skills cs
             JOIN skills s ON s.id = cs.skill_id
             WHERE cs.collab_id IN ({$placeholders})
             ORDER BY s.skill_name ASC"
        );
        $stmt->execute($ids);
        $map = [];
        foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $row) {
            $map[(string) $row['collab_id']][] = [
                'id' => (string) $row['id'],
                'name' => (string) $row['skill_name'],
            ];
        }
        return $map;
    }

    /**
     * Satu baris user_collaboration berarti satu accepted member.
     * Owner biasanya juga punya baris itu sejak collab dibuat.
     *
     * @param array<int, string> $ids
     * @return array<string, int>
     */
    private static function memberCounts(array $ids): array
    {
        if ($ids === []) {
            return [];
        }
        $placeholders = implode(',', array_fill(0, count($ids), '?'));
        $stmt = getDB()->prepare(
            "SELECT collaboration_id, COUNT(*) AS total
             FROM user_collaboration
             WHERE collaboration_id IN ({$placeholders})
             GROUP BY collaboration_id"
        );
        $stmt->execute($ids);
        $map = [];
        foreach ($stmt->fetchAll(PDO::FETCH_ASSOC) as $row) {
            $map[(string) $row['collaboration_id']] = (int) $row['total'];
        }
        return $map;
    }

    /** @param array<string, mixed> $args */
    private static function limit(array $args): int
    {
        $limit = $args['limit'] ?? self::DEFAULT_LIMIT;
        return is_int($limit) ? max(1, min(self::MAX_LIMIT, $limit)) : self::DEFAULT_LIMIT;
    }

    /** @param array<string, mixed> $args */
    private static function page(array $args): int
    {
        $page = $args['page'] ?? 1;
        return is_int($page) ? max(1, min(1000, $page)) : 1;
    }

    private static function escapeLike(string $value): string
    {
        return str_replace(['\\', '%', '_'], ['\\\\', '\\%', '\\_'], $value);
    }

    private static function nullableString(mixed $value): ?string
    {
        return $value === null || $value === '' ? null : (string) $value;
    }

    private static function cap(string $value, int $max): string
    {
        return mb_strlen($value) > $max ? mb_substr($value, 0, $max) : $value;
    }
}
