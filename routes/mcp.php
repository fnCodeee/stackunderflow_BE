<?php

declare(strict_types=1);

/**
 * routes/mcp.php
 * Route MCP backend-native: POST /mcp stateless dan pengelolaan PAT
 * dari Settings. Endpoint PAT wajib JWT login web; endpoint MCP wajib
 * token MCP, bukan JWT web.
 */

require_once BASE_PATH . '/controllers/McpController.php';
require_once BASE_PATH . '/controllers/McpTokenController.php';

$router->post('/mcp', [McpController::class, 'handle']);

$router->post('/api/settings/mcp-tokens', [AuthMiddleware::class, 'handle'], [McpTokenController::class, 'create']);
$router->get('/api/settings/mcp-tokens', [AuthMiddleware::class, 'handle'], [McpTokenController::class, 'list']);
$router->delete('/api/settings/mcp-tokens/:id', [AuthMiddleware::class, 'handle'], [McpTokenController::class, 'revoke']);
