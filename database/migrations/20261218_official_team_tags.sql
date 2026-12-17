-- Migration: official team tags as reserved skills (2026-12-18)
-- Founder (Raka, Faiz), Co-founder (Fadilah, Alifah, Alvina), Admin
-- (super_admin), Monitor (monitor). scope='official' rows are never
-- listed as selectable skills, cannot be created or attached by users
-- (SkillGuard + UserSkillModel), and survive profile skill sync.
-- Idempotent: safe to re-run. No USE line; run against the target DB.
-- Applies to: db_stack_underflow

ALTER TABLE skills
  MODIFY scope enum('system','private','official')
  COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system';

INSERT INTO skills (id, skill_name, scope, created_by)
VALUES ('00000000-0000-4000-8000-0000000000f1', 'Founder', 'official', NULL)
ON DUPLICATE KEY UPDATE skill_name = 'Founder', scope = 'official', created_by = NULL;

INSERT INTO skills (id, skill_name, scope, created_by)
VALUES ('00000000-0000-4000-8000-0000000000f2', 'Co-founder', 'official', NULL)
ON DUPLICATE KEY UPDATE skill_name = 'Co-founder', scope = 'official', created_by = NULL;

INSERT INTO skills (id, skill_name, scope, created_by)
VALUES ('00000000-0000-4000-8000-0000000000f3', 'Admin', 'official', NULL)
ON DUPLICATE KEY UPDATE skill_name = 'Admin', scope = 'official', created_by = NULL;

INSERT INTO skills (id, skill_name, scope, created_by)
VALUES ('00000000-0000-4000-8000-0000000000f4', 'Monitor', 'official', NULL)
ON DUPLICATE KEY UPDATE skill_name = 'Monitor', scope = 'official', created_by = NULL;

-- Remove any pre-existing private/system copies of the reserved names
-- from user profiles so nobody keeps a self-made Founder/Admin tag.
DELETE us FROM user_skill us
JOIN skills s ON s.id = us.skill_id
WHERE s.scope <> 'official'
  AND LOWER(s.skill_name) IN ('founder', 'co-founder', 'cofounder', 'admin', 'monitor');

-- Founder: Raka + Faiz.
INSERT INTO user_skill (id, skill_id, user_id)
SELECT UUID(), '00000000-0000-4000-8000-0000000000f1', u.id
FROM users u
WHERE u.username IN ('rakaalfarezi1', 'faizatha')
  AND NOT EXISTS (
    SELECT 1 FROM user_skill us
    WHERE us.user_id = u.id
      AND us.skill_id = '00000000-0000-4000-8000-0000000000f1'
  );

-- Co-founder: Fadilah, Alifah, Alvina (by known usernames; accounts
-- that do not exist yet simply match nothing and can be attached by
-- re-running this migration after their first login).
INSERT INTO user_skill (id, skill_id, user_id)
SELECT UUID(), '00000000-0000-4000-8000-0000000000f2', u.id
FROM users u
WHERE u.username IN ('fnuryasin8', 'alifah_naila', 'alvinaaclrx')
  AND NOT EXISTS (
    SELECT 1 FROM user_skill us
    WHERE us.user_id = u.id
      AND us.skill_id = '00000000-0000-4000-8000-0000000000f2'
  );

-- Admin follows the super_admin role, excluding system actors.
INSERT INTO user_skill (id, skill_id, user_id)
SELECT UUID(), '00000000-0000-4000-8000-0000000000f3', u.id
FROM users u
WHERE u.role = 'super_admin'
  AND u.username NOT IN ('ai-moderator', 'underflow-admin')
  AND NOT EXISTS (
    SELECT 1 FROM user_skill us
    WHERE us.user_id = u.id
      AND us.skill_id = '00000000-0000-4000-8000-0000000000f3'
  );

-- Monitor follows the monitor role.
INSERT INTO user_skill (id, skill_id, user_id)
SELECT UUID(), '00000000-0000-4000-8000-0000000000f4', u.id
FROM users u
WHERE u.role = 'monitor'
  AND NOT EXISTS (
    SELECT 1 FROM user_skill us
    WHERE us.user_id = u.id
      AND us.skill_id = '00000000-0000-4000-8000-0000000000f4'
  );

-- Drop Admin/Monitor tags that no longer match the role.
DELETE us FROM user_skill us
JOIN users u ON u.id = us.user_id
WHERE (us.skill_id = '00000000-0000-4000-8000-0000000000f3' AND u.role <> 'super_admin')
   OR (us.skill_id = '00000000-0000-4000-8000-0000000000f4' AND u.role <> 'monitor');
