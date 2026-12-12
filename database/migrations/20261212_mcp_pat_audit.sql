-- MCP Fase 1 (2026-12-12): personal access token dev + audit tool call.
--
-- Token mentah tidak pernah disimpan. Backend hanya menyimpan hash
-- SHA-256, prefix pendek untuk identifikasi di UI, scope, expiry,
-- dan status revoke. Audit tidak menyimpan payload tool atau data
-- sensitif, hanya metadata pemanggilan.
--
-- Migration aditif dan idempotent: CREATE TABLE IF NOT EXISTS.
-- Tidak ada perintah USE di file ini.

CREATE TABLE IF NOT EXISTS `mcp_tokens` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_name` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_prefix` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_mcp_tokens_token_hash` (`token_hash`),
  KEY `idx_mcp_tokens_user` (`user_id`, `revoked_at`, `expires_at`),
  CONSTRAINT `fk_mcp_tokens_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mcp_audit_logs` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tool_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `error_code` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `object_type` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `object_id` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_hash` char(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_mcp_audit_user_created` (`user_id`, `created_at`),
  KEY `idx_mcp_audit_token_created` (`token_id`, `created_at`),
  KEY `idx_mcp_audit_tool_created` (`tool_name`, `created_at`),
  CONSTRAINT `fk_mcp_audit_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_mcp_audit_token` FOREIGN KEY (`token_id`)
    REFERENCES `mcp_tokens` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
