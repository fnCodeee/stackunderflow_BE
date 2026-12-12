<?php

declare(strict_types=1);

/**
 * mcp/McpServer.php
 * Handler MCP stateless Fase 0 (dev lokal).
 *
 * Seam publiknya handle(): terima JSON-RPC yang sudah terdecode, header HTTP
 * yang sudah dinormalisasi ke huruf kecil, dan config. Hasilnya status HTTP,
 * header respons, dan body JSON-RPC. Handler ini tidak membaca $_SERVER,
 * tidak menyentuh database, dan tidak memanggil exit(), jadi bisa diuji
 * langsung tanpa server HTTP.
 *
 * Auth Fase 0 hanya token dev sementara dari env: backend menyimpan hash
 * SHA-256, expiry, dan scope. OAuth/PAT database adalah Fase 1.
 */
final class McpServer
{
    public const PROTOCOL_VERSION = '2026-07-28';

    /** @var array<string, mixed> */
    private array $config;

    /** @param array<string, mixed> $config */
    public function __construct(array $config)
    {
        $this->config = $config;
    }

    /**
     * @param array<string, mixed> $request JSON-RPC request terdecode.
     * @param array<string, string> $headers Header huruf kecil.
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function handle(array $request, array $headers): array
    {
        $rawId = $request['id'] ?? null;
        $id = (is_int($rawId) || is_string($rawId)) ? $rawId : null;

        if (($request['jsonrpc'] ?? null) !== '2.0' || !is_string($request['method'] ?? null) || $id === null
            || (isset($request['params']) && !is_array($request['params']))) {
            return $this->error($id, 400, -32600, 'Invalid Request', 'invalid_request');
        }

        $method = $request['method'];
        $params = is_array($request['params'] ?? null) ? $request['params'] : [];

        if (empty($this->config['enabled'])) {
            return $this->error($id, 503, -32000, 'MCP is disabled', 'mcp_disabled');
        }
        if (strtolower((string)($this->config['app_env'] ?? 'production')) === 'production') {
            return $this->error($id, 503, -32000, 'MCP dev auth is forbidden in production', 'mcp_dev_auth_forbidden');
        }

        $contentType = strtolower(trim(explode(';', (string)($headers['content-type'] ?? ''))[0]));
        if ($contentType !== 'application/json') {
            return $this->error($id, 415, -32600, 'Content-Type must be application/json', 'unsupported_media_type');
        }
        $origin = trim((string)($headers['origin'] ?? ''));
        if ($origin !== '') {
            $originHost = strtolower((string)parse_url($origin, PHP_URL_HOST));
            if (!in_array($originHost, ['127.0.0.1', 'localhost', '::1'], true)) {
                return $this->error($id, 403, -32001, 'Origin is not allowed for dev MCP', 'origin_forbidden');
            }
        }

        $protocolError = $this->validateProtocol($params, $headers);
        if ($protocolError !== null) {
            return $this->error($id, 400, -32602, $protocolError[1], $protocolError[0]);
        }

        $headerMethod = $headers['mcp-method'] ?? null;
        if ($headerMethod === null || $headerMethod !== $method) {
            return $this->error($id, 400, -32602, 'Mcp-Method header does not match JSON-RPC method', 'header_mismatch');
        }

        $authError = $this->authorize($headers);
        if ($authError !== null) {
            return $this->error($id, $authError[0], -32001, $authError[2], $authError[1]);
        }

        return match ($method) {
            'server/discover' => $this->result($id, $this->discoverResult()),
            'tools/list' => $this->result($id, $this->toolsListResult()),
            'tools/call' => $this->callTool($id, $params, $headers),
            default => $this->error($id, 400, -32601, 'Method not found', 'method_not_found'),
        };
    }

    /** @param array<string, mixed> $params @param array<string, string> $headers @return array{0: string, 1: string}|null */
    private function validateProtocol(array $params, array $headers): ?array
    {
        $meta = is_array($params['_meta'] ?? null) ? $params['_meta'] : [];
        $metaVersion = $meta['io.modelcontextprotocol/protocolVersion'] ?? null;
        $headerVersion = $headers['mcp-protocol-version'] ?? null;
        $clientInfo = $meta['io.modelcontextprotocol/clientInfo'] ?? null;
        $clientCapabilities = $meta['io.modelcontextprotocol/clientCapabilities'] ?? null;
        if ($metaVersion === null || $headerVersion === null || !is_array($clientInfo)
            || !is_string($clientInfo['name'] ?? null) || !is_string($clientInfo['version'] ?? null)
            || (!is_array($clientCapabilities) && !$clientCapabilities instanceof stdClass)) {
            return ['missing_request_metadata', 'MCP protocol version, clientInfo, and clientCapabilities are required'];
        }

        foreach ([$metaVersion, $headerVersion] as $version) {
            if ($version !== null && $version !== self::PROTOCOL_VERSION) {
                return ['unsupported_protocol_version', 'Unsupported MCP protocol version'];
            }
        }
        if ($metaVersion !== null && $headerVersion !== null && $metaVersion !== $headerVersion) {
            return ['header_mismatch', 'MCP protocol version header does not match request metadata'];
        }
        return null;
    }

    /** @param array<string, string> $headers @return array{0: int, 1: string, 2: string}|null */
    private function authorize(array $headers): ?array
    {
        $expectedHash = strtolower(trim((string)($this->config['dev_token_hash'] ?? '')));
        if ($expectedHash === '') {
            return [503, 'mcp_auth_not_configured', 'MCP dev auth is not configured'];
        }

        $authorization = trim((string)($headers['authorization'] ?? ''));
        if (!str_starts_with(strtolower($authorization), 'bearer ')) {
            return [401, 'unauthorized', 'Missing MCP bearer token'];
        }

        $presented = trim(substr($authorization, 7));
        if ($presented === '' || !hash_equals($expectedHash, hash('sha256', $presented))) {
            return [401, 'unauthorized', 'Invalid MCP bearer token'];
        }

        $expiresAt = (int)($this->config['dev_token_expires_at'] ?? 0);
        if ($expiresAt <= 0 || $expiresAt < time()) {
            return [401, 'token_expired', 'MCP dev token has expired'];
        }

        $scopes = $this->config['dev_scopes'] ?? [];
        if (!is_array($scopes) || !in_array('mcp:dev', $scopes, true)) {
            return [403, 'insufficient_scope', 'MCP dev scope is required'];
        }

        return null;
    }

    /** @return array<string, mixed> */
    private function discoverResult(): array
    {
        return [
            'supportedVersions' => [self::PROTOCOL_VERSION],
            'capabilities' => [
                'tools' => ['listChanged' => false],
            ],
            'serverInfo' => [
                'name' => 'underflow-mcp',
                'title' => 'Underflow MCP',
                'version' => '0.1.0-dev',
            ],
            'instructions' => 'Fase 0 dev spike. Only safe diagnostic tools are available. Private Underflow data tools require Fase 1 OAuth and scopes.',
            'ttlMs' => 30000,
            'cacheScope' => 'private',
        ];
    }

    /** @return array<string, mixed> */
    private function toolsListResult(): array
    {
        return [
            'tools' => $this->tools(),
            'ttlMs' => 30000,
            'cacheScope' => 'private',
        ];
    }

    /** @return array<int, array<string, mixed>> */
    private function tools(): array
    {
        $annotations = [
            'readOnlyHint' => true,
            'destructiveHint' => false,
            'idempotentHint' => true,
            'openWorldHint' => false,
        ];

        return [
            [
                'name' => 'underflow_ping',
                'title' => 'Ping Underflow MCP',
                'description' => 'Diagnostic Fase 0 tool. Echoes a short message and reports the MCP protocol version. It does not read Underflow data.',
                'inputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'message' => ['type' => 'string', 'maxLength' => 200],
                    ],
                    'additionalProperties' => false,
                ],
                'outputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'message' => ['type' => 'string'],
                        'protocolVersion' => ['type' => 'string'],
                        'phase' => ['type' => 'string'],
                    ],
                    'required' => ['message', 'protocolVersion', 'phase'],
                    'additionalProperties' => false,
                ],
                'annotations' => $annotations,
            ],
            [
                'name' => 'underflow_server_info',
                'title' => 'Underflow MCP server info',
                'description' => 'Diagnostic Fase 0 tool. Reports server name, phase, enabled write/sensitive flags, and resource URL without private data.',
                'inputSchema' => [
                    'type' => 'object',
                    'properties' => new stdClass(),
                    'additionalProperties' => false,
                ],
                'outputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'name' => ['type' => 'string'],
                        'version' => ['type' => 'string'],
                        'protocolVersion' => ['type' => 'string'],
                        'phase' => ['type' => 'string'],
                        'writeEnabled' => ['type' => 'boolean'],
                        'sensitiveToolsEnabled' => ['type' => 'boolean'],
                        'resourceUrl' => ['type' => 'string'],
                    ],
                    'required' => ['name', 'version', 'protocolVersion', 'phase', 'writeEnabled', 'sensitiveToolsEnabled', 'resourceUrl'],
                    'additionalProperties' => false,
                ],
                'annotations' => $annotations,
            ],
        ];
    }

    /**
     * @param array<string, mixed> $params
     * @param array<string, string> $headers
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function callTool(int|string $id, array $params, array $headers): array
    {
        $name = $params['name'] ?? null;
        if (!is_string($name) || $name === '') {
            return $this->error($id, 400, -32602, 'Tool name is required', 'invalid_params');
        }
        if (($headers['mcp-name'] ?? null) !== $name) {
            return $this->error($id, 400, -32602, 'Mcp-Name header does not match tool name', 'header_mismatch');
        }

        $arguments = is_array($params['arguments'] ?? null) ? $params['arguments'] : [];

        if ($name === 'underflow_ping') {
            $message = $arguments['message'] ?? 'pong';
            if (!is_string($message)) {
                return $this->error($id, 400, -32602, 'message must be a string', 'invalid_params');
            }
            $structured = [
                'message' => mb_substr(trim($message), 0, 200),
                'protocolVersion' => self::PROTOCOL_VERSION,
                'phase' => 'fase-0-dev',
            ];
            return $this->toolResult($id, $structured);
        }

        if ($name === 'underflow_server_info') {
            $structured = [
                'name' => 'underflow-mcp',
                'version' => '0.1.0-dev',
                'protocolVersion' => self::PROTOCOL_VERSION,
                'phase' => 'fase-0-dev',
                'writeEnabled' => !empty($this->config['write_enabled']),
                'sensitiveToolsEnabled' => !empty($this->config['sensitive_tools_enabled']),
                'resourceUrl' => (string)($this->config['resource_url'] ?? ''),
            ];
            return $this->toolResult($id, $structured);
        }

        return $this->error($id, 400, -32602, 'Unknown tool', 'unknown_tool');
    }

    /** @param array<string, mixed> $structured @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>} */
    private function toolResult(int|string $id, array $structured): array
    {
        return $this->result($id, [
            'content' => [[
                'type' => 'text',
                'text' => json_encode($structured, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?: '{}',
            ]],
            'structuredContent' => $structured,
            'isError' => false,
        ]);
    }

    /** @param array<string, mixed> $result @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>} */
    private function result(int|string $id, array $result): array
    {
        return [
            'httpStatus' => 200,
            'headers' => ['Content-Type' => 'application/json; charset=utf-8', 'Cache-Control' => 'no-store'],
            'body' => ['jsonrpc' => '2.0', 'id' => $id, 'result' => $result],
        ];
    }

    /** @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>} */
    private function error(int|string|null $id, int $httpStatus, int $code, string $message, string $errorCode): array
    {
        $headers = ['Content-Type' => 'application/json; charset=utf-8', 'Cache-Control' => 'no-store'];
        if ($httpStatus === 401) {
            $headers['WWW-Authenticate'] = 'Bearer realm="underflow-mcp"';
        }
        return [
            'httpStatus' => $httpStatus,
            'headers' => $headers,
            'body' => [
                'jsonrpc' => '2.0',
                'id' => $id,
                'error' => [
                    'code' => $code,
                    'message' => $message,
                    'data' => ['code' => $errorCode],
                ],
            ],
        ];
    }
}
