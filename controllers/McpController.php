<?php

declare(strict_types=1);

require_once BASE_PATH . '/config/mcp.php';
require_once BASE_PATH . '/mcp/McpServer.php';

/**
 * Adapter HTTP tipis untuk McpServer.
 * Logika protokol ada di mcp/McpServer.php agar bisa diuji tanpa server.
 */
final class McpController
{
    /** @param array<string, string> $params */
    public static function handle(array $params): void
    {
        $body = is_array($GLOBALS['body'] ?? null) ? $GLOBALS['body'] : [];
        $server = new McpServer(mcpConfig());
        $response = $server->handle($body, self::headers());

        http_response_code($response['httpStatus']);
        foreach ($response['headers'] as $name => $value) {
            header($name . ': ' . $value);
        }
        echo json_encode($response['body'], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?: '{"jsonrpc":"2.0","id":null,"error":{"code":-32603,"message":"Internal error"}}';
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
        return $headers;
    }
}
