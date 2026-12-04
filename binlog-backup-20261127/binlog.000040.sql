# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261123 23:06:33 server id 1  end_log_pos 126 CRC32 0x76544f95 	Start: binlog v 4, server v 8.0.30 created 261123 23:06:33 at startup
ROLLBACK/*!*/;
# at 126
#261123 23:06:33 server id 1  end_log_pos 157 CRC32 0xefb7563c 	Previous-GTIDs
# [empty]
# at 157
#261123 23:40:34 server id 1  end_log_pos 236 CRC32 0x0a952786 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=no	original_committed_timestamp=1795452034294913	immediate_commit_timestamp=1795452034294913	transaction_length=383
# original_commit_timestamp=1795452034294913 (2026-11-23 23:40:34.294913 SE Asia Standard Time)
# immediate_commit_timestamp=1795452034294913 (2026-11-23 23:40:34.294913 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452034294913*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 236
#261123 23:40:34 server id 1  end_log_pos 540 CRC32 0x362a7e84 	Query	thread_id=8	exec_time=0	error_code=0
use `db_stack_underflow`/*!*/;
SET TIMESTAMP=1795452034/*!*/;
SET @@session.pseudo_thread_id=8/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS schema_migrations (
        filename VARCHAR(255) PRIMARY KEY,
        applied_at DATETIME NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 540
#261123 23:41:01 server id 1  end_log_pos 619 CRC32 0x8527cee5 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=yes	original_committed_timestamp=1795452061175140	immediate_commit_timestamp=1795452061175140	transaction_length=358
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452061175140 (2026-11-23 23:41:01.175140 SE Asia Standard Time)
# immediate_commit_timestamp=1795452061175140 (2026-11-23 23:41:01.175140 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452061175140*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 619
#261123 23:41:01 server id 1  end_log_pos 716 CRC32 0x9d53d516 	Query	thread_id=11	exec_time=0	error_code=0
SET TIMESTAMP=1795452061/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.time_zone='SYSTEM'/*!*/;
BEGIN
/*!*/;
# at 716
#261123 23:41:01 server id 1  end_log_pos 797 CRC32 0x50a49378 	Table_map: `db_stack_underflow`.`schema_migrations` mapped to number 83
# at 797
#261123 23:41:01 server id 1  end_log_pos 867 CRC32 0x2073cca5 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`schema_migrations`
### SET
###   @1='20261123_collab_planner.sql'
###   @2='2026-11-23 23:41:01'
# at 867
#261123 23:41:01 server id 1  end_log_pos 898 CRC32 0x6904d3e4 	Xid = 19
COMMIT/*!*/;
# at 898
#261123 23:41:01 server id 1  end_log_pos 977 CRC32 0x899f03bc 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=no	original_committed_timestamp=1795452061330370	immediate_commit_timestamp=1795452061330370	transaction_length=284
# original_commit_timestamp=1795452061330370 (2026-11-23 23:41:01.330370 SE Asia Standard Time)
# immediate_commit_timestamp=1795452061330370 (2026-11-23 23:41:01.330370 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452061330370*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 977
#261123 23:41:01 server id 1  end_log_pos 1182 CRC32 0x423df040 	Query	thread_id=12	exec_time=0	error_code=0	Xid = 22
SET TIMESTAMP=1795452061/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `collaborations`
  ADD COLUMN `planner_enabled` tinyint(1) NOT NULL DEFAULT 0
/*!*/;
# at 1182
#261123 23:41:01 server id 1  end_log_pos 1261 CRC32 0x5705c025 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=no	original_committed_timestamp=1795452061368627	immediate_commit_timestamp=1795452061368627	transaction_length=777
# original_commit_timestamp=1795452061368627 (2026-11-23 23:41:01.368627 SE Asia Standard Time)
# immediate_commit_timestamp=1795452061368627 (2026-11-23 23:41:01.368627 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452061368627*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1261
#261123 23:41:01 server id 1  end_log_pos 1959 CRC32 0x7fb94215 	Query	thread_id=12	exec_time=0	error_code=0	Xid = 23
SET TIMESTAMP=1795452061/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS `collab_planner_sections` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `collab_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` int NOT NULL DEFAULT 0,
  `timestamp` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_planner_sections_collab` (`collab_id`),
  CONSTRAINT `fk_planner_sections_collab` FOREIGN KEY (`collab_id`) REFERENCES `collaborations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 1959
#261123 23:41:01 server id 1  end_log_pos 2038 CRC32 0xe2d32952 	Anonymous_GTID	last_committed=4	sequence_number=5	rbr_only=no	original_committed_timestamp=1795452061398065	immediate_commit_timestamp=1795452061398065	transaction_length=885
# original_commit_timestamp=1795452061398065 (2026-11-23 23:41:01.398065 SE Asia Standard Time)
# immediate_commit_timestamp=1795452061398065 (2026-11-23 23:41:01.398065 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452061398065*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2038
#261123 23:41:01 server id 1  end_log_pos 2844 CRC32 0x5adce0e0 	Query	thread_id=12	exec_time=0	error_code=0	Xid = 24
SET TIMESTAMP=1795452061/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS `collab_planner_roles` (
  `collab_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pm',
  `timestamp` datetime NOT NULL,
  PRIMARY KEY (`collab_id`, `user_id`),
  KEY `idx_planner_roles_user` (`user_id`),
  CONSTRAINT `fk_planner_roles_collab` FOREIGN KEY (`collab_id`) REFERENCES `collaborations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_planner_roles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 2844
#261123 23:41:01 server id 1  end_log_pos 2923 CRC32 0xb4a15e70 	Anonymous_GTID	last_committed=5	sequence_number=6	rbr_only=no	original_committed_timestamp=1795452061444617	immediate_commit_timestamp=1795452061444617	transaction_length=1927
# original_commit_timestamp=1795452061444617 (2026-11-23 23:41:01.444617 SE Asia Standard Time)
# immediate_commit_timestamp=1795452061444617 (2026-11-23 23:41:01.444617 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452061444617*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2923
#261123 23:41:01 server id 1  end_log_pos 4771 CRC32 0xbdd71745 	Query	thread_id=12	exec_time=0	error_code=0	Xid = 25
SET TIMESTAMP=1795452061/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS `collab_tasks` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `collab_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `section_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `assignee_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `due_date` date DEFAULT NULL,
  `follows_task_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gap_days` int DEFAULT NULL,
  `position` int NOT NULL DEFAULT 0,
  `done_at` datetime DEFAULT NULL,
  `done_by` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `timestamp` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_collab_tasks_collab` (`collab_id`),
  KEY `idx_collab_tasks_assignee` (`assignee_id`),
  KEY `idx_collab_tasks_follows` (`follows_task_id`),
  CONSTRAINT `fk_collab_tasks_collab` FOREIGN KEY (`collab_id`) REFERENCES `collaborations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_collab_tasks_section` FOREIGN KEY (`section_id`) REFERENCES `collab_planner_sections` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_collab_tasks_assignee` FOREIGN KEY (`assignee_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_collab_tasks_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_collab_tasks_follows` FOREIGN KEY (`follows_task_id`) REFERENCES `collab_tasks` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 4771
#261123 23:42:05 server id 1  end_log_pos 4850 CRC32 0xf9c13f82 	Anonymous_GTID	last_committed=6	sequence_number=7	rbr_only=yes	original_committed_timestamp=1795452125626773	immediate_commit_timestamp=1795452125626773	transaction_length=495
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125626773 (2026-11-23 23:42:05.626773 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125626773 (2026-11-23 23:42:05.626773 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125626773*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4850
#261123 23:42:05 server id 1  end_log_pos 4949 CRC32 0x3e06ad63 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 4949
#261123 23:42:05 server id 1  end_log_pos 5053 CRC32 0xf26bd739 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 5053
#261123 23:42:05 server id 1  end_log_pos 5235 CRC32 0x0e8b16fc 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='planowner'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planowner@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 5235
#261123 23:42:05 server id 1  end_log_pos 5266 CRC32 0xaa420208 	Xid = 78
COMMIT/*!*/;
# at 5266
#261123 23:42:05 server id 1  end_log_pos 5345 CRC32 0xea566d5f 	Anonymous_GTID	last_committed=7	sequence_number=8	rbr_only=yes	original_committed_timestamp=1795452125637760	immediate_commit_timestamp=1795452125637760	transaction_length=428
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125637760 (2026-11-23 23:42:05.637760 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125637760 (2026-11-23 23:42:05.637760 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125637760*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5345
#261123 23:42:05 server id 1  end_log_pos 5442 CRC32 0x4e04b9ee 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 5442
#261123 23:42:05 server id 1  end_log_pos 5535 CRC32 0xd28c0647 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 5535
#261123 23:42:05 server id 1  end_log_pos 5663 CRC32 0xacc65370 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='d11a6942-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Planowner'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 5663
#261123 23:42:05 server id 1  end_log_pos 5694 CRC32 0xc7cd924d 	Xid = 80
COMMIT/*!*/;
# at 5694
#261123 23:42:05 server id 1  end_log_pos 5773 CRC32 0xc92e92e8 	Anonymous_GTID	last_committed=8	sequence_number=9	rbr_only=yes	original_committed_timestamp=1795452125639093	immediate_commit_timestamp=1795452125639093	transaction_length=497
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125639093 (2026-11-23 23:42:05.639093 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125639093 (2026-11-23 23:42:05.639093 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125639093*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5773
#261123 23:42:05 server id 1  end_log_pos 5872 CRC32 0xfee736e1 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 5872
#261123 23:42:05 server id 1  end_log_pos 5976 CRC32 0x61778267 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 5976
#261123 23:42:05 server id 1  end_log_pos 6160 CRC32 0xcc9fbea6 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @2='planmember'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planmember@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 6160
#261123 23:42:05 server id 1  end_log_pos 6191 CRC32 0x84b3449a 	Xid = 82
COMMIT/*!*/;
# at 6191
#261123 23:42:05 server id 1  end_log_pos 6270 CRC32 0xf46b776f 	Anonymous_GTID	last_committed=9	sequence_number=10	rbr_only=yes	original_committed_timestamp=1795452125640126	immediate_commit_timestamp=1795452125640126	transaction_length=429
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125640126 (2026-11-23 23:42:05.640126 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125640126 (2026-11-23 23:42:05.640126 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125640126*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6270
#261123 23:42:05 server id 1  end_log_pos 6367 CRC32 0x9ff82281 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 6367
#261123 23:42:05 server id 1  end_log_pos 6460 CRC32 0x095b7fab 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 6460
#261123 23:42:05 server id 1  end_log_pos 6589 CRC32 0xc151bace 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='d11ad306-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='Planmember'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 6589
#261123 23:42:05 server id 1  end_log_pos 6620 CRC32 0x8a37ede4 	Xid = 84
COMMIT/*!*/;
# at 6620
#261123 23:42:05 server id 1  end_log_pos 6699 CRC32 0x6eba4e09 	Anonymous_GTID	last_committed=10	sequence_number=11	rbr_only=yes	original_committed_timestamp=1795452125640959	immediate_commit_timestamp=1795452125640959	transaction_length=489
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125640959 (2026-11-23 23:42:05.640959 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125640959 (2026-11-23 23:42:05.640959 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125640959*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6699
#261123 23:42:05 server id 1  end_log_pos 6798 CRC32 0x8d0bb587 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 6798
#261123 23:42:05 server id 1  end_log_pos 6902 CRC32 0xef855e85 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 6902
#261123 23:42:05 server id 1  end_log_pos 7078 CRC32 0xef20b3f5 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='cccccccc-0000-4000-8000-0000000000c1'
###   @2='planpm'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planpm@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 7078
#261123 23:42:05 server id 1  end_log_pos 7109 CRC32 0x60aa9cfe 	Xid = 86
COMMIT/*!*/;
# at 7109
#261123 23:42:05 server id 1  end_log_pos 7188 CRC32 0xbfe45e64 	Anonymous_GTID	last_committed=11	sequence_number=12	rbr_only=yes	original_committed_timestamp=1795452125641923	immediate_commit_timestamp=1795452125641923	transaction_length=425
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125641923 (2026-11-23 23:42:05.641923 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125641923 (2026-11-23 23:42:05.641923 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125641923*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7188
#261123 23:42:05 server id 1  end_log_pos 7285 CRC32 0x484a3fac 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 7285
#261123 23:42:05 server id 1  end_log_pos 7378 CRC32 0x9bc3f732 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 7378
#261123 23:42:05 server id 1  end_log_pos 7503 CRC32 0x5d823768 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='d11b1a8d-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='Planpm'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 7503
#261123 23:42:05 server id 1  end_log_pos 7534 CRC32 0xd4eafdc6 	Xid = 88
COMMIT/*!*/;
# at 7534
#261123 23:42:05 server id 1  end_log_pos 7613 CRC32 0x9f51f7f1 	Anonymous_GTID	last_committed=12	sequence_number=13	rbr_only=yes	original_committed_timestamp=1795452125642835	immediate_commit_timestamp=1795452125642835	transaction_length=501
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125642835 (2026-11-23 23:42:05.642835 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125642835 (2026-11-23 23:42:05.642835 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125642835*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7613
#261123 23:42:05 server id 1  end_log_pos 7712 CRC32 0x5d42dd95 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 7712
#261123 23:42:05 server id 1  end_log_pos 7816 CRC32 0xac76409a 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 7816
#261123 23:42:05 server id 1  end_log_pos 8004 CRC32 0x8c8fbe8c 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='dddddddd-0000-4000-8000-0000000000d1'
###   @2='planoutsider'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planoutsider@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 8004
#261123 23:42:05 server id 1  end_log_pos 8035 CRC32 0x41693fab 	Xid = 90
COMMIT/*!*/;
# at 8035
#261123 23:42:05 server id 1  end_log_pos 8114 CRC32 0x55c31c4b 	Anonymous_GTID	last_committed=13	sequence_number=14	rbr_only=yes	original_committed_timestamp=1795452125643822	immediate_commit_timestamp=1795452125643822	transaction_length=431
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125643822 (2026-11-23 23:42:05.643822 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125643822 (2026-11-23 23:42:05.643822 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125643822*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8114
#261123 23:42:05 server id 1  end_log_pos 8211 CRC32 0x3db7b740 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 8211
#261123 23:42:05 server id 1  end_log_pos 8304 CRC32 0x5a18ef0a 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 8304
#261123 23:42:05 server id 1  end_log_pos 8435 CRC32 0xb311c01a 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='d11b6395-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='dddddddd-0000-4000-8000-0000000000d1'
###   @3='Planoutsider'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 8435
#261123 23:42:05 server id 1  end_log_pos 8466 CRC32 0x0df98580 	Xid = 92
COMMIT/*!*/;
# at 8466
#261123 23:42:05 server id 1  end_log_pos 8545 CRC32 0xe20edbf7 	Anonymous_GTID	last_committed=14	sequence_number=15	rbr_only=yes	original_committed_timestamp=1795452125645041	immediate_commit_timestamp=1795452125645041	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125645041 (2026-11-23 23:42:05.645041 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125645041 (2026-11-23 23:42:05.645041 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125645041*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8545
#261123 23:42:05 server id 1  end_log_pos 8636 CRC32 0xd52979cf 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 8636
#261123 23:42:05 server id 1  end_log_pos 8753 CRC32 0xcf48ee84 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 8753
#261123 23:42:05 server id 1  end_log_pos 8906 CRC32 0x18b1adda 	Write_rows: table id 98 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452125
###   @11=1795452125
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
# at 8906
#261123 23:42:05 server id 1  end_log_pos 8937 CRC32 0x189889e7 	Xid = 95
COMMIT/*!*/;
# at 8937
#261123 23:42:05 server id 1  end_log_pos 9016 CRC32 0x99da5daa 	Anonymous_GTID	last_committed=15	sequence_number=16	rbr_only=yes	original_committed_timestamp=1795452125647637	immediate_commit_timestamp=1795452125647637	transaction_length=442
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125647637 (2026-11-23 23:42:05.647637 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125647637 (2026-11-23 23:42:05.647637 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125647637*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9016
#261123 23:42:05 server id 1  end_log_pos 9105 CRC32 0xdf943d10 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 9105
#261123 23:42:05 server id 1  end_log_pos 9196 CRC32 0x65b8e384 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 9196
#261123 23:42:05 server id 1  end_log_pos 9348 CRC32 0x5b3d01c9 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`user_collaboration`
### SET
###   @1='d11bc149-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452125
# at 9348
#261123 23:42:05 server id 1  end_log_pos 9379 CRC32 0x353b3dfc 	Xid = 98
COMMIT/*!*/;
# at 9379
#261123 23:42:05 server id 1  end_log_pos 9458 CRC32 0xf6ecad57 	Anonymous_GTID	last_committed=16	sequence_number=17	rbr_only=yes	original_committed_timestamp=1795452125648535	immediate_commit_timestamp=1795452125648535	transaction_length=442
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452125648535 (2026-11-23 23:42:05.648535 SE Asia Standard Time)
# immediate_commit_timestamp=1795452125648535 (2026-11-23 23:42:05.648535 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452125648535*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9458
#261123 23:42:05 server id 1  end_log_pos 9547 CRC32 0x227059ad 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452125/*!*/;
BEGIN
/*!*/;
# at 9547
#261123 23:42:05 server id 1  end_log_pos 9638 CRC32 0xaa9c626b 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 9638
#261123 23:42:05 server id 1  end_log_pos 9790 CRC32 0x92b9ec2a 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`user_collaboration`
### SET
###   @1='d11c1bc4-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452125
# at 9790
#261123 23:42:05 server id 1  end_log_pos 9821 CRC32 0x3b4a810e 	Xid = 99
COMMIT/*!*/;
# at 9821
#261123 23:42:06 server id 1  end_log_pos 9900 CRC32 0x77b4eb4b 	Anonymous_GTID	last_committed=17	sequence_number=18	rbr_only=yes	original_committed_timestamp=1795452126640317	immediate_commit_timestamp=1795452126640317	transaction_length=599
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452126640317 (2026-11-23 23:42:06.640317 SE Asia Standard Time)
# immediate_commit_timestamp=1795452126640317 (2026-11-23 23:42:06.640317 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452126640317*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9900
#261123 23:42:06 server id 1  end_log_pos 10000 CRC32 0x07fbe732 	Query	thread_id=19	exec_time=0	error_code=0
SET TIMESTAMP=1795452126/*!*/;
BEGIN
/*!*/;
# at 10000
#261123 23:42:06 server id 1  end_log_pos 10117 CRC32 0x73269032 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 10117
#261123 23:42:06 server id 1  end_log_pos 10389 CRC32 0x8c3c60b2 	Update_rows: table id 98 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452125
###   @11=1795452125
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452125
###   @11=1795452126
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 10389
#261123 23:42:06 server id 1  end_log_pos 10420 CRC32 0xc359e0d6 	Xid = 213
COMMIT/*!*/;
# at 10420
#261123 23:42:06 server id 1  end_log_pos 10499 CRC32 0x3b48c8ee 	Anonymous_GTID	last_committed=18	sequence_number=19	rbr_only=yes	original_committed_timestamp=1795452126757035	immediate_commit_timestamp=1795452126757035	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452126757035 (2026-11-23 23:42:06.757035 SE Asia Standard Time)
# immediate_commit_timestamp=1795452126757035 (2026-11-23 23:42:06.757035 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452126757035*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10499
#261123 23:42:06 server id 1  end_log_pos 10596 CRC32 0xb20bd652 	Query	thread_id=22	exec_time=0	error_code=0
SET TIMESTAMP=1795452126/*!*/;
BEGIN
/*!*/;
# at 10596
#261123 23:42:06 server id 1  end_log_pos 10686 CRC32 0x5c199055 	Table_map: `db_stack_underflow`.`collab_planner_roles` mapped to number 96
# at 10686
#261123 23:42:06 server id 1  end_log_pos 10804 CRC32 0x924b7295 	Write_rows: table id 96 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_roles`
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='pm'
###   @4='2026-11-23 23:42:06'
# at 10804
#261123 23:42:06 server id 1  end_log_pos 10835 CRC32 0x1ef5878b 	Xid = 294
COMMIT/*!*/;
# at 10835
#261123 23:42:07 server id 1  end_log_pos 10914 CRC32 0x8290d780 	Anonymous_GTID	last_committed=19	sequence_number=20	rbr_only=yes	original_committed_timestamp=1795452127261237	immediate_commit_timestamp=1795452127261237	transaction_length=407
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127261237 (2026-11-23 23:42:07.261237 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127261237 (2026-11-23 23:42:07.261237 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127261237*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10914
#261123 23:42:07 server id 1  end_log_pos 11003 CRC32 0xaf76d096 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 11003
#261123 23:42:07 server id 1  end_log_pos 11093 CRC32 0xd5b78c0c 	Table_map: `db_stack_underflow`.`collab_planner_roles` mapped to number 96
# at 11093
#261123 23:42:07 server id 1  end_log_pos 11211 CRC32 0x5eed47a7 	Delete_rows: table id 96 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_planner_roles`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='pm'
###   @4='2026-11-23 23:42:06'
# at 11211
#261123 23:42:07 server id 1  end_log_pos 11242 CRC32 0x7aae720a 	Xid = 506
COMMIT/*!*/;
# at 11242
#261123 23:42:07 server id 1  end_log_pos 11321 CRC32 0x94959c81 	Anonymous_GTID	last_committed=20	sequence_number=21	rbr_only=yes	original_committed_timestamp=1795452127262586	immediate_commit_timestamp=1795452127262586	transaction_length=559
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127262586 (2026-11-23 23:42:07.262586 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127262586 (2026-11-23 23:42:07.262586 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127262586*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11321
#261123 23:42:07 server id 1  end_log_pos 11410 CRC32 0xedbe8cb1 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 11410
#261123 23:42:07 server id 1  end_log_pos 11501 CRC32 0x7b2c1beb 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 11501
#261123 23:42:07 server id 1  end_log_pos 11770 CRC32 0x87984c0a 	Delete_rows: table id 97 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='d11bc149-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452125
### DELETE FROM `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='d11c1bc4-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452125
# at 11770
#261123 23:42:07 server id 1  end_log_pos 11801 CRC32 0x7839b17c 	Xid = 509
COMMIT/*!*/;
# at 11801
#261123 23:42:07 server id 1  end_log_pos 11880 CRC32 0x5b828df5 	Anonymous_GTID	last_committed=21	sequence_number=22	rbr_only=yes	original_committed_timestamp=1795452127264493	immediate_commit_timestamp=1795452127264493	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127264493 (2026-11-23 23:42:07.264493 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127264493 (2026-11-23 23:42:07.264493 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127264493*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11880
#261123 23:42:07 server id 1  end_log_pos 11971 CRC32 0x589525cf 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 11971
#261123 23:42:07 server id 1  end_log_pos 12088 CRC32 0x47eaa174 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 12088
#261123 23:42:07 server id 1  end_log_pos 12241 CRC32 0xc3a6fa80 	Delete_rows: table id 98 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452125
###   @11=1795452126
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 12241
#261123 23:42:07 server id 1  end_log_pos 12272 CRC32 0x51d1ec74 	Xid = 512
COMMIT/*!*/;
# at 12272
#261123 23:42:07 server id 1  end_log_pos 12351 CRC32 0xfb0dd8d7 	Anonymous_GTID	last_committed=22	sequence_number=23	rbr_only=yes	original_committed_timestamp=1795452127265437	immediate_commit_timestamp=1795452127265437	transaction_length=420
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127265437 (2026-11-23 23:42:07.265437 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127265437 (2026-11-23 23:42:07.265437 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127265437*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 12351
#261123 23:42:07 server id 1  end_log_pos 12440 CRC32 0x6d5ded92 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 12440
#261123 23:42:07 server id 1  end_log_pos 12533 CRC32 0x1e39e668 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 12533
#261123 23:42:07 server id 1  end_log_pos 12661 CRC32 0xfe00b81e 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='d11a6942-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Planowner'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 12661
#261123 23:42:07 server id 1  end_log_pos 12692 CRC32 0x04ce41cf 	Xid = 515
COMMIT/*!*/;
# at 12692
#261123 23:42:07 server id 1  end_log_pos 12771 CRC32 0x185cded4 	Anonymous_GTID	last_committed=23	sequence_number=24	rbr_only=yes	original_committed_timestamp=1795452127286754	immediate_commit_timestamp=1795452127286754	transaction_length=487
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127286754 (2026-11-23 23:42:07.286754 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127286754 (2026-11-23 23:42:07.286754 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127286754*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 12771
#261123 23:42:07 server id 1  end_log_pos 12862 CRC32 0x84b3fb6c 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 12862
#261123 23:42:07 server id 1  end_log_pos 12966 CRC32 0x244b2145 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 12966
#261123 23:42:07 server id 1  end_log_pos 13148 CRC32 0xbd3005c5 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='planowner'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planowner@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 13148
#261123 23:42:07 server id 1  end_log_pos 13179 CRC32 0x75482edd 	Xid = 518
COMMIT/*!*/;
# at 13179
#261123 23:42:07 server id 1  end_log_pos 13258 CRC32 0x53cb741e 	Anonymous_GTID	last_committed=24	sequence_number=25	rbr_only=yes	original_committed_timestamp=1795452127288207	immediate_commit_timestamp=1795452127288207	transaction_length=421
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127288207 (2026-11-23 23:42:07.288207 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127288207 (2026-11-23 23:42:07.288207 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127288207*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 13258
#261123 23:42:07 server id 1  end_log_pos 13347 CRC32 0x7c792d4d 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 13347
#261123 23:42:07 server id 1  end_log_pos 13440 CRC32 0x8afb3e5a 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 13440
#261123 23:42:07 server id 1  end_log_pos 13569 CRC32 0xeb522793 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='d11ad306-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='Planmember'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 13569
#261123 23:42:07 server id 1  end_log_pos 13600 CRC32 0x64be13dc 	Xid = 521
COMMIT/*!*/;
# at 13600
#261123 23:42:07 server id 1  end_log_pos 13679 CRC32 0x96bd8ec4 	Anonymous_GTID	last_committed=25	sequence_number=26	rbr_only=yes	original_committed_timestamp=1795452127290746	immediate_commit_timestamp=1795452127290746	transaction_length=489
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127290746 (2026-11-23 23:42:07.290746 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127290746 (2026-11-23 23:42:07.290746 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127290746*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 13679
#261123 23:42:07 server id 1  end_log_pos 13770 CRC32 0x84de38c6 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 13770
#261123 23:42:07 server id 1  end_log_pos 13874 CRC32 0x6b48e0c6 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 13874
#261123 23:42:07 server id 1  end_log_pos 14058 CRC32 0x92831523 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @2='planmember'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planmember@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 14058
#261123 23:42:07 server id 1  end_log_pos 14089 CRC32 0x2f302f6b 	Xid = 524
COMMIT/*!*/;
# at 14089
#261123 23:42:07 server id 1  end_log_pos 14168 CRC32 0x898fd5a5 	Anonymous_GTID	last_committed=26	sequence_number=27	rbr_only=yes	original_committed_timestamp=1795452127291812	immediate_commit_timestamp=1795452127291812	transaction_length=417
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127291812 (2026-11-23 23:42:07.291812 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127291812 (2026-11-23 23:42:07.291812 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127291812*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 14168
#261123 23:42:07 server id 1  end_log_pos 14257 CRC32 0xc32218e7 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 14257
#261123 23:42:07 server id 1  end_log_pos 14350 CRC32 0xeb99dfde 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 14350
#261123 23:42:07 server id 1  end_log_pos 14475 CRC32 0xcfbf67a8 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='d11b1a8d-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='Planpm'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 14475
#261123 23:42:07 server id 1  end_log_pos 14506 CRC32 0xb4b94f5c 	Xid = 527
COMMIT/*!*/;
# at 14506
#261123 23:42:07 server id 1  end_log_pos 14585 CRC32 0xb303534b 	Anonymous_GTID	last_committed=27	sequence_number=28	rbr_only=yes	original_committed_timestamp=1795452127293941	immediate_commit_timestamp=1795452127293941	transaction_length=481
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127293941 (2026-11-23 23:42:07.293941 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127293941 (2026-11-23 23:42:07.293941 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127293941*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 14585
#261123 23:42:07 server id 1  end_log_pos 14676 CRC32 0x83b3ea72 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 14676
#261123 23:42:07 server id 1  end_log_pos 14780 CRC32 0x6e29996c 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 14780
#261123 23:42:07 server id 1  end_log_pos 14956 CRC32 0x873b1adb 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='cccccccc-0000-4000-8000-0000000000c1'
###   @2='planpm'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planpm@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 14956
#261123 23:42:07 server id 1  end_log_pos 14987 CRC32 0x63304743 	Xid = 530
COMMIT/*!*/;
# at 14987
#261123 23:42:07 server id 1  end_log_pos 15066 CRC32 0x7ace21b9 	Anonymous_GTID	last_committed=28	sequence_number=29	rbr_only=yes	original_committed_timestamp=1795452127294885	immediate_commit_timestamp=1795452127294885	transaction_length=423
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127294885 (2026-11-23 23:42:07.294885 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127294885 (2026-11-23 23:42:07.294885 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127294885*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 15066
#261123 23:42:07 server id 1  end_log_pos 15155 CRC32 0x9027c9dd 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 15155
#261123 23:42:07 server id 1  end_log_pos 15248 CRC32 0x14d4790b 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 15248
#261123 23:42:07 server id 1  end_log_pos 15379 CRC32 0x996454ed 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='d11b6395-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='dddddddd-0000-4000-8000-0000000000d1'
###   @3='Planoutsider'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:05'
# at 15379
#261123 23:42:07 server id 1  end_log_pos 15410 CRC32 0x4fe3c591 	Xid = 533
COMMIT/*!*/;
# at 15410
#261123 23:42:07 server id 1  end_log_pos 15489 CRC32 0x4c25c381 	Anonymous_GTID	last_committed=29	sequence_number=30	rbr_only=yes	original_committed_timestamp=1795452127297318	immediate_commit_timestamp=1795452127297318	transaction_length=493
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452127297318 (2026-11-23 23:42:07.297318 SE Asia Standard Time)
# immediate_commit_timestamp=1795452127297318 (2026-11-23 23:42:07.297318 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452127297318*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 15489
#261123 23:42:07 server id 1  end_log_pos 15580 CRC32 0x31f1f71d 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795452127/*!*/;
BEGIN
/*!*/;
# at 15580
#261123 23:42:07 server id 1  end_log_pos 15684 CRC32 0x3a6c1bfc 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 15684
#261123 23:42:07 server id 1  end_log_pos 15872 CRC32 0x4c704c84 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='dddddddd-0000-4000-8000-0000000000d1'
###   @2='planoutsider'
###   @3='$2y$10$E9Yr8XGEF323LoBXVce8ouwNg0UGmpbx6A5Fa7SwxEzcI38iLaosy'
###   @4='planoutsider@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:05'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 15872
#261123 23:42:07 server id 1  end_log_pos 15903 CRC32 0xce246d88 	Xid = 536
COMMIT/*!*/;
# at 15903
#261123 23:42:52 server id 1  end_log_pos 15982 CRC32 0x22631356 	Anonymous_GTID	last_committed=30	sequence_number=31	rbr_only=yes	original_committed_timestamp=1795452172599767	immediate_commit_timestamp=1795452172599767	transaction_length=493
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452172599767 (2026-11-23 23:42:52.599767 SE Asia Standard Time)
# immediate_commit_timestamp=1795452172599767 (2026-11-23 23:42:52.599767 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452172599767*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 15982
#261123 23:42:52 server id 1  end_log_pos 16081 CRC32 0xe742bcc7 	Query	thread_id=31	exec_time=0	error_code=0
SET TIMESTAMP=1795452172/*!*/;
BEGIN
/*!*/;
# at 16081
#261123 23:42:52 server id 1  end_log_pos 16185 CRC32 0x481d9fc0 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 16185
#261123 23:42:52 server id 1  end_log_pos 16365 CRC32 0x14cd45f6 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='plandiag'
###   @3='$2y$10$GZQlZlWHILkZXVV6bf0tT.zeiLOw59h9N.b5WUJ0uHK6WuwkMkp2.'
###   @4='plandiag@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:52'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 16365
#261123 23:42:52 server id 1  end_log_pos 16396 CRC32 0xa9cf8bea 	Xid = 555
COMMIT/*!*/;
# at 16396
#261123 23:42:52 server id 1  end_log_pos 16475 CRC32 0xfbaeb464 	Anonymous_GTID	last_committed=31	sequence_number=32	rbr_only=yes	original_committed_timestamp=1795452172601620	immediate_commit_timestamp=1795452172601620	transaction_length=428
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452172601620 (2026-11-23 23:42:52.601620 SE Asia Standard Time)
# immediate_commit_timestamp=1795452172601620 (2026-11-23 23:42:52.601620 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452172601620*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 16475
#261123 23:42:52 server id 1  end_log_pos 16572 CRC32 0x97853b3f 	Query	thread_id=31	exec_time=0	error_code=0
SET TIMESTAMP=1795452172/*!*/;
BEGIN
/*!*/;
# at 16572
#261123 23:42:52 server id 1  end_log_pos 16665 CRC32 0x91b0ffc8 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 16665
#261123 23:42:52 server id 1  end_log_pos 16793 CRC32 0x47ec1323 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='ed1892c3-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Plan Diag'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:52'
# at 16793
#261123 23:42:52 server id 1  end_log_pos 16824 CRC32 0x0db07846 	Xid = 558
COMMIT/*!*/;
# at 16824
#261123 23:42:52 server id 1  end_log_pos 16903 CRC32 0xe8dd5b80 	Anonymous_GTID	last_committed=32	sequence_number=33	rbr_only=yes	original_committed_timestamp=1795452172603130	immediate_commit_timestamp=1795452172603130	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452172603130 (2026-11-23 23:42:52.603130 SE Asia Standard Time)
# immediate_commit_timestamp=1795452172603130 (2026-11-23 23:42:52.603130 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452172603130*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 16903
#261123 23:42:52 server id 1  end_log_pos 16994 CRC32 0x23b38048 	Query	thread_id=31	exec_time=0	error_code=0
SET TIMESTAMP=1795452172/*!*/;
BEGIN
/*!*/;
# at 16994
#261123 23:42:52 server id 1  end_log_pos 17111 CRC32 0x9c8eeb08 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 17111
#261123 23:42:52 server id 1  end_log_pos 17264 CRC32 0x81ad9896 	Write_rows: table id 98 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER DIAG'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452172
###   @11=1795452172
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
# at 17264
#261123 23:42:52 server id 1  end_log_pos 17295 CRC32 0x066c00fe 	Xid = 561
COMMIT/*!*/;
# at 17295
#261123 23:42:53 server id 1  end_log_pos 17374 CRC32 0xed194be3 	Anonymous_GTID	last_committed=33	sequence_number=34	rbr_only=yes	original_committed_timestamp=1795452173726252	immediate_commit_timestamp=1795452173726252	transaction_length=599
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452173726252 (2026-11-23 23:42:53.726252 SE Asia Standard Time)
# immediate_commit_timestamp=1795452173726252 (2026-11-23 23:42:53.726252 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452173726252*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17374
#261123 23:42:53 server id 1  end_log_pos 17474 CRC32 0xb801bf14 	Query	thread_id=32	exec_time=0	error_code=0
SET TIMESTAMP=1795452173/*!*/;
BEGIN
/*!*/;
# at 17474
#261123 23:42:53 server id 1  end_log_pos 17591 CRC32 0xc08512b2 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 17591
#261123 23:42:53 server id 1  end_log_pos 17863 CRC32 0xbe446a0d 	Update_rows: table id 98 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER DIAG'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452172
###   @11=1795452172
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER DIAG'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452172
###   @11=1795452173
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 17863
#261123 23:42:53 server id 1  end_log_pos 17894 CRC32 0x117130d4 	Xid = 589
COMMIT/*!*/;
# at 17894
#261123 23:42:53 server id 1  end_log_pos 17973 CRC32 0x1467cd43 	Anonymous_GTID	last_committed=34	sequence_number=35	rbr_only=yes	original_committed_timestamp=1795452173771798	immediate_commit_timestamp=1795452173771798	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452173771798 (2026-11-23 23:42:53.771798 SE Asia Standard Time)
# immediate_commit_timestamp=1795452173771798 (2026-11-23 23:42:53.771798 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452173771798*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17973
#261123 23:42:53 server id 1  end_log_pos 18064 CRC32 0x7335d0dc 	Query	thread_id=31	exec_time=0	error_code=0
SET TIMESTAMP=1795452173/*!*/;
BEGIN
/*!*/;
# at 18064
#261123 23:42:53 server id 1  end_log_pos 18181 CRC32 0xc99e8a12 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 18181
#261123 23:42:53 server id 1  end_log_pos 18334 CRC32 0xffa80d9c 	Delete_rows: table id 98 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER DIAG'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452172
###   @11=1795452173
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 18334
#261123 23:42:53 server id 1  end_log_pos 18365 CRC32 0xcb7c33dd 	Xid = 625
COMMIT/*!*/;
# at 18365
#261123 23:42:53 server id 1  end_log_pos 18444 CRC32 0xa228e3c3 	Anonymous_GTID	last_committed=35	sequence_number=36	rbr_only=yes	original_committed_timestamp=1795452173773136	immediate_commit_timestamp=1795452173773136	transaction_length=420
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452173773136 (2026-11-23 23:42:53.773136 SE Asia Standard Time)
# immediate_commit_timestamp=1795452173773136 (2026-11-23 23:42:53.773136 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452173773136*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18444
#261123 23:42:53 server id 1  end_log_pos 18533 CRC32 0x59f876b0 	Query	thread_id=31	exec_time=0	error_code=0
SET TIMESTAMP=1795452173/*!*/;
BEGIN
/*!*/;
# at 18533
#261123 23:42:53 server id 1  end_log_pos 18626 CRC32 0x352f1770 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 18626
#261123 23:42:53 server id 1  end_log_pos 18754 CRC32 0x7366e370 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='ed1892c3-e75c-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Plan Diag'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:42:52'
# at 18754
#261123 23:42:53 server id 1  end_log_pos 18785 CRC32 0xf7f7845b 	Xid = 628
COMMIT/*!*/;
# at 18785
#261123 23:42:53 server id 1  end_log_pos 18864 CRC32 0x4add1b46 	Anonymous_GTID	last_committed=36	sequence_number=37	rbr_only=yes	original_committed_timestamp=1795452173775931	immediate_commit_timestamp=1795452173775931	transaction_length=485
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452173775931 (2026-11-23 23:42:53.775931 SE Asia Standard Time)
# immediate_commit_timestamp=1795452173775931 (2026-11-23 23:42:53.775931 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452173775931*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18864
#261123 23:42:53 server id 1  end_log_pos 18955 CRC32 0xb8ca6add 	Query	thread_id=31	exec_time=0	error_code=0
SET TIMESTAMP=1795452173/*!*/;
BEGIN
/*!*/;
# at 18955
#261123 23:42:53 server id 1  end_log_pos 19059 CRC32 0xd778896c 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 19059
#261123 23:42:53 server id 1  end_log_pos 19239 CRC32 0xfd331e85 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='plandiag'
###   @3='$2y$10$GZQlZlWHILkZXVV6bf0tT.zeiLOw59h9N.b5WUJ0uHK6WuwkMkp2.'
###   @4='plandiag@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:42:52'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 19239
#261123 23:42:53 server id 1  end_log_pos 19270 CRC32 0xb18de4eb 	Xid = 631
COMMIT/*!*/;
# at 19270
#261123 23:43:30 server id 1  end_log_pos 19349 CRC32 0x99c01e79 	Anonymous_GTID	last_committed=37	sequence_number=38	rbr_only=yes	original_committed_timestamp=1795452210076190	immediate_commit_timestamp=1795452210076190	transaction_length=495
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210076190 (2026-11-23 23:43:30.076190 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210076190 (2026-11-23 23:43:30.076190 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210076190*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19349
#261123 23:43:30 server id 1  end_log_pos 19448 CRC32 0xcea8aa6d 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 19448
#261123 23:43:30 server id 1  end_log_pos 19552 CRC32 0x19d37405 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 19552
#261123 23:43:30 server id 1  end_log_pos 19734 CRC32 0xc8277ea9 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='planowner'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planowner@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 19734
#261123 23:43:30 server id 1  end_log_pos 19765 CRC32 0xf7fbb8bd 	Xid = 675
COMMIT/*!*/;
# at 19765
#261123 23:43:30 server id 1  end_log_pos 19844 CRC32 0x9a523b9a 	Anonymous_GTID	last_committed=38	sequence_number=39	rbr_only=yes	original_committed_timestamp=1795452210077406	immediate_commit_timestamp=1795452210077406	transaction_length=428
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210077406 (2026-11-23 23:43:30.077406 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210077406 (2026-11-23 23:43:30.077406 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210077406*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19844
#261123 23:43:30 server id 1  end_log_pos 19941 CRC32 0xd2aea7cd 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 19941
#261123 23:43:30 server id 1  end_log_pos 20034 CRC32 0x76cd4426 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 20034
#261123 23:43:30 server id 1  end_log_pos 20162 CRC32 0x56ca0800 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='036eed58-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Planowner'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 20162
#261123 23:43:30 server id 1  end_log_pos 20193 CRC32 0x318a7690 	Xid = 677
COMMIT/*!*/;
# at 20193
#261123 23:43:30 server id 1  end_log_pos 20272 CRC32 0xf53c1186 	Anonymous_GTID	last_committed=39	sequence_number=40	rbr_only=yes	original_committed_timestamp=1795452210080254	immediate_commit_timestamp=1795452210080254	transaction_length=497
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210080254 (2026-11-23 23:43:30.080254 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210080254 (2026-11-23 23:43:30.080254 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210080254*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 20272
#261123 23:43:30 server id 1  end_log_pos 20371 CRC32 0x1fa97a59 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 20371
#261123 23:43:30 server id 1  end_log_pos 20475 CRC32 0xbd916fbb 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 20475
#261123 23:43:30 server id 1  end_log_pos 20659 CRC32 0x681c6b5e 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @2='planmember'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planmember@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 20659
#261123 23:43:30 server id 1  end_log_pos 20690 CRC32 0xeaf9bae8 	Xid = 679
COMMIT/*!*/;
# at 20690
#261123 23:43:30 server id 1  end_log_pos 20769 CRC32 0xe23712cb 	Anonymous_GTID	last_committed=40	sequence_number=41	rbr_only=yes	original_committed_timestamp=1795452210081618	immediate_commit_timestamp=1795452210081618	transaction_length=429
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210081618 (2026-11-23 23:43:30.081618 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210081618 (2026-11-23 23:43:30.081618 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210081618*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 20769
#261123 23:43:30 server id 1  end_log_pos 20866 CRC32 0x72167618 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 20866
#261123 23:43:30 server id 1  end_log_pos 20959 CRC32 0xcd884d73 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 20959
#261123 23:43:30 server id 1  end_log_pos 21088 CRC32 0xd71091ba 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='036f9142-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='Planmember'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 21088
#261123 23:43:30 server id 1  end_log_pos 21119 CRC32 0x66c2faf0 	Xid = 681
COMMIT/*!*/;
# at 21119
#261123 23:43:30 server id 1  end_log_pos 21198 CRC32 0xb72e2555 	Anonymous_GTID	last_committed=41	sequence_number=42	rbr_only=yes	original_committed_timestamp=1795452210082575	immediate_commit_timestamp=1795452210082575	transaction_length=489
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210082575 (2026-11-23 23:43:30.082575 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210082575 (2026-11-23 23:43:30.082575 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210082575*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 21198
#261123 23:43:30 server id 1  end_log_pos 21297 CRC32 0x137ab1df 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 21297
#261123 23:43:30 server id 1  end_log_pos 21401 CRC32 0x874e1164 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 21401
#261123 23:43:30 server id 1  end_log_pos 21577 CRC32 0x7f0b3e97 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='cccccccc-0000-4000-8000-0000000000c1'
###   @2='planpm'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planpm@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 21577
#261123 23:43:30 server id 1  end_log_pos 21608 CRC32 0x877db4fc 	Xid = 683
COMMIT/*!*/;
# at 21608
#261123 23:43:30 server id 1  end_log_pos 21687 CRC32 0x115fcb3a 	Anonymous_GTID	last_committed=42	sequence_number=43	rbr_only=yes	original_committed_timestamp=1795452210083528	immediate_commit_timestamp=1795452210083528	transaction_length=425
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210083528 (2026-11-23 23:43:30.083528 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210083528 (2026-11-23 23:43:30.083528 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210083528*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 21687
#261123 23:43:30 server id 1  end_log_pos 21784 CRC32 0x8ebde206 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 21784
#261123 23:43:30 server id 1  end_log_pos 21877 CRC32 0xbe1c3c3b 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 21877
#261123 23:43:30 server id 1  end_log_pos 22002 CRC32 0x70092fbf 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='036fddec-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='Planpm'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 22002
#261123 23:43:30 server id 1  end_log_pos 22033 CRC32 0x65774435 	Xid = 685
COMMIT/*!*/;
# at 22033
#261123 23:43:30 server id 1  end_log_pos 22112 CRC32 0xd5fb2970 	Anonymous_GTID	last_committed=43	sequence_number=44	rbr_only=yes	original_committed_timestamp=1795452210084321	immediate_commit_timestamp=1795452210084321	transaction_length=501
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210084321 (2026-11-23 23:43:30.084321 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210084321 (2026-11-23 23:43:30.084321 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210084321*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22112
#261123 23:43:30 server id 1  end_log_pos 22211 CRC32 0x603c18b2 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 22211
#261123 23:43:30 server id 1  end_log_pos 22315 CRC32 0xf72b9280 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 22315
#261123 23:43:30 server id 1  end_log_pos 22503 CRC32 0x98883068 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='dddddddd-0000-4000-8000-0000000000d1'
###   @2='planoutsider'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planoutsider@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 22503
#261123 23:43:30 server id 1  end_log_pos 22534 CRC32 0xdecbd954 	Xid = 687
COMMIT/*!*/;
# at 22534
#261123 23:43:30 server id 1  end_log_pos 22613 CRC32 0xea2d5127 	Anonymous_GTID	last_committed=44	sequence_number=45	rbr_only=yes	original_committed_timestamp=1795452210085115	immediate_commit_timestamp=1795452210085115	transaction_length=431
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210085115 (2026-11-23 23:43:30.085115 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210085115 (2026-11-23 23:43:30.085115 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210085115*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22613
#261123 23:43:30 server id 1  end_log_pos 22710 CRC32 0x50305865 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 22710
#261123 23:43:30 server id 1  end_log_pos 22803 CRC32 0x654c2a4b 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 22803
#261123 23:43:30 server id 1  end_log_pos 22934 CRC32 0x87b1b836 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='03701d26-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='dddddddd-0000-4000-8000-0000000000d1'
###   @3='Planoutsider'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 22934
#261123 23:43:30 server id 1  end_log_pos 22965 CRC32 0x3ea8ad45 	Xid = 689
COMMIT/*!*/;
# at 22965
#261123 23:43:30 server id 1  end_log_pos 23044 CRC32 0x516e55f6 	Anonymous_GTID	last_committed=45	sequence_number=46	rbr_only=yes	original_committed_timestamp=1795452210085984	immediate_commit_timestamp=1795452210085984	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210085984 (2026-11-23 23:43:30.085984 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210085984 (2026-11-23 23:43:30.085984 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210085984*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23044
#261123 23:43:30 server id 1  end_log_pos 23135 CRC32 0xf33e582c 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 23135
#261123 23:43:30 server id 1  end_log_pos 23252 CRC32 0x3b0743b1 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 23252
#261123 23:43:30 server id 1  end_log_pos 23405 CRC32 0x61792027 	Write_rows: table id 98 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452210
###   @11=1795452210
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
# at 23405
#261123 23:43:30 server id 1  end_log_pos 23436 CRC32 0x1394ad9e 	Xid = 692
COMMIT/*!*/;
# at 23436
#261123 23:43:30 server id 1  end_log_pos 23515 CRC32 0x74f69687 	Anonymous_GTID	last_committed=46	sequence_number=47	rbr_only=yes	original_committed_timestamp=1795452210086931	immediate_commit_timestamp=1795452210086931	transaction_length=442
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210086931 (2026-11-23 23:43:30.086931 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210086931 (2026-11-23 23:43:30.086931 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210086931*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23515
#261123 23:43:30 server id 1  end_log_pos 23604 CRC32 0x156d7705 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 23604
#261123 23:43:30 server id 1  end_log_pos 23695 CRC32 0xf5869f28 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 23695
#261123 23:43:30 server id 1  end_log_pos 23847 CRC32 0x5d5da379 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`user_collaboration`
### SET
###   @1='03706354-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452210
# at 23847
#261123 23:43:30 server id 1  end_log_pos 23878 CRC32 0x2d03b728 	Xid = 695
COMMIT/*!*/;
# at 23878
#261123 23:43:30 server id 1  end_log_pos 23957 CRC32 0x57138a5b 	Anonymous_GTID	last_committed=47	sequence_number=48	rbr_only=yes	original_committed_timestamp=1795452210087714	immediate_commit_timestamp=1795452210087714	transaction_length=442
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210087714 (2026-11-23 23:43:30.087714 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210087714 (2026-11-23 23:43:30.087714 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210087714*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23957
#261123 23:43:30 server id 1  end_log_pos 24046 CRC32 0x83b701e3 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 24046
#261123 23:43:30 server id 1  end_log_pos 24137 CRC32 0x54f1d648 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 24137
#261123 23:43:30 server id 1  end_log_pos 24289 CRC32 0xd1b5fd42 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`user_collaboration`
### SET
###   @1='037080be-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452210
# at 24289
#261123 23:43:30 server id 1  end_log_pos 24320 CRC32 0x2d04ac88 	Xid = 696
COMMIT/*!*/;
# at 24320
#261123 23:43:30 server id 1  end_log_pos 24399 CRC32 0x7ace52b1 	Anonymous_GTID	last_committed=48	sequence_number=49	rbr_only=yes	original_committed_timestamp=1795452210201595	immediate_commit_timestamp=1795452210201595	transaction_length=599
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210201595 (2026-11-23 23:43:30.201595 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210201595 (2026-11-23 23:43:30.201595 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210201595*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24399
#261123 23:43:30 server id 1  end_log_pos 24499 CRC32 0x2d1cde09 	Query	thread_id=38	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 24499
#261123 23:43:30 server id 1  end_log_pos 24616 CRC32 0xd6a2df49 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 24616
#261123 23:43:30 server id 1  end_log_pos 24888 CRC32 0x3a9f720a 	Update_rows: table id 98 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452210
###   @11=1795452210
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452210
###   @11=1795452210
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 24888
#261123 23:43:30 server id 1  end_log_pos 24919 CRC32 0x729bb016 	Xid = 822
COMMIT/*!*/;
# at 24919
#261123 23:43:30 server id 1  end_log_pos 24998 CRC32 0xcee2e12e 	Anonymous_GTID	last_committed=49	sequence_number=50	rbr_only=yes	original_committed_timestamp=1795452210268804	immediate_commit_timestamp=1795452210268804	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210268804 (2026-11-23 23:43:30.268804 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210268804 (2026-11-23 23:43:30.268804 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210268804*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24998
#261123 23:43:30 server id 1  end_log_pos 25097 CRC32 0x323292b8 	Query	thread_id=40	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 25097
#261123 23:43:30 server id 1  end_log_pos 25194 CRC32 0xf6b88b80 	Table_map: `db_stack_underflow`.`collab_planner_sections` mapped to number 95
# at 25194
#261123 23:43:30 server id 1  end_log_pos 25321 CRC32 0x233ca711 	Write_rows: table id 95 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_sections`
### SET
###   @1='701b8e96-7def-42be-9af2-116b5bc492f0'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Desain'
###   @4=0
###   @5='2026-11-23 23:43:30'
# at 25321
#261123 23:43:30 server id 1  end_log_pos 25352 CRC32 0x4ac5b8db 	Xid = 886
COMMIT/*!*/;
# at 25352
#261123 23:43:30 server id 1  end_log_pos 25431 CRC32 0x83265c2c 	Anonymous_GTID	last_committed=50	sequence_number=51	rbr_only=yes	original_committed_timestamp=1795452210299420	immediate_commit_timestamp=1795452210299420	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210299420 (2026-11-23 23:43:30.299420 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210299420 (2026-11-23 23:43:30.299420 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210299420*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25431
#261123 23:43:30 server id 1  end_log_pos 25528 CRC32 0x1f4776c1 	Query	thread_id=41	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 25528
#261123 23:43:30 server id 1  end_log_pos 25618 CRC32 0xd039636d 	Table_map: `db_stack_underflow`.`collab_planner_roles` mapped to number 96
# at 25618
#261123 23:43:30 server id 1  end_log_pos 25736 CRC32 0x504b27dd 	Write_rows: table id 96 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_roles`
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='pm'
###   @4='2026-11-23 23:43:30'
# at 25736
#261123 23:43:30 server id 1  end_log_pos 25767 CRC32 0x75c5aa82 	Xid = 921
COMMIT/*!*/;
# at 25767
#261123 23:43:30 server id 1  end_log_pos 25846 CRC32 0x3350fd0c 	Anonymous_GTID	last_committed=51	sequence_number=52	rbr_only=yes	original_committed_timestamp=1795452210336580	immediate_commit_timestamp=1795452210336580	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210336580 (2026-11-23 23:43:30.336580 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210336580 (2026-11-23 23:43:30.336580 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210336580*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25846
#261123 23:43:30 server id 1  end_log_pos 25945 CRC32 0x8fe3266a 	Query	thread_id=42	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 25945
#261123 23:43:30 server id 1  end_log_pos 26042 CRC32 0x6b496aab 	Table_map: `db_stack_underflow`.`collab_planner_sections` mapped to number 95
# at 26042
#261123 23:43:30 server id 1  end_log_pos 26166 CRC32 0x1bbc2182 	Write_rows: table id 95 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_sections`
### SET
###   @1='e12bcfef-416b-4fe1-adb1-2210fda0478c'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Dev'
###   @4=1
###   @5='2026-11-23 23:43:30'
# at 26166
#261123 23:43:30 server id 1  end_log_pos 26197 CRC32 0xa2f2ec12 	Xid = 959
COMMIT/*!*/;
# at 26197
#261123 23:43:30 server id 1  end_log_pos 26276 CRC32 0x2e4830be 	Anonymous_GTID	last_committed=52	sequence_number=53	rbr_only=yes	original_committed_timestamp=1795452210371521	immediate_commit_timestamp=1795452210371521	transaction_length=565
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210371521 (2026-11-23 23:43:30.371521 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210371521 (2026-11-23 23:43:30.371521 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210371521*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26276
#261123 23:43:30 server id 1  end_log_pos 26375 CRC32 0x5d5ed775 	Query	thread_id=43	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 26375
#261123 23:43:30 server id 1  end_log_pos 26485 CRC32 0xac427c6c 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 26485
#261123 23:43:30 server id 1  end_log_pos 26731 CRC32 0x76a82865 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='701b8e96-7def-42be-9af2-116b5bc492f0'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:01'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
# at 26731
#261123 23:43:30 server id 1  end_log_pos 26762 CRC32 0x64db963c 	Xid = 994
COMMIT/*!*/;
# at 26762
#261123 23:43:30 server id 1  end_log_pos 26841 CRC32 0x9363c9ce 	Anonymous_GTID	last_committed=53	sequence_number=54	rbr_only=yes	original_committed_timestamp=1795452210420217	immediate_commit_timestamp=1795452210420217	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210420217 (2026-11-23 23:43:30.420217 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210420217 (2026-11-23 23:43:30.420217 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210420217*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26841
#261123 23:43:30 server id 1  end_log_pos 26940 CRC32 0x320e1372 	Query	thread_id=44	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 26940
#261123 23:43:30 server id 1  end_log_pos 27050 CRC32 0x4aeedcf4 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 27050
#261123 23:43:30 server id 1  end_log_pos 27303 CRC32 0x33fb458c 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='1dae5485-fc89-4cd5-b3d3-d05bfab869fc'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
# at 27303
#261123 23:43:30 server id 1  end_log_pos 27334 CRC32 0x36f3456f 	Xid = 1035
COMMIT/*!*/;
# at 27334
#261123 23:43:30 server id 1  end_log_pos 27413 CRC32 0x9db9280a 	Anonymous_GTID	last_committed=54	sequence_number=55	rbr_only=yes	original_committed_timestamp=1795452210483272	immediate_commit_timestamp=1795452210483272	transaction_length=533
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210483272 (2026-11-23 23:43:30.483272 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210483272 (2026-11-23 23:43:30.483272 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210483272*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 27413
#261123 23:43:30 server id 1  end_log_pos 27512 CRC32 0x3d08ca53 	Query	thread_id=46	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 27512
#261123 23:43:30 server id 1  end_log_pos 27622 CRC32 0x67aae7e4 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 27622
#261123 23:43:30 server id 1  end_log_pos 27836 CRC32 0xda9f75f4 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='c8f0b180-dd9e-47ae-8818-b52ee8f0c990'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
# at 27836
#261123 23:43:30 server id 1  end_log_pos 27867 CRC32 0x45d7300c 	Xid = 1111
COMMIT/*!*/;
# at 27867
#261123 23:43:30 server id 1  end_log_pos 27946 CRC32 0x788ff0e5 	Anonymous_GTID	last_committed=55	sequence_number=56	rbr_only=yes	original_committed_timestamp=1795452210531860	immediate_commit_timestamp=1795452210531860	transaction_length=525
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210531860 (2026-11-23 23:43:30.531860 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210531860 (2026-11-23 23:43:30.531860 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210531860*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 27946
#261123 23:43:30 server id 1  end_log_pos 28045 CRC32 0x65f83b8d 	Query	thread_id=47	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 28045
#261123 23:43:30 server id 1  end_log_pos 28155 CRC32 0x35243122 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 28155
#261123 23:43:30 server id 1  end_log_pos 28361 CRC32 0xb0c613f5 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='81778fb1-e0ad-4642-a32b-454dabf746e9'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task C'
###   @5='cccccccc-0000-4000-8000-0000000000c1'
###   @6='cccccccc-0000-4000-8000-0000000000c1'
###   @7='2026:12:10'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
# at 28361
#261123 23:43:30 server id 1  end_log_pos 28392 CRC32 0x706b9cce 	Xid = 1155
COMMIT/*!*/;
# at 28392
#261123 23:43:30 server id 1  end_log_pos 28471 CRC32 0x81d83175 	Anonymous_GTID	last_committed=56	sequence_number=57	rbr_only=yes	original_committed_timestamp=1795452210595464	immediate_commit_timestamp=1795452210595464	transaction_length=791
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210595464 (2026-11-23 23:43:30.595464 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210595464 (2026-11-23 23:43:30.595464 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210595464*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 28471
#261123 23:43:30 server id 1  end_log_pos 28579 CRC32 0xd296ddbe 	Query	thread_id=49	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 28579
#261123 23:43:30 server id 1  end_log_pos 28689 CRC32 0xd129637d 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 28689
#261123 23:43:30 server id 1  end_log_pos 29152 CRC32 0x91005740 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='701b8e96-7def-42be-9af2-116b5bc492f0'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:01'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
### SET
###   @1='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='701b8e96-7def-42be-9af2-116b5bc492f0'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14='2026-11-23 23:43:30'
###   @15=NULL
# at 29152
#261123 23:43:30 server id 1  end_log_pos 29183 CRC32 0x10dea9cc 	Xid = 1228
COMMIT/*!*/;
# at 29183
#261123 23:43:30 server id 1  end_log_pos 29262 CRC32 0x1c9b87f3 	Anonymous_GTID	last_committed=57	sequence_number=58	rbr_only=yes	original_committed_timestamp=1795452210599044	immediate_commit_timestamp=1795452210599044	transaction_length=805
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210599044 (2026-11-23 23:43:30.599044 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210599044 (2026-11-23 23:43:30.599044 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210599044*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 29262
#261123 23:43:30 server id 1  end_log_pos 29370 CRC32 0x52c375df 	Query	thread_id=49	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 29370
#261123 23:43:30 server id 1  end_log_pos 29480 CRC32 0x76f110c5 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 29480
#261123 23:43:30 server id 1  end_log_pos 29957 CRC32 0xdf4e465e 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='1dae5485-fc89-4cd5-b3d3-d05bfab869fc'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
### SET
###   @1='1dae5485-fc89-4cd5-b3d3-d05bfab869fc'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14='2026-11-23 23:43:30'
###   @15=NULL
# at 29957
#261123 23:43:30 server id 1  end_log_pos 29988 CRC32 0x5216ffd1 	Xid = 1234
COMMIT/*!*/;
# at 29988
#261123 23:43:30 server id 1  end_log_pos 30067 CRC32 0x4a0cefe8 	Anonymous_GTID	last_committed=58	sequence_number=59	rbr_only=yes	original_committed_timestamp=1795452210725348	immediate_commit_timestamp=1795452210725348	transaction_length=852
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210725348 (2026-11-23 23:43:30.725348 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210725348 (2026-11-23 23:43:30.725348 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210725348*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 30067
#261123 23:43:30 server id 1  end_log_pos 30175 CRC32 0xdbd2976c 	Query	thread_id=52	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 30175
#261123 23:43:30 server id 1  end_log_pos 30285 CRC32 0xa0b366fe 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 30285
#261123 23:43:30 server id 1  end_log_pos 30809 CRC32 0x343a4984 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='1dae5485-fc89-4cd5-b3d3-d05bfab869fc'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14='2026-11-23 23:43:30'
###   @15=NULL
### SET
###   @1='1dae5485-fc89-4cd5-b3d3-d05bfab869fc'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @9=2
###   @10=0
###   @11='2026-11-23 23:43:30'
###   @12='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @13='2026-11-23 23:43:30'
###   @14='2026-11-23 23:43:30'
###   @15=NULL
# at 30809
#261123 23:43:30 server id 1  end_log_pos 30840 CRC32 0xb0e25727 	Xid = 1369
COMMIT/*!*/;
# at 30840
#261123 23:43:30 server id 1  end_log_pos 30919 CRC32 0x06cf697b 	Anonymous_GTID	last_committed=59	sequence_number=60	rbr_only=yes	original_committed_timestamp=1795452210801534	immediate_commit_timestamp=1795452210801534	transaction_length=727
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210801534 (2026-11-23 23:43:30.801534 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210801534 (2026-11-23 23:43:30.801534 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210801534*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 30919
#261123 23:43:30 server id 1  end_log_pos 31027 CRC32 0x03dfaff4 	Query	thread_id=54	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 31027
#261123 23:43:30 server id 1  end_log_pos 31137 CRC32 0x818c1d85 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 31137
#261123 23:43:30 server id 1  end_log_pos 31536 CRC32 0x33baa2e9 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='c8f0b180-dd9e-47ae-8818-b52ee8f0c990'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
### SET
###   @1='c8f0b180-dd9e-47ae-8818-b52ee8f0c990'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15='2026-11-23 23:43:30'
# at 31536
#261123 23:43:30 server id 1  end_log_pos 31567 CRC32 0xf0f2c149 	Xid = 1448
COMMIT/*!*/;
# at 31567
#261123 23:43:30 server id 1  end_log_pos 31646 CRC32 0xdfed8bef 	Anonymous_GTID	last_committed=60	sequence_number=61	rbr_only=yes	original_committed_timestamp=1795452210841991	immediate_commit_timestamp=1795452210841991	transaction_length=1179
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210841991 (2026-11-23 23:43:30.841991 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210841991 (2026-11-23 23:43:30.841991 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210841991*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 31646
#261123 23:43:30 server id 1  end_log_pos 31737 CRC32 0x3cc3c75f 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 31737
#261123 23:43:30 server id 1  end_log_pos 31847 CRC32 0x7944b383 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 31847
#261123 23:43:30 server id 1  end_log_pos 32715 CRC32 0x1757d670 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='1dae5485-fc89-4cd5-b3d3-d05bfab869fc'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @9=2
###   @10=0
###   @11='2026-11-23 23:43:30'
###   @12='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @13='2026-11-23 23:43:30'
###   @14='2026-11-23 23:43:30'
###   @15=NULL
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='81778fb1-e0ad-4642-a32b-454dabf746e9'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task C'
###   @5='cccccccc-0000-4000-8000-0000000000c1'
###   @6='cccccccc-0000-4000-8000-0000000000c1'
###   @7='2026:12:10'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15=NULL
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='a99606ba-5fc7-47df-ad7c-fd5880c377f0'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='701b8e96-7def-42be-9af2-116b5bc492f0'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14='2026-11-23 23:43:30'
###   @15=NULL
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='c8f0b180-dd9e-47ae-8818-b52ee8f0c990'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:30'
###   @14=NULL
###   @15='2026-11-23 23:43:30'
# at 32715
#261123 23:43:30 server id 1  end_log_pos 32746 CRC32 0xc46164de 	Xid = 1466
COMMIT/*!*/;
# at 32746
#261123 23:43:30 server id 1  end_log_pos 32825 CRC32 0xfac53ece 	Anonymous_GTID	last_committed=61	sequence_number=62	rbr_only=yes	original_committed_timestamp=1795452210843486	immediate_commit_timestamp=1795452210843486	transaction_length=514
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210843486 (2026-11-23 23:43:30.843486 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210843486 (2026-11-23 23:43:30.843486 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210843486*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32825
#261123 23:43:30 server id 1  end_log_pos 32916 CRC32 0x1a7d1ad7 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 32916
#261123 23:43:30 server id 1  end_log_pos 33013 CRC32 0x16739f7f 	Table_map: `db_stack_underflow`.`collab_planner_sections` mapped to number 95
# at 33013
#261123 23:43:30 server id 1  end_log_pos 33229 CRC32 0xefe5ea65 	Delete_rows: table id 95 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_planner_sections`
### WHERE
###   @1='701b8e96-7def-42be-9af2-116b5bc492f0'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Desain'
###   @4=0
###   @5='2026-11-23 23:43:30'
### DELETE FROM `db_stack_underflow`.`collab_planner_sections`
### WHERE
###   @1='e12bcfef-416b-4fe1-adb1-2210fda0478c'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Dev'
###   @4=1
###   @5='2026-11-23 23:43:30'
# at 33229
#261123 23:43:30 server id 1  end_log_pos 33260 CRC32 0xd61e7352 	Xid = 1469
COMMIT/*!*/;
# at 33260
#261123 23:43:30 server id 1  end_log_pos 33339 CRC32 0x69ac5b2e 	Anonymous_GTID	last_committed=62	sequence_number=63	rbr_only=yes	original_committed_timestamp=1795452210845445	immediate_commit_timestamp=1795452210845445	transaction_length=407
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210845445 (2026-11-23 23:43:30.845445 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210845445 (2026-11-23 23:43:30.845445 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210845445*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33339
#261123 23:43:30 server id 1  end_log_pos 33428 CRC32 0x378b84af 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 33428
#261123 23:43:30 server id 1  end_log_pos 33518 CRC32 0x8082c09e 	Table_map: `db_stack_underflow`.`collab_planner_roles` mapped to number 96
# at 33518
#261123 23:43:30 server id 1  end_log_pos 33636 CRC32 0x0f5eb22c 	Delete_rows: table id 96 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_planner_roles`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='pm'
###   @4='2026-11-23 23:43:30'
# at 33636
#261123 23:43:30 server id 1  end_log_pos 33667 CRC32 0x5b5e7987 	Xid = 1472
COMMIT/*!*/;
# at 33667
#261123 23:43:30 server id 1  end_log_pos 33746 CRC32 0x00128826 	Anonymous_GTID	last_committed=63	sequence_number=64	rbr_only=yes	original_committed_timestamp=1795452210847753	immediate_commit_timestamp=1795452210847753	transaction_length=559
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210847753 (2026-11-23 23:43:30.847753 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210847753 (2026-11-23 23:43:30.847753 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210847753*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33746
#261123 23:43:30 server id 1  end_log_pos 33835 CRC32 0x9c13bb72 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 33835
#261123 23:43:30 server id 1  end_log_pos 33926 CRC32 0x966f1d5d 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 33926
#261123 23:43:30 server id 1  end_log_pos 34195 CRC32 0x3e6b4ce2 	Delete_rows: table id 97 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='03706354-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452210
### DELETE FROM `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='037080be-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452210
# at 34195
#261123 23:43:30 server id 1  end_log_pos 34226 CRC32 0x43ed047b 	Xid = 1475
COMMIT/*!*/;
# at 34226
#261123 23:43:30 server id 1  end_log_pos 34305 CRC32 0xe603d5be 	Anonymous_GTID	last_committed=64	sequence_number=65	rbr_only=yes	original_committed_timestamp=1795452210849980	immediate_commit_timestamp=1795452210849980	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210849980 (2026-11-23 23:43:30.849980 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210849980 (2026-11-23 23:43:30.849980 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210849980*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34305
#261123 23:43:30 server id 1  end_log_pos 34396 CRC32 0xbb5171c8 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 34396
#261123 23:43:30 server id 1  end_log_pos 34513 CRC32 0xe9aa4380 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 34513
#261123 23:43:30 server id 1  end_log_pos 34666 CRC32 0x1ffd5ae2 	Delete_rows: table id 98 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452210
###   @11=1795452210
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 34666
#261123 23:43:30 server id 1  end_log_pos 34697 CRC32 0x8fbfc00d 	Xid = 1478
COMMIT/*!*/;
# at 34697
#261123 23:43:30 server id 1  end_log_pos 34776 CRC32 0x9625fab7 	Anonymous_GTID	last_committed=65	sequence_number=66	rbr_only=yes	original_committed_timestamp=1795452210851467	immediate_commit_timestamp=1795452210851467	transaction_length=420
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210851467 (2026-11-23 23:43:30.851467 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210851467 (2026-11-23 23:43:30.851467 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210851467*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34776
#261123 23:43:30 server id 1  end_log_pos 34865 CRC32 0x321c1495 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 34865
#261123 23:43:30 server id 1  end_log_pos 34958 CRC32 0x09c6d414 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 34958
#261123 23:43:30 server id 1  end_log_pos 35086 CRC32 0x2b7847c1 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='036eed58-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Planowner'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 35086
#261123 23:43:30 server id 1  end_log_pos 35117 CRC32 0xfbc2c630 	Xid = 1481
COMMIT/*!*/;
# at 35117
#261123 23:43:30 server id 1  end_log_pos 35196 CRC32 0x8c1f0d65 	Anonymous_GTID	last_committed=66	sequence_number=67	rbr_only=yes	original_committed_timestamp=1795452210853690	immediate_commit_timestamp=1795452210853690	transaction_length=487
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210853690 (2026-11-23 23:43:30.853690 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210853690 (2026-11-23 23:43:30.853690 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210853690*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35196
#261123 23:43:30 server id 1  end_log_pos 35287 CRC32 0x1cfd0e22 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 35287
#261123 23:43:30 server id 1  end_log_pos 35391 CRC32 0xe00aa8f6 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 35391
#261123 23:43:30 server id 1  end_log_pos 35573 CRC32 0xb3d9b53a 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='planowner'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planowner@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 35573
#261123 23:43:30 server id 1  end_log_pos 35604 CRC32 0xd6fec6eb 	Xid = 1484
COMMIT/*!*/;
# at 35604
#261123 23:43:30 server id 1  end_log_pos 35683 CRC32 0x1db5e1cf 	Anonymous_GTID	last_committed=67	sequence_number=68	rbr_only=yes	original_committed_timestamp=1795452210854690	immediate_commit_timestamp=1795452210854690	transaction_length=421
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210854690 (2026-11-23 23:43:30.854690 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210854690 (2026-11-23 23:43:30.854690 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210854690*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35683
#261123 23:43:30 server id 1  end_log_pos 35772 CRC32 0xe18306f8 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 35772
#261123 23:43:30 server id 1  end_log_pos 35865 CRC32 0x49f10399 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 35865
#261123 23:43:30 server id 1  end_log_pos 35994 CRC32 0x9a030732 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='036f9142-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='Planmember'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 35994
#261123 23:43:30 server id 1  end_log_pos 36025 CRC32 0xdcef2031 	Xid = 1487
COMMIT/*!*/;
# at 36025
#261123 23:43:30 server id 1  end_log_pos 36104 CRC32 0xf8dc8c01 	Anonymous_GTID	last_committed=68	sequence_number=69	rbr_only=yes	original_committed_timestamp=1795452210856899	immediate_commit_timestamp=1795452210856899	transaction_length=489
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210856899 (2026-11-23 23:43:30.856899 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210856899 (2026-11-23 23:43:30.856899 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210856899*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 36104
#261123 23:43:30 server id 1  end_log_pos 36195 CRC32 0x0ffebbf8 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 36195
#261123 23:43:30 server id 1  end_log_pos 36299 CRC32 0x753b71ed 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 36299
#261123 23:43:30 server id 1  end_log_pos 36483 CRC32 0xf27ebcd1 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @2='planmember'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planmember@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 36483
#261123 23:43:30 server id 1  end_log_pos 36514 CRC32 0x7287b601 	Xid = 1490
COMMIT/*!*/;
# at 36514
#261123 23:43:30 server id 1  end_log_pos 36593 CRC32 0xa98394d8 	Anonymous_GTID	last_committed=69	sequence_number=70	rbr_only=yes	original_committed_timestamp=1795452210857842	immediate_commit_timestamp=1795452210857842	transaction_length=417
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210857842 (2026-11-23 23:43:30.857842 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210857842 (2026-11-23 23:43:30.857842 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210857842*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 36593
#261123 23:43:30 server id 1  end_log_pos 36682 CRC32 0xcd9129fd 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 36682
#261123 23:43:30 server id 1  end_log_pos 36775 CRC32 0x7fe1de57 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 36775
#261123 23:43:30 server id 1  end_log_pos 36900 CRC32 0x99442e75 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='036fddec-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='Planpm'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 36900
#261123 23:43:30 server id 1  end_log_pos 36931 CRC32 0xa40294cf 	Xid = 1493
COMMIT/*!*/;
# at 36931
#261123 23:43:30 server id 1  end_log_pos 37010 CRC32 0xbc3e7632 	Anonymous_GTID	last_committed=70	sequence_number=71	rbr_only=yes	original_committed_timestamp=1795452210860023	immediate_commit_timestamp=1795452210860023	transaction_length=481
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210860023 (2026-11-23 23:43:30.860023 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210860023 (2026-11-23 23:43:30.860023 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210860023*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 37010
#261123 23:43:30 server id 1  end_log_pos 37101 CRC32 0x2c15e653 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 37101
#261123 23:43:30 server id 1  end_log_pos 37205 CRC32 0xc685b5da 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 37205
#261123 23:43:30 server id 1  end_log_pos 37381 CRC32 0x0d982a45 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='cccccccc-0000-4000-8000-0000000000c1'
###   @2='planpm'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planpm@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 37381
#261123 23:43:30 server id 1  end_log_pos 37412 CRC32 0xb64b11bc 	Xid = 1496
COMMIT/*!*/;
# at 37412
#261123 23:43:30 server id 1  end_log_pos 37491 CRC32 0x2d5ae08d 	Anonymous_GTID	last_committed=71	sequence_number=72	rbr_only=yes	original_committed_timestamp=1795452210861055	immediate_commit_timestamp=1795452210861055	transaction_length=423
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210861055 (2026-11-23 23:43:30.861055 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210861055 (2026-11-23 23:43:30.861055 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210861055*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 37491
#261123 23:43:30 server id 1  end_log_pos 37580 CRC32 0x5fe4b2b6 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 37580
#261123 23:43:30 server id 1  end_log_pos 37673 CRC32 0xdb96724a 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 37673
#261123 23:43:30 server id 1  end_log_pos 37804 CRC32 0x8a33238a 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='03701d26-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='dddddddd-0000-4000-8000-0000000000d1'
###   @3='Planoutsider'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:30'
# at 37804
#261123 23:43:30 server id 1  end_log_pos 37835 CRC32 0xbc681be7 	Xid = 1499
COMMIT/*!*/;
# at 37835
#261123 23:43:30 server id 1  end_log_pos 37914 CRC32 0xaa4ec994 	Anonymous_GTID	last_committed=72	sequence_number=73	rbr_only=yes	original_committed_timestamp=1795452210865865	immediate_commit_timestamp=1795452210865865	transaction_length=493
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452210865865 (2026-11-23 23:43:30.865865 SE Asia Standard Time)
# immediate_commit_timestamp=1795452210865865 (2026-11-23 23:43:30.865865 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452210865865*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 37914
#261123 23:43:30 server id 1  end_log_pos 38005 CRC32 0xc6ed808a 	Query	thread_id=34	exec_time=0	error_code=0
SET TIMESTAMP=1795452210/*!*/;
BEGIN
/*!*/;
# at 38005
#261123 23:43:30 server id 1  end_log_pos 38109 CRC32 0x7996ad89 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 38109
#261123 23:43:30 server id 1  end_log_pos 38297 CRC32 0xeec88ebe 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='dddddddd-0000-4000-8000-0000000000d1'
###   @2='planoutsider'
###   @3='$2y$10$xCL/.Dp.Q5rvon5NopXcpOVPWanna2ZbrtlKQq1p0XWFayCiePH/q'
###   @4='planoutsider@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:30'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 38297
#261123 23:43:30 server id 1  end_log_pos 38328 CRC32 0xc2635cc0 	Xid = 1502
COMMIT/*!*/;
# at 38328
#261123 23:43:54 server id 1  end_log_pos 38407 CRC32 0x96579e62 	Anonymous_GTID	last_committed=73	sequence_number=74	rbr_only=yes	original_committed_timestamp=1795452234305914	immediate_commit_timestamp=1795452234305914	transaction_length=495
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234305914 (2026-11-23 23:43:54.305914 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234305914 (2026-11-23 23:43:54.305914 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234305914*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 38407
#261123 23:43:54 server id 1  end_log_pos 38506 CRC32 0x6190ead6 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 38506
#261123 23:43:54 server id 1  end_log_pos 38610 CRC32 0x9995ecf3 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 38610
#261123 23:43:54 server id 1  end_log_pos 38792 CRC32 0xdc9cfd59 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='planowner'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planowner@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 38792
#261123 23:43:54 server id 1  end_log_pos 38823 CRC32 0x65758a8d 	Xid = 1548
COMMIT/*!*/;
# at 38823
#261123 23:43:54 server id 1  end_log_pos 38902 CRC32 0xb052347b 	Anonymous_GTID	last_committed=74	sequence_number=75	rbr_only=yes	original_committed_timestamp=1795452234307103	immediate_commit_timestamp=1795452234307103	transaction_length=428
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234307103 (2026-11-23 23:43:54.307103 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234307103 (2026-11-23 23:43:54.307103 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234307103*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 38902
#261123 23:43:54 server id 1  end_log_pos 38999 CRC32 0x517c5388 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 38999
#261123 23:43:54 server id 1  end_log_pos 39092 CRC32 0xd296192a 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 39092
#261123 23:43:54 server id 1  end_log_pos 39220 CRC32 0xd3cbcb82 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='11e0166d-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Planowner'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 39220
#261123 23:43:54 server id 1  end_log_pos 39251 CRC32 0xad0652fc 	Xid = 1550
COMMIT/*!*/;
# at 39251
#261123 23:43:54 server id 1  end_log_pos 39330 CRC32 0x15b4a75a 	Anonymous_GTID	last_committed=75	sequence_number=76	rbr_only=yes	original_committed_timestamp=1795452234308033	immediate_commit_timestamp=1795452234308033	transaction_length=497
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234308033 (2026-11-23 23:43:54.308033 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234308033 (2026-11-23 23:43:54.308033 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234308033*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 39330
#261123 23:43:54 server id 1  end_log_pos 39429 CRC32 0xfb18a46e 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 39429
#261123 23:43:54 server id 1  end_log_pos 39533 CRC32 0xff53dec1 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 39533
#261123 23:43:54 server id 1  end_log_pos 39717 CRC32 0x96a2611f 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @2='planmember'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planmember@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 39717
#261123 23:43:54 server id 1  end_log_pos 39748 CRC32 0xa7145202 	Xid = 1552
COMMIT/*!*/;
# at 39748
#261123 23:43:54 server id 1  end_log_pos 39827 CRC32 0x7cbd74f0 	Anonymous_GTID	last_committed=76	sequence_number=77	rbr_only=yes	original_committed_timestamp=1795452234308977	immediate_commit_timestamp=1795452234308977	transaction_length=429
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234308977 (2026-11-23 23:43:54.308977 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234308977 (2026-11-23 23:43:54.308977 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234308977*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 39827
#261123 23:43:54 server id 1  end_log_pos 39924 CRC32 0x534a54ee 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 39924
#261123 23:43:54 server id 1  end_log_pos 40017 CRC32 0x5cd51f5b 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 40017
#261123 23:43:54 server id 1  end_log_pos 40146 CRC32 0x94ca8f03 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='11e05f09-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='Planmember'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 40146
#261123 23:43:54 server id 1  end_log_pos 40177 CRC32 0x3444961c 	Xid = 1554
COMMIT/*!*/;
# at 40177
#261123 23:43:54 server id 1  end_log_pos 40256 CRC32 0xfeb0b701 	Anonymous_GTID	last_committed=77	sequence_number=78	rbr_only=yes	original_committed_timestamp=1795452234310164	immediate_commit_timestamp=1795452234310164	transaction_length=489
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234310164 (2026-11-23 23:43:54.310164 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234310164 (2026-11-23 23:43:54.310164 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234310164*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 40256
#261123 23:43:54 server id 1  end_log_pos 40355 CRC32 0x60a99c84 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 40355
#261123 23:43:54 server id 1  end_log_pos 40459 CRC32 0x0c63d077 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 40459
#261123 23:43:54 server id 1  end_log_pos 40635 CRC32 0x2de96614 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='cccccccc-0000-4000-8000-0000000000c1'
###   @2='planpm'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planpm@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 40635
#261123 23:43:54 server id 1  end_log_pos 40666 CRC32 0x102b69e5 	Xid = 1556
COMMIT/*!*/;
# at 40666
#261123 23:43:54 server id 1  end_log_pos 40745 CRC32 0xd45dee7c 	Anonymous_GTID	last_committed=78	sequence_number=79	rbr_only=yes	original_committed_timestamp=1795452234312366	immediate_commit_timestamp=1795452234312366	transaction_length=425
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234312366 (2026-11-23 23:43:54.312366 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234312366 (2026-11-23 23:43:54.312366 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234312366*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 40745
#261123 23:43:54 server id 1  end_log_pos 40842 CRC32 0x41088a4a 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 40842
#261123 23:43:54 server id 1  end_log_pos 40935 CRC32 0xc3f65ee3 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 40935
#261123 23:43:54 server id 1  end_log_pos 41060 CRC32 0xc24552bf 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='11e0db78-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='Planpm'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 41060
#261123 23:43:54 server id 1  end_log_pos 41091 CRC32 0x26ccbbda 	Xid = 1558
COMMIT/*!*/;
# at 41091
#261123 23:43:54 server id 1  end_log_pos 41170 CRC32 0xd6d24fc6 	Anonymous_GTID	last_committed=79	sequence_number=80	rbr_only=yes	original_committed_timestamp=1795452234313705	immediate_commit_timestamp=1795452234313705	transaction_length=501
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234313705 (2026-11-23 23:43:54.313705 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234313705 (2026-11-23 23:43:54.313705 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234313705*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 41170
#261123 23:43:54 server id 1  end_log_pos 41269 CRC32 0x4a42fbd3 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 41269
#261123 23:43:54 server id 1  end_log_pos 41373 CRC32 0x9ed0af80 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 41373
#261123 23:43:54 server id 1  end_log_pos 41561 CRC32 0x5db23cfd 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='dddddddd-0000-4000-8000-0000000000d1'
###   @2='planoutsider'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planoutsider@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 41561
#261123 23:43:54 server id 1  end_log_pos 41592 CRC32 0x753e7be9 	Xid = 1560
COMMIT/*!*/;
# at 41592
#261123 23:43:54 server id 1  end_log_pos 41671 CRC32 0x4b1e1097 	Anonymous_GTID	last_committed=80	sequence_number=81	rbr_only=yes	original_committed_timestamp=1795452234314983	immediate_commit_timestamp=1795452234314983	transaction_length=431
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234314983 (2026-11-23 23:43:54.314983 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234314983 (2026-11-23 23:43:54.314983 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234314983*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 41671
#261123 23:43:54 server id 1  end_log_pos 41768 CRC32 0xe80d463e 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 41768
#261123 23:43:54 server id 1  end_log_pos 41861 CRC32 0xd8715642 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 41861
#261123 23:43:54 server id 1  end_log_pos 41992 CRC32 0xcf5ff8b1 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='11e14772-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='dddddddd-0000-4000-8000-0000000000d1'
###   @3='Planoutsider'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 41992
#261123 23:43:54 server id 1  end_log_pos 42023 CRC32 0xe661dc22 	Xid = 1562
COMMIT/*!*/;
# at 42023
#261123 23:43:54 server id 1  end_log_pos 42102 CRC32 0xf3169bfa 	Anonymous_GTID	last_committed=81	sequence_number=82	rbr_only=yes	original_committed_timestamp=1795452234316214	immediate_commit_timestamp=1795452234316214	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234316214 (2026-11-23 23:43:54.316214 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234316214 (2026-11-23 23:43:54.316214 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234316214*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 42102
#261123 23:43:54 server id 1  end_log_pos 42193 CRC32 0x394b4bd4 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 42193
#261123 23:43:54 server id 1  end_log_pos 42310 CRC32 0x60665082 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 42310
#261123 23:43:54 server id 1  end_log_pos 42463 CRC32 0x0b69a2a0 	Write_rows: table id 98 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452234
###   @11=1795452234
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
# at 42463
#261123 23:43:54 server id 1  end_log_pos 42494 CRC32 0x3b1cd781 	Xid = 1565
COMMIT/*!*/;
# at 42494
#261123 23:43:54 server id 1  end_log_pos 42573 CRC32 0xc4e95625 	Anonymous_GTID	last_committed=82	sequence_number=83	rbr_only=yes	original_committed_timestamp=1795452234317245	immediate_commit_timestamp=1795452234317245	transaction_length=442
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234317245 (2026-11-23 23:43:54.317245 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234317245 (2026-11-23 23:43:54.317245 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234317245*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 42573
#261123 23:43:54 server id 1  end_log_pos 42662 CRC32 0xe527bd2b 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 42662
#261123 23:43:54 server id 1  end_log_pos 42753 CRC32 0x11f5ccd7 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 42753
#261123 23:43:54 server id 1  end_log_pos 42905 CRC32 0xca51643b 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`user_collaboration`
### SET
###   @1='11e1a41b-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452234
# at 42905
#261123 23:43:54 server id 1  end_log_pos 42936 CRC32 0xfcf39821 	Xid = 1568
COMMIT/*!*/;
# at 42936
#261123 23:43:54 server id 1  end_log_pos 43015 CRC32 0xa4ecbdce 	Anonymous_GTID	last_committed=83	sequence_number=84	rbr_only=yes	original_committed_timestamp=1795452234318158	immediate_commit_timestamp=1795452234318158	transaction_length=442
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234318158 (2026-11-23 23:43:54.318158 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234318158 (2026-11-23 23:43:54.318158 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234318158*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 43015
#261123 23:43:54 server id 1  end_log_pos 43104 CRC32 0x3a10e4a9 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 43104
#261123 23:43:54 server id 1  end_log_pos 43195 CRC32 0x7bfd3cef 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 43195
#261123 23:43:54 server id 1  end_log_pos 43347 CRC32 0x98af8cd3 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`user_collaboration`
### SET
###   @1='11e1c719-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452234
# at 43347
#261123 23:43:54 server id 1  end_log_pos 43378 CRC32 0xda425687 	Xid = 1569
COMMIT/*!*/;
# at 43378
#261123 23:43:54 server id 1  end_log_pos 43457 CRC32 0xa1e91b6b 	Anonymous_GTID	last_committed=84	sequence_number=85	rbr_only=yes	original_committed_timestamp=1795452234448750	immediate_commit_timestamp=1795452234448750	transaction_length=599
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234448750 (2026-11-23 23:43:54.448750 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234448750 (2026-11-23 23:43:54.448750 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234448750*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 43457
#261123 23:43:54 server id 1  end_log_pos 43557 CRC32 0xd54f93ee 	Query	thread_id=60	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 43557
#261123 23:43:54 server id 1  end_log_pos 43674 CRC32 0x885b5f21 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 43674
#261123 23:43:54 server id 1  end_log_pos 43946 CRC32 0x75c85b6b 	Update_rows: table id 98 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452234
###   @11=1795452234
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452234
###   @11=1795452234
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 43946
#261123 23:43:54 server id 1  end_log_pos 43977 CRC32 0x1effb7e2 	Xid = 1695
COMMIT/*!*/;
# at 43977
#261123 23:43:54 server id 1  end_log_pos 44056 CRC32 0xa40ec1a5 	Anonymous_GTID	last_committed=85	sequence_number=86	rbr_only=yes	original_committed_timestamp=1795452234530402	immediate_commit_timestamp=1795452234530402	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234530402 (2026-11-23 23:43:54.530402 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234530402 (2026-11-23 23:43:54.530402 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234530402*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44056
#261123 23:43:54 server id 1  end_log_pos 44155 CRC32 0xa70d646d 	Query	thread_id=62	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 44155
#261123 23:43:54 server id 1  end_log_pos 44252 CRC32 0x6235a62c 	Table_map: `db_stack_underflow`.`collab_planner_sections` mapped to number 95
# at 44252
#261123 23:43:54 server id 1  end_log_pos 44379 CRC32 0x8de760da 	Write_rows: table id 95 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_sections`
### SET
###   @1='b30e474f-e942-4869-bd13-d7cc5b113d2c'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Desain'
###   @4=0
###   @5='2026-11-23 23:43:54'
# at 44379
#261123 23:43:54 server id 1  end_log_pos 44410 CRC32 0xc343245f 	Xid = 1759
COMMIT/*!*/;
# at 44410
#261123 23:43:54 server id 1  end_log_pos 44489 CRC32 0xcf89e4e8 	Anonymous_GTID	last_committed=86	sequence_number=87	rbr_only=yes	original_committed_timestamp=1795452234564632	immediate_commit_timestamp=1795452234564632	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234564632 (2026-11-23 23:43:54.564632 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234564632 (2026-11-23 23:43:54.564632 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234564632*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44489
#261123 23:43:54 server id 1  end_log_pos 44586 CRC32 0x840bc649 	Query	thread_id=63	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 44586
#261123 23:43:54 server id 1  end_log_pos 44676 CRC32 0x5768ecbb 	Table_map: `db_stack_underflow`.`collab_planner_roles` mapped to number 96
# at 44676
#261123 23:43:54 server id 1  end_log_pos 44794 CRC32 0x9a054f94 	Write_rows: table id 96 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_roles`
### SET
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='pm'
###   @4='2026-11-23 23:43:54'
# at 44794
#261123 23:43:54 server id 1  end_log_pos 44825 CRC32 0x68cc539f 	Xid = 1794
COMMIT/*!*/;
# at 44825
#261123 23:43:54 server id 1  end_log_pos 44904 CRC32 0xa5129ce7 	Anonymous_GTID	last_committed=87	sequence_number=88	rbr_only=yes	original_committed_timestamp=1795452234591437	immediate_commit_timestamp=1795452234591437	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234591437 (2026-11-23 23:43:54.591437 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234591437 (2026-11-23 23:43:54.591437 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234591437*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44904
#261123 23:43:54 server id 1  end_log_pos 45003 CRC32 0x99c6b57d 	Query	thread_id=64	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 45003
#261123 23:43:54 server id 1  end_log_pos 45100 CRC32 0x4737000b 	Table_map: `db_stack_underflow`.`collab_planner_sections` mapped to number 95
# at 45100
#261123 23:43:54 server id 1  end_log_pos 45224 CRC32 0x67ece3eb 	Write_rows: table id 95 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_sections`
### SET
###   @1='b2ba4e9d-cba7-43b1-8992-eb1d04d1328c'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Dev'
###   @4=1
###   @5='2026-11-23 23:43:54'
# at 45224
#261123 23:43:54 server id 1  end_log_pos 45255 CRC32 0xfcee2f11 	Xid = 1832
COMMIT/*!*/;
# at 45255
#261123 23:43:54 server id 1  end_log_pos 45334 CRC32 0x21bc849f 	Anonymous_GTID	last_committed=88	sequence_number=89	rbr_only=yes	original_committed_timestamp=1795452234632046	immediate_commit_timestamp=1795452234632046	transaction_length=565
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234632046 (2026-11-23 23:43:54.632046 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234632046 (2026-11-23 23:43:54.632046 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234632046*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 45334
#261123 23:43:54 server id 1  end_log_pos 45433 CRC32 0xe0d165b8 	Query	thread_id=65	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 45433
#261123 23:43:54 server id 1  end_log_pos 45543 CRC32 0x2861073a 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 45543
#261123 23:43:54 server id 1  end_log_pos 45789 CRC32 0x4b84a423 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='b30e474f-e942-4869-bd13-d7cc5b113d2c'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:01'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
# at 45789
#261123 23:43:54 server id 1  end_log_pos 45820 CRC32 0x2638425b 	Xid = 1867
COMMIT/*!*/;
# at 45820
#261123 23:43:54 server id 1  end_log_pos 45899 CRC32 0x8b3556de 	Anonymous_GTID	last_committed=89	sequence_number=90	rbr_only=yes	original_committed_timestamp=1795452234683186	immediate_commit_timestamp=1795452234683186	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234683186 (2026-11-23 23:43:54.683186 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234683186 (2026-11-23 23:43:54.683186 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234683186*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 45899
#261123 23:43:54 server id 1  end_log_pos 45998 CRC32 0x1a1b662b 	Query	thread_id=66	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 45998
#261123 23:43:54 server id 1  end_log_pos 46108 CRC32 0xdb16d1f2 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 46108
#261123 23:43:54 server id 1  end_log_pos 46361 CRC32 0x8e20c646 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='9552d6d5-1399-4dd8-87f5-7d354ead794b'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
# at 46361
#261123 23:43:54 server id 1  end_log_pos 46392 CRC32 0xdcc092da 	Xid = 1908
COMMIT/*!*/;
# at 46392
#261123 23:43:54 server id 1  end_log_pos 46471 CRC32 0xbe538269 	Anonymous_GTID	last_committed=90	sequence_number=91	rbr_only=yes	original_committed_timestamp=1795452234801512	immediate_commit_timestamp=1795452234801512	transaction_length=533
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234801512 (2026-11-23 23:43:54.801512 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234801512 (2026-11-23 23:43:54.801512 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234801512*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 46471
#261123 23:43:54 server id 1  end_log_pos 46570 CRC32 0x2df27abc 	Query	thread_id=68	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 46570
#261123 23:43:54 server id 1  end_log_pos 46680 CRC32 0x15b130e9 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 46680
#261123 23:43:54 server id 1  end_log_pos 46894 CRC32 0xef4c465a 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='e9225e96-c74a-41da-9a63-a0c964963b77'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
# at 46894
#261123 23:43:54 server id 1  end_log_pos 46925 CRC32 0x80ec22e4 	Xid = 1984
COMMIT/*!*/;
# at 46925
#261123 23:43:54 server id 1  end_log_pos 47004 CRC32 0x7d86d0a1 	Anonymous_GTID	last_committed=91	sequence_number=92	rbr_only=yes	original_committed_timestamp=1795452234867261	immediate_commit_timestamp=1795452234867261	transaction_length=525
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234867261 (2026-11-23 23:43:54.867261 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234867261 (2026-11-23 23:43:54.867261 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234867261*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 47004
#261123 23:43:54 server id 1  end_log_pos 47103 CRC32 0x0232092c 	Query	thread_id=69	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 47103
#261123 23:43:54 server id 1  end_log_pos 47213 CRC32 0x1d604102 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 47213
#261123 23:43:54 server id 1  end_log_pos 47419 CRC32 0xc4243320 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='0c0805b8-9b44-4abf-84de-4e12f8d397ea'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task C'
###   @5='cccccccc-0000-4000-8000-0000000000c1'
###   @6='cccccccc-0000-4000-8000-0000000000c1'
###   @7='2026:12:10'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
# at 47419
#261123 23:43:54 server id 1  end_log_pos 47450 CRC32 0xd7accfe1 	Xid = 2028
COMMIT/*!*/;
# at 47450
#261123 23:43:54 server id 1  end_log_pos 47529 CRC32 0x275db6f1 	Anonymous_GTID	last_committed=92	sequence_number=93	rbr_only=yes	original_committed_timestamp=1795452234942718	immediate_commit_timestamp=1795452234942718	transaction_length=791
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234942718 (2026-11-23 23:43:54.942718 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234942718 (2026-11-23 23:43:54.942718 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234942718*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 47529
#261123 23:43:54 server id 1  end_log_pos 47637 CRC32 0x684b2772 	Query	thread_id=71	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 47637
#261123 23:43:54 server id 1  end_log_pos 47747 CRC32 0x4f60b836 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 47747
#261123 23:43:54 server id 1  end_log_pos 48210 CRC32 0x24c00735 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='b30e474f-e942-4869-bd13-d7cc5b113d2c'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:01'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
### SET
###   @1='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='b30e474f-e942-4869-bd13-d7cc5b113d2c'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14='2026-11-23 23:43:54'
###   @15=NULL
# at 48210
#261123 23:43:54 server id 1  end_log_pos 48241 CRC32 0xa7c52219 	Xid = 2101
COMMIT/*!*/;
# at 48241
#261123 23:43:54 server id 1  end_log_pos 48320 CRC32 0x72729c1a 	Anonymous_GTID	last_committed=93	sequence_number=94	rbr_only=yes	original_committed_timestamp=1795452234946137	immediate_commit_timestamp=1795452234946137	transaction_length=805
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452234946137 (2026-11-23 23:43:54.946137 SE Asia Standard Time)
# immediate_commit_timestamp=1795452234946137 (2026-11-23 23:43:54.946137 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452234946137*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 48320
#261123 23:43:54 server id 1  end_log_pos 48428 CRC32 0xd70d043f 	Query	thread_id=71	exec_time=0	error_code=0
SET TIMESTAMP=1795452234/*!*/;
BEGIN
/*!*/;
# at 48428
#261123 23:43:54 server id 1  end_log_pos 48538 CRC32 0x91bd23e4 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 48538
#261123 23:43:54 server id 1  end_log_pos 49015 CRC32 0x1bb611d7 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='9552d6d5-1399-4dd8-87f5-7d354ead794b'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
### SET
###   @1='9552d6d5-1399-4dd8-87f5-7d354ead794b'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14='2026-11-23 23:43:54'
###   @15=NULL
# at 49015
#261123 23:43:54 server id 1  end_log_pos 49046 CRC32 0x65e696ee 	Xid = 2107
COMMIT/*!*/;
# at 49046
#261123 23:43:55 server id 1  end_log_pos 49125 CRC32 0x1f28c121 	Anonymous_GTID	last_committed=94	sequence_number=95	rbr_only=yes	original_committed_timestamp=1795452235082996	immediate_commit_timestamp=1795452235082996	transaction_length=852
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235082996 (2026-11-23 23:43:55.082996 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235082996 (2026-11-23 23:43:55.082996 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235082996*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 49125
#261123 23:43:55 server id 1  end_log_pos 49233 CRC32 0x9fae19ff 	Query	thread_id=74	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 49233
#261123 23:43:55 server id 1  end_log_pos 49343 CRC32 0xacea46d0 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 49343
#261123 23:43:55 server id 1  end_log_pos 49867 CRC32 0x2f50761e 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='9552d6d5-1399-4dd8-87f5-7d354ead794b'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @9=2
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14='2026-11-23 23:43:54'
###   @15=NULL
### SET
###   @1='9552d6d5-1399-4dd8-87f5-7d354ead794b'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @9=2
###   @10=0
###   @11='2026-11-23 23:43:55'
###   @12='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @13='2026-11-23 23:43:54'
###   @14='2026-11-23 23:43:55'
###   @15=NULL
# at 49867
#261123 23:43:55 server id 1  end_log_pos 49898 CRC32 0xd60cbc5c 	Xid = 2242
COMMIT/*!*/;
# at 49898
#261123 23:43:55 server id 1  end_log_pos 49977 CRC32 0x809f21c4 	Anonymous_GTID	last_committed=95	sequence_number=96	rbr_only=yes	original_committed_timestamp=1795452235155523	immediate_commit_timestamp=1795452235155523	transaction_length=727
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235155523 (2026-11-23 23:43:55.155523 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235155523 (2026-11-23 23:43:55.155523 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235155523*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 49977
#261123 23:43:55 server id 1  end_log_pos 50085 CRC32 0xdf2cbddf 	Query	thread_id=76	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 50085
#261123 23:43:55 server id 1  end_log_pos 50195 CRC32 0x4ff0882c 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 50195
#261123 23:43:55 server id 1  end_log_pos 50594 CRC32 0xd1b04dda 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='e9225e96-c74a-41da-9a63-a0c964963b77'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
### SET
###   @1='e9225e96-c74a-41da-9a63-a0c964963b77'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15='2026-11-23 23:43:55'
# at 50594
#261123 23:43:55 server id 1  end_log_pos 50625 CRC32 0x4f268d1e 	Xid = 2324
COMMIT/*!*/;
# at 50625
#261123 23:43:55 server id 1  end_log_pos 50704 CRC32 0x30a69d69 	Anonymous_GTID	last_committed=96	sequence_number=97	rbr_only=yes	original_committed_timestamp=1795452235198045	immediate_commit_timestamp=1795452235198045	transaction_length=1142
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235198045 (2026-11-23 23:43:55.198045 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235198045 (2026-11-23 23:43:55.198045 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235198045*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 50704
#261123 23:43:55 server id 1  end_log_pos 50795 CRC32 0x60fc63ef 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 50795
#261123 23:43:55 server id 1  end_log_pos 50905 CRC32 0xb8d47b93 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 50905
#261123 23:43:55 server id 1  end_log_pos 51736 CRC32 0xb6a8eeab 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='0c0805b8-9b44-4abf-84de-4e12f8d397ea'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task C'
###   @5='cccccccc-0000-4000-8000-0000000000c1'
###   @6='cccccccc-0000-4000-8000-0000000000c1'
###   @7='2026:12:10'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15=NULL
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='72b679b1-e573-48c0-be37-dce10a3761d3'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='b30e474f-e942-4869-bd13-d7cc5b113d2c'
###   @4='Desain UI'
###   @5='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:03'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14='2026-11-23 23:43:54'
###   @15=NULL
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='9552d6d5-1399-4dd8-87f5-7d354ead794b'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Implementasi'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=2
###   @10=0
###   @11='2026-11-23 23:43:55'
###   @12='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @13='2026-11-23 23:43:54'
###   @14='2026-11-23 23:43:55'
###   @15=NULL
### DELETE FROM `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='e9225e96-c74a-41da-9a63-a0c964963b77'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3=NULL
###   @4='Task B sendiri'
###   @5='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @6='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-23 23:43:54'
###   @14=NULL
###   @15='2026-11-23 23:43:55'
# at 51736
#261123 23:43:55 server id 1  end_log_pos 51767 CRC32 0x3e601b3a 	Xid = 2342
COMMIT/*!*/;
# at 51767
#261123 23:43:55 server id 1  end_log_pos 51846 CRC32 0x05f78d77 	Anonymous_GTID	last_committed=97	sequence_number=98	rbr_only=yes	original_committed_timestamp=1795452235199646	immediate_commit_timestamp=1795452235199646	transaction_length=514
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235199646 (2026-11-23 23:43:55.199646 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235199646 (2026-11-23 23:43:55.199646 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235199646*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 51846
#261123 23:43:55 server id 1  end_log_pos 51937 CRC32 0xe33a1f0d 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 51937
#261123 23:43:55 server id 1  end_log_pos 52034 CRC32 0xe31394b9 	Table_map: `db_stack_underflow`.`collab_planner_sections` mapped to number 95
# at 52034
#261123 23:43:55 server id 1  end_log_pos 52250 CRC32 0x7fb1a311 	Delete_rows: table id 95 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_planner_sections`
### WHERE
###   @1='b2ba4e9d-cba7-43b1-8992-eb1d04d1328c'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Dev'
###   @4=1
###   @5='2026-11-23 23:43:54'
### DELETE FROM `db_stack_underflow`.`collab_planner_sections`
### WHERE
###   @1='b30e474f-e942-4869-bd13-d7cc5b113d2c'
###   @2='eeeeeeee-0000-4000-8000-0000000000e1'
###   @3='Desain'
###   @4=0
###   @5='2026-11-23 23:43:54'
# at 52250
#261123 23:43:55 server id 1  end_log_pos 52281 CRC32 0x8c3e83cb 	Xid = 2345
COMMIT/*!*/;
# at 52281
#261123 23:43:55 server id 1  end_log_pos 52360 CRC32 0xf7e8900a 	Anonymous_GTID	last_committed=98	sequence_number=99	rbr_only=yes	original_committed_timestamp=1795452235200967	immediate_commit_timestamp=1795452235200967	transaction_length=407
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235200967 (2026-11-23 23:43:55.200967 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235200967 (2026-11-23 23:43:55.200967 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235200967*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 52360
#261123 23:43:55 server id 1  end_log_pos 52449 CRC32 0xe7201915 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 52449
#261123 23:43:55 server id 1  end_log_pos 52539 CRC32 0x6369b3e7 	Table_map: `db_stack_underflow`.`collab_planner_roles` mapped to number 96
# at 52539
#261123 23:43:55 server id 1  end_log_pos 52657 CRC32 0xdd2b0ab3 	Delete_rows: table id 96 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_planner_roles`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='pm'
###   @4='2026-11-23 23:43:54'
# at 52657
#261123 23:43:55 server id 1  end_log_pos 52688 CRC32 0xb8b0cba1 	Xid = 2348
COMMIT/*!*/;
# at 52688
#261123 23:43:55 server id 1  end_log_pos 52767 CRC32 0x155ba177 	Anonymous_GTID	last_committed=99	sequence_number=100	rbr_only=yes	original_committed_timestamp=1795452235202125	immediate_commit_timestamp=1795452235202125	transaction_length=559
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235202125 (2026-11-23 23:43:55.202125 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235202125 (2026-11-23 23:43:55.202125 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235202125*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 52767
#261123 23:43:55 server id 1  end_log_pos 52856 CRC32 0xdb238fcd 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 52856
#261123 23:43:55 server id 1  end_log_pos 52947 CRC32 0x5aac3105 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 52947
#261123 23:43:55 server id 1  end_log_pos 53216 CRC32 0x52c7d4a1 	Delete_rows: table id 97 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='11e1a41b-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452234
### DELETE FROM `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='11e1c719-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='eeeeeeee-0000-4000-8000-0000000000e1'
###   @4=1
###   @5=1795452234
# at 53216
#261123 23:43:55 server id 1  end_log_pos 53247 CRC32 0xcd93b527 	Xid = 2351
COMMIT/*!*/;
# at 53247
#261123 23:43:55 server id 1  end_log_pos 53326 CRC32 0x90c99413 	Anonymous_GTID	last_committed=100	sequence_number=101	rbr_only=yes	original_committed_timestamp=1795452235203823	immediate_commit_timestamp=1795452235203823	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235203823 (2026-11-23 23:43:55.203823 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235203823 (2026-11-23 23:43:55.203823 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235203823*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 53326
#261123 23:43:55 server id 1  end_log_pos 53417 CRC32 0xffb92b72 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 53417
#261123 23:43:55 server id 1  end_log_pos 53534 CRC32 0x31acdab5 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 53534
#261123 23:43:55 server id 1  end_log_pos 53687 CRC32 0x983613cc 	Delete_rows: table id 98 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collaborations`
### WHERE
###   @1='eeeeeeee-0000-4000-8000-0000000000e1'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='PLANNER TEST'
###   @4='fixture'
###   @5=1
###   @6=1
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1795452234
###   @11=1795452234
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 53687
#261123 23:43:55 server id 1  end_log_pos 53718 CRC32 0x07febc2f 	Xid = 2354
COMMIT/*!*/;
# at 53718
#261123 23:43:55 server id 1  end_log_pos 53797 CRC32 0x90f64cc2 	Anonymous_GTID	last_committed=101	sequence_number=102	rbr_only=yes	original_committed_timestamp=1795452235205094	immediate_commit_timestamp=1795452235205094	transaction_length=420
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235205094 (2026-11-23 23:43:55.205094 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235205094 (2026-11-23 23:43:55.205094 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235205094*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 53797
#261123 23:43:55 server id 1  end_log_pos 53886 CRC32 0xfe73251a 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 53886
#261123 23:43:55 server id 1  end_log_pos 53979 CRC32 0x8c69eef1 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 53979
#261123 23:43:55 server id 1  end_log_pos 54107 CRC32 0x5f61de50 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='11e0166d-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @3='Planowner'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 54107
#261123 23:43:55 server id 1  end_log_pos 54138 CRC32 0x0985066a 	Xid = 2357
COMMIT/*!*/;
# at 54138
#261123 23:43:55 server id 1  end_log_pos 54217 CRC32 0x26875b0e 	Anonymous_GTID	last_committed=102	sequence_number=103	rbr_only=yes	original_committed_timestamp=1795452235207974	immediate_commit_timestamp=1795452235207974	transaction_length=487
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235207974 (2026-11-23 23:43:55.207974 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235207974 (2026-11-23 23:43:55.207974 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235207974*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 54217
#261123 23:43:55 server id 1  end_log_pos 54308 CRC32 0x76a502a6 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 54308
#261123 23:43:55 server id 1  end_log_pos 54412 CRC32 0x571564e2 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 54412
#261123 23:43:55 server id 1  end_log_pos 54594 CRC32 0xb721e827 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='aaaaaaaa-0000-4000-8000-0000000000a1'
###   @2='planowner'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planowner@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 54594
#261123 23:43:55 server id 1  end_log_pos 54625 CRC32 0x1befcbe7 	Xid = 2360
COMMIT/*!*/;
# at 54625
#261123 23:43:55 server id 1  end_log_pos 54704 CRC32 0x2d0e947b 	Anonymous_GTID	last_committed=103	sequence_number=104	rbr_only=yes	original_committed_timestamp=1795452235209233	immediate_commit_timestamp=1795452235209233	transaction_length=421
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235209233 (2026-11-23 23:43:55.209233 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235209233 (2026-11-23 23:43:55.209233 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235209233*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 54704
#261123 23:43:55 server id 1  end_log_pos 54793 CRC32 0x1176b6ff 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 54793
#261123 23:43:55 server id 1  end_log_pos 54886 CRC32 0x6bc4ba2c 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 54886
#261123 23:43:55 server id 1  end_log_pos 55015 CRC32 0xaaad4950 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='11e05f09-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @3='Planmember'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 55015
#261123 23:43:55 server id 1  end_log_pos 55046 CRC32 0x1c2c5ca6 	Xid = 2363
COMMIT/*!*/;
# at 55046
#261123 23:43:55 server id 1  end_log_pos 55125 CRC32 0x49075730 	Anonymous_GTID	last_committed=104	sequence_number=105	rbr_only=yes	original_committed_timestamp=1795452235213935	immediate_commit_timestamp=1795452235213935	transaction_length=489
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235213935 (2026-11-23 23:43:55.213935 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235213935 (2026-11-23 23:43:55.213935 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235213935*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 55125
#261123 23:43:55 server id 1  end_log_pos 55216 CRC32 0x4acd60a4 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 55216
#261123 23:43:55 server id 1  end_log_pos 55320 CRC32 0x169123b7 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 55320
#261123 23:43:55 server id 1  end_log_pos 55504 CRC32 0xdbafd9f9 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='bbbbbbbb-0000-4000-8000-0000000000b1'
###   @2='planmember'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planmember@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 55504
#261123 23:43:55 server id 1  end_log_pos 55535 CRC32 0xd244187c 	Xid = 2366
COMMIT/*!*/;
# at 55535
#261123 23:43:55 server id 1  end_log_pos 55614 CRC32 0xcc94b468 	Anonymous_GTID	last_committed=105	sequence_number=106	rbr_only=yes	original_committed_timestamp=1795452235215297	immediate_commit_timestamp=1795452235215297	transaction_length=417
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235215297 (2026-11-23 23:43:55.215297 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235215297 (2026-11-23 23:43:55.215297 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235215297*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 55614
#261123 23:43:55 server id 1  end_log_pos 55703 CRC32 0xb2e0d786 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 55703
#261123 23:43:55 server id 1  end_log_pos 55796 CRC32 0xa18879ae 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 55796
#261123 23:43:55 server id 1  end_log_pos 55921 CRC32 0x1c4bb9af 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='11e0db78-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='cccccccc-0000-4000-8000-0000000000c1'
###   @3='Planpm'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 55921
#261123 23:43:55 server id 1  end_log_pos 55952 CRC32 0x7b9329b8 	Xid = 2369
COMMIT/*!*/;
# at 55952
#261123 23:43:55 server id 1  end_log_pos 56031 CRC32 0xc4b6a3d1 	Anonymous_GTID	last_committed=106	sequence_number=107	rbr_only=yes	original_committed_timestamp=1795452235218415	immediate_commit_timestamp=1795452235218415	transaction_length=481
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235218415 (2026-11-23 23:43:55.218415 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235218415 (2026-11-23 23:43:55.218415 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235218415*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 56031
#261123 23:43:55 server id 1  end_log_pos 56122 CRC32 0xc90b1c46 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 56122
#261123 23:43:55 server id 1  end_log_pos 56226 CRC32 0x7aa4c3a0 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 56226
#261123 23:43:55 server id 1  end_log_pos 56402 CRC32 0x4dcd6fff 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='cccccccc-0000-4000-8000-0000000000c1'
###   @2='planpm'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planpm@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 56402
#261123 23:43:55 server id 1  end_log_pos 56433 CRC32 0x013779bc 	Xid = 2372
COMMIT/*!*/;
# at 56433
#261123 23:43:55 server id 1  end_log_pos 56512 CRC32 0xb604d547 	Anonymous_GTID	last_committed=107	sequence_number=108	rbr_only=yes	original_committed_timestamp=1795452235219782	immediate_commit_timestamp=1795452235219782	transaction_length=423
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235219782 (2026-11-23 23:43:55.219782 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235219782 (2026-11-23 23:43:55.219782 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235219782*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 56512
#261123 23:43:55 server id 1  end_log_pos 56601 CRC32 0x232d254d 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 56601
#261123 23:43:55 server id 1  end_log_pos 56694 CRC32 0xb272ef8b 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 56694
#261123 23:43:55 server id 1  end_log_pos 56825 CRC32 0xfb673566 	Delete_rows: table id 107 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`profiles`
### WHERE
###   @1='11e14772-e75d-11f1-b4f8-00155d5ec5f8'
###   @2='dddddddd-0000-4000-8000-0000000000d1'
###   @3='Planoutsider'
###   @4=NULL
###   @5=NULL
###   @6=NULL
###   @7=NULL
###   @8=NULL
###   @9='2026-11-23 23:43:54'
# at 56825
#261123 23:43:55 server id 1  end_log_pos 56856 CRC32 0xcd6fbb7d 	Xid = 2375
COMMIT/*!*/;
# at 56856
#261123 23:43:55 server id 1  end_log_pos 56935 CRC32 0xae7a1933 	Anonymous_GTID	last_committed=108	sequence_number=109	rbr_only=yes	original_committed_timestamp=1795452235222648	immediate_commit_timestamp=1795452235222648	transaction_length=493
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795452235222648 (2026-11-23 23:43:55.222648 SE Asia Standard Time)
# immediate_commit_timestamp=1795452235222648 (2026-11-23 23:43:55.222648 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795452235222648*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 56935
#261123 23:43:55 server id 1  end_log_pos 57026 CRC32 0x81e9fb83 	Query	thread_id=56	exec_time=0	error_code=0
SET TIMESTAMP=1795452235/*!*/;
BEGIN
/*!*/;
# at 57026
#261123 23:43:55 server id 1  end_log_pos 57130 CRC32 0x5f03e999 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 57130
#261123 23:43:55 server id 1  end_log_pos 57318 CRC32 0x0bf666fa 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`users`
### WHERE
###   @1='dddddddd-0000-4000-8000-0000000000d1'
###   @2='planoutsider'
###   @3='$2y$10$L8P61OL4LvZqEux8zPSBBOmiKGhuFjxn2M2q0rb1jMvZY/gjbnG/O'
###   @4='planoutsider@test.local'
###   @5=NULL
###   @6=1
###   @7=1
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
###   @12='2026-11-23 23:43:54'
###   @13=0
###   @14=NULL
###   @15=NULL
# at 57318
#261123 23:43:55 server id 1  end_log_pos 57349 CRC32 0x7abd0304 	Xid = 2378
COMMIT/*!*/;
# at 57349
#261124  0:14:51 server id 1  end_log_pos 57428 CRC32 0x528e7b7a 	Anonymous_GTID	last_committed=109	sequence_number=110	rbr_only=yes	original_committed_timestamp=1795454091547061	immediate_commit_timestamp=1795454091547061	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454091547061 (2026-11-24 00:14:51.547061 SE Asia Standard Time)
# immediate_commit_timestamp=1795454091547061 (2026-11-24 00:14:51.547061 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454091547061*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 57428
#261124  0:14:51 server id 1  end_log_pos 57525 CRC32 0x48e0bd24 	Query	thread_id=81	exec_time=0	error_code=0
SET TIMESTAMP=1795454091/*!*/;
BEGIN
/*!*/;
# at 57525
#261124  0:14:51 server id 1  end_log_pos 57605 CRC32 0x3b5cfda0 	Table_map: `db_stack_underflow`.`revoked_tokens` mapped to number 127
# at 57605
#261124  0:14:51 server id 1  end_log_pos 57716 CRC32 0x6b09a62f 	Write_rows: table id 127 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`revoked_tokens`
### SET
###   @1='5f0549c4ee419f87d9733a14b99763ccf425213388b3a2b05dd875f80380ed66'
###   @2='2026-11-24 16:14:13'
###   @3=1795454091
# at 57716
#261124  0:14:51 server id 1  end_log_pos 57747 CRC32 0x11d333f0 	Xid = 2429
COMMIT/*!*/;
# at 57747
#261124  0:14:51 server id 1  end_log_pos 57826 CRC32 0x1f51531f 	Anonymous_GTID	last_committed=110	sequence_number=111	rbr_only=yes	original_committed_timestamp=1795454091552391	immediate_commit_timestamp=1795454091552391	transaction_length=474
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454091552391 (2026-11-24 00:14:51.552391 SE Asia Standard Time)
# immediate_commit_timestamp=1795454091552391 (2026-11-24 00:14:51.552391 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454091552391*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 57826
#261124  0:14:51 server id 1  end_log_pos 57923 CRC32 0x10bcae07 	Query	thread_id=81	exec_time=0	error_code=0
SET TIMESTAMP=1795454091/*!*/;
BEGIN
/*!*/;
# at 57923
#261124  0:14:51 server id 1  end_log_pos 58003 CRC32 0x52b7edc7 	Table_map: `db_stack_underflow`.`revoked_tokens` mapped to number 127
# at 58003
#261124  0:14:51 server id 1  end_log_pos 58190 CRC32 0xaf2b6cbf 	Delete_rows: table id 127 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`revoked_tokens`
### WHERE
###   @1='327451a9b97a183f8c9c52abe2b9b7b03eb2b21943b4fc26ae0ab9cd631be582'
###   @2='2026-11-21 17:25:21'
###   @3=1795252453
### DELETE FROM `db_stack_underflow`.`revoked_tokens`
### WHERE
###   @1='6f88253570bb0eeff7bcc6647ac46f9367acbe6a6a8388f4529ee96bdf1b5376'
###   @2='2026-11-23 14:36:24'
###   @3=1795161079
# at 58190
#261124  0:14:51 server id 1  end_log_pos 58221 CRC32 0x912d88e1 	Xid = 2431
COMMIT/*!*/;
# at 58221
#261124  0:15:57 server id 1  end_log_pos 58300 CRC32 0xc55641fe 	Anonymous_GTID	last_committed=111	sequence_number=112	rbr_only=yes	original_committed_timestamp=1795454157298014	immediate_commit_timestamp=1795454157298014	transaction_length=2958
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454157298014 (2026-11-24 00:15:57.298014 SE Asia Standard Time)
# immediate_commit_timestamp=1795454157298014 (2026-11-24 00:15:57.298014 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454157298014*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 58300
#261124  0:15:57 server id 1  end_log_pos 58391 CRC32 0x58a66b7f 	Query	thread_id=109	exec_time=0	error_code=0
SET TIMESTAMP=1795454157/*!*/;
BEGIN
/*!*/;
# at 58391
#261124  0:15:57 server id 1  end_log_pos 58508 CRC32 0xc38e042e 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 58508
#261124  0:15:57 server id 1  end_log_pos 58655 CRC32 0x24cb7258 	Write_rows: table id 98 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='test'
###   @4='qwerty'
###   @5=1
###   @6=4
###   @7='2026:11:30'
###   @8=NULL
###   @9=1
###   @10=1795454157
###   @11=1795454157
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
# at 58655
#261124  0:15:57 server id 1  end_log_pos 58738 CRC32 0x528dd7a4 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 100
# at 58738
#261124  0:15:57 server id 1  end_log_pos 58889 CRC32 0xe19ae5f9 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='e50a90bc-e899-4480-9e0b-32eb1414fdb8'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='cefbbbb3-de36-11f1-8454-00155d5ec5f8'
###   @4=1795454157
# at 58889
#261124  0:15:57 server id 1  end_log_pos 58972 CRC32 0xce61241b 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 100
# at 58972
#261124  0:15:57 server id 1  end_log_pos 59123 CRC32 0xfb39aa13 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='6cd2ba83-8ea1-4867-b809-066c45829a78'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='cefe12f5-de36-11f1-8454-00155d5ec5f8'
###   @4=1795454157
# at 59123
#261124  0:15:57 server id 1  end_log_pos 59206 CRC32 0xba3a8a8e 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 100
# at 59206
#261124  0:15:57 server id 1  end_log_pos 59357 CRC32 0x864dc68c 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='4c9b32c5-7370-4cbf-8a45-6ab3c1673210'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='cefdabb0-de36-11f1-8454-00155d5ec5f8'
###   @4=1795454157
# at 59357
#261124  0:15:57 server id 1  end_log_pos 59440 CRC32 0x3e780b08 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 100
# at 59440
#261124  0:15:57 server id 1  end_log_pos 59591 CRC32 0xaaaeb46f 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='ac06db8d-57c0-4b54-8d6a-d68f2a9c4ba6'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='cefeb84b-de36-11f1-8454-00155d5ec5f8'
###   @4=1795454157
# at 59591
#261124  0:15:57 server id 1  end_log_pos 59674 CRC32 0x84e6e907 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 100
# at 59674
#261124  0:15:57 server id 1  end_log_pos 59825 CRC32 0xc1c56a48 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='68784c65-9bff-4fc7-b412-be34be63008c'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='cefc9224-de36-11f1-8454-00155d5ec5f8'
###   @4=1795454157
# at 59825
#261124  0:15:57 server id 1  end_log_pos 59908 CRC32 0xd6cf5622 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 100
# at 59908
#261124  0:15:57 server id 1  end_log_pos 60059 CRC32 0x9ca695a3 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='f722e3b0-346f-487c-a3ef-eddfe5f56550'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='cefd004a-de36-11f1-8454-00155d5ec5f8'
###   @4=1795454157
# at 60059
#261124  0:15:57 server id 1  end_log_pos 60142 CRC32 0x614cd821 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 100
# at 60142
#261124  0:15:57 server id 1  end_log_pos 60293 CRC32 0x7f631c9d 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='7f1f12bb-19b8-4608-b93c-382a528dbbd4'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='cefd5728-de36-11f1-8454-00155d5ec5f8'
###   @4=1795454157
# at 60293
#261124  0:15:57 server id 1  end_log_pos 60372 CRC32 0x883263ea 	Table_map: `db_stack_underflow`.`circle` mapped to number 101
# at 60372
#261124  0:15:57 server id 1  end_log_pos 60493 CRC32 0x3a3ffcff 	Write_rows: table id 101 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='5ba69810-c8b7-4147-be00-2bed3c5c278b'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='test'
###   @4=NULL
###   @5='2026-11-24 00:15:57'
# at 60493
#261124  0:15:57 server id 1  end_log_pos 60571 CRC32 0x8b4221ec 	Table_map: `db_stack_underflow`.`zone` mapped to number 103
# at 60571
#261124  0:15:57 server id 1  end_log_pos 60702 CRC32 0xac72cb43 	Write_rows: table id 103 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`zone`
### SET
###   @1='13a0f339-2cba-4da9-a8c9-7ff66a0fe62c'
###   @2='5ba69810-c8b7-4147-be00-2bed3c5c278b'
###   @3='announcements'
###   @4=0
###   @5='2026-11-24 00:15:57'
# at 60702
#261124  0:15:57 server id 1  end_log_pos 60780 CRC32 0xc2c376b6 	Table_map: `db_stack_underflow`.`zone` mapped to number 103
# at 60780
#261124  0:15:57 server id 1  end_log_pos 60905 CRC32 0xb930bf19 	Write_rows: table id 103 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`zone`
### SET
###   @1='090007bd-935b-4b4b-9a93-4af7180eb2f2'
###   @2='5ba69810-c8b7-4147-be00-2bed3c5c278b'
###   @3='general'
###   @4=1
###   @5='2026-11-24 00:15:57'
# at 60905
#261124  0:15:57 server id 1  end_log_pos 60996 CRC32 0x31b35835 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 60996
#261124  0:15:57 server id 1  end_log_pos 61148 CRC32 0x9f9c7edc 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`user_collaboration`
### SET
###   @1='0e23af7d-ea2c-46c4-9c55-8527ce2e25ea'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=1795454157
# at 61148
#261124  0:15:57 server id 1  end_log_pos 61179 CRC32 0x714410b5 	Xid = 2809
COMMIT/*!*/;
# at 61179
#261124  0:15:57 server id 1  end_log_pos 61258 CRC32 0x62c9f06f 	Anonymous_GTID	last_committed=112	sequence_number=113	rbr_only=yes	original_committed_timestamp=1795454157304812	immediate_commit_timestamp=1795454157304812	transaction_length=434
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454157304812 (2026-11-24 00:15:57.304812 SE Asia Standard Time)
# immediate_commit_timestamp=1795454157304812 (2026-11-24 00:15:57.304812 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454157304812*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 61258
#261124  0:15:57 server id 1  end_log_pos 61349 CRC32 0x0cc6f421 	Query	thread_id=109	exec_time=0	error_code=0
SET TIMESTAMP=1795454157/*!*/;
BEGIN
/*!*/;
# at 61349
#261124  0:15:57 server id 1  end_log_pos 61458 CRC32 0x89733f4f 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 61458
#261124  0:15:57 server id 1  end_log_pos 61582 CRC32 0x81a174bf 	Write_rows: table id 128 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`ai_moderation_jobs`
### SET
###   @1='02bc392c-ae41-4afb-b49d-a714957b9a24'
###   @2=3
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=1
###   @8=0
###   @9=NULL
###   @10=NULL
###   @11=1795454157
###   @12=NULL
# at 61582
#261124  0:15:57 server id 1  end_log_pos 61613 CRC32 0xce8940bf 	Xid = 2858
COMMIT/*!*/;
# at 61613
#261124  0:15:57 server id 1  end_log_pos 61692 CRC32 0xcd1a774d 	Anonymous_GTID	last_committed=113	sequence_number=114	rbr_only=yes	original_committed_timestamp=1795454157441210	immediate_commit_timestamp=1795454157441210	transaction_length=533
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454157441210 (2026-11-24 00:15:57.441210 SE Asia Standard Time)
# immediate_commit_timestamp=1795454157441210 (2026-11-24 00:15:57.441210 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454157441210*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 61692
#261124  0:15:57 server id 1  end_log_pos 61792 CRC32 0x1dec73dc 	Query	thread_id=110	exec_time=0	error_code=0
SET TIMESTAMP=1795454157/*!*/;
BEGIN
/*!*/;
# at 61792
#261124  0:15:57 server id 1  end_log_pos 61901 CRC32 0xdeecfd90 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 61901
#261124  0:15:57 server id 1  end_log_pos 62115 CRC32 0x9de534b9 	Update_rows: table id 128 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`ai_moderation_jobs`
### WHERE
###   @1='02bc392c-ae41-4afb-b49d-a714957b9a24'
###   @2=3
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=1
###   @8=0
###   @9=NULL
###   @10=NULL
###   @11=1795454157
###   @12=NULL
### SET
###   @1='02bc392c-ae41-4afb-b49d-a714957b9a24'
###   @2=3
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=2
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795454157
###   @12=NULL
# at 62115
#261124  0:15:57 server id 1  end_log_pos 62146 CRC32 0xdbc2e4b5 	Xid = 2866
COMMIT/*!*/;
# at 62146
#261124  0:15:58 server id 1  end_log_pos 62225 CRC32 0x453afe7a 	Anonymous_GTID	last_committed=114	sequence_number=115	rbr_only=yes	original_committed_timestamp=1795454158548280	immediate_commit_timestamp=1795454158548280	transaction_length=842
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454158548280 (2026-11-24 00:15:58.548280 SE Asia Standard Time)
# immediate_commit_timestamp=1795454158548280 (2026-11-24 00:15:58.548280 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454158548280*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 62225
#261124  0:15:58 server id 1  end_log_pos 62314 CRC32 0x12947297 	Query	thread_id=110	exec_time=0	error_code=0
SET TIMESTAMP=1795454158/*!*/;
BEGIN
/*!*/;
# at 62314
#261124  0:15:58 server id 1  end_log_pos 62440 CRC32 0xed8fb9be 	Table_map: `db_stack_underflow`.`ai_moderation_verdicts` mapped to number 130
# at 62440
#261124  0:15:58 server id 1  end_log_pos 62957 CRC32 0x75107c8b 	Write_rows: table id 130 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`ai_moderation_verdicts`
### SET
###   @1='3ed3d922-43e8-418f-88b1-5b0de9935e9c'
###   @2='02bc392c-ae41-4afb-b49d-a714957b9a24'
###   @3=3
###   @4='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @5='mistralai/mistral-medium-3.5'
###   @6='v7'
###   @7='{"judol": 0, "miras": 0, "alasan": "No violations detected in the content.", "seksual": 0, "berbahaya": 0, "kekerasan": 0, "kata_kasar": 0}'
###   @8=3
###   @9='No violations detected in the content.'
###   @10=NULL
###   @11=1095
###   @12='[{"model": "mistralai/mistral-medium-3.5", "usage": {"total_tokens": 1124, "prompt_tokens": 1064, "completion_tokens": 60}}]'
###   @13=1795454158
###   @14=1
###   @15=NULL
###   @16=NULL
# at 62957
#261124  0:15:58 server id 1  end_log_pos 62988 CRC32 0x072b76fa 	Xid = 2885
COMMIT/*!*/;
# at 62988
#261124  0:15:58 server id 1  end_log_pos 63067 CRC32 0x00b4dfd1 	Anonymous_GTID	last_committed=115	sequence_number=116	rbr_only=yes	original_committed_timestamp=1795454158552199	immediate_commit_timestamp=1795454158552199	transaction_length=546
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454158552199 (2026-11-24 00:15:58.552199 SE Asia Standard Time)
# immediate_commit_timestamp=1795454158552199 (2026-11-24 00:15:58.552199 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454158552199*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 63067
#261124  0:15:58 server id 1  end_log_pos 63175 CRC32 0x0dc4ebc6 	Query	thread_id=110	exec_time=0	error_code=0
SET TIMESTAMP=1795454158/*!*/;
BEGIN
/*!*/;
# at 63175
#261124  0:15:58 server id 1  end_log_pos 63284 CRC32 0x134de741 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 63284
#261124  0:15:58 server id 1  end_log_pos 63503 CRC32 0x8bd8afdf 	Update_rows: table id 128 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`ai_moderation_jobs`
### WHERE
###   @1='02bc392c-ae41-4afb-b49d-a714957b9a24'
###   @2=3
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=2
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795454157
###   @12=NULL
### SET
###   @1='02bc392c-ae41-4afb-b49d-a714957b9a24'
###   @2=3
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=3
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795454157
###   @12='2026-11-24 00:15:58'
# at 63503
#261124  0:15:58 server id 1  end_log_pos 63534 CRC32 0x4ac2d3ee 	Xid = 2888
COMMIT/*!*/;
# at 63534
#261124  0:16:41 server id 1  end_log_pos 63613 CRC32 0xf04491bf 	Anonymous_GTID	last_committed=116	sequence_number=117	rbr_only=yes	original_committed_timestamp=1795454201314224	immediate_commit_timestamp=1795454201314224	transaction_length=587
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454201314224 (2026-11-24 00:16:41.314224 SE Asia Standard Time)
# immediate_commit_timestamp=1795454201314224 (2026-11-24 00:16:41.314224 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454201314224*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 63613
#261124  0:16:41 server id 1  end_log_pos 63713 CRC32 0xbb8510b1 	Query	thread_id=158	exec_time=0	error_code=0
SET TIMESTAMP=1795454201/*!*/;
BEGIN
/*!*/;
# at 63713
#261124  0:16:41 server id 1  end_log_pos 63830 CRC32 0x06cb7cb9 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 63830
#261124  0:16:41 server id 1  end_log_pos 64090 CRC32 0xa4b1238a 	Update_rows: table id 98 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='test'
###   @4='qwerty'
###   @5=1
###   @6=4
###   @7='2026:11:30'
###   @8=NULL
###   @9=1
###   @10=1795454157
###   @11=1795454157
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=0
### SET
###   @1='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='test'
###   @4='qwerty'
###   @5=1
###   @6=4
###   @7='2026:11:30'
###   @8=NULL
###   @9=1
###   @10=1795454157
###   @11=1795454201
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 64090
#261124  0:16:41 server id 1  end_log_pos 64121 CRC32 0xc8319909 	Xid = 4021
COMMIT/*!*/;
# at 64121
#261124  0:17:07 server id 1  end_log_pos 64200 CRC32 0x6dadbc4d 	Anonymous_GTID	last_committed=117	sequence_number=118	rbr_only=yes	original_committed_timestamp=1795454227999268	immediate_commit_timestamp=1795454227999268	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454227999268 (2026-11-24 00:17:07.999268 SE Asia Standard Time)
# immediate_commit_timestamp=1795454227999268 (2026-11-24 00:17:07.999268 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454227999268*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64200
#261124  0:17:07 server id 1  end_log_pos 64299 CRC32 0x84eee086 	Query	thread_id=162	exec_time=0	error_code=0
SET TIMESTAMP=1795454227/*!*/;
BEGIN
/*!*/;
# at 64299
#261124  0:17:07 server id 1  end_log_pos 64396 CRC32 0x9cc60cc0 	Table_map: `db_stack_underflow`.`collab_planner_sections` mapped to number 95
# at 64396
#261124  0:17:07 server id 1  end_log_pos 64520 CRC32 0x88de98ad 	Write_rows: table id 95 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_planner_sections`
### SET
###   @1='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='vk,'
###   @4=0
###   @5='2026-11-24 00:17:07'
# at 64520
#261124  0:17:07 server id 1  end_log_pos 64551 CRC32 0x5de6707f 	Xid = 4140
COMMIT/*!*/;
# at 64551
#261124  0:17:21 server id 1  end_log_pos 64630 CRC32 0x822978ee 	Anonymous_GTID	last_committed=118	sequence_number=119	rbr_only=yes	original_committed_timestamp=1795454241946926	immediate_commit_timestamp=1795454241946926	transaction_length=561
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795454241946926 (2026-11-24 00:17:21.946926 SE Asia Standard Time)
# immediate_commit_timestamp=1795454241946926 (2026-11-24 00:17:21.946926 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795454241946926*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64630
#261124  0:17:21 server id 1  end_log_pos 64729 CRC32 0xd94c6e9d 	Query	thread_id=164	exec_time=0	error_code=0
SET TIMESTAMP=1795454241/*!*/;
BEGIN
/*!*/;
# at 64729
#261124  0:17:21 server id 1  end_log_pos 64839 CRC32 0x02578763 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 64839
#261124  0:17:21 server id 1  end_log_pos 65081 CRC32 0x81620684 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_tasks`
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:26'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14=NULL
###   @15=NULL
# at 65081
#261124  0:17:21 server id 1  end_log_pos 65112 CRC32 0xf4ade117 	Xid = 4213
COMMIT/*!*/;
# at 65112
#261124  2:23:08 server id 1  end_log_pos 65191 CRC32 0x4af76b13 	Anonymous_GTID	last_committed=119	sequence_number=120	rbr_only=yes	original_committed_timestamp=1795461788112795	immediate_commit_timestamp=1795461788112795	transaction_length=783
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461788112795 (2026-11-24 02:23:08.112795 SE Asia Standard Time)
# immediate_commit_timestamp=1795461788112795 (2026-11-24 02:23:08.112795 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461788112795*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 65191
#261124  2:23:08 server id 1  end_log_pos 65299 CRC32 0xb47b18f2 	Query	thread_id=547	exec_time=0	error_code=0
SET TIMESTAMP=1795461788/*!*/;
BEGIN
/*!*/;
# at 65299
#261124  2:23:08 server id 1  end_log_pos 65409 CRC32 0xc42d6eb4 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 65409
#261124  2:23:08 server id 1  end_log_pos 65864 CRC32 0xa165fee3 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:26'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14=NULL
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:27'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:08'
###   @15=NULL
# at 65864
#261124  2:23:08 server id 1  end_log_pos 65895 CRC32 0xf7f48508 	Xid = 8445
COMMIT/*!*/;
# at 65895
#261124  2:23:11 server id 1  end_log_pos 65974 CRC32 0x2db6c749 	Anonymous_GTID	last_committed=120	sequence_number=121	rbr_only=yes	original_committed_timestamp=1795461791529312	immediate_commit_timestamp=1795461791529312	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461791529312 (2026-11-24 02:23:11.529312 SE Asia Standard Time)
# immediate_commit_timestamp=1795461791529312 (2026-11-24 02:23:11.529312 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461791529312*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 65974
#261124  2:23:11 server id 1  end_log_pos 66082 CRC32 0x58d66cbe 	Query	thread_id=548	exec_time=0	error_code=0
SET TIMESTAMP=1795461791/*!*/;
BEGIN
/*!*/;
# at 66082
#261124  2:23:11 server id 1  end_log_pos 66192 CRC32 0x01f5ea55 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 66192
#261124  2:23:11 server id 1  end_log_pos 66652 CRC32 0x93bd23bc 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:27'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:08'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:28'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:11'
###   @15=NULL
# at 66652
#261124  2:23:11 server id 1  end_log_pos 66683 CRC32 0xe808d767 	Xid = 8486
COMMIT/*!*/;
# at 66683
#261124  2:23:12 server id 1  end_log_pos 66762 CRC32 0x16063ac4 	Anonymous_GTID	last_committed=121	sequence_number=122	rbr_only=yes	original_committed_timestamp=1795461792409530	immediate_commit_timestamp=1795461792409530	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461792409530 (2026-11-24 02:23:12.409530 SE Asia Standard Time)
# immediate_commit_timestamp=1795461792409530 (2026-11-24 02:23:12.409530 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461792409530*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 66762
#261124  2:23:12 server id 1  end_log_pos 66870 CRC32 0x56504dda 	Query	thread_id=549	exec_time=0	error_code=0
SET TIMESTAMP=1795461792/*!*/;
BEGIN
/*!*/;
# at 66870
#261124  2:23:12 server id 1  end_log_pos 66980 CRC32 0xd89d02f4 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 66980
#261124  2:23:12 server id 1  end_log_pos 67440 CRC32 0x4caf8dc7 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:28'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:11'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:29'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:12'
###   @15=NULL
# at 67440
#261124  2:23:12 server id 1  end_log_pos 67471 CRC32 0x181cbe76 	Xid = 8527
COMMIT/*!*/;
# at 67471
#261124  2:23:13 server id 1  end_log_pos 67550 CRC32 0x5cb6e4f0 	Anonymous_GTID	last_committed=122	sequence_number=123	rbr_only=yes	original_committed_timestamp=1795461793145972	immediate_commit_timestamp=1795461793145972	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461793145972 (2026-11-24 02:23:13.145972 SE Asia Standard Time)
# immediate_commit_timestamp=1795461793145972 (2026-11-24 02:23:13.145972 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461793145972*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 67550
#261124  2:23:13 server id 1  end_log_pos 67658 CRC32 0x45d3c7a5 	Query	thread_id=550	exec_time=0	error_code=0
SET TIMESTAMP=1795461793/*!*/;
BEGIN
/*!*/;
# at 67658
#261124  2:23:13 server id 1  end_log_pos 67768 CRC32 0x1b96f15f 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 67768
#261124  2:23:13 server id 1  end_log_pos 68228 CRC32 0x1a5d38ec 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:29'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:12'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:30'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:13'
###   @15=NULL
# at 68228
#261124  2:23:13 server id 1  end_log_pos 68259 CRC32 0x592576d8 	Xid = 8568
COMMIT/*!*/;
# at 68259
#261124  2:23:13 server id 1  end_log_pos 68338 CRC32 0x5a9a98c3 	Anonymous_GTID	last_committed=123	sequence_number=124	rbr_only=yes	original_committed_timestamp=1795461793559580	immediate_commit_timestamp=1795461793559580	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461793559580 (2026-11-24 02:23:13.559580 SE Asia Standard Time)
# immediate_commit_timestamp=1795461793559580 (2026-11-24 02:23:13.559580 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461793559580*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 68338
#261124  2:23:13 server id 1  end_log_pos 68446 CRC32 0xb4206765 	Query	thread_id=551	exec_time=0	error_code=0
SET TIMESTAMP=1795461793/*!*/;
BEGIN
/*!*/;
# at 68446
#261124  2:23:13 server id 1  end_log_pos 68556 CRC32 0xe0f0e58c 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 68556
#261124  2:23:13 server id 1  end_log_pos 69016 CRC32 0x3d9fe55d 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:11:30'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:13'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:01'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:13'
###   @15=NULL
# at 69016
#261124  2:23:13 server id 1  end_log_pos 69047 CRC32 0x421aaec0 	Xid = 8609
COMMIT/*!*/;
# at 69047
#261124  2:23:13 server id 1  end_log_pos 69126 CRC32 0x684cc957 	Anonymous_GTID	last_committed=124	sequence_number=125	rbr_only=yes	original_committed_timestamp=1795461793877150	immediate_commit_timestamp=1795461793877150	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461793877150 (2026-11-24 02:23:13.877150 SE Asia Standard Time)
# immediate_commit_timestamp=1795461793877150 (2026-11-24 02:23:13.877150 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461793877150*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 69126
#261124  2:23:13 server id 1  end_log_pos 69234 CRC32 0xbcc19703 	Query	thread_id=552	exec_time=0	error_code=0
SET TIMESTAMP=1795461793/*!*/;
BEGIN
/*!*/;
# at 69234
#261124  2:23:13 server id 1  end_log_pos 69344 CRC32 0xf6459af9 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 69344
#261124  2:23:13 server id 1  end_log_pos 69804 CRC32 0xbfc229bc 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:01'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:13'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:02'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:13'
###   @15=NULL
# at 69804
#261124  2:23:13 server id 1  end_log_pos 69835 CRC32 0xfc2af6e1 	Xid = 8650
COMMIT/*!*/;
# at 69835
#261124  2:23:14 server id 1  end_log_pos 69914 CRC32 0x0b0c5fa5 	Anonymous_GTID	last_committed=125	sequence_number=126	rbr_only=yes	original_committed_timestamp=1795461794154362	immediate_commit_timestamp=1795461794154362	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461794154362 (2026-11-24 02:23:14.154362 SE Asia Standard Time)
# immediate_commit_timestamp=1795461794154362 (2026-11-24 02:23:14.154362 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461794154362*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 69914
#261124  2:23:14 server id 1  end_log_pos 70022 CRC32 0x7ffd53e9 	Query	thread_id=553	exec_time=0	error_code=0
SET TIMESTAMP=1795461794/*!*/;
BEGIN
/*!*/;
# at 70022
#261124  2:23:14 server id 1  end_log_pos 70132 CRC32 0xcd224734 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 70132
#261124  2:23:14 server id 1  end_log_pos 70592 CRC32 0xf90d1e8e 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:02'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:13'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:03'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:14'
###   @15=NULL
# at 70592
#261124  2:23:14 server id 1  end_log_pos 70623 CRC32 0x17e84ccd 	Xid = 8691
COMMIT/*!*/;
# at 70623
#261124  2:23:14 server id 1  end_log_pos 70702 CRC32 0x797a8908 	Anonymous_GTID	last_committed=126	sequence_number=127	rbr_only=yes	original_committed_timestamp=1795461794692067	immediate_commit_timestamp=1795461794692067	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461794692067 (2026-11-24 02:23:14.692067 SE Asia Standard Time)
# immediate_commit_timestamp=1795461794692067 (2026-11-24 02:23:14.692067 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461794692067*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 70702
#261124  2:23:14 server id 1  end_log_pos 70810 CRC32 0x0af2b07f 	Query	thread_id=554	exec_time=0	error_code=0
SET TIMESTAMP=1795461794/*!*/;
BEGIN
/*!*/;
# at 70810
#261124  2:23:14 server id 1  end_log_pos 70920 CRC32 0x4054f2c3 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 70920
#261124  2:23:14 server id 1  end_log_pos 71380 CRC32 0x4d82e175 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:03'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:14'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:04'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:14'
###   @15=NULL
# at 71380
#261124  2:23:14 server id 1  end_log_pos 71411 CRC32 0x864e3b7b 	Xid = 8732
COMMIT/*!*/;
# at 71411
#261124  2:23:14 server id 1  end_log_pos 71490 CRC32 0x9b2045cb 	Anonymous_GTID	last_committed=127	sequence_number=128	rbr_only=yes	original_committed_timestamp=1795461794909048	immediate_commit_timestamp=1795461794909048	transaction_length=788
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461794909048 (2026-11-24 02:23:14.909048 SE Asia Standard Time)
# immediate_commit_timestamp=1795461794909048 (2026-11-24 02:23:14.909048 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461794909048*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 71490
#261124  2:23:14 server id 1  end_log_pos 71598 CRC32 0x476b1428 	Query	thread_id=555	exec_time=0	error_code=0
SET TIMESTAMP=1795461794/*!*/;
BEGIN
/*!*/;
# at 71598
#261124  2:23:14 server id 1  end_log_pos 71708 CRC32 0x100898cc 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 71708
#261124  2:23:14 server id 1  end_log_pos 72168 CRC32 0x999fc4d2 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:04'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:14'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:14'
###   @15=NULL
# at 72168
#261124  2:23:14 server id 1  end_log_pos 72199 CRC32 0x262db9d1 	Xid = 8773
COMMIT/*!*/;
# at 72199
#261124  2:23:17 server id 1  end_log_pos 72278 CRC32 0x286f6984 	Anonymous_GTID	last_committed=128	sequence_number=129	rbr_only=yes	original_committed_timestamp=1795461797107127	immediate_commit_timestamp=1795461797107127	transaction_length=830
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461797107127 (2026-11-24 02:23:17.107127 SE Asia Standard Time)
# immediate_commit_timestamp=1795461797107127 (2026-11-24 02:23:17.107127 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461797107127*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 72278
#261124  2:23:17 server id 1  end_log_pos 72386 CRC32 0xe2e4ef56 	Query	thread_id=556	exec_time=0	error_code=0
SET TIMESTAMP=1795461797/*!*/;
BEGIN
/*!*/;
# at 72386
#261124  2:23:17 server id 1  end_log_pos 72496 CRC32 0xee9de113 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 72496
#261124  2:23:17 server id 1  end_log_pos 72998 CRC32 0x655ecf4f 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:14'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11='2026-11-24 02:23:17'
###   @12='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:17'
###   @15=NULL
# at 72998
#261124  2:23:17 server id 1  end_log_pos 73029 CRC32 0x8d40b453 	Xid = 8814
COMMIT/*!*/;
# at 73029
#261124  2:23:18 server id 1  end_log_pos 73108 CRC32 0xaa24908c 	Anonymous_GTID	last_committed=129	sequence_number=130	rbr_only=yes	original_committed_timestamp=1795461798597139	immediate_commit_timestamp=1795461798597139	transaction_length=830
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461798597139 (2026-11-24 02:23:18.597139 SE Asia Standard Time)
# immediate_commit_timestamp=1795461798597139 (2026-11-24 02:23:18.597139 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461798597139*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 73108
#261124  2:23:18 server id 1  end_log_pos 73216 CRC32 0xb506dc19 	Query	thread_id=559	exec_time=0	error_code=0
SET TIMESTAMP=1795461798/*!*/;
BEGIN
/*!*/;
# at 73216
#261124  2:23:18 server id 1  end_log_pos 73326 CRC32 0x9d697100 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 73326
#261124  2:23:18 server id 1  end_log_pos 73828 CRC32 0x86a91e22 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11='2026-11-24 02:23:17'
###   @12='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:17'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:18'
###   @15=NULL
# at 73828
#261124  2:23:18 server id 1  end_log_pos 73859 CRC32 0xba650ea9 	Xid = 8874
COMMIT/*!*/;
# at 73859
#261124  2:23:19 server id 1  end_log_pos 73938 CRC32 0xdec76b76 	Anonymous_GTID	last_committed=130	sequence_number=131	rbr_only=yes	original_committed_timestamp=1795461799528324	immediate_commit_timestamp=1795461799528324	transaction_length=830
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461799528324 (2026-11-24 02:23:19.528324 SE Asia Standard Time)
# immediate_commit_timestamp=1795461799528324 (2026-11-24 02:23:19.528324 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461799528324*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 73938
#261124  2:23:19 server id 1  end_log_pos 74046 CRC32 0x79f7cf94 	Query	thread_id=562	exec_time=0	error_code=0
SET TIMESTAMP=1795461799/*!*/;
BEGIN
/*!*/;
# at 74046
#261124  2:23:19 server id 1  end_log_pos 74156 CRC32 0x9dbdf4d4 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 74156
#261124  2:23:19 server id 1  end_log_pos 74658 CRC32 0x3ea2a604 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:18'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11='2026-11-24 02:23:19'
###   @12='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:19'
###   @15=NULL
# at 74658
#261124  2:23:19 server id 1  end_log_pos 74689 CRC32 0xb7c69dd8 	Xid = 8934
COMMIT/*!*/;
# at 74689
#261124  2:23:21 server id 1  end_log_pos 74768 CRC32 0x435661a6 	Anonymous_GTID	last_committed=131	sequence_number=132	rbr_only=yes	original_committed_timestamp=1795461801857116	immediate_commit_timestamp=1795461801857116	transaction_length=830
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795461801857116 (2026-11-24 02:23:21.857116 SE Asia Standard Time)
# immediate_commit_timestamp=1795461801857116 (2026-11-24 02:23:21.857116 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795461801857116*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 74768
#261124  2:23:21 server id 1  end_log_pos 74876 CRC32 0x249d650e 	Query	thread_id=565	exec_time=0	error_code=0
SET TIMESTAMP=1795461801/*!*/;
BEGIN
/*!*/;
# at 74876
#261124  2:23:21 server id 1  end_log_pos 74986 CRC32 0x4b485633 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 74986
#261124  2:23:21 server id 1  end_log_pos 75488 CRC32 0xd21ef187 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11='2026-11-24 02:23:19'
###   @12='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:19'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:21'
###   @15=NULL
# at 75488
#261124  2:23:21 server id 1  end_log_pos 75519 CRC32 0xece4f6cb 	Xid = 8994
COMMIT/*!*/;
# at 75519
#261124  2:37:32 server id 1  end_log_pos 75598 CRC32 0x43f41a74 	Anonymous_GTID	last_committed=132	sequence_number=133	rbr_only=yes	original_committed_timestamp=1795462652670593	immediate_commit_timestamp=1795462652670593	transaction_length=830
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795462652670593 (2026-11-24 02:37:32.670593 SE Asia Standard Time)
# immediate_commit_timestamp=1795462652670593 (2026-11-24 02:37:32.670593 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795462652670593*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 75598
#261124  2:37:32 server id 1  end_log_pos 75706 CRC32 0x76bc0a8b 	Query	thread_id=614	exec_time=0	error_code=0
SET TIMESTAMP=1795462652/*!*/;
BEGIN
/*!*/;
# at 75706
#261124  2:37:32 server id 1  end_log_pos 75816 CRC32 0x8571a746 	Table_map: `db_stack_underflow`.`collab_tasks` mapped to number 94
# at 75816
#261124  2:37:32 server id 1  end_log_pos 76318 CRC32 0x0718392c 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collab_tasks`
### WHERE
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11=NULL
###   @12=NULL
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:23:21'
###   @15=NULL
### SET
###   @1='2d4fe6d6-ed21-40b8-a279-6fd09f725e61'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='c0825bc1-f3e7-4c8b-a326-6ab6140f7c16'
###   @4='xgcjh'
###   @5='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @6='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @7='2026:12:05'
###   @8=NULL
###   @9=NULL
###   @10=0
###   @11='2026-11-24 02:37:32'
###   @12='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @13='2026-11-24 00:17:21'
###   @14='2026-11-24 02:37:32'
###   @15=NULL
# at 76318
#261124  2:37:32 server id 1  end_log_pos 76349 CRC32 0x2063208e 	Xid = 9560
COMMIT/*!*/;
# at 76349
#261124  4:29:50 server id 1  end_log_pos 76428 CRC32 0xd2cac805 	Anonymous_GTID	last_committed=133	sequence_number=134	rbr_only=yes	original_committed_timestamp=1795469390308877	immediate_commit_timestamp=1795469390308877	transaction_length=904
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795469390308877 (2026-11-24 04:29:50.308877 SE Asia Standard Time)
# immediate_commit_timestamp=1795469390308877 (2026-11-24 04:29:50.308877 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795469390308877*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 76428
#261124  4:29:50 server id 1  end_log_pos 76526 CRC32 0xc0fe3b97 	Query	thread_id=1042	exec_time=0	error_code=0
SET TIMESTAMP=1795469390/*!*/;
BEGIN
/*!*/;
# at 76526
#261124  4:29:50 server id 1  end_log_pos 76619 CRC32 0x840b10b7 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 76619
#261124  4:29:50 server id 1  end_log_pos 77222 CRC32 0x29036d06 	Update_rows: table id 107 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`profiles`
### WHERE
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4='aku hidup'
###   @5='aku suka makan nasi\nbagaimna\nsuaguigs\n'
###   @6='https://res.cloudinary.com/dodiujfrn/image/upload/v1795253296/underflow/zhja7aorjvqpexljezgt.jpg'
###   @7='underflow/zhja7aorjvqpexljezgt'
###   @8='dark'
###   @9='2026-11-10 21:13:56'
### SET
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4='aku hidup'
###   @5='aku suka makan nasi\nbagaimna\nsuaguigs\n'
###   @6='https://res.cloudinary.com/dodiujfrn/image/upload/v1795253296/underflow/zhja7aorjvqpexljezgt.jpg'
###   @7='underflow/zhja7aorjvqpexljezgt'
###   @8='light'
###   @9='2026-11-10 21:13:56'
# at 77222
#261124  4:29:50 server id 1  end_log_pos 77253 CRC32 0xafe0a911 	Xid = 15176
COMMIT/*!*/;
# at 77253
#261124  4:43:11 server id 1  end_log_pos 77332 CRC32 0x1d203efd 	Anonymous_GTID	last_committed=134	sequence_number=135	rbr_only=yes	original_committed_timestamp=1795470191458303	immediate_commit_timestamp=1795470191458303	transaction_length=374
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795470191458303 (2026-11-24 04:43:11.458303 SE Asia Standard Time)
# immediate_commit_timestamp=1795470191458303 (2026-11-24 04:43:11.458303 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795470191458303*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 77332
#261124  4:43:11 server id 1  end_log_pos 77429 CRC32 0xaadaee9c 	Query	thread_id=1141	exec_time=0	error_code=0
SET TIMESTAMP=1795470191/*!*/;
BEGIN
/*!*/;
# at 77429
#261124  4:43:11 server id 1  end_log_pos 77510 CRC32 0xeaf6d851 	Table_map: `db_stack_underflow`.`upload_grants` mapped to number 116
# at 77510
#261124  4:43:11 server id 1  end_log_pos 77596 CRC32 0xdaaaf6bc 	Write_rows: table id 116 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`upload_grants`
### SET
###   @1=88
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='2026-11-24 04:43:11'
# at 77596
#261124  4:43:11 server id 1  end_log_pos 77627 CRC32 0x2ea5f6af 	Xid = 17145
COMMIT/*!*/;
# at 77627
#261124  4:43:16 server id 1  end_log_pos 77706 CRC32 0x392afa52 	Anonymous_GTID	last_committed=135	sequence_number=136	rbr_only=yes	original_committed_timestamp=1795470196451321	immediate_commit_timestamp=1795470196451321	transaction_length=595
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795470196451321 (2026-11-24 04:43:16.451321 SE Asia Standard Time)
# immediate_commit_timestamp=1795470196451321 (2026-11-24 04:43:16.451321 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795470196451321*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 77706
#261124  4:43:16 server id 1  end_log_pos 77806 CRC32 0xf79c7358 	Query	thread_id=1143	exec_time=0	error_code=0
SET TIMESTAMP=1795470196/*!*/;
BEGIN
/*!*/;
# at 77806
#261124  4:43:16 server id 1  end_log_pos 77885 CRC32 0xf9aaa806 	Table_map: `db_stack_underflow`.`circle` mapped to number 101
# at 77885
#261124  4:43:16 server id 1  end_log_pos 78191 CRC32 0xc4133614 	Update_rows: table id 101 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`circle`
### WHERE
###   @1='5ba69810-c8b7-4147-be00-2bed3c5c278b'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='test'
###   @4=NULL
###   @5='2026-11-24 00:15:57'
### SET
###   @1='5ba69810-c8b7-4147-be00-2bed3c5c278b'
###   @2='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @3='test'
###   @4='https://res.cloudinary.com/dodiujfrn/image/upload/v1795470194/underflow/ciadt4haje1ia5qzlupd.jpg'
###   @5='2026-11-24 00:15:57'
# at 78191
#261124  4:43:16 server id 1  end_log_pos 78222 CRC32 0xe6d197cd 	Xid = 17206
COMMIT/*!*/;
# at 78222
#261124  5:33:35 server id 1  end_log_pos 78301 CRC32 0x7e3be1b9 	Anonymous_GTID	last_committed=136	sequence_number=137	rbr_only=yes	original_committed_timestamp=1795473215005098	immediate_commit_timestamp=1795473215005098	transaction_length=459
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795473215005098 (2026-11-24 05:33:35.005098 SE Asia Standard Time)
# immediate_commit_timestamp=1795473215005098 (2026-11-24 05:33:35.005098 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795473215005098*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 78301
#261124  5:33:34 server id 1  end_log_pos 78400 CRC32 0x07ff4606 	Query	thread_id=1305	exec_time=1	error_code=0
SET TIMESTAMP=1795473214/*!*/;
BEGIN
/*!*/;
# at 78400
#261124  5:33:34 server id 1  end_log_pos 78492 CRC32 0x13a682f0 	Table_map: `db_stack_underflow`.`zone_messages` mapped to number 105
# at 78492
#261124  5:33:34 server id 1  end_log_pos 78650 CRC32 0x20b578b8 	Write_rows: table id 105 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`zone_messages`
### SET
###   @1='a531f780-b2cb-4111-9693-687995756d77'
###   @2='13a0f339-2cba-4da9-a8c9-7ff66a0fe62c'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='test'
###   @5=NULL
###   @6='2026-11-24 05:33:34'
###   @7=NULL
###   @8=NULL
# at 78650
#261124  5:33:35 server id 1  end_log_pos 78681 CRC32 0x222327c2 	Xid = 20170
COMMIT/*!*/;
# at 78681
#261124  5:33:48 server id 1  end_log_pos 78760 CRC32 0x02ecede3 	Anonymous_GTID	last_committed=137	sequence_number=138	rbr_only=yes	original_committed_timestamp=1795473228509537	immediate_commit_timestamp=1795473228509537	transaction_length=487
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795473228509537 (2026-11-24 05:33:48.509537 SE Asia Standard Time)
# immediate_commit_timestamp=1795473228509537 (2026-11-24 05:33:48.509537 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795473228509537*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 78760
#261124  5:33:48 server id 1  end_log_pos 78859 CRC32 0x2559c54d 	Query	thread_id=1309	exec_time=0	error_code=0
SET TIMESTAMP=1795473228/*!*/;
BEGIN
/*!*/;
# at 78859
#261124  5:33:48 server id 1  end_log_pos 78951 CRC32 0xd52254b4 	Table_map: `db_stack_underflow`.`zone_messages` mapped to number 105
# at 78951
#261124  5:33:48 server id 1  end_log_pos 79137 CRC32 0xe74462a4 	Write_rows: table id 105 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`zone_messages`
### SET
###   @1='0137ec00-640b-49b0-af9f-b65da7c7fce9'
###   @2='13a0f339-2cba-4da9-a8c9-7ff66a0fe62c'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='hallo semuanya gimana kabar kamu'
###   @5=NULL
###   @6='2026-11-24 05:33:48'
###   @7=NULL
###   @8=NULL
# at 79137
#261124  5:33:48 server id 1  end_log_pos 79168 CRC32 0xfcd5ffc1 	Xid = 20315
COMMIT/*!*/;
# at 79168
#261124  5:33:53 server id 1  end_log_pos 79247 CRC32 0xf3e8898b 	Anonymous_GTID	last_committed=138	sequence_number=139	rbr_only=yes	original_committed_timestamp=1795473233575746	immediate_commit_timestamp=1795473233575746	transaction_length=466
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795473233575746 (2026-11-24 05:33:53.575746 SE Asia Standard Time)
# immediate_commit_timestamp=1795473233575746 (2026-11-24 05:33:53.575746 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795473233575746*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 79247
#261124  5:33:53 server id 1  end_log_pos 79346 CRC32 0xf1083649 	Query	thread_id=1311	exec_time=0	error_code=0
SET TIMESTAMP=1795473233/*!*/;
BEGIN
/*!*/;
# at 79346
#261124  5:33:53 server id 1  end_log_pos 79438 CRC32 0x9ee05921 	Table_map: `db_stack_underflow`.`zone_messages` mapped to number 105
# at 79438
#261124  5:33:53 server id 1  end_log_pos 79603 CRC32 0x10386fe1 	Write_rows: table id 105 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`zone_messages`
### SET
###   @1='d47f5788-7f60-4420-a703-97763b394bf9'
###   @2='13a0f339-2cba-4da9-a8c9-7ff66a0fe62c'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='untuk apa??'
###   @5=NULL
###   @6='2026-11-24 05:33:53'
###   @7=NULL
###   @8=NULL
# at 79603
#261124  5:33:53 server id 1  end_log_pos 79634 CRC32 0xadb949fa 	Xid = 20390
COMMIT/*!*/;
# at 79634
#261124  5:34:19 server id 1  end_log_pos 79713 CRC32 0xd3d62b68 	Anonymous_GTID	last_committed=139	sequence_number=140	rbr_only=yes	original_committed_timestamp=1795473259540897	immediate_commit_timestamp=1795473259540897	transaction_length=499
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795473259540897 (2026-11-24 05:34:19.540897 SE Asia Standard Time)
# immediate_commit_timestamp=1795473259540897 (2026-11-24 05:34:19.540897 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795473259540897*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 79713
#261124  5:34:19 server id 1  end_log_pos 79812 CRC32 0xc09eaf82 	Query	thread_id=1346	exec_time=0	error_code=0
SET TIMESTAMP=1795473259/*!*/;
BEGIN
/*!*/;
# at 79812
#261124  5:34:19 server id 1  end_log_pos 79904 CRC32 0x17d472d0 	Table_map: `db_stack_underflow`.`zone_messages` mapped to number 105
# at 79904
#261124  5:34:19 server id 1  end_log_pos 80102 CRC32 0xa891df00 	Write_rows: table id 105 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`zone_messages`
### SET
###   @1='1dff4ff5-2210-42c0-bc56-6148948e7c82'
###   @2='13a0f339-2cba-4da9-a8c9-7ff66a0fe62c'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='ini yaa'
###   @5='0137ec00-640b-49b0-af9f-b65da7c7fce9'
###   @6='2026-11-24 05:34:19'
###   @7=NULL
###   @8=NULL
# at 80102
#261124  5:34:19 server id 1  end_log_pos 80133 CRC32 0x230ccd4f 	Xid = 21728
COMMIT/*!*/;
# at 80133
#261124 19:40:10 server id 1  end_log_pos 80212 CRC32 0x52a25cc6 	Anonymous_GTID	last_committed=140	sequence_number=141	rbr_only=yes	original_committed_timestamp=1795524010155915	immediate_commit_timestamp=1795524010155915	transaction_length=400
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524010155915 (2026-11-24 19:40:10.155915 SE Asia Standard Time)
# immediate_commit_timestamp=1795524010155915 (2026-11-24 19:40:10.155915 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524010155915*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 80212
#261124 19:40:10 server id 1  end_log_pos 80301 CRC32 0x8ded9ef7 	Query	thread_id=1923	exec_time=0	error_code=0
SET TIMESTAMP=1795524010/*!*/;
BEGIN
/*!*/;
# at 80301
#261124 19:40:10 server id 1  end_log_pos 80380 CRC32 0x75ac1473 	Table_map: `db_stack_underflow`.`rate_limits` mapped to number 131
# at 80380
#261124 19:40:10 server id 1  end_log_pos 80502 CRC32 0xa802ffc0 	Write_rows: table id 131 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`rate_limits`
### SET
###   @1='login-u:95b2431f93260dd5e974022c9e7546f606149d8ac989a9f7a188a639234a039d'
###   @2=1
###   @3=1795524010
###   @4=0
# at 80502
#261124 19:40:10 server id 1  end_log_pos 80533 CRC32 0xf5193925 	Xid = 28449
COMMIT/*!*/;
# at 80533
#261124 19:40:10 server id 1  end_log_pos 80612 CRC32 0xae3087fa 	Anonymous_GTID	last_committed=141	sequence_number=142	rbr_only=yes	original_committed_timestamp=1795524010161398	immediate_commit_timestamp=1795524010161398	transaction_length=346
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524010161398 (2026-11-24 19:40:10.161398 SE Asia Standard Time)
# immediate_commit_timestamp=1795524010161398 (2026-11-24 19:40:10.161398 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524010161398*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 80612
#261124 19:40:10 server id 1  end_log_pos 80701 CRC32 0x6fe8d4dc 	Query	thread_id=1923	exec_time=0	error_code=0
SET TIMESTAMP=1795524010/*!*/;
BEGIN
/*!*/;
# at 80701
#261124 19:40:10 server id 1  end_log_pos 80780 CRC32 0x1ff372e2 	Table_map: `db_stack_underflow`.`rate_limits` mapped to number 131
# at 80780
#261124 19:40:10 server id 1  end_log_pos 80848 CRC32 0x6d595ccc 	Write_rows: table id 131 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`rate_limits`
### SET
###   @1='login-ip:127.0.0.1'
###   @2=1
###   @3=1795524010
###   @4=0
# at 80848
#261124 19:40:10 server id 1  end_log_pos 80879 CRC32 0xd6b880f9 	Xid = 28455
COMMIT/*!*/;
# at 80879
#261124 19:40:21 server id 1  end_log_pos 80958 CRC32 0xe7575b3a 	Anonymous_GTID	last_committed=142	sequence_number=143	rbr_only=yes	original_committed_timestamp=1795524021159380	immediate_commit_timestamp=1795524021159380	transaction_length=400
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524021159380 (2026-11-24 19:40:21.159380 SE Asia Standard Time)
# immediate_commit_timestamp=1795524021159380 (2026-11-24 19:40:21.159380 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524021159380*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 80958
#261124 19:40:21 server id 1  end_log_pos 81047 CRC32 0x759c42a3 	Query	thread_id=1924	exec_time=0	error_code=0
SET TIMESTAMP=1795524021/*!*/;
BEGIN
/*!*/;
# at 81047
#261124 19:40:21 server id 1  end_log_pos 81126 CRC32 0x4ba6afbd 	Table_map: `db_stack_underflow`.`rate_limits` mapped to number 131
# at 81126
#261124 19:40:21 server id 1  end_log_pos 81248 CRC32 0x6572845b 	Write_rows: table id 131 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`rate_limits`
### SET
###   @1='login-u:bb713a8ef037d885561560d6bcacea0ac34b158fca647641e75b77e972017fe9'
###   @2=1
###   @3=1795524021
###   @4=0
# at 81248
#261124 19:40:21 server id 1  end_log_pos 81279 CRC32 0x78249474 	Xid = 28472
COMMIT/*!*/;
# at 81279
#261124 19:40:21 server id 1  end_log_pos 81358 CRC32 0xf64464b6 	Anonymous_GTID	last_committed=143	sequence_number=144	rbr_only=yes	original_committed_timestamp=1795524021165679	immediate_commit_timestamp=1795524021165679	transaction_length=389
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524021165679 (2026-11-24 19:40:21.165679 SE Asia Standard Time)
# immediate_commit_timestamp=1795524021165679 (2026-11-24 19:40:21.165679 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524021165679*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 81358
#261124 19:40:21 server id 1  end_log_pos 81456 CRC32 0x53d5cec0 	Query	thread_id=1924	exec_time=0	error_code=0
SET TIMESTAMP=1795524021/*!*/;
BEGIN
/*!*/;
# at 81456
#261124 19:40:21 server id 1  end_log_pos 81535 CRC32 0xdf90c684 	Table_map: `db_stack_underflow`.`rate_limits` mapped to number 131
# at 81535
#261124 19:40:21 server id 1  end_log_pos 81637 CRC32 0x5936a689 	Update_rows: table id 131 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`rate_limits`
### WHERE
###   @1='login-ip:127.0.0.1'
###   @2=1
###   @3=1795524010
###   @4=0
### SET
###   @1='login-ip:127.0.0.1'
###   @2=2
###   @3=1795524010
###   @4=0
# at 81637
#261124 19:40:21 server id 1  end_log_pos 81668 CRC32 0x7b40a010 	Xid = 28478
COMMIT/*!*/;
# at 81668
#261124 19:40:25 server id 1  end_log_pos 81747 CRC32 0xf5230303 	Anonymous_GTID	last_committed=144	sequence_number=145	rbr_only=yes	original_committed_timestamp=1795524025181556	immediate_commit_timestamp=1795524025181556	transaction_length=400
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524025181556 (2026-11-24 19:40:25.181556 SE Asia Standard Time)
# immediate_commit_timestamp=1795524025181556 (2026-11-24 19:40:25.181556 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524025181556*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 81747
#261124 19:40:25 server id 1  end_log_pos 81836 CRC32 0x597a4440 	Query	thread_id=1925	exec_time=0	error_code=0
SET TIMESTAMP=1795524025/*!*/;
BEGIN
/*!*/;
# at 81836
#261124 19:40:25 server id 1  end_log_pos 81915 CRC32 0x0c54121d 	Table_map: `db_stack_underflow`.`rate_limits` mapped to number 131
# at 81915
#261124 19:40:25 server id 1  end_log_pos 82037 CRC32 0xe14bba63 	Delete_rows: table id 131 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`rate_limits`
### WHERE
###   @1='login-u:bb713a8ef037d885561560d6bcacea0ac34b158fca647641e75b77e972017fe9'
###   @2=1
###   @3=1795524021
###   @4=0
# at 82037
#261124 19:40:25 server id 1  end_log_pos 82068 CRC32 0x4eb3f10d 	Xid = 28492
COMMIT/*!*/;
# at 82068
#261124 19:41:19 server id 1  end_log_pos 82147 CRC32 0xeb835f91 	Anonymous_GTID	last_committed=145	sequence_number=146	rbr_only=yes	original_committed_timestamp=1795524079248567	immediate_commit_timestamp=1795524079248567	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524079248567 (2026-11-24 19:41:19.248567 SE Asia Standard Time)
# immediate_commit_timestamp=1795524079248567 (2026-11-24 19:41:19.248567 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524079248567*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 82147
#261124 19:41:19 server id 1  end_log_pos 82236 CRC32 0x5aebfde1 	Query	thread_id=1958	exec_time=0	error_code=0
SET TIMESTAMP=1795524079/*!*/;
BEGIN
/*!*/;
# at 82236
#261124 19:41:19 server id 1  end_log_pos 82316 CRC32 0xda33bfb2 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 112
# at 82316
#261124 19:41:19 server id 1  end_log_pos 82467 CRC32 0xb348d7d5 	Write_rows: table id 112 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='b12b998b-c4d1-4c62-950e-4df025d1db76'
###   @2='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4=1795524079
# at 82467
#261124 19:41:19 server id 1  end_log_pos 82498 CRC32 0xd6df8a2e 	Xid = 28996
COMMIT/*!*/;
# at 82498
#261124 19:41:19 server id 1  end_log_pos 82577 CRC32 0x8f8734fd 	Anonymous_GTID	last_committed=146	sequence_number=147	rbr_only=yes	original_committed_timestamp=1795524079261467	immediate_commit_timestamp=1795524079261467	transaction_length=526
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524079261467 (2026-11-24 19:41:19.261467 SE Asia Standard Time)
# immediate_commit_timestamp=1795524079261467 (2026-11-24 19:41:19.261467 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524079261467*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 82577
#261124 19:41:19 server id 1  end_log_pos 82666 CRC32 0x0680fb62 	Query	thread_id=1958	exec_time=0	error_code=0
SET TIMESTAMP=1795524079/*!*/;
BEGIN
/*!*/;
# at 82666
#261124 19:41:19 server id 1  end_log_pos 82766 CRC32 0xe5fcc529 	Table_map: `db_stack_underflow`.`notifications` mapped to number 115
# at 82766
#261124 19:41:19 server id 1  end_log_pos 82993 CRC32 0x77d9d3ae 	Write_rows: table id 115 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='e3f45573-f767-428b-ada3-f6944899cb41'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='like'
###   @5='faizatha liked your post'
###   @6='post'
###   @7='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @8=0
###   @9=1795524079
# at 82993
#261124 19:41:19 server id 1  end_log_pos 83024 CRC32 0x091792e3 	Xid = 29008
COMMIT/*!*/;
# at 83024
#261124 19:41:22 server id 1  end_log_pos 83103 CRC32 0xd1af9921 	Anonymous_GTID	last_committed=147	sequence_number=148	rbr_only=yes	original_committed_timestamp=1795524082221259	immediate_commit_timestamp=1795524082221259	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524082221259 (2026-11-24 19:41:22.221259 SE Asia Standard Time)
# immediate_commit_timestamp=1795524082221259 (2026-11-24 19:41:22.221259 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524082221259*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 83103
#261124 19:41:22 server id 1  end_log_pos 83192 CRC32 0xc70194a3 	Query	thread_id=1972	exec_time=0	error_code=0
SET TIMESTAMP=1795524082/*!*/;
BEGIN
/*!*/;
# at 83192
#261124 19:41:22 server id 1  end_log_pos 83272 CRC32 0x417ebd2b 	Table_map: `db_stack_underflow`.`post_views` mapped to number 113
# at 83272
#261124 19:41:22 server id 1  end_log_pos 83423 CRC32 0x36426ffb 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='5a914b8c-e804-11f1-b4f8-00155d5ec5f8'
###   @2='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4=1795524082
# at 83423
#261124 19:41:22 server id 1  end_log_pos 83454 CRC32 0xf3de9e9a 	Xid = 29264
COMMIT/*!*/;
# at 83454
#261124 19:41:22 server id 1  end_log_pos 83533 CRC32 0x0be8d226 	Anonymous_GTID	last_committed=148	sequence_number=149	rbr_only=yes	original_committed_timestamp=1795524082227345	immediate_commit_timestamp=1795524082227345	transaction_length=554
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524082227345 (2026-11-24 19:41:22.227345 SE Asia Standard Time)
# immediate_commit_timestamp=1795524082227345 (2026-11-24 19:41:22.227345 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524082227345*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 83533
#261124 19:41:22 server id 1  end_log_pos 83633 CRC32 0x85229db9 	Query	thread_id=1972	exec_time=0	error_code=0
SET TIMESTAMP=1795524082/*!*/;
BEGIN
/*!*/;
# at 83633
#261124 19:41:22 server id 1  end_log_pos 83739 CRC32 0xb0749188 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 117
# at 83739
#261124 19:41:22 server id 1  end_log_pos 83977 CRC32 0xa959768f 	Update_rows: table id 117 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='aku raka'
###   @4=1
###   @5=NULL
###   @6=1
###   @7=1795187241
###   @8=1795189730
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
### SET
###   @1='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='aku raka'
###   @4=1
###   @5=NULL
###   @6=2
###   @7=1795187241
###   @8=1795524082
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
# at 83977
#261124 19:41:22 server id 1  end_log_pos 84008 CRC32 0x66c796ce 	Xid = 29267
COMMIT/*!*/;
# at 84008
#261124 19:41:23 server id 1  end_log_pos 84087 CRC32 0x96ac8063 	Anonymous_GTID	last_committed=149	sequence_number=150	rbr_only=yes	original_committed_timestamp=1795524083392063	immediate_commit_timestamp=1795524083392063	transaction_length=459
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524083392063 (2026-11-24 19:41:23.392063 SE Asia Standard Time)
# immediate_commit_timestamp=1795524083392063 (2026-11-24 19:41:23.392063 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524083392063*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 84087
#261124 19:41:23 server id 1  end_log_pos 84178 CRC32 0x85ad1c8c 	Query	thread_id=1974	exec_time=0	error_code=0
SET TIMESTAMP=1795524083/*!*/;
BEGIN
/*!*/;
# at 84178
#261124 19:41:23 server id 1  end_log_pos 84273 CRC32 0x6fbca7d7 	Table_map: `db_stack_underflow`.`comments` mapped to number 118
# at 84273
#261124 19:41:23 server id 1  end_log_pos 84436 CRC32 0x382b2c46 	Write_rows: table id 118 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @2='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @3='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @4='wok'
###   @5=1795524083
###   @6=1795524083
###   @7=NULL
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
# at 84436
#261124 19:41:23 server id 1  end_log_pos 84467 CRC32 0x9a813598 	Xid = 29304
COMMIT/*!*/;
# at 84467
#261124 19:41:23 server id 1  end_log_pos 84546 CRC32 0x63df9ec7 	Anonymous_GTID	last_committed=150	sequence_number=151	rbr_only=yes	original_committed_timestamp=1795524083396079	immediate_commit_timestamp=1795524083396079	transaction_length=539
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524083396079 (2026-11-24 19:41:23.396079 SE Asia Standard Time)
# immediate_commit_timestamp=1795524083396079 (2026-11-24 19:41:23.396079 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524083396079*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 84546
#261124 19:41:23 server id 1  end_log_pos 84635 CRC32 0x8d8a8830 	Query	thread_id=1974	exec_time=0	error_code=0
SET TIMESTAMP=1795524083/*!*/;
BEGIN
/*!*/;
# at 84635
#261124 19:41:23 server id 1  end_log_pos 84735 CRC32 0xef2cee28 	Table_map: `db_stack_underflow`.`notifications` mapped to number 115
# at 84735
#261124 19:41:23 server id 1  end_log_pos 84975 CRC32 0xcda19b60 	Write_rows: table id 115 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='6a4e60de-fd66-4b1e-be1e-0a3e25926837'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='comment'
###   @5='faizatha commented on your post'
###   @6='comment'
###   @7='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @8=0
###   @9=1795524083
# at 84975
#261124 19:41:23 server id 1  end_log_pos 85006 CRC32 0xf18cab72 	Xid = 29316
COMMIT/*!*/;
# at 85006
#261124 19:41:23 server id 1  end_log_pos 85085 CRC32 0xff721a76 	Anonymous_GTID	last_committed=151	sequence_number=152	rbr_only=yes	original_committed_timestamp=1795524083408547	immediate_commit_timestamp=1795524083408547	transaction_length=434
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524083408547 (2026-11-24 19:41:23.408547 SE Asia Standard Time)
# immediate_commit_timestamp=1795524083408547 (2026-11-24 19:41:23.408547 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524083408547*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 85085
#261124 19:41:23 server id 1  end_log_pos 85176 CRC32 0xfbfd6a0f 	Query	thread_id=1974	exec_time=0	error_code=0
SET TIMESTAMP=1795524083/*!*/;
BEGIN
/*!*/;
# at 85176
#261124 19:41:23 server id 1  end_log_pos 85285 CRC32 0xb599611c 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 85285
#261124 19:41:23 server id 1  end_log_pos 85409 CRC32 0x1d4eae3c 	Write_rows: table id 128 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`ai_moderation_jobs`
### SET
###   @1='6ba44931-f888-4890-8ba2-3dfc61af151f'
###   @2=2
###   @3='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=1
###   @8=0
###   @9=NULL
###   @10=NULL
###   @11=1795524083
###   @12=NULL
# at 85409
#261124 19:41:23 server id 1  end_log_pos 85440 CRC32 0x955a0ed1 	Xid = 29333
COMMIT/*!*/;
# at 85440
#261124 19:41:23 server id 1  end_log_pos 85519 CRC32 0x6d39f517 	Anonymous_GTID	last_committed=152	sequence_number=153	rbr_only=yes	original_committed_timestamp=1795524083616355	immediate_commit_timestamp=1795524083616355	transaction_length=533
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524083616355 (2026-11-24 19:41:23.616355 SE Asia Standard Time)
# immediate_commit_timestamp=1795524083616355 (2026-11-24 19:41:23.616355 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524083616355*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 85519
#261124 19:41:23 server id 1  end_log_pos 85619 CRC32 0xffad01c6 	Query	thread_id=1975	exec_time=0	error_code=0
SET TIMESTAMP=1795524083/*!*/;
BEGIN
/*!*/;
# at 85619
#261124 19:41:23 server id 1  end_log_pos 85728 CRC32 0xc3f3180d 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 85728
#261124 19:41:23 server id 1  end_log_pos 85942 CRC32 0xb3757e27 	Update_rows: table id 128 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`ai_moderation_jobs`
### WHERE
###   @1='6ba44931-f888-4890-8ba2-3dfc61af151f'
###   @2=2
###   @3='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=1
###   @8=0
###   @9=NULL
###   @10=NULL
###   @11=1795524083
###   @12=NULL
### SET
###   @1='6ba44931-f888-4890-8ba2-3dfc61af151f'
###   @2=2
###   @3='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=2
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795524083
###   @12=NULL
# at 85942
#261124 19:41:23 server id 1  end_log_pos 85973 CRC32 0x0858f2b0 	Xid = 29340
COMMIT/*!*/;
# at 85973
#261124 19:41:24 server id 1  end_log_pos 86052 CRC32 0x226d3835 	Anonymous_GTID	last_committed=153	sequence_number=154	rbr_only=yes	original_committed_timestamp=1795524084632087	immediate_commit_timestamp=1795524084632087	transaction_length=808
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524084632087 (2026-11-24 19:41:24.632087 SE Asia Standard Time)
# immediate_commit_timestamp=1795524084632087 (2026-11-24 19:41:24.632087 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524084632087*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 86052
#261124 19:41:24 server id 1  end_log_pos 86141 CRC32 0x2264f7df 	Query	thread_id=1975	exec_time=0	error_code=0
SET TIMESTAMP=1795524084/*!*/;
BEGIN
/*!*/;
# at 86141
#261124 19:41:24 server id 1  end_log_pos 86267 CRC32 0xdb32e760 	Table_map: `db_stack_underflow`.`ai_moderation_verdicts` mapped to number 130
# at 86267
#261124 19:41:24 server id 1  end_log_pos 86750 CRC32 0x3027a49e 	Write_rows: table id 130 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`ai_moderation_verdicts`
### SET
###   @1='3ae1badc-1747-4774-8918-7e03923c0ffa'
###   @2='6ba44931-f888-4890-8ba2-3dfc61af151f'
###   @3=2
###   @4='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @5='mistralai/mistral-medium-3.5'
###   @6='v7'
###   @7='{"judol": 0, "miras": 0, "alasan": "No violation detected", "seksual": 0, "berbahaya": 0, "kekerasan": 0, "kata_kasar": 0}'
###   @8=3
###   @9='No violation detected'
###   @10=NULL
###   @11=1003
###   @12='[{"model": "mistralai/mistral-medium-3.5", "usage": {"total_tokens": 1117, "prompt_tokens": 1061, "completion_tokens": 56}}]'
###   @13=1795524084
###   @14=1
###   @15=NULL
###   @16=NULL
# at 86750
#261124 19:41:24 server id 1  end_log_pos 86781 CRC32 0xe8827fad 	Xid = 29370
COMMIT/*!*/;
# at 86781
#261124 19:41:24 server id 1  end_log_pos 86860 CRC32 0x35ed13d3 	Anonymous_GTID	last_committed=154	sequence_number=155	rbr_only=yes	original_committed_timestamp=1795524084635766	immediate_commit_timestamp=1795524084635766	transaction_length=546
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524084635766 (2026-11-24 19:41:24.635766 SE Asia Standard Time)
# immediate_commit_timestamp=1795524084635766 (2026-11-24 19:41:24.635766 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524084635766*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 86860
#261124 19:41:24 server id 1  end_log_pos 86968 CRC32 0xa0ec2cd9 	Query	thread_id=1975	exec_time=0	error_code=0
SET TIMESTAMP=1795524084/*!*/;
BEGIN
/*!*/;
# at 86968
#261124 19:41:24 server id 1  end_log_pos 87077 CRC32 0x06a522a0 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 87077
#261124 19:41:24 server id 1  end_log_pos 87296 CRC32 0xd8e693f7 	Update_rows: table id 128 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`ai_moderation_jobs`
### WHERE
###   @1='6ba44931-f888-4890-8ba2-3dfc61af151f'
###   @2=2
###   @3='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=2
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795524083
###   @12=NULL
### SET
###   @1='6ba44931-f888-4890-8ba2-3dfc61af151f'
###   @2=2
###   @3='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=3
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795524083
###   @12='2026-11-24 19:41:24'
# at 87296
#261124 19:41:24 server id 1  end_log_pos 87327 CRC32 0x71f4d48a 	Xid = 29373
COMMIT/*!*/;
# at 87327
#261124 19:42:45 server id 1  end_log_pos 87406 CRC32 0x4f07a474 	Anonymous_GTID	last_committed=155	sequence_number=156	rbr_only=yes	original_committed_timestamp=1795524165836821	immediate_commit_timestamp=1795524165836821	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524165836821 (2026-11-24 19:42:45.836821 SE Asia Standard Time)
# immediate_commit_timestamp=1795524165836821 (2026-11-24 19:42:45.836821 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524165836821*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 87406
#261124 19:42:45 server id 1  end_log_pos 87495 CRC32 0x3f845ba1 	Query	thread_id=1993	exec_time=0	error_code=0
SET TIMESTAMP=1795524165/*!*/;
BEGIN
/*!*/;
# at 87495
#261124 19:42:45 server id 1  end_log_pos 87575 CRC32 0x4da545de 	Table_map: `db_stack_underflow`.`post_views` mapped to number 113
# at 87575
#261124 19:42:45 server id 1  end_log_pos 87726 CRC32 0x8d5dcdbd 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='8c680b0c-e804-11f1-b4f8-00155d5ec5f8'
###   @2='1d72a5ea-6db0-48fc-bcce-031d70ec86ac'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4=1795524165
# at 87726
#261124 19:42:45 server id 1  end_log_pos 87757 CRC32 0xf3fe54d7 	Xid = 29853
COMMIT/*!*/;
# at 87757
#261124 19:42:45 server id 1  end_log_pos 87836 CRC32 0xabc3dc37 	Anonymous_GTID	last_committed=156	sequence_number=157	rbr_only=yes	original_committed_timestamp=1795524165840094	immediate_commit_timestamp=1795524165840094	transaction_length=568
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524165840094 (2026-11-24 19:42:45.840094 SE Asia Standard Time)
# immediate_commit_timestamp=1795524165840094 (2026-11-24 19:42:45.840094 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524165840094*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 87836
#261124 19:42:45 server id 1  end_log_pos 87936 CRC32 0x7248665f 	Query	thread_id=1993	exec_time=0	error_code=0
SET TIMESTAMP=1795524165/*!*/;
BEGIN
/*!*/;
# at 87936
#261124 19:42:45 server id 1  end_log_pos 88042 CRC32 0x99d2cfdd 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 117
# at 88042
#261124 19:42:45 server id 1  end_log_pos 88294 CRC32 0x71dc9d25 	Update_rows: table id 117 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='1d72a5ea-6db0-48fc-bcce-031d70ec86ac'
###   @2='d6e87286-6d5a-41a8-9992-92ec1d31b4c9'
###   @3='aku sayang jeno'
###   @4=1
###   @5=NULL
###   @6=2
###   @7=1795186524
###   @8=1795186630
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
### SET
###   @1='1d72a5ea-6db0-48fc-bcce-031d70ec86ac'
###   @2='d6e87286-6d5a-41a8-9992-92ec1d31b4c9'
###   @3='aku sayang jeno'
###   @4=1
###   @5=NULL
###   @6=3
###   @7=1795186524
###   @8=1795524165
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
# at 88294
#261124 19:42:45 server id 1  end_log_pos 88325 CRC32 0x3bd5c16b 	Xid = 29856
COMMIT/*!*/;
# at 88325
#261124 19:42:54 server id 1  end_log_pos 88404 CRC32 0x524e07f8 	Anonymous_GTID	last_committed=157	sequence_number=158	rbr_only=yes	original_committed_timestamp=1795524174463115	immediate_commit_timestamp=1795524174463115	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524174463115 (2026-11-24 19:42:54.463115 SE Asia Standard Time)
# immediate_commit_timestamp=1795524174463115 (2026-11-24 19:42:54.463115 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524174463115*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 88404
#261124 19:42:54 server id 1  end_log_pos 88493 CRC32 0x8f067d5a 	Query	thread_id=1995	exec_time=0	error_code=0
SET TIMESTAMP=1795524174/*!*/;
BEGIN
/*!*/;
# at 88493
#261124 19:42:54 server id 1  end_log_pos 88576 CRC32 0xb3e0f7a3 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 114
# at 88576
#261124 19:42:54 server id 1  end_log_pos 88727 CRC32 0xe3576f56 	Write_rows: table id 114 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='55ca45e2-f2ce-4f48-926f-2511493d89d6'
###   @2='c0771ceb-991b-4c3f-bf7a-da50935a3c93'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4=1795524174
# at 88727
#261124 19:42:54 server id 1  end_log_pos 88758 CRC32 0x3bc676be 	Xid = 29893
COMMIT/*!*/;
# at 88758
#261124 19:42:54 server id 1  end_log_pos 88837 CRC32 0x9bc6f1b8 	Anonymous_GTID	last_committed=158	sequence_number=159	rbr_only=yes	original_committed_timestamp=1795524174469669	immediate_commit_timestamp=1795524174469669	transaction_length=540
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795524174469669 (2026-11-24 19:42:54.469669 SE Asia Standard Time)
# immediate_commit_timestamp=1795524174469669 (2026-11-24 19:42:54.469669 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795524174469669*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 88837
#261124 19:42:54 server id 1  end_log_pos 88926 CRC32 0x69a689eb 	Query	thread_id=1995	exec_time=0	error_code=0
SET TIMESTAMP=1795524174/*!*/;
BEGIN
/*!*/;
# at 88926
#261124 19:42:54 server id 1  end_log_pos 89026 CRC32 0x3caf37a0 	Table_map: `db_stack_underflow`.`notifications` mapped to number 115
# at 89026
#261124 19:42:54 server id 1  end_log_pos 89267 CRC32 0xd5b70fe1 	Write_rows: table id 115 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='9b618c11-a462-4ece-a1d5-ae8e5a1d5d57'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='comment_like'
###   @5='faizatha liked your comment'
###   @6='comment'
###   @7='c0771ceb-991b-4c3f-bf7a-da50935a3c93'
###   @8=0
###   @9=1795524174
# at 89267
#261124 19:42:54 server id 1  end_log_pos 89298 CRC32 0xf6a39680 	Xid = 29905
COMMIT/*!*/;
# at 89298
#261124 20:17:38 server id 1  end_log_pos 89377 CRC32 0xc83694c1 	Anonymous_GTID	last_committed=159	sequence_number=160	rbr_only=yes	original_committed_timestamp=1795526258039058	immediate_commit_timestamp=1795526258039058	transaction_length=756
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526258039058 (2026-11-24 20:17:38.039058 SE Asia Standard Time)
# immediate_commit_timestamp=1795526258039058 (2026-11-24 20:17:38.039058 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526258039058*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 89377
#261124 20:17:38 server id 1  end_log_pos 89475 CRC32 0xd43abc8c 	Query	thread_id=2117	exec_time=0	error_code=0
SET TIMESTAMP=1795526258/*!*/;
BEGIN
/*!*/;
# at 89475
#261124 20:17:38 server id 1  end_log_pos 89575 CRC32 0x4bff08b9 	Table_map: `db_stack_underflow`.`notifications` mapped to number 115
# at 89575
#261124 20:17:38 server id 1  end_log_pos 90023 CRC32 0xa8b54b61 	Update_rows: table id 115 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`notifications`
### WHERE
###   @1='9b618c11-a462-4ece-a1d5-ae8e5a1d5d57'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='comment_like'
###   @5='faizatha liked your comment'
###   @6='comment'
###   @7='c0771ceb-991b-4c3f-bf7a-da50935a3c93'
###   @8=0
###   @9=1795524174
### SET
###   @1='9b618c11-a462-4ece-a1d5-ae8e5a1d5d57'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='comment_like'
###   @5='faizatha liked your comment'
###   @6='comment'
###   @7='c0771ceb-991b-4c3f-bf7a-da50935a3c93'
###   @8=1
###   @9=1795524174
# at 90023
#261124 20:17:38 server id 1  end_log_pos 90054 CRC32 0xa87a83fe 	Xid = 31645
COMMIT/*!*/;
# at 90054
#261124 20:17:43 server id 1  end_log_pos 90133 CRC32 0xc06d9656 	Anonymous_GTID	last_committed=160	sequence_number=161	rbr_only=yes	original_committed_timestamp=1795526263265523	immediate_commit_timestamp=1795526263265523	transaction_length=754
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526263265523 (2026-11-24 20:17:43.265523 SE Asia Standard Time)
# immediate_commit_timestamp=1795526263265523 (2026-11-24 20:17:43.265523 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526263265523*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 90133
#261124 20:17:43 server id 1  end_log_pos 90231 CRC32 0x93c548e4 	Query	thread_id=2125	exec_time=0	error_code=0
SET TIMESTAMP=1795526263/*!*/;
BEGIN
/*!*/;
# at 90231
#261124 20:17:43 server id 1  end_log_pos 90331 CRC32 0x1bb692ca 	Table_map: `db_stack_underflow`.`notifications` mapped to number 115
# at 90331
#261124 20:17:43 server id 1  end_log_pos 90777 CRC32 0xb901fd9a 	Update_rows: table id 115 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`notifications`
### WHERE
###   @1='6a4e60de-fd66-4b1e-be1e-0a3e25926837'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='comment'
###   @5='faizatha commented on your post'
###   @6='comment'
###   @7='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @8=0
###   @9=1795524083
### SET
###   @1='6a4e60de-fd66-4b1e-be1e-0a3e25926837'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='comment'
###   @5='faizatha commented on your post'
###   @6='comment'
###   @7='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @8=1
###   @9=1795524083
# at 90777
#261124 20:17:43 server id 1  end_log_pos 90808 CRC32 0x9c2023a4 	Xid = 31772
COMMIT/*!*/;
# at 90808
#261124 20:17:43 server id 1  end_log_pos 90887 CRC32 0xc30fb170 	Anonymous_GTID	last_committed=161	sequence_number=162	rbr_only=yes	original_committed_timestamp=1795526263906732	immediate_commit_timestamp=1795526263906732	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526263906732 (2026-11-24 20:17:43.906732 SE Asia Standard Time)
# immediate_commit_timestamp=1795526263906732 (2026-11-24 20:17:43.906732 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526263906732*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 90887
#261124 20:17:43 server id 1  end_log_pos 90976 CRC32 0xfaafd5fa 	Query	thread_id=2129	exec_time=0	error_code=0
SET TIMESTAMP=1795526263/*!*/;
BEGIN
/*!*/;
# at 90976
#261124 20:17:43 server id 1  end_log_pos 91056 CRC32 0x76bad9b9 	Table_map: `db_stack_underflow`.`post_views` mapped to number 113
# at 91056
#261124 20:17:43 server id 1  end_log_pos 91207 CRC32 0x975ded14 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='6ef46ff0-e809-11f1-b4f8-00155d5ec5f8'
###   @2='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1795526263
# at 91207
#261124 20:17:43 server id 1  end_log_pos 91238 CRC32 0xb6114ff5 	Xid = 31837
COMMIT/*!*/;
# at 91238
#261124 20:17:43 server id 1  end_log_pos 91317 CRC32 0x0a45a25c 	Anonymous_GTID	last_committed=162	sequence_number=163	rbr_only=yes	original_committed_timestamp=1795526263913560	immediate_commit_timestamp=1795526263913560	transaction_length=554
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526263913560 (2026-11-24 20:17:43.913560 SE Asia Standard Time)
# immediate_commit_timestamp=1795526263913560 (2026-11-24 20:17:43.913560 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526263913560*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 91317
#261124 20:17:43 server id 1  end_log_pos 91417 CRC32 0xfe6554e2 	Query	thread_id=2129	exec_time=0	error_code=0
SET TIMESTAMP=1795526263/*!*/;
BEGIN
/*!*/;
# at 91417
#261124 20:17:43 server id 1  end_log_pos 91523 CRC32 0x0c85e9c4 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 117
# at 91523
#261124 20:17:43 server id 1  end_log_pos 91761 CRC32 0xa4a2a3aa 	Update_rows: table id 117 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='aku raka'
###   @4=1
###   @5=NULL
###   @6=2
###   @7=1795187241
###   @8=1795524082
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
### SET
###   @1='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='aku raka'
###   @4=1
###   @5=NULL
###   @6=3
###   @7=1795187241
###   @8=1795526263
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
# at 91761
#261124 20:17:43 server id 1  end_log_pos 91792 CRC32 0x595bab03 	Xid = 31840
COMMIT/*!*/;
# at 91792
#261124 20:17:50 server id 1  end_log_pos 91871 CRC32 0xfe525d17 	Anonymous_GTID	last_committed=163	sequence_number=164	rbr_only=yes	original_committed_timestamp=1795526270732878	immediate_commit_timestamp=1795526270732878	transaction_length=464
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526270732878 (2026-11-24 20:17:50.732878 SE Asia Standard Time)
# immediate_commit_timestamp=1795526270732878 (2026-11-24 20:17:50.732878 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526270732878*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 91871
#261124 20:17:50 server id 1  end_log_pos 91962 CRC32 0x49768b2f 	Query	thread_id=2132	exec_time=0	error_code=0
SET TIMESTAMP=1795526270/*!*/;
BEGIN
/*!*/;
# at 91962
#261124 20:17:50 server id 1  end_log_pos 92057 CRC32 0xeffbdede 	Table_map: `db_stack_underflow`.`comments` mapped to number 118
# at 92057
#261124 20:17:50 server id 1  end_log_pos 92225 CRC32 0xd9e9fc33 	Write_rows: table id 118 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='f4b8de94-349c-4322-a1b9-b0b84d69515a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @4='apa coba'
###   @5=1795526270
###   @6=1795526270
###   @7=NULL
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
# at 92225
#261124 20:17:50 server id 1  end_log_pos 92256 CRC32 0x868b39be 	Xid = 31897
COMMIT/*!*/;
# at 92256
#261124 20:17:50 server id 1  end_log_pos 92335 CRC32 0x0de7ee28 	Anonymous_GTID	last_committed=164	sequence_number=165	rbr_only=yes	original_committed_timestamp=1795526270751031	immediate_commit_timestamp=1795526270751031	transaction_length=434
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526270751031 (2026-11-24 20:17:50.751031 SE Asia Standard Time)
# immediate_commit_timestamp=1795526270751031 (2026-11-24 20:17:50.751031 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526270751031*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 92335
#261124 20:17:50 server id 1  end_log_pos 92426 CRC32 0xed01de35 	Query	thread_id=2132	exec_time=0	error_code=0
SET TIMESTAMP=1795526270/*!*/;
BEGIN
/*!*/;
# at 92426
#261124 20:17:50 server id 1  end_log_pos 92535 CRC32 0x536a7b63 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 92535
#261124 20:17:50 server id 1  end_log_pos 92659 CRC32 0x134ad9ee 	Write_rows: table id 128 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`ai_moderation_jobs`
### SET
###   @1='d1c6b7bc-c2ac-4140-b0d0-139eb818380c'
###   @2=2
###   @3='f4b8de94-349c-4322-a1b9-b0b84d69515a'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=1
###   @8=0
###   @9=NULL
###   @10=NULL
###   @11=1795526270
###   @12=NULL
# at 92659
#261124 20:17:50 server id 1  end_log_pos 92690 CRC32 0xe694af83 	Xid = 31914
COMMIT/*!*/;
# at 92690
#261124 20:17:50 server id 1  end_log_pos 92769 CRC32 0x14d0a64c 	Anonymous_GTID	last_committed=165	sequence_number=166	rbr_only=yes	original_committed_timestamp=1795526270885293	immediate_commit_timestamp=1795526270885293	transaction_length=533
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526270885293 (2026-11-24 20:17:50.885293 SE Asia Standard Time)
# immediate_commit_timestamp=1795526270885293 (2026-11-24 20:17:50.885293 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526270885293*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 92769
#261124 20:17:50 server id 1  end_log_pos 92869 CRC32 0xb0c19041 	Query	thread_id=2133	exec_time=0	error_code=0
SET TIMESTAMP=1795526270/*!*/;
BEGIN
/*!*/;
# at 92869
#261124 20:17:50 server id 1  end_log_pos 92978 CRC32 0x8575dc25 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 92978
#261124 20:17:50 server id 1  end_log_pos 93192 CRC32 0x05aa29d5 	Update_rows: table id 128 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`ai_moderation_jobs`
### WHERE
###   @1='d1c6b7bc-c2ac-4140-b0d0-139eb818380c'
###   @2=2
###   @3='f4b8de94-349c-4322-a1b9-b0b84d69515a'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=1
###   @8=0
###   @9=NULL
###   @10=NULL
###   @11=1795526270
###   @12=NULL
### SET
###   @1='d1c6b7bc-c2ac-4140-b0d0-139eb818380c'
###   @2=2
###   @3='f4b8de94-349c-4322-a1b9-b0b84d69515a'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=2
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795526270
###   @12=NULL
# at 93192
#261124 20:17:50 server id 1  end_log_pos 93223 CRC32 0x48d577fa 	Xid = 31921
COMMIT/*!*/;
# at 93223
#261124 20:17:51 server id 1  end_log_pos 93302 CRC32 0x1292296b 	Anonymous_GTID	last_committed=166	sequence_number=167	rbr_only=yes	original_committed_timestamp=1795526271983544	immediate_commit_timestamp=1795526271983544	transaction_length=808
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526271983544 (2026-11-24 20:17:51.983544 SE Asia Standard Time)
# immediate_commit_timestamp=1795526271983544 (2026-11-24 20:17:51.983544 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526271983544*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 93302
#261124 20:17:51 server id 1  end_log_pos 93391 CRC32 0xacb79431 	Query	thread_id=2133	exec_time=0	error_code=0
SET TIMESTAMP=1795526271/*!*/;
BEGIN
/*!*/;
# at 93391
#261124 20:17:51 server id 1  end_log_pos 93517 CRC32 0x7522c088 	Table_map: `db_stack_underflow`.`ai_moderation_verdicts` mapped to number 130
# at 93517
#261124 20:17:51 server id 1  end_log_pos 94000 CRC32 0xe667b054 	Write_rows: table id 130 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`ai_moderation_verdicts`
### SET
###   @1='7c85bd18-2844-45f7-a0af-1713e2e9e4ef'
###   @2='d1c6b7bc-c2ac-4140-b0d0-139eb818380c'
###   @3=2
###   @4='f4b8de94-349c-4322-a1b9-b0b84d69515a'
###   @5='mistralai/mistral-medium-3.5'
###   @6='v7'
###   @7='{"judol": 0, "miras": 0, "alasan": "No violation detected", "seksual": 0, "berbahaya": 0, "kekerasan": 0, "kata_kasar": 0}'
###   @8=3
###   @9='No violation detected'
###   @10=NULL
###   @11=1089
###   @12='[{"model": "mistralai/mistral-medium-3.5", "usage": {"total_tokens": 1118, "prompt_tokens": 1062, "completion_tokens": 56}}]'
###   @13=1795526271
###   @14=1
###   @15=NULL
###   @16=NULL
# at 94000
#261124 20:17:51 server id 1  end_log_pos 94031 CRC32 0x884700fa 	Xid = 31937
COMMIT/*!*/;
# at 94031
#261124 20:17:51 server id 1  end_log_pos 94110 CRC32 0x4fdcaf56 	Anonymous_GTID	last_committed=167	sequence_number=168	rbr_only=yes	original_committed_timestamp=1795526271986402	immediate_commit_timestamp=1795526271986402	transaction_length=546
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526271986402 (2026-11-24 20:17:51.986402 SE Asia Standard Time)
# immediate_commit_timestamp=1795526271986402 (2026-11-24 20:17:51.986402 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526271986402*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 94110
#261124 20:17:51 server id 1  end_log_pos 94218 CRC32 0x4dbf7311 	Query	thread_id=2133	exec_time=0	error_code=0
SET TIMESTAMP=1795526271/*!*/;
BEGIN
/*!*/;
# at 94218
#261124 20:17:51 server id 1  end_log_pos 94327 CRC32 0x4a77f202 	Table_map: `db_stack_underflow`.`ai_moderation_jobs` mapped to number 128
# at 94327
#261124 20:17:51 server id 1  end_log_pos 94546 CRC32 0x8cbfb604 	Update_rows: table id 128 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`ai_moderation_jobs`
### WHERE
###   @1='d1c6b7bc-c2ac-4140-b0d0-139eb818380c'
###   @2=2
###   @3='f4b8de94-349c-4322-a1b9-b0b84d69515a'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=2
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795526270
###   @12=NULL
### SET
###   @1='d1c6b7bc-c2ac-4140-b0d0-139eb818380c'
###   @2=2
###   @3='f4b8de94-349c-4322-a1b9-b0b84d69515a'
###   @4=1
###   @5=NULL
###   @6=0
###   @7=3
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=1795526270
###   @12='2026-11-24 20:17:51'
# at 94546
#261124 20:17:51 server id 1  end_log_pos 94577 CRC32 0xee0bb5c0 	Xid = 31940
COMMIT/*!*/;
# at 94577
#261124 20:17:53 server id 1  end_log_pos 94656 CRC32 0xa066abb4 	Anonymous_GTID	last_committed=168	sequence_number=169	rbr_only=yes	original_committed_timestamp=1795526273812377	immediate_commit_timestamp=1795526273812377	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526273812377 (2026-11-24 20:17:53.812377 SE Asia Standard Time)
# immediate_commit_timestamp=1795526273812377 (2026-11-24 20:17:53.812377 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526273812377*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 94656
#261124 20:17:53 server id 1  end_log_pos 94745 CRC32 0xbc56fced 	Query	thread_id=2134	exec_time=0	error_code=0
SET TIMESTAMP=1795526273/*!*/;
BEGIN
/*!*/;
# at 94745
#261124 20:17:53 server id 1  end_log_pos 94828 CRC32 0x7090ea86 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 114
# at 94828
#261124 20:17:53 server id 1  end_log_pos 94979 CRC32 0x1e70fbf1 	Write_rows: table id 114 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='5774e3e7-f40b-44b4-be20-99348aca00e6'
###   @2='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1795526273
# at 94979
#261124 20:17:53 server id 1  end_log_pos 95010 CRC32 0x1cdf4018 	Xid = 31962
COMMIT/*!*/;
# at 95010
#261124 20:17:53 server id 1  end_log_pos 95089 CRC32 0xca0825df 	Anonymous_GTID	last_committed=169	sequence_number=170	rbr_only=yes	original_committed_timestamp=1795526273818733	immediate_commit_timestamp=1795526273818733	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526273818733 (2026-11-24 20:17:53.818733 SE Asia Standard Time)
# immediate_commit_timestamp=1795526273818733 (2026-11-24 20:17:53.818733 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526273818733*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 95089
#261124 20:17:53 server id 1  end_log_pos 95178 CRC32 0xf48a56f8 	Query	thread_id=2134	exec_time=0	error_code=0
SET TIMESTAMP=1795526273/*!*/;
BEGIN
/*!*/;
# at 95178
#261124 20:17:53 server id 1  end_log_pos 95278 CRC32 0x2b86adef 	Table_map: `db_stack_underflow`.`notifications` mapped to number 115
# at 95278
#261124 20:17:53 server id 1  end_log_pos 95524 CRC32 0xc2605040 	Write_rows: table id 115 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='ba313cdb-4c75-4fc8-9026-f52b71e3edd2'
###   @2='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='comment_like'
###   @5='rakaalfarezi1 liked your comment'
###   @6='comment'
###   @7='628261c7-8fec-4e30-9aa1-3378fe65ea6b'
###   @8=0
###   @9=1795526273
# at 95524
#261124 20:17:53 server id 1  end_log_pos 95555 CRC32 0x7f8ab7a8 	Xid = 31974
COMMIT/*!*/;
# at 95555
#261124 20:17:58 server id 1  end_log_pos 95634 CRC32 0x27ee01af 	Anonymous_GTID	last_committed=170	sequence_number=171	rbr_only=yes	original_committed_timestamp=1795526278164582	immediate_commit_timestamp=1795526278164582	transaction_length=728
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795526278164582 (2026-11-24 20:17:58.164582 SE Asia Standard Time)
# immediate_commit_timestamp=1795526278164582 (2026-11-24 20:17:58.164582 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795526278164582*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 95634
#261124 20:17:58 server id 1  end_log_pos 95732 CRC32 0xddf8628b 	Query	thread_id=2135	exec_time=0	error_code=0
SET TIMESTAMP=1795526278/*!*/;
BEGIN
/*!*/;
# at 95732
#261124 20:17:58 server id 1  end_log_pos 95832 CRC32 0xeb35d14c 	Table_map: `db_stack_underflow`.`notifications` mapped to number 115
# at 95832
#261124 20:17:58 server id 1  end_log_pos 96252 CRC32 0x095d9035 	Update_rows: table id 115 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`notifications`
### WHERE
###   @1='e3f45573-f767-428b-ada3-f6944899cb41'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='like'
###   @5='faizatha liked your post'
###   @6='post'
###   @7='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @8=0
###   @9=1795524079
### SET
###   @1='e3f45573-f767-428b-ada3-f6944899cb41'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='6d867284-3477-4e5f-98bb-ac1c36be7f94'
###   @4='like'
###   @5='faizatha liked your post'
###   @6='post'
###   @7='9cb53736-91b5-46a4-a3bf-bf4b3eca93ff'
###   @8=1
###   @9=1795524079
# at 96252
#261124 20:17:58 server id 1  end_log_pos 96283 CRC32 0xd535609f 	Xid = 31994
COMMIT/*!*/;
# at 96283
#261125 11:24:22 server id 1  end_log_pos 96362 CRC32 0xa84e4299 	Anonymous_GTID	last_committed=171	sequence_number=172	rbr_only=yes	original_committed_timestamp=1795580662119698	immediate_commit_timestamp=1795580662119698	transaction_length=948
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795580662119698 (2026-11-25 11:24:22.119698 SE Asia Standard Time)
# immediate_commit_timestamp=1795580662119698 (2026-11-25 11:24:22.119698 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795580662119698*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 96362
#261125 11:24:22 server id 1  end_log_pos 96462 CRC32 0xe136f0b1 	Query	thread_id=3729	exec_time=0	error_code=0
SET TIMESTAMP=1795580662/*!*/;
BEGIN
/*!*/;
# at 96462
#261125 11:24:22 server id 1  end_log_pos 96579 CRC32 0x04ac9efa 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 96579
#261125 11:24:22 server id 1  end_log_pos 96839 CRC32 0xd4e8468b 	Update_rows: table id 98 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='test'
###   @4='qwerty'
###   @5=1
###   @6=4
###   @7='2026:11:30'
###   @8=NULL
###   @9=1
###   @10=1795454157
###   @11=1795454201
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
### SET
###   @1='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='test'
###   @4='qwerty'
###   @5=1
###   @6=4
###   @7='2026:11:30'
###   @8=NULL
###   @9=3
###   @10=1795454157
###   @11=1795580662
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 96839
#261125 11:24:22 server id 1  end_log_pos 96930 CRC32 0xd638148d 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 96930
#261125 11:24:22 server id 1  end_log_pos 97200 CRC32 0x6cb7be9d 	Update_rows: table id 97 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='0e23af7d-ea2c-46c4-9c55-8527ce2e25ea'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=1795454157
### SET
###   @1='0e23af7d-ea2c-46c4-9c55-8527ce2e25ea'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=3
###   @5=1795454157
# at 97200
#261125 11:24:22 server id 1  end_log_pos 97231 CRC32 0x657c7955 	Xid = 54032
COMMIT/*!*/;
# at 97231
#261125 11:31:57 server id 1  end_log_pos 97310 CRC32 0x30695dc0 	Anonymous_GTID	last_committed=172	sequence_number=173	rbr_only=yes	original_committed_timestamp=1795581117904750	immediate_commit_timestamp=1795581117904750	transaction_length=948
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795581117904750 (2026-11-25 11:31:57.904750 SE Asia Standard Time)
# immediate_commit_timestamp=1795581117904750 (2026-11-25 11:31:57.904750 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795581117904750*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 97310
#261125 11:31:57 server id 1  end_log_pos 97410 CRC32 0xd031f81f 	Query	thread_id=3788	exec_time=0	error_code=0
SET TIMESTAMP=1795581117/*!*/;
BEGIN
/*!*/;
# at 97410
#261125 11:31:57 server id 1  end_log_pos 97527 CRC32 0x392135de 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 98
# at 97527
#261125 11:31:57 server id 1  end_log_pos 97787 CRC32 0x5b8e5545 	Update_rows: table id 98 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='test'
###   @4='qwerty'
###   @5=1
###   @6=4
###   @7='2026:11:30'
###   @8=NULL
###   @9=3
###   @10=1795454157
###   @11=1795580662
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
### SET
###   @1='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='test'
###   @4='qwerty'
###   @5=1
###   @6=4
###   @7='2026:11:30'
###   @8=NULL
###   @9=2
###   @10=1795454157
###   @11=1795581117
###   @12=NULL
###   @13=1
###   @14=NULL
###   @15=NULL
###   @16=NULL
###   @17=1
# at 97787
#261125 11:31:57 server id 1  end_log_pos 97878 CRC32 0x75f7a98a 	Table_map: `db_stack_underflow`.`user_collaboration` mapped to number 97
# at 97878
#261125 11:31:57 server id 1  end_log_pos 98148 CRC32 0x5a49d0af 	Update_rows: table id 97 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`user_collaboration`
### WHERE
###   @1='0e23af7d-ea2c-46c4-9c55-8527ce2e25ea'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=3
###   @5=1795454157
### SET
###   @1='0e23af7d-ea2c-46c4-9c55-8527ce2e25ea'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='4ece59eb-ca23-40b4-b405-a5ff84b462d3'
###   @4=1
###   @5=1795454157
# at 98148
#261125 11:31:57 server id 1  end_log_pos 98179 CRC32 0xaa16edca 	Xid = 55040
COMMIT/*!*/;
# at 98179
#261125 11:58:26 server id 1  end_log_pos 98258 CRC32 0xa591ac7d 	Anonymous_GTID	last_committed=173	sequence_number=174	rbr_only=yes	original_committed_timestamp=1795582706239098	immediate_commit_timestamp=1795582706239098	transaction_length=904
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795582706239098 (2026-11-25 11:58:26.239098 SE Asia Standard Time)
# immediate_commit_timestamp=1795582706239098 (2026-11-25 11:58:26.239098 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795582706239098*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 98258
#261125 11:58:26 server id 1  end_log_pos 98356 CRC32 0x9c631ad4 	Query	thread_id=3869	exec_time=0	error_code=0
SET TIMESTAMP=1795582706/*!*/;
BEGIN
/*!*/;
# at 98356
#261125 11:58:26 server id 1  end_log_pos 98449 CRC32 0x05661d5d 	Table_map: `db_stack_underflow`.`profiles` mapped to number 107
# at 98449
#261125 11:58:26 server id 1  end_log_pos 99052 CRC32 0xdef02050 	Update_rows: table id 107 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`profiles`
### WHERE
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4='aku hidup'
###   @5='aku suka makan nasi\nbagaimna\nsuaguigs\n'
###   @6='https://res.cloudinary.com/dodiujfrn/image/upload/v1795253296/underflow/zhja7aorjvqpexljezgt.jpg'
###   @7='underflow/zhja7aorjvqpexljezgt'
###   @8='light'
###   @9='2026-11-10 21:13:56'
### SET
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4='aku hidup'
###   @5='aku suka makan nasi\nbagaimna\nsuaguigs\n'
###   @6='https://res.cloudinary.com/dodiujfrn/image/upload/v1795253296/underflow/zhja7aorjvqpexljezgt.jpg'
###   @7='underflow/zhja7aorjvqpexljezgt'
###   @8='dark'
###   @9='2026-11-10 21:13:56'
# at 99052
#261125 11:58:26 server id 1  end_log_pos 99083 CRC32 0xba64bac0 	Xid = 56392
COMMIT/*!*/;
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
