-- MCP security P0 (2026-12-13): rate limit, quota harian write, dan
-- confirmation token sekali pakai untuk tool tulis.
--
-- mcp_rate_limits: fixed window per menit. bucket_hash adalah SHA-256
-- dari kunci bucket (scope + identitas), jadi IP dan id client tidak
-- disimpan mentah. Baris kedaluwarsa dibersihkan oportunistik oleh
-- McpSecurityService memakai index expires_at.
--
-- mcp_daily_quotas: satu baris per user+tool+tanggal. used_count
-- hanya naik untuk write MCP yang terkonfirmasi dan sukses;
-- reservasi yang gagal dilepas lagi oleh service.
--
-- mcp_confirmation_tokens: token konfirmasi mentah tidak pernah
-- disimpan, hanya hash SHA-256. Token terikat user, client, tool,
-- idempotency_key, dan hash argumen persis, berlaku 300 detik, dan
-- hanya bisa dikonsumsi sekali (consumed_at).
--
-- Migration aditif dan idempotent: CREATE TABLE IF NOT EXISTS.
-- Tidak ada perintah USE di file ini.

CREATE TABLE IF NOT EXISTS `mcp_rate_limits` (
  `bucket_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scope` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `window_start` int unsigned NOT NULL,
  `hit_count` int unsigned NOT NULL DEFAULT 0,
  `expires_at` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`bucket_hash`, `window_start`),
  KEY `idx_mcp_rate_limits_expires` (`expires_at`),
  KEY `idx_mcp_rate_limits_scope_window` (`scope`, `window_start`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mcp_daily_quotas` (
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tool_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quota_date` date NOT NULL,
  `used_count` int unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`, `tool_name`, `quota_date`),
  KEY `idx_mcp_daily_quotas_date` (`quota_date`),
  CONSTRAINT `fk_mcp_daily_quotas_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mcp_confirmation_tokens` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_key` varchar(190) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tool_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `idempotency_key` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `args_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `consumed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_mcp_confirmation_token_hash` (`token_hash`),
  KEY `idx_mcp_confirmation_user_tool` (`user_id`, `tool_name`, `idempotency_key`),
  KEY `idx_mcp_confirmation_expires` (`expires_at`),
  CONSTRAINT `fk_mcp_confirmation_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
