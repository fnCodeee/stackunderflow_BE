<?php

declare(strict_types=1);

/**
 * mcp/McpServer.php
 * Handler MCP stateless Fase 0 + Fase 1 slice pertama (dev lokal).
 *
 * Seam publiknya handle(): terima JSON-RPC yang sudah terdecode, header
 * HTTP huruf kecil, config, dan dependency callable dari controller.
 * Handler tidak membaca $_SERVER dan tidak memanggil exit().
 *
 * Auth:
 * - PAT database berawalan uf_mcp_ divalidasi service layer. Scope
 *   menentukan tool yang terlihat dan boleh dipanggil.
 * - Token dev env Fase 0 tetap ada khusus non-production untuk tool
 *   diagnostik. Token dev tidak punya user, jadi tidak bisa membaca
 *   profile walaupun scope-nya diubah manual.
 * - JWT login web ditolak: bukan PAT dan hash-nya tidak cocok token dev.
 *
 * Setiap tools/call diaudit lewat dependency audit, sukses maupun gagal,
 * tanpa payload.
 */
final class McpServer
{
    public const PROTOCOL_VERSION = '2026-07-28';

    /** @var array<string, mixed> */
    private array $config;

    /** @var array<string, callable> */
    private array $deps;

    /** @var array<string, mixed>|null Context auth request berjalan. */
    private ?array $auth = null;

    /**
     * @param array<string, mixed> $config
     * @param array<string, callable> $deps authenticatePat, getMyProfile, audit
     */
    public function __construct(array $config, array $deps = [])
    {
        $this->config = $config;
        $this->deps = $deps;
    }

    /**
     * @param array<string, mixed> $request JSON-RPC request terdecode.
     * @param array<string, string> $headers Header huruf kecil.
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function handle(array $request, array $headers): array
    {
        $this->auth = null;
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

        $contentType = strtolower(trim(explode(';', (string) ($headers['content-type'] ?? ''))[0]));
        if ($contentType !== 'application/json') {
            return $this->error($id, 415, -32600, 'Content-Type must be application/json', 'unsupported_media_type');
        }
        $origin = trim((string) ($headers['origin'] ?? ''));
        if ($origin !== '' && $this->isDevEnv()) {
            $originHost = strtolower((string) parse_url($origin, PHP_URL_HOST));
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
            if ($method === 'tools/call') {
                $this->audit($params, $headers, 'failure', $authError[1]);
            }
            return $this->error($id, $authError[0], -32001, $authError[2], $authError[1]);
        }

        return match ($method) {
            'server/discover' => $this->result($id, $this->discoverResult()),
            'tools/list' => $this->result($id, $this->toolsListResult()),
            'tools/call' => $this->callTool($id, $params, $headers),
            default => $this->error($id, 400, -32601, 'Method not found', 'method_not_found'),
        };
    }

    private function isDevEnv(): bool
    {
        return strtolower((string) ($this->config['app_env'] ?? 'production')) !== 'production';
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

    /**
     * @param array<string, string> $headers
     * @return array{0: int, 1: string, 2: string}|null
     */
    private function authorize(array $headers): ?array
    {
        $authorization = trim((string) ($headers['authorization'] ?? ''));
        if (!str_starts_with(strtolower($authorization), 'bearer ')) {
            return [401, 'unauthorized', 'Missing MCP bearer credential'];
        }
        $presented = trim(substr($authorization, 7));
        if ($presented === '') {
            return [401, 'unauthorized', 'Missing MCP bearer credential'];
        }

        if (str_starts_with($presented, 'uf_mcp_')) {
            return $this->authorizePat($presented);
        }

        return $this->authorizeDevToken($presented);
    }

    /** @return array{0: int, 1: string, 2: string}|null */
    private function authorizePat(string $presented): ?array
    {
        if (empty($this->config['pat_enabled'])) {
            return [503, 'mcp_pat_disabled', 'MCP personal access tokens are disabled'];
        }
        $authenticate = $this->deps['authenticatePat'] ?? null;
        if (!is_callable($authenticate)) {
            return [503, 'mcp_auth_not_configured', 'MCP token auth is not configured'];
        }
        try {
            $context = $authenticate($presented);
        } catch (Throwable $e) {
            error_log('[MCP AUTH] ' . $e->getMessage());
            return [503, 'mcp_auth_unavailable', 'MCP token auth is unavailable'];
        }
        if (!is_array($context) || empty($context['user_id'])) {
            return [401, 'unauthorized', 'Invalid, expired, or revoked MCP token'];
        }
        $this->auth = [
            'kind' => 'pat',
            'user_id' => (string) $context['user_id'],
            'token_id' => isset($context['token_id']) ? (string) $context['token_id'] : null,
            'client_name' => isset($context['client_name']) ? (string) $context['client_name'] : null,
            'scopes' => is_array($context['scopes'] ?? null) ? array_values($context['scopes']) : [],
        ];
        return null;
    }

    /** @return array{0: int, 1: string, 2: string}|null */
    private function authorizeDevToken(string $presented): ?array
    {
        if (!$this->isDevEnv()) {
            return [503, 'mcp_dev_auth_forbidden', 'MCP dev auth is forbidden in production'];
        }
        $expectedHash = strtolower(trim((string) ($this->config['dev_token_hash'] ?? '')));
        if ($expectedHash === '') {
            return [401, 'unauthorized', 'Invalid MCP bearer credential'];
        }
        if (!hash_equals($expectedHash, hash('sha256', $presented))) {
            return [401, 'unauthorized', 'Invalid MCP bearer credential'];
        }
        $expiresAt = (int) ($this->config['dev_token_expires_at'] ?? 0);
        if ($expiresAt <= 0 || $expiresAt < time()) {
            return [401, 'token_expired', 'MCP dev token has expired'];
        }
        $scopes = $this->config['dev_scopes'] ?? [];
        if (!is_array($scopes) || !in_array('mcp:dev', $scopes, true)) {
            return [403, 'insufficient_scope', 'MCP dev scope is required'];
        }
        $this->auth = [
            'kind' => 'dev',
            'user_id' => null,
            'token_id' => null,
            'client_name' => 'dev-token',
            'scopes' => array_values($scopes),
        ];
        return null;
    }

    /** @return array<int, string> */
    private function scopes(): array
    {
        $scopes = $this->auth['scopes'] ?? [];
        return is_array($scopes) ? $scopes : [];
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
                'version' => '0.2.0-dev',
            ],
            'instructions' => 'Underflow MCP dev. Diagnostic tools need no data scope. get_my_profile needs a personal access token with profile:read scope and returns safe profile fields only.',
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

        $tools = [
            [
                'name' => 'underflow_ping',
                'title' => 'Ping Underflow MCP',
                'description' => 'Diagnostic tool. Echoes a short message and reports the MCP protocol version. It does not read Underflow data.',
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
                'description' => 'Diagnostic tool. Reports server name, phase, enabled write/sensitive flags, and resource URL without private data.',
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

        if (in_array('profile:read', $this->scopes(), true)) {
            $tools[] = [
                'name' => 'get_my_profile',
                'title' => 'Get my Underflow profile',
                'description' => 'Returns the token owner safe profile: username, full name, bio, profile detail, photo URL, skills, and public social links. It does not return email, role, or internal account fields. Takes no arguments.',
                'inputSchema' => [
                    'type' => 'object',
                    'properties' => new stdClass(),
                    'additionalProperties' => false,
                ],
                'outputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'id' => ['type' => 'string'],
                        'username' => ['type' => 'string'],
                        'full_name' => ['type' => 'string'],
                        'bio' => ['type' => 'string'],
                        'profile_detail' => ['type' => 'string'],
                        'photo_url' => ['type' => 'string'],
                        'skills' => [
                            'type' => 'array',
                            'items' => [
                                'type' => 'object',
                                'properties' => [
                                    'id' => ['type' => 'string'],
                                    'name' => ['type' => 'string'],
                                ],
                                'required' => ['id', 'name'],
                                'additionalProperties' => false,
                            ],
                        ],
                        'social_links' => [
                            'type' => 'array',
                            'items' => [
                                'type' => 'object',
                                'properties' => [
                                    'platform' => ['type' => 'string'],
                                    'url' => ['type' => 'string'],
                                ],
                                'required' => ['platform', 'url'],
                                'additionalProperties' => false,
                            ],
                        ],
                    ],
                    'required' => ['id', 'username', 'full_name', 'bio', 'profile_detail', 'photo_url', 'skills', 'social_links'],
                    'additionalProperties' => false,
                ],
                'annotations' => $annotations,
            ];
        }

        return $tools;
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
            $this->audit($params, $headers, 'failure', 'invalid_params');
            return $this->error($id, 400, -32602, 'Tool name is required', 'invalid_params');
        }
        if (($headers['mcp-name'] ?? null) !== $name) {
            $this->audit($params, $headers, 'failure', 'header_mismatch');
            return $this->error($id, 400, -32602, 'Mcp-Name header does not match tool name', 'header_mismatch');
        }

        $arguments = $params['arguments'] ?? [];
        if ($arguments instanceof stdClass) {
            $arguments = get_object_vars($arguments);
        }
        if (!is_array($arguments)) {
            $this->audit($params, $headers, 'failure', 'invalid_params');
            return $this->error($id, 400, -32602, 'arguments must be an object', 'invalid_params');
        }

        if ($name === 'underflow_ping') {
            $message = $arguments['message'] ?? 'pong';
            if (!is_string($message)) {
                $this->audit($params, $headers, 'failure', 'invalid_params');
                return $this->error($id, 400, -32602, 'message must be a string', 'invalid_params');
            }
            $structured = [
                'message' => mb_substr(trim($message), 0, 200),
                'protocolVersion' => self::PROTOCOL_VERSION,
                'phase' => 'fase-1-dev',
            ];
            $this->audit($params, $headers, 'success', null);
            return $this->toolResult($id, $structured);
        }

        if ($name === 'underflow_server_info') {
            $structured = [
                'name' => 'underflow-mcp',
                'version' => '0.2.0-dev',
                'protocolVersion' => self::PROTOCOL_VERSION,
                'phase' => 'fase-1-dev',
                'writeEnabled' => !empty($this->config['write_enabled']),
                'sensitiveToolsEnabled' => !empty($this->config['sensitive_tools_enabled']),
                'resourceUrl' => (string) ($this->config['resource_url'] ?? ''),
            ];
            $this->audit($params, $headers, 'success', null);
            return $this->toolResult($id, $structured);
        }

        if ($name === 'get_my_profile') {
            return $this->callGetMyProfile($id, $params, $headers, $arguments);
        }

        $this->audit($params, $headers, 'failure', 'unknown_tool');
        return $this->error($id, 400, -32602, 'Unknown tool', 'unknown_tool');
    }

    /**
     * @param array<string, mixed> $params
     * @param array<string, string> $headers
     * @param array<string, mixed> $arguments
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function callGetMyProfile(int|string $id, array $params, array $headers, array $arguments): array
    {
        if ($arguments !== []) {
            $this->audit($params, $headers, 'failure', 'invalid_params');
            return $this->error($id, 400, -32602, 'get_my_profile takes no arguments', 'invalid_params');
        }
        if (!in_array('profile:read', $this->scopes(), true)) {
            $this->audit($params, $headers, 'failure', 'insufficient_scope');
            return $this->error($id, 403, -32001, 'profile:read scope is required', 'insufficient_scope');
        }
        $userId = $this->auth['user_id'] ?? null;
        if (!is_string($userId) || $userId === '') {
            $this->audit($params, $headers, 'failure', 'profile_unavailable');
            return $this->error($id, 403, -32001, 'A personal access token is required for profile data', 'profile_unavailable');
        }
        $getMyProfile = $this->deps['getMyProfile'] ?? null;
        if (!is_callable($getMyProfile)) {
            $this->audit($params, $headers, 'failure', 'profile_unavailable');
            return $this->error($id, 503, -32000, 'Profile service is unavailable', 'profile_unavailable');
        }
        try {
            $profile = $getMyProfile($userId);
        } catch (Throwable $e) {
            error_log('[MCP PROFILE] ' . $e->getMessage());
            $this->audit($params, $headers, 'failure', 'profile_unavailable');
            return $this->error($id, 503, -32000, 'Profile service is unavailable', 'profile_unavailable');
        }
        if (!is_array($profile)) {
            $this->audit($params, $headers, 'failure', 'profile_not_found');
            return $this->error($id, 404, -32000, 'Profile not found', 'profile_not_found');
        }
        $this->audit($params, $headers, 'success', null, 'profile', $userId);
        return $this->toolResult($id, $profile);
    }

    /**
     * @param array<string, mixed> $params
     * @param array<string, string> $headers
     */
    private function audit(
        array $params,
        array $headers,
        string $status,
        ?string $errorCode,
        ?string $objectType = null,
        ?string $objectId = null
    ): void {
        $audit = $this->deps['audit'] ?? null;
        if (!is_callable($audit)) {
            return;
        }
        $meta = is_array($params['_meta'] ?? null) ? $params['_meta'] : [];
        $clientInfo = is_array($meta['io.modelcontextprotocol/clientInfo'] ?? null)
            ? $meta['io.modelcontextprotocol/clientInfo']
            : [];
        try {
            $audit([
                'user_id' => $this->auth['user_id'] ?? null,
                'token_id' => $this->auth['token_id'] ?? null,
                'client_name' => is_string($clientInfo['name'] ?? null)
                    ? $clientInfo['name']
                    : ($this->auth['client_name'] ?? null),
                'tool_name' => is_string($params['name'] ?? null) ? $params['name'] : 'unknown',
                'scopes' => $this->scopes(),
                'status' => $status,
                'error_code' => $errorCode,
                'object_type' => $objectType,
                'object_id' => $objectId,
                'ip' => (string) ($headers['x-client-ip'] ?? ''),
                'user_agent' => (string) ($headers['user-agent'] ?? ''),
            ]);
        } catch (Throwable $e) {
            error_log('[MCP AUDIT] ' . $e->getMessage());
        }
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
