<?php

declare(strict_types=1);

require_once BASE_PATH . '/config/mcp.php';
require_once BASE_PATH . '/services/McpOAuthService.php';
require_once BASE_PATH . '/utils/RateLimiter.php';
require_once BASE_PATH . '/utils/Response.php';

/**
 * controllers/McpOAuthController.php
 * Adapter HTTP tipis untuk McpOAuthService.
 *
 * Endpoint protokol OAuth (metadata, authorize, register, token,
 * revoke) membalas JSON mentah sesuai RFC, bukan envelope API.
 * Endpoint consent dan connected apps memakai JWT login web lewat
 * AuthMiddleware dan envelope Response seperti endpoint Settings lain.
 */
final class McpOAuthController
{
    /** GET /.well-known/oauth-protected-resource[/mcp] */
    public static function protectedResource(array $params = []): void
    {
        $service = self::service();
        if (!$service->isEnabled()) {
            self::rawError(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        self::rawJson(200, $service->protectedResourceMetadata(), [
            'Cache-Control' => 'public, max-age=300',
        ]);
    }

    /** GET /.well-known/oauth-authorization-server */
    public static function authorizationServer(array $params = []): void
    {
        $service = self::service();
        if (!$service->isEnabled()) {
            self::rawError(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        self::rawJson(200, $service->authorizationServerMetadata(), [
            'Cache-Control' => 'public, max-age=300',
        ]);
    }

    /** GET /oauth/authorize -> redirect halaman consent frontend. */
    public static function authorize(array $params = []): void
    {
        try {
            if (!RateLimiter::hit('mcp-oauth-authorize:' . RateLimiter::clientIp(), 120, 600)) {
                self::rawError(429, 'temporarily_unavailable', 'Too many authorization requests', 600);
            }
            $result = self::service()->authorize($_GET);
            if ($result['status'] === 302 && isset($result['headers']['Location'])) {
                http_response_code(302);
                header('Cache-Control: no-store');
                header('Location: ' . $result['headers']['Location']);
                exit();
            }
            self::rawResult($result);
        } catch (Throwable $e) {
            error_log('[MCP OAUTH AUTHORIZE] ' . $e->getMessage());
            self::rawError(500, 'server_error', 'Authorization failed');
        }
    }

    /** GET /api/oauth/authorize/:requestId (JWT login web) */
    public static function consentInfo(array $params = []): void
    {
        try {
            $result = self::service()->consentInfo(
                (string) ($params['requestId'] ?? ''),
                self::userId()
            );
            self::envelope($result, 'Detail permintaan koneksi MCP.');
        } catch (Throwable $e) {
            error_log('[MCP OAUTH CONSENT INFO] ' . $e->getMessage());
            Response::json(null, 500, 'Permintaan koneksi gagal diambil.', false, null, 'server_error');
        }
    }

    /** POST /api/oauth/authorize/:requestId/approve (JWT login web) */
    public static function approve(array $params = []): void
    {
        try {
            $body = is_array($GLOBALS['body'] ?? null) ? $GLOBALS['body'] : [];
            $scopes = $body['scopes'] ?? ($body['scope'] ?? null);
            if ($scopes !== null && !is_array($scopes) && !is_string($scopes)) {
                Response::json(null, 400, 'Scopes tidak valid.', false, null, 'invalid_scope');
            }
            $result = self::service()->approve(
                (string) ($params['requestId'] ?? ''),
                self::userId(),
                $scopes
            );
            self::envelope($result, 'Koneksi MCP disetujui.');
        } catch (Throwable $e) {
            error_log('[MCP OAUTH APPROVE] ' . $e->getMessage());
            Response::json(null, 500, 'Koneksi MCP gagal disetujui.', false, null, 'server_error');
        }
    }

    /** POST /api/oauth/authorize/:requestId/deny (JWT login web) */
    public static function deny(array $params = []): void
    {
        try {
            $result = self::service()->deny(
                (string) ($params['requestId'] ?? ''),
                self::userId()
            );
            self::envelope($result, 'Koneksi MCP ditolak.');
        } catch (Throwable $e) {
            error_log('[MCP OAUTH DENY] ' . $e->getMessage());
            Response::json(null, 500, 'Koneksi MCP gagal ditolak.', false, null, 'server_error');
        }
    }

    /** POST /oauth/register (Dynamic Client Registration, JSON) */
    public static function register(array $params = []): void
    {
        try {
            if (!RateLimiter::hit('mcp-oauth-register:' . RateLimiter::clientIp(), 30, 3600)) {
                self::rawError(429, 'temporarily_unavailable', 'Too many client registrations', 3600);
            }
            $body = is_array($GLOBALS['body'] ?? null) ? $GLOBALS['body'] : [];
            if ($body === []) {
                self::rawError(400, 'invalid_client_metadata', 'JSON client metadata is required');
            }
            self::rawResult(self::service()->registerClient($body));
        } catch (Throwable $e) {
            error_log('[MCP OAUTH REGISTER] ' . $e->getMessage());
            self::rawError(500, 'server_error', 'Client registration failed');
        }
    }

    /** POST /oauth/token (form-urlencoded) */
    public static function token(array $params = []): void
    {
        try {
            if (!RateLimiter::hit('mcp-oauth-token:' . RateLimiter::clientIp(), 120, 600)) {
                self::rawError(429, 'temporarily_unavailable', 'Too many token requests', 600);
            }
            self::rawResult(self::service()->token(self::formBody(), self::basicAuth()));
        } catch (Throwable $e) {
            error_log('[MCP OAUTH TOKEN] ' . $e->getMessage());
            self::rawError(500, 'server_error', 'Token request failed');
        }
    }

    /** POST /oauth/revoke (form-urlencoded) */
    public static function revoke(array $params = []): void
    {
        try {
            if (!RateLimiter::hit('mcp-oauth-revoke:' . RateLimiter::clientIp(), 120, 600)) {
                self::rawError(429, 'temporarily_unavailable', 'Too many revocation requests', 600);
            }
            self::rawResult(self::service()->revoke(self::formBody(), self::basicAuth()));
        } catch (Throwable $e) {
            error_log('[MCP OAUTH REVOKE] ' . $e->getMessage());
            self::rawError(500, 'server_error', 'Revocation failed');
        }
    }

    /** GET /api/settings/mcp-connections (JWT login web) */
    public static function listConnections(array $params = []): void
    {
        try {
            Response::json(
                self::service()->listConnections(self::userId()),
                200,
                'Berhasil mengambil aplikasi terhubung MCP.',
                true
            );
        } catch (Throwable $e) {
            error_log('[MCP OAUTH CONNECTIONS] ' . $e->getMessage());
            Response::json(null, 500, 'Aplikasi terhubung gagal diambil.', false, null, 'server_error');
        }
    }

    /** DELETE /api/settings/mcp-connections/:id (JWT login web) */
    public static function revokeConnection(array $params = []): void
    {
        try {
            $connection = self::service()->revokeConnection(
                self::userId(),
                trim((string) ($params['id'] ?? ''))
            );
            if ($connection === null) {
                Response::json(null, 404, 'Koneksi MCP tidak ditemukan.', false, null, 'connection_not_found');
            }
            Response::json($connection, 200, 'Koneksi MCP dicabut.', true);
        } catch (Throwable $e) {
            error_log('[MCP OAUTH CONNECTION REVOKE] ' . $e->getMessage());
            Response::json(null, 500, 'Koneksi MCP gagal dicabut.', false, null, 'server_error');
        }
    }

    private static function service(): McpOAuthService
    {
        return new McpOAuthService(mcpConfig());
    }

    private static function userId(): string
    {
        $userId = (string) ($GLOBALS['user']['id'] ?? '');
        if ($userId === '') {
            Response::json(null, 401, 'Unauthorized', false, null, 'unauthorized');
        }
        return $userId;
    }

    /** Body form-urlencoded; JSON diterima sebagai fallback. */
    private static function formBody(): array
    {
        if (!empty($_POST)) {
            return $_POST;
        }
        return is_array($GLOBALS['body'] ?? null) ? $GLOBALS['body'] : [];
    }

    /**
     * Client authentication Basic: client_id dan secret di-encode
     * application/x-www-form-urlencoded sebelum base64 (RFC 6749).
     *
     * @return array{client_id: string, client_secret: string}|null
     */
    private static function basicAuth(): ?array
    {
        $header = (string) ($_SERVER['HTTP_AUTHORIZATION'] ?? '');
        if (!str_starts_with(strtolower($header), 'basic ')) {
            return null;
        }
        $decoded = base64_decode(trim(substr($header, 6)), true);
        if ($decoded === false || !str_contains($decoded, ':')) {
            return ['client_id' => '', 'client_secret' => ''];
        }
        [$clientId, $secret] = explode(':', $decoded, 2);
        return [
            'client_id' => urldecode($clientId),
            'client_secret' => urldecode($secret),
        ];
    }

    /**
     * Hasil service ke envelope API untuk endpoint consent/settings.
     *
     * @param array{status: int, headers: array<string, string>, body: array<string, mixed>} $result
     */
    private static function envelope(array $result, string $message): void
    {
        if ($result['status'] >= 200 && $result['status'] < 300) {
            Response::json($result['body'], $result['status'], $message, true);
        }
        Response::json(
            null,
            $result['status'],
            (string) ($result['body']['error_description'] ?? 'Permintaan gagal.'),
            false,
            null,
            (string) ($result['body']['error'] ?? 'server_error')
        );
    }

    /** @param array{status: int, headers: array<string, string>, body: array<string, mixed>} $result */
    private static function rawResult(array $result): void
    {
        self::rawJson($result['status'], $result['body'], $result['headers']);
    }

    /** @param array<string, string> $headers */
    private static function rawError(int $status, string $code, string $description, ?int $retryAfter = null): void
    {
        $headers = ['Cache-Control' => 'no-store'];
        if ($retryAfter !== null) {
            $headers['Retry-After'] = (string) $retryAfter;
        }
        self::rawJson($status, [
            'error' => $code,
            'error_description' => $description,
        ], $headers);
    }

    /**
     * @param array<string, mixed> $body
     * @param array<string, string> $headers
     */
    private static function rawJson(int $status, array $body, array $headers = []): void
    {
        http_response_code($status);
        header('Content-Type: application/json; charset=utf-8');
        header('Pragma: no-cache');
        foreach ($headers as $name => $value) {
            header($name . ': ' . $value);
        }
        echo $body === []
            ? '{}'
            : (json_encode($body, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?: '{}');
        exit();
    }
}
