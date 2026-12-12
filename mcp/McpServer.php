<?php

declare(strict_types=1);

require_once __DIR__ . '/../utils/CorsPolicy.php';

/**
 * mcp/McpServer.php
 * Handler MCP stateless Fase 0 + Fase 1 slice pertama (dev lokal).
 *
 * Seam publiknya handle(): terima JSON-RPC yang sudah terdecode, header
 * HTTP huruf kecil, config, dan dependency callable dari controller.
 * Handler tidak membaca $_SERVER dan tidak memanggil exit().
 *
 * Auth:
 * - Access token OAuth berawalan uf_oat_ divalidasi service layer
 *   (audience resource MCP, consent, scope read-only).
 * - PAT database berawalan uf_mcp_ divalidasi service layer. Scope
 *   menentukan tool yang terlihat dan boleh dipanggil.
 * - Token dev env Fase 0 tetap ada khusus non-production untuk tool
 *   diagnostik. Token dev tidak punya user, jadi tidak bisa membaca
 *   profile walaupun scope-nya diubah manual.
 * - JWT login web ditolak: bukan PAT dan hash-nya tidak cocok token dev.
 *
 * Origin browser divalidasi setiap request yang membawa header Origin
 * (guard DNS rebinding): loopback selalu boleh untuk dev lokal,
 * https://claude.ai hanya boleh saat issuer/resource MCP adalah HTTPS
 * publik (tunnel/production) atau disebut di MCP_ALLOWED_ORIGINS,
 * origin lain ditolak 403. Request tanpa Origin adalah client
 * non-browser dan tetap wajib auth seperti biasa. Kebijakan yang sama
 * dipakai config/cors.php untuk preflight OPTIONS dan header CORS
 * endpoint discovery/OAuth, lewat method statis di class ini.
 *
 * Setiap tools/call diaudit lewat dependency audit, sukses maupun gagal,
 * tanpa payload.
 *
 * Kompatibilitas legacy: client MCP lama (Claude.ai) memakai lifecycle
 * initialize + notifications/initialized, ping, dan tools/list|call
 * tanpa _meta/header 2026. Request yang membawa _meta protocolVersion
 * atau header Mcp-Method diperlakukan sebagai 2026-07-28 dan tetap
 * ketat; selain itu jalur legacy. Auth wajib di kedua jalur, jadi
 * initialize tanpa kredensial menjawab 401 + WWW-Authenticate supaya
 * client memulai discovery OAuth, bukan 400. Server stateless: tidak
 * menerbitkan Mcp-Session-Id dan mengabaikan yang dikirim client.
 */
final class McpServer
{
    public const PROTOCOL_VERSION = '2026-07-28';
    public const VERSION = '0.3.0-dev';

    /** Versi legacy yang dinegosiasi apa adanya saat initialize. */
    public const LEGACY_PROTOCOL_VERSIONS = [
        '2024-11-05',
        '2025-03-26',
        '2025-06-18',
        '2025-11-25',
    ];

    /** Tool data dan scope wajibnya. Tool diagnostik tidak ada di sini. */
    private const TOOL_SCOPES = [
        'get_my_profile' => 'profile:read',
        'search_collaborations' => 'collab:read',
        'get_collaboration' => 'collab:read',
        'list_my_collaborations' => 'collab:read',
        'list_my_tasks' => 'tasks:read',
    ];

    /** @var array<string, mixed> */
    private array $config;

    /** @var array<string, callable> */
    private array $deps;

    /** @var array<string, mixed>|null Context auth request berjalan. */
    private ?array $auth = null;

    /** Origin browser yang lolos guard request berjalan, untuk header CORS. */
    private ?string $corsOrigin = null;

    /**
     * @param array<string, mixed> $config
     * @param array<string, callable> $deps authenticatePat, authenticateOAuth, getMyProfile,
     *        searchCollaborations, getCollaboration, listMyCollaborations,
     *        listMyTasks, audit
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
        $origin = trim((string) ($headers['origin'] ?? ''));
        $this->corsOrigin = $origin !== '' && self::originAllowed($origin, $this->config)
            ? $origin
            : null;
        $rawId = $request['id'] ?? null;
        $id = (is_int($rawId) || is_string($rawId)) ? $rawId : null;
        $method = $request['method'] ?? null;
        // Notification JSON-RPC tidak membawa id dan tidak dibalas body.
        $isNotification = is_string($method) && str_starts_with($method, 'notifications/');

        if (($request['jsonrpc'] ?? null) !== '2.0' || !is_string($method)
            || (!$isNotification && $id === null)
            || ($rawId !== null && $id === null)
            || (isset($request['params']) && !is_array($request['params']))) {
            return $this->error($id, 400, -32600, 'Invalid Request', 'invalid_request');
        }

        $params = is_array($request['params'] ?? null) ? $request['params'] : [];

        if (empty($this->config['enabled'])) {
            return $this->error($id, 503, -32000, 'MCP is disabled', 'mcp_disabled');
        }

        $contentType = strtolower(trim(explode(';', (string) ($headers['content-type'] ?? ''))[0]));
        if ($contentType !== 'application/json') {
            return $this->error($id, 415, -32600, 'Content-Type must be application/json', 'unsupported_media_type');
        }
        if ($origin !== '' && $this->corsOrigin === null) {
            return $this->error($id, 403, -32001, 'Origin is not allowed for MCP', 'origin_forbidden');
        }

        // Sinyal 2026: _meta protocolVersion atau header Mcp-Method.
        // Tanpa keduanya request adalah legacy (initialize/ping/tools
        // ala Claude.ai) dan tidak wajib membawa metadata 2026.
        $meta = is_array($params['_meta'] ?? null) ? $params['_meta'] : [];
        $is2026 = array_key_exists('io.modelcontextprotocol/protocolVersion', $meta)
            || isset($headers['mcp-method']);

        if ($is2026) {
            $protocolError = $this->validateProtocol($params, $headers);
            if ($protocolError !== null) {
                return $this->error($id, 400, -32602, $protocolError[1], $protocolError[0]);
            }

            $headerMethod = $headers['mcp-method'] ?? null;
            if ($headerMethod === null || $headerMethod !== $method) {
                return $this->error($id, 400, -32602, 'Mcp-Method header does not match JSON-RPC method', 'header_mismatch');
            }
        }

        // Auth sebelum validasi legacy: initialize tanpa kredensial
        // harus 401 + WWW-Authenticate agar client memulai OAuth.
        $authError = $this->authorize($headers);
        if ($authError !== null) {
            if ($method === 'tools/call') {
                $this->audit($params, $headers, 'failure', $authError[1]);
            }
            return $this->error($id, $authError[0], -32001, $authError[2], $authError[1]);
        }

        if (!$is2026) {
            $legacyError = $this->validateLegacyHeaders($headers);
            if ($legacyError !== null) {
                return $this->error($id, 400, -32602, $legacyError[1], $legacyError[0]);
            }
        }

        return match ($method) {
            'initialize' => $this->initialize($id, $params),
            'ping' => $this->result($id, new stdClass()),
            'server/discover' => $is2026
                ? $this->result($id, $this->discoverResult())
                : $this->error($id, 400, -32602, 'MCP protocol version, clientInfo, and clientCapabilities are required', 'missing_request_metadata'),
            'tools/list' => $this->result($id, $this->toolsListResult(!$is2026)),
            'tools/call' => $this->callTool($id, $params, $headers, $is2026),
            default => $isNotification
                ? $this->accepted()
                : $this->error($id, 400, -32601, 'Method not found', 'method_not_found'),
        };
    }

    private function isDevEnv(): bool
    {
        return strtolower((string) ($this->config['app_env'] ?? 'production')) !== 'production';
    }

    /**
     * Path yang header CORS-nya mengikuti kebijakan origin MCP, bukan
     * allowlist frontend: endpoint MCP, discovery OAuth, dan endpoint
     * protokol OAuth yang mungkin dipanggil client browser.
     */
    public static function isMcpCorsPath(string $path): bool
    {
        return in_array(rtrim($path, '/') ?: '/', [
            '/mcp',
            '/.well-known/oauth-protected-resource',
            '/.well-known/oauth-protected-resource/mcp',
            '/.well-known/oauth-authorization-server',
            '/oauth/register',
            '/oauth/token',
            '/oauth/revoke',
        ], true);
    }

    /**
     * Apakah Origin browser ini boleh memanggil endpoint MCP.
     *
     * - Loopback (localhost, 127.0.0.1, ::1) selalu boleh: dev lokal.
     * - Di dev, origin IPv4 private LAN dan tunnel MCP dev juga boleh.
     * - Origin yang disebut eksplisit di config allowed_origins
     *   (env MCP_ALLOWED_ORIGINS) boleh.
     * - https://claude.ai boleh hanya bila issuer atau resource MCP
     *   adalah HTTPS publik, tanda server memang dibuka lewat tunnel
     *   atau production untuk client Claude. Selama issuer/resource
     *   masih loopback, claude.ai ditolak seperti origin asing lain.
     * - Selain itu ditolak, termasuk origin tidak valid seperti "null"
     *   atau yang membawa path.
     *
     * @param array<string, mixed> $config
     */
    public static function originAllowed(string $origin, array $config): bool
    {
        $normalized = self::normalizeOrigin($origin);
        if ($normalized === null) {
            return false;
        }
        $host = strtolower((string) parse_url($normalized, PHP_URL_HOST));
        if (self::isLoopbackHost($host)) {
            return true;
        }
        // Dev di WiFi mana pun: origin IPv4 private LAN dan domain
        // tunnel MCP dev boleh, supaya ganti IP tidak kena 403 lagi.
        // Production tidak: hanya loopback/allowlist/claude publik.
        $isDev = strtolower((string) ($config['app_env'] ?? 'production')) !== 'production';
        if ($isDev && (CorsPolicy::isPrivateLanHost($host)
            || $normalized === 'https://mcp-underflow.lorem.web.id')) {
            return true;
        }
        $allowed = $config['allowed_origins'] ?? [];
        if (is_array($allowed)) {
            foreach ($allowed as $candidate) {
                if (is_string($candidate) && self::normalizeOrigin($candidate) === $normalized) {
                    return true;
                }
            }
        }
        return $normalized === 'https://claude.ai'
            && (self::isPublicHttpsUrl((string) ($config['issuer_url'] ?? ''))
                || self::isPublicHttpsUrl((string) ($config['resource_url'] ?? '')));
    }

    /**
     * Header CORS untuk respons aktual (bukan preflight). Kosong bila
     * origin tidak ada atau tidak boleh, supaya browser tidak bisa
     * membaca respons untuk origin yang ditolak guard.
     *
     * @param array<string, mixed> $config
     * @return array<string, string>
     */
    public static function corsResponseHeaders(string $origin, array $config): array
    {
        $origin = trim($origin);
        if ($origin === '' || !self::originAllowed($origin, $config)) {
            return [];
        }
        return [
            'Access-Control-Allow-Origin' => $origin,
            'Vary' => 'Origin',
            'Access-Control-Expose-Headers' => 'WWW-Authenticate, MCP-Protocol-Version, Mcp-Method, Mcp-Name, Mcp-Session-Id',
        ];
    }

    /**
     * Jawaban preflight OPTIONS untuk path MCP/discovery/OAuth.
     * Null berarti path ini bukan urusan CORS MCP (config/cors.php
     * memakai aturan frontend seperti biasa). Origin yang ditolak
     * menerima 403 tanpa Access-Control-Allow-Origin.
     *
     * @param array<string, mixed> $config
     * @return array{httpStatus: int, headers: array<string, string>}|null
     */
    public static function corsPreflight(string $path, string $origin, array $config): ?array
    {
        $path = rtrim($path, '/') ?: '/';
        if (!self::isMcpCorsPath($path)) {
            return null;
        }
        $methods = str_starts_with($path, '/.well-known/') ? 'GET, OPTIONS' : 'POST, OPTIONS';
        $headers = [
            'Vary' => 'Origin, Access-Control-Request-Headers',
            'Access-Control-Allow-Methods' => $methods,
            'Access-Control-Allow-Headers' => 'Content-Type, Authorization, MCP-Protocol-Version, Mcp-Method, Mcp-Name, Mcp-Session-Id, Last-Event-ID',
            'Access-Control-Expose-Headers' => 'WWW-Authenticate, MCP-Protocol-Version, Mcp-Method, Mcp-Name, Mcp-Session-Id',
            'Access-Control-Max-Age' => '86400',
        ];
        $origin = trim($origin);
        if ($origin === '') {
            return ['httpStatus' => 200, 'headers' => $headers];
        }
        if (!self::originAllowed($origin, $config)) {
            return ['httpStatus' => 403, 'headers' => ['Vary' => 'Origin']];
        }
        $headers['Access-Control-Allow-Origin'] = $origin;
        return ['httpStatus' => 200, 'headers' => $headers];
    }

    /**
     * Normalisasi origin menjadi scheme://host[:port] huruf kecil.
     * Null bila bukan origin valid: scheme selain http/https, tanpa
     * host, atau membawa userinfo/path/query/fragment.
     */
    private static function normalizeOrigin(string $origin): ?string
    {
        $origin = rtrim(trim($origin), '/');
        if ($origin === '') {
            return null;
        }
        $parts = parse_url($origin);
        if (!is_array($parts)) {
            return null;
        }
        $scheme = strtolower((string) ($parts['scheme'] ?? ''));
        $host = strtolower(trim((string) ($parts['host'] ?? ''), '[]'));
        if (!in_array($scheme, ['http', 'https'], true) || $host === ''
            || isset($parts['user']) || isset($parts['pass'])
            || isset($parts['query']) || isset($parts['fragment'])
            || (isset($parts['path']) && $parts['path'] !== '' && $parts['path'] !== '/')) {
            return null;
        }
        $hostPart = str_contains($host, ':') ? '[' . $host . ']' : $host;
        $port = isset($parts['port']) ? ':' . $parts['port'] : '';
        return $scheme . '://' . $hostPart . $port;
    }

    private static function isLoopbackHost(string $host): bool
    {
        return in_array(trim(strtolower($host), '[]'), ['127.0.0.1', 'localhost', '::1'], true);
    }

    /**
     * URL https publik: mode tunnel/production. Host IP privat atau
     * reserved (LAN) tidak dihitung publik, sama seperti loopback.
     */
    private static function isPublicHttpsUrl(string $url): bool
    {
        $parts = parse_url(trim($url));
        if (!is_array($parts)) {
            return false;
        }
        $host = trim(strtolower((string) ($parts['host'] ?? '')), '[]');
        if (strtolower((string) ($parts['scheme'] ?? '')) !== 'https'
            || $host === ''
            || self::isLoopbackHost($host)) {
            return false;
        }
        if (filter_var($host, FILTER_VALIDATE_IP) !== false) {
            return filter_var(
                $host,
                FILTER_VALIDATE_IP,
                FILTER_FLAG_NO_PRIV_RANGE | FILTER_FLAG_NO_RES_RANGE
            ) !== false;
        }
        return true;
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
     * Validasi header jalur legacy. MCP-Protocol-Version boleh absen
     * (client lama tidak mengirimnya); bila ada harus versi legacy
     * yang didukung. Header versi 2026 tanpa _meta berarti metadata
     * 2026 hilang, bukan legacy. Mcp-Session-Id diabaikan karena
     * server stateless, formatnya saja yang dicek.
     *
     * @param array<string, string> $headers
     * @return array{0: string, 1: string}|null
     */
    private function validateLegacyHeaders(array $headers): ?array
    {
        $version = $headers['mcp-protocol-version'] ?? null;
        if ($version !== null) {
            if ($version === self::PROTOCOL_VERSION) {
                return ['missing_request_metadata', 'MCP protocol version, clientInfo, and clientCapabilities are required'];
            }
            if (!in_array($version, self::LEGACY_PROTOCOL_VERSIONS, true)) {
                return ['unsupported_protocol_version', 'Unsupported MCP protocol version'];
            }
        }
        $sessionId = $headers['mcp-session-id'] ?? null;
        if ($sessionId !== null
            && preg_match('/^[A-Za-z0-9._~+\/-]{1,256}$/', $sessionId) !== 1) {
            return ['invalid_params', 'Mcp-Session-Id header format is invalid'];
        }
        return null;
    }

    /**
     * Lifecycle legacy initialize. Versi yang didukung dinegosiasi apa
     * adanya; versi lain dijawab versi legacy terbaru yang didukung
     * server, sesuai aturan negosiasi MCP. Tanpa Mcp-Session-Id:
     * server stateless dan client legacy menerima ketiadaannya.
     *
     * @param array<string, mixed> $params
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function initialize(int|string|null $id, array $params): array
    {
        $requested = $params['protocolVersion'] ?? null;
        if (!is_string($requested) || trim($requested) === '') {
            return $this->error($id, 400, -32602, 'protocolVersion is required', 'invalid_params');
        }
        foreach (['capabilities', 'clientInfo'] as $field) {
            $value = $params[$field] ?? null;
            if ($value !== null && !is_array($value) && !$value instanceof stdClass) {
                return $this->error($id, 400, -32602, $field . ' must be an object', 'invalid_params');
            }
        }
        $clientInfo = is_array($params['clientInfo'] ?? null) ? $params['clientInfo'] : [];
        foreach (['name', 'version'] as $field) {
            if (isset($clientInfo[$field]) && !is_string($clientInfo[$field])) {
                return $this->error($id, 400, -32602, 'clientInfo.' . $field . ' must be a string', 'invalid_params');
            }
        }

        $supported = [...self::LEGACY_PROTOCOL_VERSIONS, self::PROTOCOL_VERSION];
        $negotiated = in_array($requested, $supported, true)
            ? $requested
            : self::LEGACY_PROTOCOL_VERSIONS[array_key_last(self::LEGACY_PROTOCOL_VERSIONS)];

        return $this->result($id, [
            'protocolVersion' => $negotiated,
            'capabilities' => [
                'tools' => ['listChanged' => false],
            ],
            'serverInfo' => [
                'name' => 'underflow-mcp',
                'title' => 'Underflow MCP',
                'version' => self::VERSION,
            ],
            'instructions' => $this->instructions(),
        ], ['MCP-Protocol-Version' => $negotiated]);
    }

    /**
     * Respons untuk method HTTP selain POST di /mcp (GET stream SSE
     * dan DELETE session legacy). Server stateless tidak membuka
     * stream dan tidak punya session, jadi 405 + Allow: POST dengan
     * body error JSON-RPC, yang diizinkan spec streamable HTTP.
     *
     * @param array<string, string> $headers Header huruf kecil.
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function methodNotAllowed(array $headers): array
    {
        $this->auth = null;
        $origin = trim((string) ($headers['origin'] ?? ''));
        $this->corsOrigin = $origin !== '' && self::originAllowed($origin, $this->config)
            ? $origin
            : null;
        return $this->error(
            null,
            405,
            -32000,
            'Method not allowed. Use POST for MCP requests.',
            'method_not_allowed',
            ['Allow' => 'POST']
        );
    }

    /** Balasan notification: 202 tanpa body. */
    private function accepted(): array
    {
        $headers = $this->responseHeaders();
        unset($headers['Content-Type']);
        return ['httpStatus' => 202, 'headers' => $headers, 'body' => []];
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
        if (str_starts_with($presented, 'uf_oat_')) {
            return $this->authorizeOAuth($presented);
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
            'oauth_token_id' => null,
            'client_id' => null,
            'client_name' => isset($context['client_name']) ? (string) $context['client_name'] : null,
            'scopes' => is_array($context['scopes'] ?? null) ? array_values($context['scopes']) : [],
        ];
        return null;
    }

    /** @return array{0: int, 1: string, 2: string}|null */
    private function authorizeOAuth(string $presented): ?array
    {
        if (($this->config['oauth_enabled'] ?? true) === false) {
            return [503, 'mcp_oauth_disabled', 'MCP OAuth is disabled'];
        }
        $authenticate = $this->deps['authenticateOAuth'] ?? null;
        if (!is_callable($authenticate)) {
            return [503, 'mcp_auth_not_configured', 'MCP OAuth auth is not configured'];
        }
        try {
            $context = $authenticate($presented);
        } catch (Throwable $e) {
            error_log('[MCP OAUTH AUTH] ' . $e->getMessage());
            return [503, 'mcp_auth_unavailable', 'MCP OAuth auth is unavailable'];
        }
        if (!is_array($context) || empty($context['user_id'])) {
            return [401, 'unauthorized', 'Invalid, expired, or revoked MCP OAuth token'];
        }
        $this->auth = [
            'kind' => 'oauth',
            'user_id' => (string) $context['user_id'],
            'token_id' => null,
            'oauth_token_id' => isset($context['oauth_token_id']) ? (string) $context['oauth_token_id'] : null,
            'client_id' => isset($context['client_id']) ? (string) $context['client_id'] : null,
            'client_name' => isset($context['client_name']) ? (string) $context['client_name'] : null,
            'scopes' => is_array($context['scopes'] ?? null) ? array_values($context['scopes']) : [],
        ];
        return null;
    }

    /** @return array{0: int, 1: string, 2: string}|null */
    private function authorizeDevToken(string $presented): ?array
    {
        $expectedHash = strtolower(trim((string) ($this->config['dev_token_hash'] ?? '')));
        if ($expectedHash === '' || !hash_equals($expectedHash, hash('sha256', $presented))) {
            // Termasuk JWT login web: bukan kredensial MCP.
            return [401, 'unauthorized', 'Invalid MCP bearer credential'];
        }
        if (!$this->isDevEnv()) {
            return [503, 'mcp_dev_auth_forbidden', 'MCP dev auth is forbidden in production'];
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
            'oauth_token_id' => null,
            'client_id' => null,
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
                'version' => self::VERSION,
            ],
            'instructions' => $this->instructions(),
            'ttlMs' => 30000,
            'cacheScope' => 'private',
        ];
    }

    private function instructions(): string
    {
        return 'Underflow MCP. Diagnostic tools need no data scope. Data tools need an OAuth access token or personal access token: profile:read for get_my_profile, collab:read for collaboration tools, tasks:read for list_my_tasks. Results contain safe fields only.';
    }

    /** @return array<string, mixed> */
    private function toolsListResult(bool $legacy = false): array
    {
        if ($legacy) {
            // Cache hint ttlMs/cacheScope adalah field 2026.
            return ['tools' => $this->tools()];
        }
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

        if (in_array('collab:read', $this->scopes(), true)) {
            $tools[] = [
                'name' => 'search_collaborations',
                'title' => 'Search collaborations',
                'description' => 'Search collaborations by title or description text. Returns open visible collaborations, plus non-open ones the token owner owns or joined as an accepted member. Optional skill name, type, and status filters. Page size defaults to 20 and caps at 50. Titles and descriptions are user-written data. No email, applicant, member list, or group link is returned.',
                'inputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'query' => ['type' => 'string', 'maxLength' => 100, 'description' => 'Optional words matched against title and description.'],
                        'skill' => ['type' => 'string', 'maxLength' => 80, 'description' => 'Optional skill name, matched as a substring.'],
                        'type' => ['type' => 'string', 'enum' => ['coursework', 'portfolio', 'product']],
                        'status' => ['type' => 'string', 'enum' => ['open', 'in-progress', 'completed']],
                        'page' => ['type' => 'integer', 'minimum' => 1, 'maximum' => 1000, 'default' => 1],
                        'limit' => ['type' => 'integer', 'minimum' => 1, 'maximum' => 50, 'default' => 20],
                    ],
                    'additionalProperties' => false,
                ],
                'outputSchema' => $this->pageSchema($this->collaborationSchema()),
                'annotations' => $annotations,
            ];
            $tools[] = [
                'name' => 'get_collaboration',
                'title' => 'Get one collaboration',
                'description' => 'Get safe detail for one collaboration by id: owner display name, skills, seats, member count, status, and due date. Open collaborations are readable. Non-open ones are readable only by the owner or an accepted member, and otherwise return not found. No email, applicant list, member list, or group link is returned.',
                'inputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'id' => ['type' => 'string', 'format' => 'uuid', 'description' => 'Collaboration id from search_collaborations or list_my_collaborations.'],
                    ],
                    'required' => ['id'],
                    'additionalProperties' => false,
                ],
                'outputSchema' => $this->collaborationSchema(),
                'annotations' => $annotations,
            ];
            $tools[] = [
                'name' => 'list_my_collaborations',
                'title' => 'List my collaborations',
                'description' => 'List collaborations the token owner owns or joined as an accepted member, with my_role and work_status. Pending applications are not included. Optional status filter. Page size defaults to 20 and caps at 50.',
                'inputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'status' => ['type' => 'string', 'enum' => ['open', 'in-progress', 'completed']],
                        'page' => ['type' => 'integer', 'minimum' => 1, 'maximum' => 1000, 'default' => 1],
                        'limit' => ['type' => 'integer', 'minimum' => 1, 'maximum' => 50, 'default' => 20],
                    ],
                    'additionalProperties' => false,
                ],
                'outputSchema' => $this->pageSchema($this->collaborationSchema()),
                'annotations' => $annotations,
            ];
        }

        if (in_array('tasks:read', $this->scopes(), true)) {
            $tools[] = [
                'name' => 'list_my_tasks',
                'title' => 'List my tasks',
                'description' => 'List planner tasks assigned to the token owner or created by the token owner, only in collaborations where the planner is enabled and the owner is still the collaboration owner or an accepted member. Status defaults to open; use done or all for finished tasks. Optional collaboration and due-date range filters. Page size defaults to 20 and caps at 50. Task block content is not returned.',
                'inputSchema' => [
                    'type' => 'object',
                    'properties' => [
                        'status' => ['type' => 'string', 'enum' => ['open', 'done', 'all'], 'default' => 'open'],
                        'collaboration_id' => ['type' => 'string', 'format' => 'uuid'],
                        'due_from' => ['type' => 'string', 'format' => 'date', 'description' => 'Earliest due date, YYYY-MM-DD. Tasks without a due date are excluded when a date filter is set.'],
                        'due_to' => ['type' => 'string', 'format' => 'date', 'description' => 'Latest due date, YYYY-MM-DD.'],
                        'page' => ['type' => 'integer', 'minimum' => 1, 'maximum' => 1000, 'default' => 1],
                        'limit' => ['type' => 'integer', 'minimum' => 1, 'maximum' => 50, 'default' => 20],
                    ],
                    'additionalProperties' => false,
                ],
                'outputSchema' => $this->pageSchema($this->taskSchema()),
                'annotations' => $annotations,
            ];
        }

        return $tools;
    }

    /**
     * @param array<string, mixed> $params
     * @param array<string, string> $headers
     * @param bool $strictName Jalur 2026 mewajibkan header Mcp-Name;
     *        jalur legacy hanya menolak bila header ada tapi beda.
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function callTool(int|string|null $id, array $params, array $headers, bool $strictName = true): array
    {
        $name = $params['name'] ?? null;
        if (!is_string($name) || $name === '') {
            $this->audit($params, $headers, 'failure', 'invalid_params');
            return $this->error($id, 400, -32602, 'Tool name is required', 'invalid_params');
        }
        $nameHeader = $headers['mcp-name'] ?? null;
        if (($strictName && $nameHeader !== $name)
            || (!$strictName && $nameHeader !== null && $nameHeader !== $name)) {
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
                'version' => self::VERSION,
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

        if (isset(self::TOOL_SCOPES[$name])) {
            return $this->callDataTool($id, $params, $headers, $name, $arguments);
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
    private function callGetMyProfile(int|string|null $id, array $params, array $headers, array $arguments): array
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
            return $this->error($id, 403, -32001, 'A user token (OAuth or personal access token) is required for profile data', 'profile_unavailable');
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
     * Tool data selain profile: scope dicek dulu, lalu argumen, lalu
     * service layer. Semua jalur diaudit, termasuk penolakan scope.
     *
     * @param array<string, mixed> $params
     * @param array<string, string> $headers
     * @param array<string, mixed> $arguments
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function callDataTool(int|string|null $id, array $params, array $headers, string $name, array $arguments): array
    {
        $scope = self::TOOL_SCOPES[$name];
        if (!in_array($scope, $this->scopes(), true)) {
            $this->audit($params, $headers, 'failure', 'insufficient_scope');
            return $this->error($id, 403, -32001, $scope . ' scope is required', 'insufficient_scope');
        }
        $userId = $this->auth['user_id'] ?? null;
        if (!is_string($userId) || $userId === '') {
            $this->audit($params, $headers, 'failure', 'user_token_required');
            return $this->error($id, 403, -32001, 'A user token (OAuth or personal access token) is required for this tool', 'user_token_required');
        }

        [$normalized, $validationError] = $this->validateDataArgs($name, $arguments);
        if ($validationError !== null || $normalized === null) {
            $this->audit($params, $headers, 'failure', 'invalid_params');
            return $this->error($id, 400, -32602, $validationError ?? 'Invalid arguments', 'invalid_params');
        }

        $depName = match ($name) {
            'search_collaborations' => 'searchCollaborations',
            'get_collaboration' => 'getCollaboration',
            'list_my_collaborations' => 'listMyCollaborations',
            'list_my_tasks' => 'listMyTasks',
            default => '',
        };
        $handler = $this->deps[$depName] ?? null;
        if (!is_callable($handler)) {
            $this->audit($params, $headers, 'failure', 'service_unavailable');
            return $this->error($id, 503, -32000, 'Service is unavailable', 'service_unavailable');
        }

        try {
            $result = $name === 'get_collaboration'
                ? $handler($userId, (string) $normalized['id'])
                : $handler($userId, $normalized);
        } catch (Throwable $e) {
            error_log('[MCP TOOL] ' . $name . ' ' . $e->getMessage());
            $this->audit($params, $headers, 'failure', 'service_unavailable');
            return $this->error($id, 503, -32000, 'Service is unavailable', 'service_unavailable');
        }

        if ($name === 'get_collaboration' && $result === null) {
            $this->audit($params, $headers, 'failure', 'collaboration_not_found', 'collaboration', (string) $normalized['id']);
            return $this->error($id, 404, -32000, 'Collaboration not found', 'collaboration_not_found');
        }
        if (!is_array($result)) {
            $this->audit($params, $headers, 'failure', 'service_unavailable');
            return $this->error($id, 503, -32000, 'Service is unavailable', 'service_unavailable');
        }

        $objectType = $name === 'list_my_tasks' ? 'task' : 'collaboration';
        $objectId = $name === 'get_collaboration' ? (string) $normalized['id'] : null;
        $this->audit($params, $headers, 'success', null, $objectType, $objectId);
        return $this->toolResult($id, $result);
    }

    /**
     * Validasi argumen tool data. Mengembalikan argumen ternormalisasi
     * atau pesan error. Kunci asing selalu ditolak.
     *
     * @param array<string, mixed> $arguments
     * @return array{0: array<string, mixed>|null, 1: string|null}
     */
    private function validateDataArgs(string $name, array $arguments): array
    {
        $allowed = match ($name) {
            'search_collaborations' => ['query', 'skill', 'type', 'status', 'page', 'limit'],
            'get_collaboration' => ['id'],
            'list_my_collaborations' => ['status', 'page', 'limit'],
            'list_my_tasks' => ['status', 'collaboration_id', 'due_from', 'due_to', 'page', 'limit'],
            default => [],
        };
        foreach (array_keys($arguments) as $key) {
            if (!in_array($key, $allowed, true)) {
                return [null, 'Unknown argument for ' . $name];
            }
        }

        $out = [];
        if ($name === 'get_collaboration') {
            $id = $arguments['id'] ?? null;
            if (!is_string($id) || !$this->isUuid($id)) {
                return [null, 'id must be a collaboration UUID'];
            }
            return [['id' => $id], null];
        }

        foreach (['query' => 100, 'skill' => 80] as $field => $max) {
            if (!array_key_exists($field, $arguments)) {
                continue;
            }
            $value = $arguments[$field];
            if (!is_string($value) || mb_strlen(trim($value)) > $max) {
                return [null, $field . ' must be a string of at most ' . $max . ' characters'];
            }
            if (trim($value) !== '') {
                $out[$field] = trim($value);
            }
        }

        $enums = [
            'type' => ['coursework', 'portfolio', 'product'],
            'status' => $name === 'list_my_tasks'
                ? ['open', 'done', 'all']
                : ['open', 'in-progress', 'completed'],
        ];
        foreach ($enums as $field => $values) {
            if (!array_key_exists($field, $arguments)) {
                continue;
            }
            $value = $arguments[$field];
            if (!is_string($value) || !in_array($value, $values, true)) {
                return [null, $field . ' must be one of: ' . implode(', ', $values)];
            }
            $out[$field] = $value;
        }
        if ($name === 'list_my_tasks' && !isset($out['status'])) {
            $out['status'] = 'open';
        }

        if (array_key_exists('collaboration_id', $arguments)) {
            $value = $arguments['collaboration_id'];
            if (!is_string($value) || !$this->isUuid($value)) {
                return [null, 'collaboration_id must be a collaboration UUID'];
            }
            $out['collaboration_id'] = $value;
        }
        foreach (['due_from', 'due_to'] as $field) {
            if (!array_key_exists($field, $arguments)) {
                continue;
            }
            $value = $arguments[$field];
            if (!is_string($value) || !$this->isDate($value)) {
                return [null, $field . ' must be a real date in YYYY-MM-DD format'];
            }
            $out[$field] = $value;
        }
        if (isset($out['due_from'], $out['due_to']) && $out['due_from'] > $out['due_to']) {
            return [null, 'due_from must not be after due_to'];
        }

        $page = $arguments['page'] ?? 1;
        if (!is_int($page) || $page < 1 || $page > 1000) {
            return [null, 'page must be an integer between 1 and 1000'];
        }
        $limit = $arguments['limit'] ?? 20;
        if (!is_int($limit) || $limit < 1 || $limit > 50) {
            return [null, 'limit must be an integer between 1 and 50'];
        }
        $out['page'] = $page;
        $out['limit'] = $limit;
        return [$out, null];
    }

    private function isUuid(string $value): bool
    {
        return preg_match('/^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$/', $value) === 1;
    }

    private function isDate(string $value): bool
    {
        $date = DateTimeImmutable::createFromFormat('!Y-m-d', $value);
        return $date !== false && $date->format('Y-m-d') === $value;
    }

    /** @return array<string, mixed> */
    private function personSchema(): array
    {
        return [
            'type' => 'object',
            'properties' => [
                'id' => ['type' => 'string'],
                'username' => ['type' => 'string'],
                'display_name' => ['type' => 'string'],
            ],
            'required' => ['id', 'username', 'display_name'],
            'additionalProperties' => false,
        ];
    }

    /** @return array<string, mixed> */
    private function collaborationSchema(): array
    {
        $nullable = ['type' => ['string', 'null']];
        return [
            'type' => 'object',
            'properties' => [
                'id' => ['type' => 'string'],
                'title' => ['type' => 'string'],
                'description' => ['type' => 'string'],
                'type' => ['type' => 'string', 'enum' => ['coursework', 'portfolio', 'product']],
                'status' => ['type' => 'string', 'enum' => ['open', 'in-progress', 'completed']],
                'due_date' => $nullable,
                'required_member' => ['type' => 'integer'],
                'member_count' => ['type' => 'integer'],
                'available_slots' => ['type' => 'integer'],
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
                'owner' => $this->personSchema(),
                'my_role' => ['type' => ['string', 'null'], 'enum' => ['owner', 'member', null]],
                'work_status' => $nullable,
                'created_at' => $nullable,
                'updated_at' => $nullable,
            ],
            'required' => ['id', 'title', 'description', 'type', 'status', 'due_date', 'required_member', 'member_count', 'available_slots', 'skills', 'owner', 'my_role', 'work_status', 'created_at', 'updated_at'],
            'additionalProperties' => false,
        ];
    }

    /** @return array<string, mixed> */
    private function taskSchema(): array
    {
        $nullable = ['type' => ['string', 'null']];
        return [
            'type' => 'object',
            'properties' => [
                'id' => ['type' => 'string'],
                'title' => ['type' => 'string'],
                'status' => ['type' => 'string', 'enum' => ['open', 'done']],
                'collaboration' => [
                    'type' => 'object',
                    'properties' => [
                        'id' => ['type' => 'string'],
                        'title' => ['type' => 'string'],
                    ],
                    'required' => ['id', 'title'],
                    'additionalProperties' => false,
                ],
                'section' => [
                    'type' => ['object', 'null'],
                    'properties' => [
                        'id' => ['type' => 'string'],
                        'title' => ['type' => 'string'],
                    ],
                    'required' => ['id', 'title'],
                    'additionalProperties' => false,
                ],
                'assignee' => array_merge($this->personSchema(), ['type' => ['object', 'null']]),
                'created_by' => $this->personSchema(),
                'is_assignee' => ['type' => 'boolean'],
                'is_creator' => ['type' => 'boolean'],
                'start_date' => $nullable,
                'due_date' => $nullable,
                'done_at' => $nullable,
                'created_at' => $nullable,
                'updated_at' => $nullable,
            ],
            'required' => ['id', 'title', 'status', 'collaboration', 'section', 'assignee', 'created_by', 'is_assignee', 'is_creator', 'start_date', 'due_date', 'done_at', 'created_at', 'updated_at'],
            'additionalProperties' => false,
        ];
    }

    /**
     * @param array<string, mixed> $itemSchema
     * @return array<string, mixed>
     */
    private function pageSchema(array $itemSchema): array
    {
        return [
            'type' => 'object',
            'properties' => [
                'items' => ['type' => 'array', 'items' => $itemSchema],
                'pagination' => [
                    'type' => 'object',
                    'properties' => [
                        'page' => ['type' => 'integer'],
                        'limit' => ['type' => 'integer'],
                        'total' => ['type' => 'integer'],
                        'total_pages' => ['type' => 'integer'],
                        'has_more' => ['type' => 'boolean'],
                    ],
                    'required' => ['page', 'limit', 'total', 'total_pages', 'has_more'],
                    'additionalProperties' => false,
                ],
            ],
            'required' => ['items', 'pagination'],
            'additionalProperties' => false,
        ];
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
                'oauth_token_id' => $this->auth['oauth_token_id'] ?? null,
                'oauth_client_id' => $this->auth['client_id'] ?? null,
                'auth_kind' => $this->auth['kind'] ?? null,
                // Nama client dari kredensial terverifikasi didahulukan
                // daripada clientInfo yang dideklarasikan sendiri.
                'client_name' => ($this->auth['client_name'] ?? null)
                    ?? (is_string($clientInfo['name'] ?? null) ? $clientInfo['name'] : null),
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
    private function toolResult(int|string|null $id, array $structured): array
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

    /** @return array<string, string> Header dasar respons, plus CORS bila origin lolos guard. */
    private function responseHeaders(): array
    {
        $headers = ['Content-Type' => 'application/json; charset=utf-8', 'Cache-Control' => 'no-store'];
        if ($this->corsOrigin !== null) {
            $headers = array_merge($headers, self::corsResponseHeaders($this->corsOrigin, $this->config));
        }
        return $headers;
    }

    /**
     * @param array<string, mixed>|stdClass $result stdClass kosong untuk
     *        result objek kosong (ping), supaya JSON-nya {} bukan [].
     * @param array<string, string> $extraHeaders
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function result(int|string|null $id, array|stdClass $result, array $extraHeaders = []): array
    {
        return [
            'httpStatus' => 200,
            'headers' => array_merge($this->responseHeaders(), $extraHeaders),
            'body' => ['jsonrpc' => '2.0', 'id' => $id, 'result' => $result],
        ];
    }

    /**
     * @param array<string, string> $extraHeaders
     * @return array{httpStatus: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function error(int|string|null $id, int $httpStatus, int $code, string $message, string $errorCode, array $extraHeaders = []): array
    {
        $headers = array_merge($this->responseHeaders(), $extraHeaders);
        if ($httpStatus === 401) {
            $issuer = rtrim((string) ($this->config['issuer_url'] ?? ''), '/');
            if ($issuer === '') {
                $resource = rtrim((string) ($this->config['resource_url'] ?? 'http://127.0.0.1:8000/mcp'), '/');
                $issuer = preg_replace('#/mcp$#', '', $resource) ?: $resource;
            }
            $headers['WWW-Authenticate'] = 'Bearer resource_metadata="'
                . $issuer . '/.well-known/oauth-protected-resource/mcp", '
                . 'scope="profile:read collab:read tasks:read offline_access"';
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
