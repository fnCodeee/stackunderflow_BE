-- Gemini mengirim OAuth state opaque lebih panjang dari 1024 byte.
-- State harus dikembalikan persis pada redirect, jadi kolom varchar(1024)
-- dilebarkan ke TEXT. Batas aplikasi tetap 8192 byte di McpOAuthService.
-- Migration idempotent: MODIFY ke tipe yang sama aman dijalankan ulang.
-- Tidak ada perintah USE di sini.

ALTER TABLE `mcp_oauth_authorization_requests`
  MODIFY COLUMN `state` text COLLATE utf8mb4_unicode_ci DEFAULT NULL;
