<?php

declare(strict_types=1);

/**
 * services/McpOAuthService.php
 * Authorization server OAuth 2.1 untuk endpoint MCP Underflow.
 *
 * Alur: discovery metadata -> DCR atau CIMD -> /oauth/authorize ->
 * consent di frontend (JWT login web) -> authorization code + PKCE S256
 * -> access token opaque terikat audience resource MCP + refresh token
 * berotasi dalam satu family berbatas 30 hari.
 *
 * Credential mentah tidak pernah disimpan: code, token, client secret,
 * dan request_id consent hanya disimpan sebagai hash SHA-256.
 * Scope read, write, applicants sensitif, plus offline_access.
 * Least-privilege: metadata client tanpa scope terdaftar dengan semua
 * scope yang didukung sebagai batas maksimum yang boleh diminta,
 * karena client seperti Gemini register tanpa scope lalu meminta
 * semuanya di authorize. Itu bukan pemberian akses: authorize tanpa
 * scope hanya meminta tiga scope read, dan write, applicants, serta
 * offline_access tetap harus dicentang user di consent. Token lama
 * tidak otomatis mendapat scope baru; user harus reconnect dan
 * menyetujui consent baru.
 *
 * Seam publiknya method per endpoint yang mengembalikan
 * {status, headers, body}; controller HTTP tinggal meneruskannya.
 * Dependency cimdResolver/cimdFetcher bisa disuntikkan untuk test,
 * defaultnya DNS + curl dengan IP ter-pin (anti DNS rebinding).
 */

require_once BASE_PATH . '/config/database.php';
require_once BASE_PATH . '/services/McpTokenService.php';

final class McpOAuthService
{
    public const SCOPES = [
        'profile:read', 'collab:read', 'tasks:read',
        'tasks:write', 'collab:write', 'posts:write',
        'applications:write', 'applicants:read',
        'offline_access',
    ];

    /**
     * Scope default least-privilege untuk request authorize tanpa
     * scope: hanya tiga scope read ini yang diminta. Metadata client
     * tanpa scope berbeda: client terdaftar dengan semua scope yang
     * didukung sebagai batas maksimum, lalu user memilih subsetnya
     * di consent.
     */
    public const DEFAULT_SCOPES = [
        'profile:read', 'collab:read', 'tasks:read',
    ];

    /**
     * Katalog scope untuk halaman consent: label dan penjelasan yang
     * dibaca user sebelum menyetujui. Scope write dan applicants
     * ditandai sensitif supaya UI bisa menonjolkannya.
     *
     * @return array<int, array{scope: string, label: string, description: string, sensitive: bool}>
     */
    public static function scopeCatalog(): array
    {
        return [
            ['scope' => 'profile:read', 'label' => 'Read your profile', 'description' => 'Username, name, bio, skills, and public social links. No email.', 'sensitive' => false],
            ['scope' => 'collab:read', 'label' => 'Read collaborations and skills', 'description' => 'Search and view collaborations you can see, plus the standard skills and your own custom skills.', 'sensitive' => false],
            ['scope' => 'tasks:read', 'label' => 'Read your tasks and planner members', 'description' => 'Planner tasks assigned to you or created by you, plus planner members and their roles in collaborations you belong to.', 'sensitive' => false],
            ['scope' => 'tasks:write', 'label' => 'Create and update tasks and planner roles', 'description' => 'Create, update, complete, and reopen planner tasks, and change planner member roles in collaborations you own, after you confirm each change in chat.', 'sensitive' => true],
            ['scope' => 'collab:write', 'label' => 'Create collaborations and custom skills', 'description' => 'Publish new collaborations as you and add your own custom skills, after you confirm each one in chat.', 'sensitive' => true],
            ['scope' => 'posts:write', 'label' => 'Create feed posts', 'description' => 'Publish feed posts as you, after you confirm each one in chat.', 'sensitive' => true],
            ['scope' => 'applications:write', 'label' => 'Apply to collaborations', 'description' => 'Send pending applications as you, after you confirm each one in chat.', 'sensitive' => true],
            ['scope' => 'applicants:read', 'label' => 'Read applicants to your collaborations', 'description' => 'See who applied to collaborations you own, including their pitch and public profile.', 'sensitive' => true],
            ['scope' => 'offline_access', 'label' => 'Stay connected', 'description' => 'Keep the connection working without reconnecting every hour.', 'sensitive' => false],
        ];
    }
    public const ACCESS_PREFIX = 'uf_oat_';
    public const REFRESH_PREFIX = 'uf_ort_';
    public const CODE_PREFIX = 'uf_oac_';

    private const REQUEST_TTL = 600;          // consent request 10 menit
    private const CODE_TTL = 300;             // authorization code 5 menit
    private const ACCESS_TTL = 3600;          // access token 60 menit
    private const FAMILY_TTL = 2592000;       // refresh family maks 30 hari
    private const CIMD_CACHE_TTL = 3600;
    private const CIMD_STALE_TTL = 86400;
    private const CIMD_MAX_BYTES = 16384;
    // Gemini memakai state opaque jauh lebih panjang dari Claude.
    // Batas byte tetap ada untuk mencegah penyalahgunaan penyimpanan.
    private const STATE_MAX_BYTES = 8192;
    private const TOKEN_AUTH_METHODS = ['none', 'client_secret_post', 'client_secret_basic'];

    /** @var array<string, mixed> */
    private array $config;

    /** @var array<string, callable> */
    private array $deps;

    /**
     * @param array<string, mixed> $config Hasil mcpConfig().
     * @param array<string, callable> $deps cimdResolver, cimdFetcher (test).
     */
    public function __construct(array $config, array $deps = [])
    {
        $config['issuer_url'] = rtrim((string) ($config['issuer_url'] ?? 'http://127.0.0.1:8000'), '/');
        $config['resource_url'] = rtrim(
            (string) ($config['resource_url'] ?? $config['issuer_url'] . '/mcp'),
            '/'
        );
        $config['consent_url'] = rtrim(
            (string) ($config['consent_url'] ?? 'http://localhost:3000/oauth/consent'),
            '/'
        );
        $this->config = $config;
        $this->deps = $deps;
    }

    public function isEnabled(): bool
    {
        return !empty($this->config['enabled'])
            && ($this->config['oauth_enabled'] ?? true) !== false;
    }

    // ── Discovery metadata ──────────────────────────────────────────────

    /** @return array<string, mixed> RFC 9728 protected resource metadata. */
    public function protectedResourceMetadata(): array
    {
        return [
            'resource' => $this->config['resource_url'],
            'authorization_servers' => [$this->config['issuer_url']],
            'scopes_supported' => self::SCOPES,
            'bearer_methods_supported' => ['header'],
            'resource_name' => 'Underflow MCP',
        ];
    }

    /** @return array<string, mixed> RFC 8414 authorization server metadata. */
    public function authorizationServerMetadata(): array
    {
        $issuer = $this->config['issuer_url'];
        return [
            'issuer' => $issuer,
            'authorization_endpoint' => $issuer . '/oauth/authorize',
            'token_endpoint' => $issuer . '/oauth/token',
            'registration_endpoint' => $issuer . '/oauth/register',
            'revocation_endpoint' => $issuer . '/oauth/revoke',
            'scopes_supported' => self::SCOPES,
            'response_types_supported' => ['code'],
            'response_modes_supported' => ['query'],
            'grant_types_supported' => ['authorization_code', 'refresh_token'],
            'token_endpoint_auth_methods_supported' => self::TOKEN_AUTH_METHODS,
            'revocation_endpoint_auth_methods_supported' => self::TOKEN_AUTH_METHODS,
            'code_challenge_methods_supported' => ['S256'],
            'client_id_metadata_document_supported' => true,
            'authorization_response_iss_parameter_supported' => true,
        ];
    }

    // ── Dynamic Client Registration (RFC 7591) ──────────────────────────

    /**
     * @param array<string, mixed> $input Metadata JSON dari client.
     * @return array{status: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function registerClient(array $input): array
    {
        if (!$this->isEnabled()) {
            return $this->error(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        [$meta, $error] = $this->validateClientMetadata($input, false);
        if ($meta === null) {
            return $error;
        }

        $clientId = 'uf_client_' . self::b64url(random_bytes(24));
        $secret = null;
        $secretHash = null;
        if ($meta['token_endpoint_auth_method'] !== 'none') {
            $secret = 'uf_secret_' . self::b64url(random_bytes(32));
            $secretHash = hash('sha256', $secret);
        }

        $stmt = getDB()->prepare(
            'INSERT INTO mcp_oauth_clients
                (id, client_id, client_secret_hash, client_name, client_uri, logo_uri,
                 redirect_uris, grant_types, response_types, scopes,
                 token_endpoint_auth_method, application_type, is_cimd)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0)'
        );
        $stmt->execute([
            McpTokenService::newUuid(),
            $clientId,
            $secretHash,
            $meta['client_name'],
            $meta['client_uri'],
            $meta['logo_uri'],
            json_encode($meta['redirect_uris'], JSON_UNESCAPED_SLASHES),
            json_encode($meta['grant_types'], JSON_UNESCAPED_SLASHES),
            json_encode($meta['response_types'], JSON_UNESCAPED_SLASHES),
            json_encode($meta['scopes'], JSON_UNESCAPED_SLASHES),
            $meta['token_endpoint_auth_method'],
            $meta['application_type'],
        ]);

        $body = [
            'client_id' => $clientId,
            'client_id_issued_at' => time(),
            'client_name' => $meta['client_name'],
            'redirect_uris' => $meta['redirect_uris'],
            'grant_types' => $meta['grant_types'],
            'response_types' => $meta['response_types'],
            'token_endpoint_auth_method' => $meta['token_endpoint_auth_method'],
            'application_type' => $meta['application_type'],
            'scope' => implode(' ', $meta['scopes']),
        ];
        if ($meta['client_uri'] !== null) {
            $body['client_uri'] = $meta['client_uri'];
        }
        if ($meta['logo_uri'] !== null) {
            $body['logo_uri'] = $meta['logo_uri'];
        }
        if ($secret !== null) {
            $body['client_secret'] = $secret;
            $body['client_secret_expires_at'] = 0;
        }
        return $this->result(201, $body);
    }

    // ── Authorization endpoint ──────────────────────────────────────────

    /**
     * Validasi request, buat pending consent request, redirect ke
     * halaman consent frontend. Client/redirect tidak valid tidak
     * pernah di-redirect (anti open redirect); error lain setelah
     * redirect terbukti milik client dikembalikan lewat redirect_uri
     * dengan state dan iss.
     *
     * @param array<string, mixed> $params Query string /oauth/authorize.
     * @return array{status: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function authorize(array $params): array
    {
        if (!$this->isEnabled()) {
            return $this->error(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        foreach ($params as $value) {
            if (!is_string($value)) {
                return $this->error(400, 'invalid_request', 'Authorization parameters must be strings');
            }
        }
        $clientId = trim((string) ($params['client_id'] ?? ''));
        $redirectUri = trim((string) ($params['redirect_uri'] ?? ''));
        $state = isset($params['state']) ? (string) $params['state'] : null;
        if ($clientId === '' || strlen($clientId) > 512) {
            return $this->error(400, 'invalid_client', 'client_id is required');
        }
        if ($redirectUri === '' || strlen($redirectUri) > 2048) {
            return $this->error(400, 'invalid_redirect_uri', 'redirect_uri is required');
        }
        if ($state !== null && strlen($state) > self::STATE_MAX_BYTES) {
            return $this->error(400, 'invalid_request', 'state is too long');
        }

        [$client, $clientError] = $this->resolveClientForAuthorize($clientId);
        if ($client === null) {
            return $clientError;
        }
        if (!self::redirectMatches($client['redirect_uris'], $redirectUri)) {
            return $this->error(400, 'invalid_redirect_uri', 'redirect_uri is not registered for this client');
        }

        $fail = fn (string $code, string $desc): array =>
            $this->redirectError($redirectUri, $code, $desc, $state);

        if (($params['response_type'] ?? '') !== 'code') {
            return $fail('unsupported_response_type', 'response_type must be code');
        }
        if (isset($params['response_mode']) && $params['response_mode'] !== 'query') {
            return $fail('invalid_request', 'response_mode must be query');
        }
        $challenge = (string) ($params['code_challenge'] ?? '');
        if (($params['code_challenge_method'] ?? '') !== 'S256'
            || !self::isPkceValue($challenge)) {
            return $fail('invalid_request', 'PKCE with S256 code_challenge is required');
        }
        $scopeParam = trim((string) ($params['scope'] ?? ''));
        if ($scopeParam === '') {
            // Tanpa scope: hanya scope read default yang juga
            // terdaftar untuk client ini. Client yang tidak punya
            // satu pun scope read harus menyebut scope-nya sendiri.
            $scopes = array_values(array_intersect(
                self::DEFAULT_SCOPES,
                $client['scopes']
            ));
            if ($scopes === []) {
                return $fail('invalid_scope', 'scope is required for this client');
            }
        } else {
            [$scopes, $scopeError] = self::parseScopes($scopeParam);
            if ($scopes === null || $scopes === []) {
                return $fail('invalid_scope', $scopeError ?: 'scope is invalid');
            }
            if (array_diff($scopes, $client['scopes']) !== []) {
                return $fail('invalid_scope', 'Scope is not registered for this client');
            }
        }
        $resource = trim((string) ($params['resource'] ?? ''));
        if ($resource !== '' && $resource !== $this->config['resource_url']) {
            return $fail('invalid_target', 'resource must be the MCP resource URL');
        }
        $resource = $this->config['resource_url'];

        $requestRaw = self::b64url(random_bytes(32));
        $stmt = getDB()->prepare(
            'INSERT INTO mcp_oauth_authorization_requests
                (id, request_hash, client_pk, redirect_uri, scopes, state,
                 code_challenge, resource, status, expires_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
        );
        $stmt->execute([
            McpTokenService::newUuid(),
            hash('sha256', $requestRaw),
            $client['id'],
            $redirectUri,
            json_encode($scopes, JSON_UNESCAPED_SLASHES),
            $state,
            $challenge,
            $resource,
            'pending',
            self::dbDate(time() + self::REQUEST_TTL),
        ]);

        $separator = str_contains($this->config['consent_url'], '?') ? '&' : '?';
        $location = $this->config['consent_url'] . $separator
            . 'request_id=' . rawurlencode($requestRaw);
        return $this->result(302, [], ['Location' => $location]);
    }

    // ── Consent (JWT login web, lewat controller) ───────────────────────

    /** @return array{status: int, headers: array<string, string>, body: array<string, mixed>} */
    public function consentInfo(string $requestId, string $userId): array
    {
        if (!$this->isEnabled()) {
            return $this->error(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        [$request, $error] = $this->pendingRequest($requestId);
        if ($request === null) {
            return $error;
        }
        $client = $this->clientByPk((string) $request['client_pk']);
        if ($client === null) {
            return $this->error(404, 'not_found', 'Authorization request not found');
        }
        $redirectHost = strtolower((string) parse_url((string) $request['redirect_uri'], PHP_URL_HOST));
        return $this->result(200, [
            'request_id' => $requestId,
            'status' => 'pending',
            'client' => [
                'client_id' => $client['client_id'],
                'client_name' => $client['client_name'],
                'client_uri' => $client['client_uri'],
                'logo_uri' => $client['logo_uri'],
                'is_cimd' => $client['is_cimd'],
            ],
            'client_id' => $client['client_id'],
            'client_name' => $client['client_name'],
            'client_uri' => $client['client_uri'],
            'logo_uri' => $client['logo_uri'],
            'is_cimd' => $client['is_cimd'],
            'scopes' => $request['scopes'],
            'scope' => implode(' ', $request['scopes']),
            'scope_catalog' => array_values(array_filter(
                self::scopeCatalog(),
                static fn (array $entry): bool => in_array($entry['scope'], $request['scopes'], true)
            )),
            'redirect_uri' => (string) $request['redirect_uri'],
            'redirect_host' => $redirectHost,
            'is_loopback_redirect' => self::isLoopbackHost($redirectHost),
            'resource' => (string) $request['resource'],
            'expires_at' => self::isoDate((string) $request['expires_at']),
            'expires_in' => max(0, strtotime((string) $request['expires_at']) - time()),
        ]);
    }

    /**
     * Setujui consent. $scopesInput wajib: subset non-kosong dari scope
     * yang diminta, persis yang dicentang user di halaman consent.
     * Hilang/kosong tidak pernah berarti semua scope; request tetap
     * pending supaya user masih bisa memilih atau menolak.
     *
     * @param array<int, string>|string|null $scopesInput
     * @return array{status: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function approve(string $requestId, string $userId, array|string|null $scopesInput): array
    {
        if (!$this->isEnabled()) {
            return $this->error(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        [$request, $error] = $this->pendingRequest($requestId);
        if ($request === null) {
            return $error;
        }
        if (!$this->userIsActive($userId)) {
            return $this->error(403, 'access_denied', 'Account is not active');
        }
        if ($scopesInput === null || $scopesInput === []
            || (is_string($scopesInput) && trim($scopesInput) === '')
            || (is_array($scopesInput) && array_filter(
                $scopesInput,
                static fn ($scope): bool => !is_string($scope) || trim($scope) === ''
            ) !== [])) {
            return $this->error(400, 'invalid_scope', 'Select at least one permission to approve');
        }
        [$granted, $scopeError] = self::parseScopes($scopesInput);
        if ($granted === null || $granted === []
            || array_diff($granted, $request['scopes']) !== []) {
            return $this->error(400, 'invalid_scope', $scopeError ?: 'Approved scopes must be a subset of requested scopes');
        }

        $pdo = getDB();
        $pdo->beginTransaction();
        try {
            $claim = $pdo->prepare(
                "UPDATE mcp_oauth_authorization_requests
                 SET status = 'approved', user_id = ?, decided_at = ?
                 WHERE id = ? AND status = 'pending'"
            );
            $claim->execute([$userId, self::dbDate(time()), $request['id']]);
            if ($claim->rowCount() !== 1) {
                $pdo->rollBack();
                return $this->error(409, 'already_decided', 'Authorization request was already decided');
            }

            $consentId = $this->upsertConsent(
                $userId,
                (string) $request['client_pk'],
                $granted,
                (string) $request['resource']
            );

            $codeRaw = self::CODE_PREFIX . self::b64url(random_bytes(32));
            $pdo->prepare(
                'INSERT INTO mcp_oauth_codes
                    (id, code_hash, client_pk, user_id, consent_id, redirect_uri,
                     scopes, code_challenge, resource, expires_at)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
            )->execute([
                McpTokenService::newUuid(),
                hash('sha256', $codeRaw),
                $request['client_pk'],
                $userId,
                $consentId,
                $request['redirect_uri'],
                json_encode($granted, JSON_UNESCAPED_SLASHES),
                $request['code_challenge'],
                $request['resource'],
                self::dbDate(time() + self::CODE_TTL),
            ]);
            $pdo->commit();
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) {
                $pdo->rollBack();
            }
            throw $e;
        }

        $redirect = $this->appendQuery((string) $request['redirect_uri'], [
            'code' => $codeRaw,
            'state' => $request['state'],
            'iss' => $this->config['issuer_url'],
        ]);
        return $this->result(200, [
            'redirect_url' => $redirect,
            'code_expires_in' => self::CODE_TTL,
            'scopes' => $granted,
        ]);
    }

    /** @return array{status: int, headers: array<string, string>, body: array<string, mixed>} */
    public function deny(string $requestId, string $userId): array
    {
        if (!$this->isEnabled()) {
            return $this->error(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        [$request, $error] = $this->pendingRequest($requestId);
        if ($request === null) {
            return $error;
        }
        $claim = getDB()->prepare(
            "UPDATE mcp_oauth_authorization_requests
             SET status = 'denied', user_id = ?, decided_at = ?
             WHERE id = ? AND status = 'pending'"
        );
        $claim->execute([$userId, self::dbDate(time()), $request['id']]);
        if ($claim->rowCount() !== 1) {
            return $this->error(409, 'already_decided', 'Authorization request was already decided');
        }
        $redirect = $this->appendQuery((string) $request['redirect_uri'], [
            'error' => 'access_denied',
            'error_description' => 'The user denied the authorization request',
            'state' => $request['state'],
            'iss' => $this->config['issuer_url'],
        ]);
        return $this->result(200, ['redirect_url' => $redirect]);
    }

    // ── Token endpoint ──────────────────────────────────────────────────

    /**
     * @param array<string, mixed> $form Body form-urlencoded.
     * @param array{client_id: string, client_secret: string}|null $basicAuth
     * @return array{status: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function token(array $form, ?array $basicAuth): array
    {
        if (!$this->isEnabled()) {
            return $this->error(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        $grantType = is_string($form['grant_type'] ?? null) ? trim($form['grant_type']) : '';
        if ($grantType === '') {
            return $this->error(400, 'invalid_request', 'grant_type is required');
        }
        if (!in_array($grantType, ['authorization_code', 'refresh_token'], true)) {
            return $this->error(400, 'unsupported_grant_type', 'grant_type is not supported');
        }
        [$client, $clientError] = $this->authenticateClient($form, $basicAuth);
        if ($client === null) {
            return $clientError;
        }
        if (!in_array($grantType, $client['grant_types'], true)) {
            return $this->error(400, 'unauthorized_client', 'Client is not allowed to use this grant');
        }
        $resource = is_string($form['resource'] ?? null) ? trim($form['resource']) : '';
        if ($resource !== '' && $resource !== $this->config['resource_url']) {
            return $this->error(400, 'invalid_target', 'resource must be the MCP resource URL');
        }

        return $grantType === 'authorization_code'
            ? $this->exchangeCode($form, $client)
            : $this->refreshTokens($form, $client);
    }

    /** @param array<string, mixed> $form @param array<string, mixed> $client */
    private function exchangeCode(array $form, array $client): array
    {
        $codeRaw = is_string($form['code'] ?? null) ? trim($form['code']) : '';
        $redirectUri = is_string($form['redirect_uri'] ?? null) ? trim($form['redirect_uri']) : '';
        $verifier = is_string($form['code_verifier'] ?? null) ? trim($form['code_verifier']) : '';
        if ($codeRaw === '' || $redirectUri === '' || $verifier === '') {
            return $this->error(400, 'invalid_request', 'code, redirect_uri, and code_verifier are required');
        }

        $stmt = getDB()->prepare(
            'SELECT c.*, con.revoked_at AS consent_revoked_at,
                    u.is_active, u.account_status
             FROM mcp_oauth_codes c
             JOIN mcp_oauth_consents con ON con.id = c.consent_id
             JOIN users u ON u.id = c.user_id
             WHERE c.code_hash = ?
             LIMIT 1'
        );
        $stmt->execute([hash('sha256', $codeRaw)]);
        $code = $stmt->fetch();
        if (!$code || (string) $code['client_pk'] !== (string) $client['id']) {
            return $this->error(400, 'invalid_grant', 'Authorization code is invalid');
        }
        if (!empty($code['used_at'])) {
            // Replay code yang sudah ditukar: cabut token hasil code ini.
            $this->revokeFamilyByCode((string) $code['id']);
            return $this->error(400, 'invalid_grant', 'Authorization code was already used');
        }
        if (strtotime((string) $code['expires_at']) < time()
            || !empty($code['consent_revoked_at'])
            || !$this->rowUserIsActive($code)
            || (string) $code['resource'] !== $this->config['resource_url']) {
            return $this->error(400, 'invalid_grant', 'Authorization code is expired or revoked');
        }
        if (!hash_equals((string) $code['redirect_uri'], $redirectUri)) {
            return $this->error(400, 'invalid_grant', 'redirect_uri does not match the authorization request');
        }
        if (!self::pkceVerify($verifier, (string) $code['code_challenge'])) {
            return $this->error(400, 'invalid_grant', 'code_verifier does not match code_challenge');
        }

        $claim = getDB()->prepare(
            'UPDATE mcp_oauth_codes SET used_at = ? WHERE id = ? AND used_at IS NULL'
        );
        $claim->execute([self::dbDate(time()), $code['id']]);
        if ($claim->rowCount() !== 1) {
            $this->revokeFamilyByCode((string) $code['id']);
            return $this->error(400, 'invalid_grant', 'Authorization code was already used');
        }

        $scopes = self::decodeScopes((string) $code['scopes']);
        $familyId = McpTokenService::newUuid();
        $familyExpires = time() + self::FAMILY_TTL;
        $issued = $this->issueTokens(
            $familyId,
            (string) $code['id'],
            (string) $code['consent_id'],
            $client,
            (string) $code['user_id'],
            $scopes,
            $familyExpires
        );
        $this->touchConsent((string) $code['consent_id']);
        return $this->result(200, $this->tokenBody($issued, $scopes));
    }

    /** @param array<string, mixed> $form @param array<string, mixed> $client */
    private function refreshTokens(array $form, array $client): array
    {
        $refreshRaw = is_string($form['refresh_token'] ?? null) ? trim($form['refresh_token']) : '';
        if ($refreshRaw === '') {
            return $this->error(400, 'invalid_request', 'refresh_token is required');
        }
        $stmt = getDB()->prepare(
            'SELECT t.*, con.revoked_at AS consent_revoked_at,
                    u.is_active, u.account_status
             FROM mcp_oauth_tokens t
             JOIN mcp_oauth_consents con ON con.id = t.consent_id
             JOIN users u ON u.id = t.user_id
             WHERE t.token_hash = ? AND t.kind = ?
             LIMIT 1'
        );
        $stmt->execute([hash('sha256', $refreshRaw), 'refresh']);
        $token = $stmt->fetch();
        if (!$token || (string) $token['client_pk'] !== (string) $client['id']) {
            return $this->error(400, 'invalid_grant', 'Refresh token is invalid');
        }
        if (!empty($token['revoked_at'])) {
            // Refresh token lama dipakai lagi setelah rotasi/revoke:
            // anggap bocor, cabut seluruh family.
            $this->revokeFamily((string) $token['family_id']);
            return $this->error(400, 'invalid_grant', 'Refresh token was already used');
        }
        $familyExpires = strtotime((string) $token['family_expires_at']);
        if (strtotime((string) $token['expires_at']) < time()
            || $familyExpires < time()
            || !empty($token['consent_revoked_at'])
            || !$this->rowUserIsActive($token)
            || (string) $token['resource'] !== $this->config['resource_url']) {
            return $this->error(400, 'invalid_grant', 'Refresh token is expired or revoked');
        }

        $scopes = self::decodeScopes((string) $token['scopes']);
        $scopeParam = is_string($form['scope'] ?? null) ? trim($form['scope']) : '';
        if ($scopeParam !== '') {
            [$parsed, $scopeError] = self::parseScopes($scopeParam);
            if ($parsed === null || $parsed === [] || array_diff($parsed, $scopes) !== []) {
                return $this->error(400, 'invalid_scope', $scopeError ?: 'Scope must be a subset of the granted scopes');
            }
            if (!in_array('offline_access', $parsed, true)) {
                $parsed[] = 'offline_access';
            }
            $scopes = $parsed;
        }

        $newRefreshId = McpTokenService::newUuid();
        $claim = getDB()->prepare(
            'UPDATE mcp_oauth_tokens SET revoked_at = ?, replaced_by_id = ?
             WHERE id = ? AND revoked_at IS NULL'
        );
        $claim->execute([self::dbDate(time()), $newRefreshId, $token['id']]);
        if ($claim->rowCount() !== 1) {
            $this->revokeFamily((string) $token['family_id']);
            return $this->error(400, 'invalid_grant', 'Refresh token was already used');
        }

        $issued = $this->issueTokens(
            (string) $token['family_id'],
            $token['code_id'] !== null ? (string) $token['code_id'] : null,
            (string) $token['consent_id'],
            $client,
            (string) $token['user_id'],
            $scopes,
            $familyExpires,
            $newRefreshId
        );
        $this->touchConsent((string) $token['consent_id']);
        return $this->result(200, $this->tokenBody($issued, $scopes));
    }

    // ── Revocation (RFC 7009) ───────────────────────────────────────────

    /**
     * @param array<string, mixed> $form
     * @param array{client_id: string, client_secret: string}|null $basicAuth
     * @return array{status: int, headers: array<string, string>, body: array<string, mixed>}
     */
    public function revoke(array $form, ?array $basicAuth): array
    {
        if (!$this->isEnabled()) {
            return $this->error(503, 'temporarily_unavailable', 'OAuth MCP is disabled');
        }
        $raw = is_string($form['token'] ?? null) ? trim($form['token']) : '';
        if ($raw === '') {
            return $this->error(400, 'invalid_request', 'token is required');
        }
        [$client, $clientError] = $this->authenticateClient($form, $basicAuth);
        if ($client === null) {
            return $clientError;
        }
        $stmt = getDB()->prepare(
            'SELECT id, family_id, consent_id, client_pk, kind
             FROM mcp_oauth_tokens WHERE token_hash = ? LIMIT 1'
        );
        $stmt->execute([hash('sha256', $raw)]);
        $token = $stmt->fetch();
        if ($token && (string) $token['client_pk'] === (string) $client['id']) {
            if ($token['kind'] === 'refresh') {
                $this->revokeFamily((string) $token['family_id']);
                getDB()->prepare(
                    'UPDATE mcp_oauth_consents SET revoked_at = COALESCE(revoked_at, ?) WHERE id = ?'
                )->execute([self::dbDate(time()), $token['consent_id']]);
            } else {
                getDB()->prepare(
                    'UPDATE mcp_oauth_tokens SET revoked_at = COALESCE(revoked_at, ?) WHERE id = ?'
                )->execute([self::dbDate(time()), $token['id']]);
            }
        }
        // Token tidak dikenal / milik client lain: tetap 200, tidak
        // membocorkan keberadaan token (RFC 7009).
        return $this->result(200, []);
    }

    // ── Access token untuk endpoint MCP ─────────────────────────────────

    /**
     * Validasi access token OAuth. Audience wajib resource MCP ini,
     * consent belum dicabut, user aktif dan tidak suspended.
     * JWT login web tidak berawalan uf_oat_ sehingga selalu ditolak.
     *
     * @return array<string, mixed>|null
     */
    public function authenticateAccessToken(string $raw): ?array
    {
        $raw = trim($raw);
        if (!$this->isEnabled() || !str_starts_with($raw, self::ACCESS_PREFIX)) {
            return null;
        }
        $hash = hash('sha256', $raw);
        $stmt = getDB()->prepare(
            'SELECT t.id, t.user_id, t.token_hash, t.scopes, t.resource,
                    t.expires_at, t.revoked_at, t.consent_id,
                    c.client_id, c.client_name,
                    con.revoked_at AS consent_revoked_at,
                    u.is_active, u.account_status
             FROM mcp_oauth_tokens t
             JOIN mcp_oauth_clients c ON c.id = t.client_pk
             JOIN mcp_oauth_consents con ON con.id = t.consent_id
             JOIN users u ON u.id = t.user_id
             WHERE t.token_hash = ? AND t.kind = ?
             LIMIT 1'
        );
        $stmt->execute([$hash, 'access']);
        $row = $stmt->fetch();
        if (!$row || !hash_equals((string) $row['token_hash'], $hash)) {
            return null;
        }
        if (!empty($row['revoked_at']) || !empty($row['consent_revoked_at'])
            || strtotime((string) $row['expires_at']) < time()
            || (string) $row['resource'] !== $this->config['resource_url']
            || !$this->rowUserIsActive($row)) {
            return null;
        }
        $now = self::dbDate(time());
        getDB()->prepare('UPDATE mcp_oauth_tokens SET last_used_at = ? WHERE id = ?')
            ->execute([$now, $row['id']]);
        $this->touchConsent((string) $row['consent_id']);

        return [
            'user_id' => (string) $row['user_id'],
            'oauth_token_id' => (string) $row['id'],
            'client_id' => (string) $row['client_id'],
            'client_name' => (string) $row['client_name'],
            'scopes' => self::decodeScopes((string) $row['scopes']),
            'resource' => (string) $row['resource'],
            'auth_kind' => 'oauth',
        ];
    }

    // ── Connected apps (Settings, JWT login web) ────────────────────────

    /** @return array<int, array<string, mixed>> Koneksi aktif milik user. */
    public function listConnections(string $userId): array
    {
        $now = self::dbDate(time());
        $stmt = getDB()->prepare(
            'SELECT con.*, c.client_id, c.client_name, c.client_uri, c.logo_uri, c.is_cimd,
                    (SELECT MAX(t.family_expires_at) FROM mcp_oauth_tokens t
                      WHERE t.consent_id = con.id) AS family_expires_at
             FROM mcp_oauth_consents con
             JOIN mcp_oauth_clients c ON c.id = con.client_pk
             WHERE con.user_id = ? AND con.revoked_at IS NULL
               AND EXISTS (
                   SELECT 1 FROM mcp_oauth_tokens t
                   WHERE t.consent_id = con.id AND t.revoked_at IS NULL
                     AND t.expires_at > ?
               )
             ORDER BY con.updated_at DESC'
        );
        $stmt->execute([$userId, $now]);
        $rows = $stmt->fetchAll();
        return array_map(
            fn (array $row): array => $this->connectionRow($row, 'active'),
            is_array($rows) ? $rows : []
        );
    }

    /** @return array<string, mixed>|null Null bila bukan milik user. */
    public function revokeConnection(string $userId, string $connectionId): ?array
    {
        $stmt = getDB()->prepare(
            'SELECT con.*, c.client_id, c.client_name, c.client_uri, c.logo_uri, c.is_cimd,
                    (SELECT MAX(t.family_expires_at) FROM mcp_oauth_tokens t
                      WHERE t.consent_id = con.id) AS family_expires_at
             FROM mcp_oauth_consents con
             JOIN mcp_oauth_clients c ON c.id = con.client_pk
             WHERE con.id = ? AND con.user_id = ?
             LIMIT 1'
        );
        $stmt->execute([$connectionId, $userId]);
        $row = $stmt->fetch();
        if (!$row) {
            return null;
        }
        $now = self::dbDate(time());
        getDB()->prepare(
            'UPDATE mcp_oauth_consents SET revoked_at = COALESCE(revoked_at, ?) WHERE id = ?'
        )->execute([$now, $connectionId]);
        getDB()->prepare(
            'UPDATE mcp_oauth_tokens SET revoked_at = COALESCE(revoked_at, ?) WHERE consent_id = ?'
        )->execute([$now, $connectionId]);
        $row['revoked_at'] = $row['revoked_at'] ?? $now;
        return $this->connectionRow($row, 'revoked');
    }

    // ── Resolusi client: DCR tersimpan atau CIMD ────────────────────────

    /**
     * @return array{0: array<string, mixed>|null, 1: array|null}
     */
    private function resolveClientForAuthorize(string $clientId): array
    {
        if (!str_starts_with(strtolower($clientId), 'https://')
            && !str_starts_with(strtolower($clientId), 'http://')) {
            $client = $this->clientByClientId($clientId);
            return $client !== null
                ? [$client, null]
                : [null, $this->error(400, 'invalid_client', 'Unknown client')];
        }
        return $this->resolveCimdClient($clientId);
    }

    /**
     * CIMD: client_id adalah URL https dokumen metadata. Fetch hanya
     * ke IP publik hasil resolusi DNS yang di-pin ke koneksi TLS,
     * tanpa redirect, timeout dan ukuran body dibatasi. Dokumen
     * divalidasi lalu di-cache di mcp_oauth_clients.
     *
     * @return array{0: array<string, mixed>|null, 1: array|null}
     */
    private function resolveCimdClient(string $clientId): array
    {
        $host = self::validateCimdUrl($clientId);
        if ($host === null) {
            return [null, $this->error(400, 'invalid_client', 'Client ID metadata URL is not allowed')];
        }

        $existing = $this->clientByClientId($clientId);
        if ($existing !== null && !empty($existing['metadata_expires_at'])
            && strtotime((string) $existing['metadata_expires_at']) > time()) {
            return [$existing, null];
        }
        // Cache yang belum kedaluwarsa dipakai apa adanya, termasuk
        // cache read-only: scope yang lebih sempit dari semua scope
        // server bukan alasan fetch ulang. Dokumen yang berubah
        // terbaca setelah cache kedaluwarsa. Fetch gagal tetap
        // memakai cache lama lewat cimdFetchFailure.

        $resolver = $this->deps['cimdResolver'] ?? null;
        $ips = is_callable($resolver)
            ? $resolver($host)
            : self::resolveHostIps($host);
        $ips = is_array($ips) ? array_values(array_unique(array_filter($ips, 'is_string'))) : [];
        if ($ips === []) {
            return $this->cimdFetchFailure($existing, 'Client metadata host did not resolve');
        }
        foreach ($ips as $ip) {
            if (!self::isPublicIp($ip)) {
                return [null, $this->error(400, 'invalid_client', 'Client metadata host resolves to a non-public address')];
            }
        }

        $fetcher = $this->deps['cimdFetcher'] ?? null;
        try {
            $response = is_callable($fetcher)
                ? $fetcher($clientId, $ips)
                : self::fetchCimdDocument($clientId, $host, $ips);
        } catch (Throwable $e) {
            error_log('[MCP OAUTH CIMD] ' . $e->getMessage());
            return $this->cimdFetchFailure($existing, 'Client metadata could not be fetched');
        }
        $status = (int) ($response['status'] ?? 0);
        $body = (string) ($response['body'] ?? '');
        $headers = is_array($response['headers'] ?? null) ? $response['headers'] : [];
        if ($status !== 200) {
            return $this->cimdFetchFailure($existing, 'Client metadata fetch failed');
        }
        if (strlen($body) > self::CIMD_MAX_BYTES) {
            return [null, $this->error(400, 'invalid_client', 'Client metadata document is too large')];
        }
        $contentType = strtolower((string) ($headers['content-type'] ?? ''));
        if ($contentType !== '' && !str_contains($contentType, 'json')) {
            return [null, $this->error(400, 'invalid_client', 'Client metadata must be JSON')];
        }
        $doc = json_decode($body, true);
        if (!is_array($doc)) {
            return [null, $this->error(400, 'invalid_client', 'Client metadata is not a JSON object')];
        }
        if (($doc['client_id'] ?? null) !== $clientId) {
            return [null, $this->error(400, 'invalid_client', 'Client metadata client_id does not match its URL')];
        }
        [$meta, $metaError] = $this->validateClientMetadata($doc, true);
        if ($meta === null) {
            return [null, $metaError];
        }

        $cacheTtl = self::CIMD_CACHE_TTL;
        if (preg_match('/max-age=(\d+)/', (string) ($headers['cache-control'] ?? ''), $m)) {
            $cacheTtl = max(60, min(self::CIMD_CACHE_TTL, (int) $m[1]));
        }
        $now = time();
        $values = [
            $meta['client_name'],
            $meta['client_uri'],
            $meta['logo_uri'],
            json_encode($meta['redirect_uris'], JSON_UNESCAPED_SLASHES),
            json_encode($meta['grant_types'], JSON_UNESCAPED_SLASHES),
            json_encode($meta['response_types'], JSON_UNESCAPED_SLASHES),
            json_encode($meta['scopes'], JSON_UNESCAPED_SLASHES),
            $meta['application_type'],
            $body,
            self::dbDate($now),
            self::dbDate($now + $cacheTtl),
        ];
        if ($existing !== null) {
            getDB()->prepare(
                "UPDATE mcp_oauth_clients SET
                    client_name = ?, client_uri = ?, logo_uri = ?,
                    redirect_uris = ?, grant_types = ?, response_types = ?,
                    scopes = ?, token_endpoint_auth_method = 'none',
                    application_type = ?, is_cimd = 1, metadata_json = ?,
                    metadata_fetched_at = ?, metadata_expires_at = ?
                 WHERE id = ?"
            )->execute([...$values, $existing['id']]);
        } else {
            try {
                getDB()->prepare(
                'INSERT INTO mcp_oauth_clients
                    (id, client_id, client_secret_hash, client_name, client_uri, logo_uri,
                     redirect_uris, grant_types, response_types, scopes,
                     token_endpoint_auth_method, application_type, is_cimd,
                     metadata_json, metadata_fetched_at, metadata_expires_at)
                 VALUES (?, ?, NULL, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, ?, ?, ?)'
            )->execute([
                McpTokenService::newUuid(),
                $clientId,
                $values[0], $values[1], $values[2], $values[3], $values[4],
                $values[5], $values[6], 'none', $values[7], $values[8],
                $values[9], $values[10],
                ]);
            } catch (PDOException $e) {
                // Dua authorize CIMD pertama yang bersamaan: baris
                // client yang menang dipakai, bukan error 500.
                if ($this->clientByClientId($clientId) === null) {
                    throw $e;
                }
            }
        }
        $client = $this->clientByClientId($clientId);
        return $client !== null
            ? [$client, null]
            : [null, $this->error(500, 'server_error', 'Client metadata could not be stored')];
    }

    /**
     * Fetch gagal (jaringan/status): cache lama masih boleh dipakai
     * sampai 24 jam. Dokumen yang tidak valid tidak pernah memakai
     * cache lama, itu ditangani pemanggil sebelum titik ini.
     *
     * @param array<string, mixed>|null $existing
     * @return array{0: array<string, mixed>|null, 1: array|null}
     */
    private function cimdFetchFailure(?array $existing, string $description): array
    {
        if ($existing !== null && !empty($existing['metadata_fetched_at'])
            && strtotime((string) $existing['metadata_fetched_at']) > time() - self::CIMD_STALE_TTL) {
            return [$existing, null];
        }
        return [null, $this->error(400, 'invalid_client', $description)];
    }

    /** Host CIMD yang valid, atau null. */
    private static function validateCimdUrl(string $url): ?string
    {
        if (strlen($url) > 512 || preg_match('/\s/', $url)) {
            return null;
        }
        $parts = parse_url($url);
        if (!is_array($parts)
            || strtolower((string) ($parts['scheme'] ?? '')) !== 'https'
            || empty($parts['host'])
            || isset($parts['user']) || isset($parts['pass'])
            || isset($parts['fragment'])
            || (isset($parts['port']) && (int) $parts['port'] !== 443)
            || empty($parts['path']) || $parts['path'] === '/') {
            return null;
        }
        $host = strtolower((string) $parts['host']);
        if (filter_var(trim($host, '[]'), FILTER_VALIDATE_IP) !== false
            || !str_contains($host, '.')
            || $host === 'localhost'
            || preg_match('/\.(local|internal|home|lan|corp|invalid|test|example)$/', $host)
            || !preg_match('/^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$/', $host)) {
            return null;
        }
        return $host;
    }

    /** @return array<int, string> Semua A/AAAA host. */
    private static function resolveHostIps(string $host): array
    {
        $ips = [];
        $records = @dns_get_record($host, DNS_A + DNS_AAAA);
        if (is_array($records)) {
            foreach ($records as $record) {
                if (!empty($record['ip'])) {
                    $ips[] = (string) $record['ip'];
                }
                if (!empty($record['ipv6'])) {
                    $ips[] = (string) $record['ipv6'];
                }
            }
        }
        if ($ips === []) {
            $byName = @gethostbynamel($host);
            if (is_array($byName)) {
                $ips = $byName;
            }
        }
        return array_values(array_unique($ips));
    }

    /**
     * Fetch dokumen CIMD dengan IP ter-pin: koneksi TLS hanya ke IP
     * yang sudah divalidasi publik, SNI dan verifikasi sertifikat
     * tetap memakai hostname. Tanpa redirect, body dibatasi.
     *
     * @param array<int, string> $ips
     * @return array{status: int, body: string, headers: array<string, string>}
     */
    private static function fetchCimdDocument(string $url, string $host, array $ips): array
    {
        if (!function_exists('curl_init')) {
            throw new RuntimeException('curl extension is required for CIMD');
        }
        // Coba tiap IP ter-pin satu per satu, IPv4 dulu. Satu IP yang
        // tidak terjangkau (mis. rute IPv6 mati) tidak boleh
        // menggagalkan fetch bila IP lain sehat.
        usort($ips, static fn (string $a, string $b): int =>
            (str_contains($a, ':') ? 1 : 0) <=> (str_contains($b, ':') ? 1 : 0));
        $lastError = 'no address tried';
        foreach ($ips as $ip) {
            $body = '';
            $headers = [];
            $ch = curl_init($url);
            curl_setopt_array($ch, [
                CURLOPT_RETURNTRANSFER => false,
                CURLOPT_FOLLOWLOCATION => false,
                CURLOPT_CONNECTTIMEOUT => 3,
                CURLOPT_TIMEOUT => 5,
                CURLOPT_PROTOCOLS => CURLPROTO_HTTPS,
                CURLOPT_SSL_VERIFYPEER => true,
                CURLOPT_SSL_VERIFYHOST => 2,
                CURLOPT_RESOLVE => [$host . ':443:' . $ip],
                CURLOPT_HTTPHEADER => ['Accept: application/json'],
                CURLOPT_USERAGENT => 'Underflow-MCP-OAuth/1.0',
                CURLOPT_WRITEFUNCTION => static function ($ch, string $chunk) use (&$body): int {
                    $body .= $chunk;
                    return strlen($body) > self::CIMD_MAX_BYTES ? 0 : strlen($chunk);
                },
                CURLOPT_HEADERFUNCTION => static function ($ch, string $line) use (&$headers): int {
                    $pos = strpos($line, ':');
                    if ($pos !== false) {
                        $headers[strtolower(trim(substr($line, 0, $pos)))] =
                            trim(substr($line, $pos + 1));
                    }
                    return strlen($line);
                },
            ]);
            $ok = curl_exec($ch);
            $status = (int) curl_getinfo($ch, CURLINFO_RESPONSE_CODE);
            if ($ok !== false || strlen($body) > self::CIMD_MAX_BYTES || $status !== 0) {
                return ['status' => $status, 'body' => $body, 'headers' => $headers];
            }
            $lastError = curl_error($ch);
        }
        throw new RuntimeException('CIMD fetch failed: ' . $lastError);
    }

    /** True hanya untuk IP unicast publik. */
    public static function isPublicIp(string $ip): bool
    {
        if (filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4) !== false) {
            $long = ip2long($ip);
            if ($long === false) {
                return false;
            }
            $value = $long < 0 ? $long + 4294967296 : $long;
            $blocked = [
                ['0.0.0.0', 8], ['10.0.0.0', 8], ['100.64.0.0', 10],
                ['127.0.0.0', 8], ['169.254.0.0', 16], ['172.16.0.0', 12],
                ['192.0.0.0', 24], ['192.0.2.0', 24], ['192.88.99.0', 24],
                ['192.168.0.0', 16], ['198.18.0.0', 15], ['198.51.100.0', 24],
                ['203.0.113.0', 24], ['224.0.0.0', 4], ['240.0.0.0', 4],
            ];
            foreach ($blocked as [$network, $prefix]) {
                $net = ip2long($network);
                $netValue = $net < 0 ? $net + 4294967296 : $net;
                $shift = 32 - $prefix;
                if (($value >> $shift) === ($netValue >> $shift)) {
                    return false;
                }
            }
            return true;
        }
        if (filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_IPV6) !== false) {
            $packed = self::ipv6Packed($ip);
            if ($packed === false || strlen($packed) !== 16) {
                return false;
            }
            // Hanya global unicast 2000::/3; ini menolak loopback,
            // link-local, unique-local, multicast, dan IPv4-mapped.
            if ((ord($packed[0]) & 0xE0) !== 0x20) {
                return false;
            }
            $first32 = unpack('N', substr($packed, 0, 4))[1];
            $blocked32 = [
                [0x20010000, 32],  // Teredo 2001::/32
                [0x20010DB8, 32],  // documentation 2001:db8::/32
                [0x20010002, 48],  // benchmarking 2001:2::/48
                [0x20010020, 28],  // ORCHIDv2 2001:20::/28
                [0x20020000, 16],  // 6to4 2002::/16
            ];
            foreach ($blocked32 as [$network, $prefix]) {
                if ($prefix > 32) {
                    // Mis. benchmarking 2001:2::/48: 32 bit pertama
                    // persis dan 16 bit berikutnya nol.
                    if ($first32 === $network && substr($packed, 4, 2) === "\x00\x00") {
                        return false;
                    }
                    continue;
                }
                $shift = 32 - $prefix;
                if (($first32 >> $shift) === ($network >> $shift)) {
                    return false;
                }
            }
            return true;
        }
        return false;
    }

    /**
     * Pack alamat IPv6 jadi 16 byte tanpa ekstensi sockets
     * (AF_INET6 tidak tersedia di PHP Windows tanpa sockets).
     */
    private static function ipv6Packed(string $ip): string|false
    {
        if (str_contains($ip, '.')) {
            $pos = strrpos($ip, ':');
            if ($pos === false) {
                return false;
            }
            $v4 = ip2long(substr($ip, $pos + 1));
            if ($v4 === false) {
                return false;
            }
            $ip = substr($ip, 0, $pos + 1)
                . dechex(($v4 >> 16) & 0xFFFF) . ':' . dechex($v4 & 0xFFFF);
        }
        $halves = explode('::', $ip);
        if (count($halves) > 2) {
            return false;
        }
        $left = $halves[0] === '' ? [] : explode(':', $halves[0]);
        $right = count($halves) === 2
            ? ($halves[1] === '' ? [] : explode(':', $halves[1]))
            : [];
        if (count($halves) === 1 && count($left) !== 8) {
            return false;
        }
        $missing = 8 - count($left) - count($right);
        if ($missing < 0 || (count($halves) === 2 && $missing < 1)) {
            return false;
        }
        $groups = array_merge($left, array_fill(0, $missing, '0'), $right);
        $packed = '';
        foreach ($groups as $group) {
            if (!preg_match('/^[0-9a-fA-F]{1,4}$/', $group)) {
                return false;
            }
            $packed .= pack('n', hexdec($group));
        }
        return strlen($packed) === 16 ? $packed : false;
    }

    // ── Validasi metadata client (DCR + CIMD) ───────────────────────────

    /**
     * @param array<string, mixed> $input
     * @return array{0: array<string, mixed>|null, 1: array|null}
     */
    private function validateClientMetadata(array $input, bool $isCimd): array
    {
        $invalid = fn (string $desc, string $code = 'invalid_client_metadata'): array =>
            [null, $this->error(400, $code, $desc)];

        $redirectUris = $input['redirect_uris'] ?? null;
        if (!is_array($redirectUris) || $redirectUris === [] || count($redirectUris) > 10) {
            return $invalid('redirect_uris must be a non-empty array', 'invalid_redirect_uri');
        }
        $cleanRedirects = [];
        foreach ($redirectUris as $uri) {
            if (!is_string($uri) || !self::isRegistrableRedirectUri(trim($uri))) {
                return $invalid('redirect_uri must be https or http loopback, without fragment or userinfo', 'invalid_redirect_uri');
            }
            $cleanRedirects[] = trim($uri);
        }
        $cleanRedirects = array_values(array_unique($cleanRedirects));

        $name = $input['client_name'] ?? 'MCP client';
        if (!is_string($name)) {
            return $invalid('client_name must be a string');
        }
        $name = trim(preg_replace('/[\x00-\x1F\x7F]/u', '', $name) ?? '');
        if ($name === '') {
            $name = 'MCP client';
        }
        if (mb_strlen($name) > 255) {
            $name = mb_substr($name, 0, 255);
        }

        foreach (['client_uri', 'logo_uri'] as $key) {
            $value = $input[$key] ?? null;
            if ($value !== null && (!is_string($value) || !self::isHttpsUrl($value))) {
                return $invalid($key . ' must be an https URL');
            }
        }

        $grantTypes = $input['grant_types'] ?? ['authorization_code', 'refresh_token'];
        if (!is_array($grantTypes)
            || array_filter($grantTypes, static fn ($g): bool => !is_string($g)) !== []
            || !in_array('authorization_code', $grantTypes, true)) {
            return $invalid('grant_types must include authorization_code');
        }
        // Grant lain yang dideklarasikan client (mis. jwt-bearer di
        // dokumen CIMD Claude) diabaikan; server hanya memberi dua ini.
        $grantTypes = array_values(array_intersect(
            ['authorization_code', 'refresh_token'],
            $grantTypes
        ));

        $responseTypes = $input['response_types'] ?? ['code'];
        if (!is_array($responseTypes)
            || array_filter($responseTypes, static fn ($r): bool => !is_string($r)) !== []
            || !in_array('code', $responseTypes, true)) {
            return $invalid('response_types must include code');
        }

        $authMethod = $input['token_endpoint_auth_method'] ?? 'none';
        if (!is_string($authMethod) || !in_array($authMethod, self::TOKEN_AUTH_METHODS, true)) {
            return $invalid('token_endpoint_auth_method is not supported');
        }
        if ($isCimd && $authMethod !== 'none') {
            return $invalid('CIMD clients must be public clients (token_endpoint_auth_method none)');
        }

        $applicationType = $input['application_type'] ?? 'web';
        if (!is_string($applicationType)
            || !in_array($applicationType, ['web', 'native'], true)) {
            return $invalid('application_type must be web or native');
        }

        $scopeInput = $input['scope'] ?? null;
        if ($scopeInput === null
            || (is_string($scopeInput) && trim($scopeInput) === '')) {
            // Metadata tanpa scope: daftarkan semua scope yang
            // didukung sebagai batas maksimum yang boleh diminta.
            // Gemini register tanpa scope lalu meminta semuanya di
            // authorize; mendaftarkannya read-only membuat authorize
            // gagal invalid_scope sebelum consent tampil. Akses tetap
            // ditentukan subset yang dicentang user di consent.
            $scopes = self::SCOPES;
        } elseif (is_string($scopeInput)) {
            [$scopes, $scopeError] = self::parseScopes($scopeInput);
            if ($scopes === null || $scopes === []) {
                return $invalid($scopeError ?: 'scope is invalid');
            }
        } else {
            return $invalid('scope must be a string');
        }

        return [[
            'client_name' => $name,
            'client_uri' => isset($input['client_uri']) ? trim((string) $input['client_uri']) : null,
            'logo_uri' => isset($input['logo_uri']) ? trim((string) $input['logo_uri']) : null,
            'redirect_uris' => $cleanRedirects,
            'grant_types' => $grantTypes,
            'response_types' => ['code'],
            'token_endpoint_auth_method' => $authMethod,
            'application_type' => $applicationType,
            'scopes' => $scopes,
        ], null];
    }

    /** Redirect URI yang boleh didaftarkan: https, atau http loopback. */
    public static function isRegistrableRedirectUri(string $uri): bool
    {
        if ($uri === '' || strlen($uri) > 2048 || preg_match('/[\s\\\\]/', $uri)) {
            return false;
        }
        $parts = parse_url($uri);
        if (!is_array($parts) || empty($parts['scheme']) || empty($parts['host'])
            || isset($parts['user']) || isset($parts['pass'])
            || isset($parts['fragment'])) {
            return false;
        }
        $scheme = strtolower((string) $parts['scheme']);
        $host = strtolower(trim((string) $parts['host'], '[]'));
        if (str_contains($host, '*')) {
            return false;
        }
        if ($scheme === 'https') {
            return true;
        }
        return $scheme === 'http' && self::isLoopbackHost($host);
    }

    /**
     * Cocokkan redirect_uri request dengan yang terdaftar. Exact match,
     * kecuali loopback yang port-nya diabaikan (RFC 8252 + Claude Code
     * memakai localhost maupun 127.0.0.1 dengan port ephemeral).
     *
     * @param array<int, string> $registered
     */
    public static function redirectMatches(array $registered, string $requested): bool
    {
        if (in_array($requested, $registered, true)) {
            return true;
        }
        if (!self::isRegistrableRedirectUri($requested)) {
            return false;
        }
        $req = parse_url($requested);
        if (!is_array($req) || strtolower((string) ($req['scheme'] ?? '')) !== 'http') {
            return false;
        }
        $reqHost = strtolower(trim((string) ($req['host'] ?? ''), '[]'));
        if (!self::isLoopbackHost($reqHost)) {
            return false;
        }
        foreach ($registered as $candidate) {
            $reg = parse_url($candidate);
            if (!is_array($reg) || strtolower((string) ($reg['scheme'] ?? '')) !== 'http') {
                continue;
            }
            $regHost = strtolower(trim((string) ($reg['host'] ?? ''), '[]'));
            if ($regHost !== $reqHost) {
                continue;
            }
            $regPath = ($reg['path'] ?? '') === '' ? '/' : (string) $reg['path'];
            $reqPath = ($req['path'] ?? '') === '' ? '/' : (string) $req['path'];
            if ($regPath === $reqPath
                && (string) ($reg['query'] ?? '') === (string) ($req['query'] ?? '')) {
                return true;
            }
        }
        return false;
    }

    public static function isLoopbackHost(string $host): bool
    {
        return in_array(strtolower(trim($host, '[]')), ['localhost', '127.0.0.1', '::1'], true);
    }

    private static function isHttpsUrl(string $url): bool
    {
        if (strlen($url) > 512 || preg_match('/\s/', $url)) {
            return false;
        }
        $parts = parse_url(trim($url));
        return is_array($parts)
            && strtolower((string) ($parts['scheme'] ?? '')) === 'https'
            && !empty($parts['host'])
            && !isset($parts['user']) && !isset($parts['pass'])
            && !isset($parts['fragment']);
    }

    // ── Helper internal ─────────────────────────────────────────────────

    /**
     * Autentikasi client di token/revoke endpoint. Public client
     * (none) cukup client_id + PKCE; confidential wajib secret yang
     * cocok, lewat client_secret_post atau client_secret_basic.
     *
     * @param array<string, mixed> $form
     * @param array{client_id: string, client_secret: string}|null $basicAuth
     * @return array{0: array<string, mixed>|null, 1: array|null}
     */
    private function authenticateClient(array $form, ?array $basicAuth): array
    {
        $formClientId = is_string($form['client_id'] ?? null) ? trim($form['client_id']) : '';
        $basicClientId = $basicAuth !== null ? trim((string) ($basicAuth['client_id'] ?? '')) : '';
        if ($formClientId !== '' && $basicClientId !== '' && $formClientId !== $basicClientId) {
            return [null, $this->invalidClient('client_id does not match client authentication')];
        }
        $clientId = $basicClientId !== '' ? $basicClientId : $formClientId;
        if ($clientId === '' || strlen($clientId) > 512) {
            return [null, $this->invalidClient('client_id is required')];
        }
        $client = $this->clientByClientId($clientId);
        if ($client === null) {
            return [null, $this->invalidClient('Unknown client')];
        }

        $secret = null;
        if ($basicAuth !== null && (string) ($basicAuth['client_secret'] ?? '') !== '') {
            $secret = (string) $basicAuth['client_secret'];
        } elseif (is_string($form['client_secret'] ?? null) && $form['client_secret'] !== '') {
            $secret = (string) $form['client_secret'];
        }

        if ($client['token_endpoint_auth_method'] === 'none') {
            if ($secret !== null) {
                return [null, $this->invalidClient('Public clients must not send a client secret')];
            }
            return [$client, null];
        }
        $storedHash = (string) ($client['client_secret_hash'] ?? '');
        if ($secret === null || $storedHash === ''
            || !hash_equals($storedHash, hash('sha256', $secret))) {
            return [null, $this->invalidClient('Client authentication failed')];
        }
        return [$client, null];
    }

    private function invalidClient(string $description): array
    {
        return $this->error(401, 'invalid_client', $description, [
            'WWW-Authenticate' => 'Basic realm="underflow-oauth"',
        ]);
    }

    /**
     * Ambil consent request yang masih pending dan belum kedaluwarsa.
     *
     * @return array{0: array<string, mixed>|null, 1: array|null}
     */
    private function pendingRequest(string $requestId): array
    {
        if ($requestId === '' || strlen($requestId) > 200) {
            return [null, $this->error(404, 'not_found', 'Authorization request not found')];
        }
        $stmt = getDB()->prepare(
            'SELECT * FROM mcp_oauth_authorization_requests WHERE request_hash = ? LIMIT 1'
        );
        $stmt->execute([hash('sha256', $requestId)]);
        $row = $stmt->fetch();
        if (!$row) {
            return [null, $this->error(404, 'not_found', 'Authorization request not found')];
        }
        if ((string) $row['status'] !== 'pending') {
            return [null, $this->error(409, 'already_decided', 'Authorization request was already decided')];
        }
        if (strtotime((string) $row['expires_at']) < time()) {
            return [null, $this->error(410, 'expired', 'Authorization request has expired')];
        }
        $row['scopes'] = self::decodeScopes((string) $row['scopes']);
        return [$row, null];
    }

    /** @param array<int, string> $scopes */
    private function upsertConsent(string $userId, string $clientPk, array $scopes, string $resource): string
    {
        $stmt = getDB()->prepare(
            'SELECT id, scopes FROM mcp_oauth_consents
             WHERE user_id = ? AND client_pk = ? AND resource = ? AND revoked_at IS NULL
             ORDER BY updated_at DESC LIMIT 1'
        );
        $stmt->execute([$userId, $clientPk, $resource]);
        $existing = $stmt->fetch(PDO::FETCH_ASSOC);
        $existingId = is_array($existing) ? ($existing['id'] ?? null) : null;
        $existingScopes = is_array($existing) ? self::decodeScopes((string) ($existing['scopes'] ?? '[]')) : [];
        $now = self::dbDate(time());
        if (is_string($existingId) && $existingId !== '') {
            getDB()->prepare(
                'UPDATE mcp_oauth_consents
                 SET scopes = ?, granted_at = ?, last_used_at = ?
                 WHERE id = ?'
            )->execute([
                json_encode($scopes, JSON_UNESCAPED_SLASHES),
                $now,
                $now,
                $existingId,
            ]);
            // Consent baru menggantikan yang lama: token lama tidak
            // boleh mempertahankan scope yang tidak dipilih lagi.
            if (array_diff($existingScopes, $scopes) !== []) {
                getDB()->prepare(
                    'UPDATE mcp_oauth_tokens SET revoked_at = COALESCE(revoked_at, ?) WHERE consent_id = ?'
                )->execute([$now, $existingId]);
            }
            return $existingId;
        }
        $id = McpTokenService::newUuid();
        getDB()->prepare(
            'INSERT INTO mcp_oauth_consents
                (id, user_id, client_pk, scopes, resource, granted_at, last_used_at)
             VALUES (?, ?, ?, ?, ?, ?, ?)'
        )->execute([
            $id,
            $userId,
            $clientPk,
            json_encode($scopes, JSON_UNESCAPED_SLASHES),
            $resource,
            $now,
            $now,
        ]);
        return $id;
    }

    /**
     * Terbitkan access token (+ refresh bila offline_access).
     *
     * @param array<string, mixed> $client
     * @param array<int, string> $scopes
     * @return array{access: string, refresh: string|null, expires_in: int}
     */
    private function issueTokens(
        string $familyId,
        ?string $codeId,
        string $consentId,
        array $client,
        string $userId,
        array $scopes,
        int $familyExpires,
        ?string $refreshId = null
    ): array {
        $now = time();
        $accessRaw = self::ACCESS_PREFIX . self::b64url(random_bytes(32));
        $accessExpires = min($now + self::ACCESS_TTL, $familyExpires);
        $insert = getDB()->prepare(
            'INSERT INTO mcp_oauth_tokens
                (id, family_id, code_id, consent_id, client_pk, user_id, kind,
                 token_hash, scopes, resource, expires_at, family_expires_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)'
        );
        $common = [
            $familyId,
            $codeId,
            $consentId,
            $client['id'],
            $userId,
        ];
        $tail = [
            json_encode($scopes, JSON_UNESCAPED_SLASHES),
            $this->config['resource_url'],
        ];
        $insert->execute([
            McpTokenService::newUuid(),
            ...$common,
            'access',
            hash('sha256', $accessRaw),
            ...$tail,
            self::dbDate($accessExpires),
            self::dbDate($familyExpires),
        ]);

        $refreshRaw = null;
        if (in_array('offline_access', $scopes, true)) {
            $refreshRaw = self::REFRESH_PREFIX . self::b64url(random_bytes(32));
            $insert->execute([
                $refreshId ?? McpTokenService::newUuid(),
                ...$common,
                'refresh',
                hash('sha256', $refreshRaw),
                ...$tail,
                self::dbDate($familyExpires),
                self::dbDate($familyExpires),
            ]);
        }
        return [
            'access' => $accessRaw,
            'refresh' => $refreshRaw,
            'expires_in' => max(0, $accessExpires - $now),
        ];
    }

    /**
     * @param array{access: string, refresh: string|null, expires_in: int} $issued
     * @param array<int, string> $scopes
     * @return array<string, mixed>
     */
    private function tokenBody(array $issued, array $scopes): array
    {
        $body = [
            'access_token' => $issued['access'],
            'token_type' => 'Bearer',
            'expires_in' => $issued['expires_in'],
            'scope' => implode(' ', $scopes),
        ];
        if ($issued['refresh'] !== null) {
            $body['refresh_token'] = $issued['refresh'];
        }
        return $body;
    }

    private function revokeFamily(string $familyId): void
    {
        getDB()->prepare(
            'UPDATE mcp_oauth_tokens SET revoked_at = COALESCE(revoked_at, ?) WHERE family_id = ?'
        )->execute([self::dbDate(time()), $familyId]);
    }

    private function revokeFamilyByCode(string $codeId): void
    {
        getDB()->prepare(
            'UPDATE mcp_oauth_tokens SET revoked_at = COALESCE(revoked_at, ?) WHERE code_id = ?'
        )->execute([self::dbDate(time()), $codeId]);
    }

    private function touchConsent(string $consentId): void
    {
        try {
            getDB()->prepare('UPDATE mcp_oauth_consents SET last_used_at = ? WHERE id = ?')
                ->execute([self::dbDate(time()), $consentId]);
        } catch (Throwable $e) {
            error_log('[MCP OAUTH] touch consent failed: ' . $e->getMessage());
        }
    }

    /** @return array<string, mixed>|null */
    private function clientByClientId(string $clientId): ?array
    {
        $stmt = getDB()->prepare('SELECT * FROM mcp_oauth_clients WHERE client_id = ? LIMIT 1');
        $stmt->execute([$clientId]);
        $row = $stmt->fetch();
        return $row ? $this->decodeClient($row) : null;
    }

    /** @return array<string, mixed>|null */
    private function clientByPk(string $id): ?array
    {
        $stmt = getDB()->prepare('SELECT * FROM mcp_oauth_clients WHERE id = ? LIMIT 1');
        $stmt->execute([$id]);
        $row = $stmt->fetch();
        return $row ? $this->decodeClient($row) : null;
    }

    /**
     * @param array<string, mixed> $row
     * @return array<string, mixed>
     */
    private function decodeClient(array $row): array
    {
        $row['redirect_uris'] = self::decodeList((string) $row['redirect_uris']);
        $row['grant_types'] = self::decodeList((string) $row['grant_types']);
        $row['response_types'] = self::decodeList((string) $row['response_types']);
        $row['scopes'] = self::decodeScopes((string) $row['scopes']);
        $row['is_cimd'] = (int) ($row['is_cimd'] ?? 0) === 1;
        return $row;
    }

    private function userIsActive(string $userId): bool
    {
        if ($userId === '') {
            return false;
        }
        $stmt = getDB()->prepare(
            'SELECT is_active, account_status FROM users WHERE id = ? LIMIT 1'
        );
        $stmt->execute([$userId]);
        $row = $stmt->fetch();
        return $row !== false && $this->rowUserIsActive($row);
    }

    /** @param array<string, mixed> $row */
    private function rowUserIsActive(array $row): bool
    {
        return (int) ($row['is_active'] ?? 1) === 1
            && ($row['account_status'] ?? 'active') !== 'suspended';
    }

    /**
     * @param array<string, mixed> $row
     * @return array<string, mixed>
     */
    private function connectionRow(array $row, string $status): array
    {
        return [
            'id' => (string) $row['id'],
            'client_id' => (string) $row['client_id'],
            'client_name' => (string) $row['client_name'],
            'client_uri' => $row['client_uri'] !== null ? (string) $row['client_uri'] : null,
            'logo_uri' => $row['logo_uri'] !== null ? (string) $row['logo_uri'] : null,
            'is_cimd' => (int) ($row['is_cimd'] ?? 0) === 1,
            'scopes' => self::decodeScopes((string) $row['scopes']),
            'resource' => (string) $row['resource'],
            'status' => $status,
            'granted_at' => self::isoDate((string) $row['granted_at']),
            'last_used_at' => !empty($row['last_used_at'])
                ? self::isoDate((string) $row['last_used_at']) : null,
            'expires_at' => !empty($row['family_expires_at'])
                ? self::isoDate((string) $row['family_expires_at']) : null,
            'revoked_at' => !empty($row['revoked_at'])
                ? self::isoDate((string) $row['revoked_at']) : null,
        ];
    }

    /**
     * Parse scope string/array. Null + pesan bila ada scope asing.
     *
     * @param array<int, mixed>|string $input
     * @return array{0: array<int, string>|null, 1: string}
     */
    public static function parseScopes(array|string $input): array
    {
        $parts = is_string($input)
            ? preg_split('/\s+/', trim($input)) ?: []
            : $input;
        $scopes = [];
        foreach ($parts as $part) {
            if (!is_string($part) || $part === '') {
                continue;
            }
            if (!in_array($part, self::SCOPES, true)) {
                return [null, 'Scope is not supported: ' . $part];
            }
            if (!in_array($part, $scopes, true)) {
                $scopes[] = $part;
            }
        }
        return [$scopes, ''];
    }

    /** @return array<int, string> */
    public static function decodeScopes(string $json): array
    {
        $decoded = json_decode($json, true);
        if (!is_array($decoded)) {
            return [];
        }
        [$scopes] = self::parseScopes($decoded);
        return $scopes ?? [];
    }

    /** @return array<int, string> */
    private static function decodeList(string $json): array
    {
        $decoded = json_decode($json, true);
        if (!is_array($decoded)) {
            return [];
        }
        return array_values(array_filter($decoded, 'is_string'));
    }

    public static function isPkceValue(string $value): bool
    {
        return (bool) preg_match('/^[A-Za-z0-9\-._~]{43,128}$/', $value);
    }

    public static function pkceVerify(string $verifier, string $challenge): bool
    {
        if (!self::isPkceValue($verifier)) {
            return false;
        }
        return hash_equals($challenge, self::b64url(hash('sha256', $verifier, true)));
    }

    public static function b64url(string $raw): string
    {
        return rtrim(strtr(base64_encode($raw), '+/', '-_'), '=');
    }

    private static function dbDate(int $timestamp): string
    {
        return date('Y-m-d H:i:s', $timestamp);
    }

    private static function isoDate(string $dbDate): string
    {
        $ts = strtotime($dbDate);
        return $ts === false ? $dbDate : gmdate('Y-m-d\TH:i:s\Z', $ts);
    }

    /**
     * @param array<string, mixed> $body
     * @param array<string, string> $headers
     * @return array{status: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function result(int $status, array $body, array $headers = []): array
    {
        return [
            'status' => $status,
            'headers' => array_merge(['Cache-Control' => 'no-store'], $headers),
            'body' => $body,
        ];
    }

    /**
     * @param array<string, string> $headers
     * @return array{status: int, headers: array<string, string>, body: array<string, mixed>}
     */
    private function error(int $status, string $code, string $description, array $headers = []): array
    {
        return $this->result($status, [
            'error' => $code,
            'error_description' => $description,
        ], $headers);
    }

    /** @return array{status: int, headers: array<string, string>, body: array<string, mixed>} */
    private function redirectError(string $redirectUri, string $code, string $description, ?string $state): array
    {
        $location = $this->appendQuery($redirectUri, [
            'error' => $code,
            'error_description' => $description,
            'state' => $state,
            'iss' => $this->config['issuer_url'],
        ]);
        return $this->result(302, [], ['Location' => $location]);
    }

    /** @param array<string, string|null> $params */
    private function appendQuery(string $url, array $params): string
    {
        $params = array_filter($params, static fn ($v): bool => $v !== null);
        $separator = str_contains($url, '?') ? '&' : '?';
        return $url . $separator . http_build_query($params, '', '&', PHP_QUERY_RFC3986);
    }
}
