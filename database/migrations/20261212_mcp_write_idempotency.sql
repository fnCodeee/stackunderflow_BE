-- MCP write tools (2026-12-12): dedupe idempotency untuk tool tulis.
--
-- Satu baris per (user, tool, idempotency_key). request_hash adalah
-- SHA-256 argumen ternormalisasi (tanpa confirm), jadi key yang sama
-- dengan payload berbeda terdeteksi sebagai konflik. response_json
-- menyimpan hasil terstruktur yang aman untuk replay; payload mentah
-- user tidak disimpan di sini selain yang memang ada di hasil tool.
--
-- Migration aditif dan idempotent: CREATE TABLE IF NOT EXISTS.
-- Tidak ada perintah USE di file ini.

CREATE TABLE IF NOT EXISTS `mcp_idempotency_keys` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tool_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `idempotency_key` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `object_type` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `object_id` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `response_json` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_mcp_idempotency_user_tool_key` (`user_id`, `tool_name`, `idempotency_key`),
  KEY `idx_mcp_idempotency_created` (`created_at`),
  CONSTRAINT `fk_mcp_idempotency_user` FOREIGN KEY (`user_id`)
    REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
