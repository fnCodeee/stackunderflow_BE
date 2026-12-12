<?php

declare(strict_types=1);

require_once BASE_PATH . '/config/mcp.php';
require_once BASE_PATH . '/services/McpTokenService.php';
require_once BASE_PATH . '/services/McpSecurityService.php';
require_once BASE_PATH . '/utils/RateLimiter.php';
require_once BASE_PATH . '/utils/Response.php';

/**
 * controllers/McpTokenController.php
 * Pengelolaan personal access token MCP dari Settings.
 *
 * Semua endpoint wajib JWT login web lewat AuthMiddleware. Token mentah
 * hanya dikembalikan sekali pada respons create. List dan revoke hanya
 * menyentuh metadata token milik user yang login.
 *
 * Route ini hanya hidup saat MCP_ENABLED=1, MCP_PAT_ENABLED=1, dan
 * APP_ENV bukan production. Di luar itu jawabannya 404, seolah route
 * tidak ada, jadi PAT tidak bisa dibuat/dilihat/dicabut di production
 * walaupun flag-nya terlanjur menyala.
 */
final class McpTokenController
{
    /** POST /api/settings/mcp-tokens */
    public static function create(array $params = []): void
    {
        self::gate();
        try {
            $userId = self::userId();
            $body = is_array($GLOBALS['body'] ?? null) ? $GLOBALS['body'] : [];

            $name = trim((string) ($body['name'] ?? ''));
            if ($name === '' || mb_strlen($name) > 80) {
                Response::json(null, 400, 'Nama token wajib diisi, maksimal 80 karakter.', false, null, 'invalid_token_name');
            }

            $scopesInput = $body['scopes'] ?? ['profile:read'];
            if (!is_array($scopesInput)) {
                Response::json(null, 400, 'Scopes harus berupa array.', false, null, 'invalid_scopes');
            }
            foreach ($scopesInput as $scope) {
                if (!is_string($scope) || !in_array($scope, McpTokenService::ALLOWED_SCOPES, true)) {
                    Response::json(null, 400, 'Scope belum tersedia.', false, null, 'invalid_scopes');
                }
            }
            $scopes = McpTokenService::normalizeScopes($scopesInput);
            if ($scopes === []) {
                Response::json(null, 400, 'Pilih minimal satu scope.', false, null, 'invalid_scopes');
            }

            $days = $body['expires_in_days'] ?? 30;
            if (!is_int($days) && !(is_string($days) && ctype_digit($days))) {
                Response::json(null, 400, 'Masa berlaku harus berupa angka hari.', false, null, 'invalid_expiry');
            }
            $days = (int) $days;
            if ($days < 1 || $days > McpTokenService::MAX_DAYS) {
                Response::json(null, 400, 'Masa berlaku token 1 sampai 90 hari.', false, null, 'invalid_expiry');
            }

            if (!RateLimiter::hit('mcp-token-create:' . $userId, 10, 3600)) {
                header('Retry-After: 3600');
                Response::json(null, 429, 'Terlalu banyak token dibuat. Coba lagi nanti.', false, null, 'rate_limited');
            }

            $created = McpTokenService::create($userId, $name, $scopes, $days);
            $data = $created['record'];
            $data['raw_token'] = $created['raw'];
            Response::json($data, 201, 'Token MCP dibuat. Simpan sekarang, token tidak ditampilkan lagi.', true);
        } catch (Throwable $e) {
            error_log('[MCP TOKEN CREATE] ' . $e->getMessage());
            Response::json(null, 500, 'Token MCP gagal dibuat.', false, null, 'server_error');
        }
    }

    /** GET /api/settings/mcp-tokens */
    public static function list(array $params = []): void
    {
        self::gate();
        try {
            Response::json(McpTokenService::listForUser(self::userId()), 200, 'Berhasil mengambil token MCP.', true);
        } catch (Throwable $e) {
            error_log('[MCP TOKEN LIST] ' . $e->getMessage());
            Response::json(null, 500, 'Token MCP gagal diambil.', false, null, 'server_error');
        }
    }

    /** DELETE /api/settings/mcp-tokens/:id */
    public static function revoke(array $params = []): void
    {
        self::gate();
        try {
            $userId = self::userId();
            $tokenId = trim((string) ($params['id'] ?? ''));
            if ($tokenId === '' || !McpTokenService::revoke($userId, $tokenId)) {
                Response::json(null, 404, 'Token MCP tidak ditemukan.', false, null, 'token_not_found');
            }
            Response::json(
                McpTokenService::findOwned($userId, $tokenId),
                200,
                'Token MCP dicabut.',
                true
            );
        } catch (Throwable $e) {
            error_log('[MCP TOKEN REVOKE] ' . $e->getMessage());
            Response::json(null, 500, 'Token MCP gagal dicabut.', false, null, 'server_error');
        }
    }

    private static function gate(): void
    {
        if (!McpSecurityService::patRoutesAllowed(mcpConfig())) {
            Response::json(null, 404, 'Not found.', false, null, 'not_found');
        }
    }

    private static function userId(): string
    {
        $userId = (string) ($GLOBALS['user']['id'] ?? '');
        if ($userId === '') {
            Response::json(null, 401, 'Unauthorized', false, null, 'unauthorized');
        }
        return $userId;
    }
}
