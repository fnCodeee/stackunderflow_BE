-- =============================================================================
-- Migration: 20261110_create_zone_tables.sql
-- Description: Phase 5A Circle Foundation — Channel (Zone), Message & Read
--              per-user-per-channel tables.
-- Target: MySQL 8.0+
-- =============================================================================
--
-- Latar:
--   - `circle` sudah ada (migration 20261019) 1-to-1 dengan collaboration.
--   - `zone` / `zone_messages` hanya ada di schema.test.sql (referensi),
--     BELUM di-apply ke DB berjalan.
--   - Tidak ada tabel read/unread.
--
-- Kebijakan:
--   - CREATE TABLE IF NOT EXISTS → aman dijalankan ulang (idempotent).
--   - Default channel (announcements, general) di-backfill dengan
--     INSERT ... ON DUPLICATE KEY UPDATE id=id (no-op) terhadap
--     UNIQUE KEY (circle_id, title) → tidak pernah membuat duplikat.
--   - Tidak ada perubahan/hapus data existing.
-- =============================================================================

USE db_stack_underflow;

-- 1. Tabel: zone (channel dalam circle)
--    `title` adalah nama channel ("announcements" | "general").
--    `allow_public_message` = apakah anggota non-owner boleh mengirim pesan.
--      announcements → FALSE (owner only), general → TRUE (semua anggota).
--    UNIQUE (circle_id, title) menjamin sebuah circle hanya punya satu
--    channel per nama — basis untuk default channel yang idempotent.
CREATE TABLE IF NOT EXISTS zone (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    circle_id VARCHAR(36) NOT NULL,
    title VARCHAR(150) NOT NULL,
    allow_public_message BOOLEAN NOT NULL DEFAULT FALSE,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_zone_circle_title (circle_id, title),
    KEY idx_zone_circle_id (circle_id),

    CONSTRAINT fk_zone_circle
        FOREIGN KEY (circle_id)
        REFERENCES circle(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- 2. Tabel: zone_messages (pesan dalam channel)
--    Dibuat sejak awal agar skema lengkap; CRUD pesan ditunda (Phase 2+).
CREATE TABLE IF NOT EXISTS zone_messages (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    zone_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    message VARCHAR(150) NOT NULL,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_zone_messages_zone_id (zone_id),
    KEY idx_zone_messages_user_id (user_id),
    KEY idx_zone_messages_timestamp (timestamp),

    CONSTRAINT fk_zone_messages_zone
        FOREIGN KEY (zone_id)
        REFERENCES zone(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_zone_messages_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- 3. Tabel: zone_reads (read/unread per user per channel)
--    last_read_message_id = kursor pesan terakhir yang sudah dibaca user.
--    NULL berarti user belum membaca pesan apa pun di channel tersebut.
--    Unread dihitung frontend/backend sebagai pesan setelah kursor ini.
--    Dibuat sejak awal; pembaruan kursor mengikuti implementasi pesan.
CREATE TABLE IF NOT EXISTS zone_reads (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    zone_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    last_read_message_id VARCHAR(36) NULL,
    read_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_zone_reads (zone_id, user_id),
    KEY idx_zone_reads_zone_id (zone_id),
    KEY idx_zone_reads_user_id (user_id),

    CONSTRAINT fk_zone_reads_zone
        FOREIGN KEY (zone_id)
        REFERENCES zone(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_zone_reads_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_zone_reads_last_message
        FOREIGN KEY (last_read_message_id)
        REFERENCES zone_messages(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- 4. Backfill default channel (announcements + general) untuk SEMUA circle
--    yang belum memilikinya.
--    Idempotent: UNIQUE uq_zone_circle_title + ON DUPLICATE KEY UPDATE id=id
--    (no-op) → menjalankan ulang tidak akan pernah membuat channel duplikat.
--    `WHERE NOT EXISTS` memastikan hanya circle yang memang belum punya
--    channel tersebut yang di-backfill.

-- 4a. announcements (owner-only posting)
INSERT IGNORE INTO zone (id, circle_id, title, allow_public_message)
SELECT UUID(), c.id, 'announcements', FALSE
FROM circle c
WHERE NOT EXISTS (
    SELECT 1 FROM zone z WHERE z.circle_id = c.id AND z.title = 'announcements'
);

-- 4b. general (posting oleh semua anggota)
INSERT IGNORE INTO zone (id, circle_id, title, allow_public_message)
SELECT UUID(), c.id, 'general', TRUE
FROM circle c
WHERE NOT EXISTS (
    SELECT 1 FROM zone z WHERE z.circle_id = c.id AND z.title = 'general'
);
