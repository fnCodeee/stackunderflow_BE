<?php

declare(strict_types=1);

/**
 * routes/mcp.php
 * Route MCP backend-native: POST /mcp stateless, OAuth 2.1 untuk
 * client seperti Claude (discovery, DCR/CIMD, authorize, token,
 * revoke), consent dan connected apps, dan pengelolaan PAT dari
 * Settings. Endpoint consent/settings wajib JWT login web; endpoint
 * MCP wajib token MCP (OAuth atau PAT), bukan JWT web.
 */

require_once BASE_PATH . '/controllers/McpController.php';
require_once BASE_PATH . '/controllers/McpTokenController.php';
require_once BASE_PATH . '/controllers/McpOAuthController.php';

$router->post('/mcp', [McpController::class, 'handle']);
// Stream GET dan DELETE session legacy: stateless, jadi 405 Allow POST.
$router->get('/mcp', [McpController::class, 'methodNotAllowed']);
$router->delete('/mcp', [McpController::class, 'methodNotAllowed']);

// Discovery OAuth (RFC 9728 + RFC 8414).
$router->get('/.well-known/oauth-protected-resource', [McpOAuthController::class, 'protectedResource']);
$router->get('/.well-known/oauth-protected-resource/mcp', [McpOAuthController::class, 'protectedResource']);
$router->get('/.well-known/oauth-authorization-server', [McpOAuthController::class, 'authorizationServer']);

// Authorization server OAuth 2.1.
$router->get('/oauth/authorize', [McpOAuthController::class, 'authorize']);
$router->post('/oauth/register', [McpOAuthController::class, 'register']);
$router->post('/oauth/token', [McpOAuthController::class, 'token']);
$router->post('/oauth/revoke', [McpOAuthController::class, 'revoke']);

// Consent di frontend: user login web menyetujui/menolak koneksi.
$router->get('/api/oauth/authorize/:requestId', [AuthMiddleware::class, 'handle'], [McpOAuthController::class, 'consentInfo']);
$router->post('/api/oauth/authorize/:requestId/approve', [AuthMiddleware::class, 'handle'], [McpOAuthController::class, 'approve']);
$router->post('/api/oauth/authorize/:requestId/deny', [AuthMiddleware::class, 'handle'], [McpOAuthController::class, 'deny']);

// Connected apps di Settings.
$router->get('/api/settings/mcp-connections', [AuthMiddleware::class, 'handle'], [McpOAuthController::class, 'listConnections']);
$router->delete('/api/settings/mcp-connections/:id', [AuthMiddleware::class, 'handle'], [McpOAuthController::class, 'revokeConnection']);

// Personal access token dari Settings.
$router->post('/api/settings/mcp-tokens', [AuthMiddleware::class, 'handle'], [McpTokenController::class, 'create']);
$router->get('/api/settings/mcp-tokens', [AuthMiddleware::class, 'handle'], [McpTokenController::class, 'list']);
$router->delete('/api/settings/mcp-tokens/:id', [AuthMiddleware::class, 'handle'], [McpTokenController::class, 'revoke']);
