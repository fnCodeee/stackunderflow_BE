<?php

declare(strict_types=1);

/**
 * utils/CorsPolicy.php
 * Satu kebijakan Origin untuk CORS API dan guard Origin MCP.
 *
 * Development (APP_ENV bukan production): localhost, 127.0.0.1, ::1,
 * dan IPv4 private LAN (10/8, 172.16/12, 192.168/16) dengan port
 * berapa pun diizinkan. Tujuannya ganti WiFi atau IP kampus tidak
 * lagi memaksa edit allowlist. Origin tunnel MCP dev dan claude.ai
 * juga diizinkan supaya tes Claude.ai lewat tunnel tidak kena 403.
 *
 * Production: hanya origin yang persis ada di allowlist env
 * CORS_ALLOWED_ORIGINS. Private LAN dan localhost tidak otomatis
 * boleh. Tidak ada wildcard di jalur mana pun; origin yang cocok
 * selalu dibalas persis (reflect) plus Vary: Origin oleh pemanggil.
 */
final class CorsPolicy
{
    /** Origin khusus dev: tunnel MCP lokal dan client Claude.ai. */
    private const DEV_EXTRA_ORIGINS = [
        'https://mcp-underflow.lorem.web.id',
        'https://claude.ai',
    ];

    /**
     * @param array<int, string> $allowlist Origin persis dari env.
     */
    public static function isAllowedOrigin(string $origin, string $appEnv, array $allowlist): bool
    {
        $origin = trim($origin);
        if ($origin === '' || !self::isWellFormedOrigin($origin)) {
            return false;
        }
        if (in_array($origin, $allowlist, true)) {
            return true;
        }
        if (strtolower(trim($appEnv)) === 'production') {
            return false;
        }
        if (in_array($origin, self::DEV_EXTRA_ORIGINS, true)) {
            return true;
        }
        $host = strtolower((string) parse_url($origin, PHP_URL_HOST));
        if (in_array($host, ['localhost', '127.0.0.1', '::1', '[::1]'], true)) {
            return true;
        }
        return self::isPrivateLanIpv4($host);
    }

    /** Origin sah: skema http/https, host ada, tanpa path/query/userinfo. */
    private static function isWellFormedOrigin(string $origin): bool
    {
        $parts = parse_url($origin);
        if (!is_array($parts)) {
            return false;
        }
        $scheme = strtolower((string) ($parts['scheme'] ?? ''));
        if (!in_array($scheme, ['http', 'https'], true)) {
            return false;
        }
        if (empty($parts['host']) || isset($parts['user']) || isset($parts['pass'])
            || isset($parts['query']) || isset($parts['fragment'])) {
            return false;
        }
        $path = (string) ($parts['path'] ?? '');
        return $path === '' || $path === '/';
    }

    /** Host IPv4 private LAN (dipakai guard Origin MCP di dev). */
    public static function isPrivateLanHost(string $host): bool
    {
        return self::isPrivateLanIpv4(strtolower(trim($host, '[]')));
    }

    /** IPv4 private RFC1918: 10/8, 172.16/12, 192.168/16. */
    private static function isPrivateLanIpv4(string $host): bool
    {
        if (filter_var($host, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4) === false) {
            return false;
        }
        $long = ip2long($host);
        if ($long === false) {
            return false;
        }
        $ranges = [
            ['10.0.0.0', 8],
            ['172.16.0.0', 12],
            ['192.168.0.0', 16],
        ];
        foreach ($ranges as [$network, $prefix]) {
            $mask = $prefix === 0 ? 0 : (-1 << (32 - $prefix));
            if (($long & $mask) === (ip2long($network) & $mask)) {
                return true;
            }
        }
        return false;
    }
}
