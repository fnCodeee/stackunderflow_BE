<?php

declare(strict_types=1);

/**
 * routes/mcp.php
 * Route MCP backend-native. Fase 0 hanya POST /mcp stateless.
 */

require_once BASE_PATH . '/controllers/McpController.php';

$router->post('/mcp', [McpController::class, 'handle']);
