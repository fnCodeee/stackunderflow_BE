<?php

declare(strict_types=1);

/**
 * mcp/McpDomainException.php
 * Error domain tool MCP yang aman ditampilkan ke client: status HTTP,
 * kode error stabil, dan pesan tanpa data sensitif. McpServer memetakan
 * exception ini ke error JSON-RPC; exception lain jadi 503 generik.
 */
final class McpDomainException extends RuntimeException
{
    public function __construct(
        public readonly int $httpStatus,
        public readonly string $errorCode,
        string $message,
    ) {
        parent::__construct($message);
    }
}
