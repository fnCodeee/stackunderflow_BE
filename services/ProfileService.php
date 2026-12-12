<?php

declare(strict_types=1);

/**
 * services/ProfileService.php
 * Service layer profile untuk tool MCP.
 *
 * Mengembalikan hanya field publik/aman. Email, role, account_status,
 * theme, public_id foto, dan field internal lain tidak pernah keluar
 * lewat service ini.
 */

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/models/ProfileModel.php';

final class ProfileService
{
    /**
     * Profile user pemilik token MCP.
     *
     * @return array<string, mixed>|null
     */
    public static function getMyProfile(string $userId): ?array
    {
        $pdo = getDB();
        $stmt = $pdo->prepare(
            'SELECT u.id, u.username,
                    p.full_name, p.bio, p.profile_detail, p.photo_profile_url
             FROM users u
             LEFT JOIN profiles p ON p.user_id = u.id
             WHERE u.id = ?
             LIMIT 1'
        );
        $stmt->execute([$userId]);
        $row = $stmt->fetch();
        if (!$row) {
            return null;
        }

        $skillStmt = $pdo->prepare(
            'SELECT s.id, s.skill_name
             FROM user_skill us
             JOIN skills s ON s.id = us.skill_id
             WHERE us.user_id = ?
             ORDER BY s.skill_name ASC'
        );
        $skillStmt->execute([$userId]);
        $skills = [];
        foreach ($skillStmt->fetchAll() as $skill) {
            $skills[] = [
                'id' => (string) $skill['id'],
                'name' => (string) $skill['skill_name'],
            ];
        }

        $linkStmt = $pdo->prepare(
            'SELECT platform, url FROM profile_social_medias WHERE user_id = ? ORDER BY platform ASC'
        );
        $linkStmt->execute([$userId]);
        $links = [];
        foreach ($linkStmt->fetchAll() as $link) {
            $url = trim((string) $link['url']);
            if ($url === '') {
                continue;
            }
            $links[] = [
                'platform' => (string) $link['platform'],
                'url' => $url,
            ];
        }

        return [
            'id' => (string) $row['id'],
            'username' => (string) $row['username'],
            'full_name' => (string) ($row['full_name'] ?? ''),
            'bio' => self::cap((string) ($row['bio'] ?? ''), 500),
            'profile_detail' => self::cap((string) ($row['profile_detail'] ?? ''), 4000),
            'photo_url' => (string) ($row['photo_profile_url'] ?: ProfileModel::DEFAULT_PHOTO_URL),
            'skills' => $skills,
            'social_links' => $links,
        ];
    }

    private static function cap(string $value, int $max): string
    {
        return mb_strlen($value) > $max ? mb_substr($value, 0, $max) : $value;
    }

    public static function newUuid(): string
    {
        $data = random_bytes(16);
        $data[6] = chr(ord($data[6]) & 0x0f | 0x40);
        $data[8] = chr(ord($data[8]) & 0x3f | 0x80);
        return vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split(bin2hex($data), 4));
    }
}
