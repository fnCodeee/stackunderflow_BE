-- MCP OAuth 2.1 (2026-12-12): client DCR/CIMD, consent, authorization
-- request, authorization code, dan token OAuth untuk endpoint /mcp.
--
-- Semua credential mentah (code, access token, refresh token, client
-- secret) tidak pernah disimpan. Database hanya menyimpan hash SHA-256.
-- Access token terikat audience resource MCP, refresh token berotasi
-- dalam satu family dengan batas umur family.
--
-- Migration aditif dan idempotent: CREATE TABLE IF NOT EXISTS, kolom
-- audit ditambah hanya bila belum ada. Tidak ada perintah USE di sini.

CREATE TABLE IF NOT EXISTS `mcp_oauth_clients` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_secret_hash` char(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_uri` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_uri` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect_uris` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `grant_types` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `response_types` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_endpoint_auth_method` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `application_type` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'web',
  `is_cimd` tinyint(1) NOT NULL DEFAULT 0,
  `metadata_json` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata_fetched_at` datetime DEFAULT NULL,
  `metadata_expires_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_mcp_oauth_clients_client_id` (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mcp_oauth_consents` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_pk` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
  `granted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_used_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_mcp_oauth_consents_user_client` (`user_id`, `client_pk`, `revoked_at`),
  CONSTRAINT `fk_mcp_oauth_consents_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mcp_oauth_consents_client` FOREIGN KEY (`client_pk`)
    REFERENCES `mcp_oauth_clients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mcp_oauth_authorization_requests` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_pk` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `redirect_uri` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code_challenge` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `decided_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_mcp_oauth_requests_hash` (`request_hash`),
  KEY `idx_mcp_oauth_requests_expiry` (`status`, `expires_at`),
  CONSTRAINT `fk_mcp_oauth_requests_client` FOREIGN KEY (`client_pk`)
    REFERENCES `mcp_oauth_clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mcp_oauth_requests_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mcp_oauth_codes` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_pk` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `consent_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `redirect_uri` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_challenge` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_mcp_oauth_codes_hash` (`code_hash`),
  KEY `idx_mcp_oauth_codes_expiry` (`expires_at`),
  CONSTRAINT `fk_mcp_oauth_codes_client` FOREIGN KEY (`client_pk`)
    REFERENCES `mcp_oauth_clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mcp_oauth_codes_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mcp_oauth_codes_consent` FOREIGN KEY (`consent_id`)
    REFERENCES `mcp_oauth_consents` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mcp_oauth_tokens` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `family_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consent_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_pk` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kind` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `scopes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `family_expires_at` datetime NOT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `replaced_by_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_mcp_oauth_tokens_hash` (`token_hash`),
  KEY `idx_mcp_oauth_tokens_family` (`family_id`, `kind`, `revoked_at`),
  KEY `idx_mcp_oauth_tokens_user_client` (`user_id`, `client_pk`, `revoked_at`, `expires_at`),
  KEY `idx_mcp_oauth_tokens_consent` (`consent_id`, `revoked_at`),
  CONSTRAINT `fk_mcp_oauth_tokens_code` FOREIGN KEY (`code_id`)
    REFERENCES `mcp_oauth_codes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_mcp_oauth_tokens_consent` FOREIGN KEY (`consent_id`)
    REFERENCES `mcp_oauth_consents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mcp_oauth_tokens_client` FOREIGN KEY (`client_pk`)
    REFERENCES `mcp_oauth_clients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mcp_oauth_tokens_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Audit MCP: catat client OAuth dan jenis auth tanpa payload.
-- token_id lama tetap khusus PAT karena foreign key ke mcp_tokens.
SET @has_oauth_client_id = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'mcp_audit_logs'
    AND COLUMN_NAME = 'oauth_client_id'
);
SET @ddl_oauth_client_id = IF(
  @has_oauth_client_id = 0,
  'ALTER TABLE `mcp_audit_logs` ADD COLUMN `oauth_client_id` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL',
  'SELECT 1'
);
PREPARE stmt_oauth_client_id FROM @ddl_oauth_client_id;
EXECUTE stmt_oauth_client_id;
DEALLOCATE PREPARE stmt_oauth_client_id;

SET @has_oauth_token_id = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'mcp_audit_logs'
    AND COLUMN_NAME = 'oauth_token_id'
);
SET @ddl_oauth_token_id = IF(
  @has_oauth_token_id = 0,
  'ALTER TABLE `mcp_audit_logs` ADD COLUMN `oauth_token_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL',
  'SELECT 1'
);
PREPARE stmt_oauth_token_id FROM @ddl_oauth_token_id;
EXECUTE stmt_oauth_token_id;
DEALLOCATE PREPARE stmt_oauth_token_id;

SET @has_auth_kind = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'mcp_audit_logs'
    AND COLUMN_NAME = 'auth_kind'
);
SET @ddl_auth_kind = IF(
  @has_auth_kind = 0,
  'ALTER TABLE `mcp_audit_logs` ADD COLUMN `auth_kind` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL',
  'SELECT 1'
);
PREPARE stmt_auth_kind FROM @ddl_auth_kind;
EXECUTE stmt_auth_kind;
DEALLOCATE PREPARE stmt_auth_kind;
