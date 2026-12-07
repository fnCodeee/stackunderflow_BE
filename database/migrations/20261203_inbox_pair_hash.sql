-- Inbox dedup (2026-12-03): satu room per pasangan.
--
-- pair_hash = SHA-256 dari dua user ID yang diurutkan (MIN:MAX), jadi
-- urutan tidak berpengaruh. Kolom ini NULL untuk thread system dan
-- room yang pesertanya bukan dua orang — UNIQUE di MySQL mengizinkan
-- banyak NULL, jadi room-room itu tidak ikut dibatasi.
--
-- Duplikat live (alifah22/alvina) sudah digabung ke satu room sebelum
-- migrasi ini jalan (scripts/merge-dup-rooms-alifah-alvina.php), jadi
-- backfill di bawah tidak akan bentrok.

ALTER TABLE `dm_conversations`
  ADD COLUMN `pair_hash` char(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL AFTER `application_id`;

UPDATE `dm_conversations` c
  SET c.`pair_hash` = (
    SELECT SHA2(CONCAT(MIN(p.`user_id`), ':', MAX(p.`user_id`)), 256)
    FROM `dm_participants` p
    WHERE p.`conversation_id` = c.`id`
  )
  WHERE c.`kind` != 'system'
    AND (SELECT COUNT(*) FROM `dm_participants` p2 WHERE p2.`conversation_id` = c.`id`) = 2;

ALTER TABLE `dm_conversations`
  ADD UNIQUE KEY `uq_dm_conversations_pair_hash` (`pair_hash`);
