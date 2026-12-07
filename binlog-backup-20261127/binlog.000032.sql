# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261114 17:09:32 server id 1  end_log_pos 126 CRC32 0xaa6f4136 	Start: binlog v 4, server v 8.0.30 created 261114 17:09:32 at startup
ROLLBACK/*!*/;
# at 126
#261114 17:09:32 server id 1  end_log_pos 157 CRC32 0x9c7d4efd 	Previous-GTIDs
# [empty]
# at 157
#261114 17:15:47 server id 1  end_log_pos 236 CRC32 0x70d44e59 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=yes	original_committed_timestamp=1794651347188599	immediate_commit_timestamp=1794651347188599	transaction_length=312
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794651347188599 (2026-11-14 17:15:47.188599 SE Asia Standard Time)
# immediate_commit_timestamp=1794651347188599 (2026-11-14 17:15:47.188599 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794651347188599*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 236
#261114 17:15:47 server id 1  end_log_pos 311 CRC32 0x52164245 	Query	thread_id=270	exec_time=0	error_code=0
SET TIMESTAMP=1794651347/*!*/;
SET @@session.pseudo_thread_id=270/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=255,@@session.collation_connection=255,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
BEGIN
/*!*/;
# at 311
#261114 17:15:47 server id 1  end_log_pos 379 CRC32 0x128a9f2f 	Table_map: `fict`.`users` mapped to number 113
# at 379
#261114 17:15:47 server id 1  end_log_pos 438 CRC32 0xb0f70a66 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `fict`.`users`
### SET
###   @1=1
###   @2=''
###   @3='m6zuu'
###   @4='12345678'
###   @5=2
# at 438
#261114 17:15:47 server id 1  end_log_pos 469 CRC32 0x0ce4ddb3 	Xid = 658
COMMIT/*!*/;
# at 469
#261115 12:38:24 server id 1  end_log_pos 492 CRC32 0xbdaf5af0 	Stop
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
