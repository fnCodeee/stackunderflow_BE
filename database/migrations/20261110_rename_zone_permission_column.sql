-- =============================================================================
-- Migration: 20261110_rename_zone_permission_column.sql
-- Description: Phase 5A — Standarkan nama permission Zone.
--              Rename kolom `zone.allow_public_message` menjadi
--              `zone.member_can_post` (makna & nilai tidak berubah).
-- Target: MySQL 8.0+
-- =============================================================================
--
-- Kebijakan:
--   - Hanya rename SATU kolom (allow_public_message → member_can_post).
--   - Tidak ada perubahan struktur kolom lain.
--   - Nilai data existing dipertahankan (announcements=false, general=true).
--   - Idempotent: hanya menjalankan RENAME COLUMN jika kolom lama masih ada
--     (mendeteksi via information_schema), sehingga aman dijalankan ulang
--     setelah sudah diterapkan.
-- =============================================================================

USE db_stack_underflow;

-- Deteksi apakah kolom lama masih ada; jika ya, rename. Jika sudah di-rename,
-- tidak melakukan apa pun (no-op aman).
SET @has_old := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'zone'
      AND COLUMN_NAME = 'allow_public_message'
);

SET @has_new := (
    SELECT COUNT(*)
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'zone'
      AND COLUMN_NAME = 'member_can_post'
);

-- Eksekusi rename hanya bila kolom lama ada dan kolom baru belum ada.
SET @rename_sql := IF(
    @has_old = 1 AND @has_new = 0,
    'ALTER TABLE zone CHANGE COLUMN allow_public_message member_can_post BOOLEAN NOT NULL DEFAULT FALSE',
    'SELECT "rename skipped (already applied or column missing)" AS info'
);

PREPARE stmt FROM @rename_sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Verifikasi akhir (sekadar pembacaan; tidak mengubah data).
SELECT
    'zone' AS tbl,
    COUNT(CASE WHEN COLUMN_NAME = 'member_can_post' THEN 1 END) AS has_member_can_post,
    COUNT(CASE WHEN COLUMN_NAME = 'allow_public_message' THEN 1 END) AS has_allow_public_message
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'zone';
