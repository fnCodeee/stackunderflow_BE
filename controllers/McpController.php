<?php

declare(strict_types=1);

require_once BASE_PATH . '/config/mcp.php';
require_once BASE_PATH . '/mcp/McpServer.php';
require_once BASE_PATH . '/services/McpTokenService.php';
require_once BASE_PATH . '/services/McpOAuthService.php';
require_once BASE_PATH . '/services/ProfileService.php';
require_once BASE_PATH . '/services/CollaborationService.php';
require_once BASE_PATH . '/services/PlannerService.php';
require_once BASE_PATH . '/services/McpWriteService.php';
require_once BASE_PATH . '/services/McpAuditService.php';
require_once BASE_PATH . '/services/McpSecurityService.php';

/**
 * Adapter HTTP tipis untuk McpServer.
 * Logika protokol ada di mcp/McpServer.php. Dependency PAT, profile, collaboration,
 * planner, dan audit disuntikkan dari service layer di sini.
 */
final class McpController
{
    /** @param array<string, string> $params */
    public static function handle(array $params): void
    {
        $config = mcpConfig();
        // Batas eksekusi keras untuk satu request MCP. Deadline
        // lunak di McpServer berhenti sebelum dispatch; ini jaring
        // terakhir supaya handler yang macet tidak menggantung.
        if (function_exists('set_time_limit')) {
            set_time_limit((int) ($config['timeout_seconds'] ?? McpSecurityService::TIMEOUT_SECONDS));
        }
        $maxBody = (int) ($config['max_body_bytes'] ?? McpSecurityService::MAX_BODY_BYTES);
        $declared = $_SERVER['CONTENT_LENGTH'] ?? null;
        $rawBytes = $GLOBALS['raw_body_bytes'] ?? null;
        if (!empty($GLOBALS['body_too_large'])
            || (is_numeric($declared) && (int) $declared > $maxBody)
            || (is_numeric($rawBytes) && (int) $rawBytes > $maxBody)) {
            self::respond([
                'httpStatus' => 413,
                'headers' => ['Content-Type' => 'application/json; charset=utf-8', 'Cache-Control' => 'no-store'],
                'body' => [
                    'jsonrpc' => '2.0',
                    'id' => null,
                    'error' => [
                        'code' => -32600,
                        'message' => 'MCP request body is too large',
                        'data' => ['code' => 'request_too_large'],
                    ],
                ],
            ]);
        }
        $body = is_array($GLOBALS['body'] ?? null) ? $GLOBALS['body'] : [];
        self::respond(self::server()->handle($body, self::headers()));
    }

    /**
     * GET (stream SSE) dan DELETE (session) legacy di /mcp. Server
     * stateless tidak membuka stream dan tidak punya session, jadi
     * 405 Allow: POST dengan body error JSON-RPC.
     *
     * @param array<string, string> $params
     */
    public static function methodNotAllowed(array $params): void
    {
        self::respond(self::server()->methodNotAllowed(self::headers()));
    }

    private static function server(): McpServer
    {
        $config = mcpConfig();
        $oauth = new McpOAuthService($config);
        return new McpServer($config, [
            'authenticatePat' => static fn (string $raw): ?array => McpTokenService::authenticate($raw),
            'authenticateOAuth' => static fn (string $raw): ?array => $oauth->authenticateAccessToken($raw),
            'getMyProfile' => static fn (string $userId): ?array => ProfileService::getMyProfile($userId),
            'searchCollaborations' => static fn (string $userId, array $args): array => CollaborationService::search($userId, $args),
            'getCollaboration' => static fn (string $userId, string $id): ?array => CollaborationService::get($userId, $id),
            'listMyCollaborations' => static fn (string $userId, array $args): array => CollaborationService::listMine($userId, $args),
            'listMyTasks' => static fn (string $userId, array $args): array => PlannerService::listMyTasks($userId, $args),
            'listPlannerMembers' => static fn (string $userId, array $args): array => PlannerService::listMembers($userId, $args),
            'listSkills' => static fn (string $userId, array $args): array => McpWriteService::listSkills($userId, $args),
            'writeTool' => static fn (string $userId, string $tool, array $args, string $clientKey = 'unknown'): array => McpWriteService::call($userId, $tool, $args, $clientKey),
            'rateLimit' => static fn (array $buckets): ?int => McpSecurityService::hitRateLimits($buckets),
            'listApplicants' => static fn (string $userId, array $args): array => McpWriteService::listApplicants($userId, $args),
            'getApplicant' => static fn (string $userId, array $args): array => McpWriteService::getApplicant($userId, $args),
            'audit' => static function (array $entry): void {
                McpAuditService::log($entry);
            },
        ]);
    }

    /** @param array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>} $response */
    private static function respond(array $response): void
    {
        http_response_code($response['httpStatus']);
        foreach ($response['headers'] as $name => $value) {
            header($name . ': ' . $value);
        }
        // Notification legacy dibalas 202 tanpa body.
        if ($response['httpStatus'] !== 202) {
            echo json_encode($response['body'], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?: '{"jsonrpc":"2.0","id":null,"error":{"code":-32603,"message":"Internal error"}}';
        }
        exit();
    }

    /** @return array<string, string> */
    private static function headers(): array
    {
        $headers = [];
        foreach ($_SERVER as $key => $value) {
            if (!is_string($value) || !str_starts_with($key, 'HTTP_')) {
                continue;
            }
            $name = strtolower(str_replace('_', '-', substr($key, 5)));
            $headers[$name] = $value;
        }
        if (isset($_SERVER['CONTENT_TYPE']) && is_string($_SERVER['CONTENT_TYPE'])) {
            $headers['content-type'] = $_SERVER['CONTENT_TYPE'];
        }
        if (isset($_SERVER['CONTENT_LENGTH']) && is_numeric($_SERVER['CONTENT_LENGTH'])) {
            $headers['content-length'] = (string) $_SERVER['CONTENT_LENGTH'];
        } elseif (isset($GLOBALS['raw_body_bytes']) && is_numeric($GLOBALS['raw_body_bytes'])) {
            $headers['content-length'] = (string) $GLOBALS['raw_body_bytes'];
        }
        // IP langsung untuk audit hash. Header ini dibuat server sendiri,
        // bukan dipercaya dari client.
        $headers['x-client-ip'] = (string) ($_SERVER['REMOTE_ADDR'] ?? '');
        return $headers;
    }
}
