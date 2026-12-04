# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261024 17:25:37 server id 1  end_log_pos 126 CRC32 0x50e85135 	Start: binlog v 4, server v 8.0.30 created 261024 17:25:37 at startup
ROLLBACK/*!*/;
# at 126
#261024 17:25:37 server id 1  end_log_pos 157 CRC32 0x997f5fc5 	Previous-GTIDs
# [empty]
# at 157
#261024 17:25:37 server id 1  end_log_pos 234 CRC32 0xf5eaa0f4 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=no	original_committed_timestamp=1792837537365338	immediate_commit_timestamp=1792837537365338	transaction_length=200
# original_commit_timestamp=1792837537365338 (2026-10-24 17:25:37.365338 SE Asia Standard Time)
# immediate_commit_timestamp=1792837537365338 (2026-10-24 17:25:37.365338 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1792837537365338*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 234
#261024 17:25:37 server id 1  end_log_pos 357 CRC32 0xf4592968 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 3
SET TIMESTAMP=1792837537/*!*/;
SET @@session.pseudo_thread_id=9/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
DROP DATABASE IF EXISTS sekolah
/*!*/;
# at 357
#261024 17:25:37 server id 1  end_log_pos 434 CRC32 0x0e10c7f8 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=no	original_committed_timestamp=1792837537372221	immediate_commit_timestamp=1792837537372221	transaction_length=194
# original_commit_timestamp=1792837537372221 (2026-10-24 17:25:37.372221 SE Asia Standard Time)
# immediate_commit_timestamp=1792837537372221 (2026-10-24 17:25:37.372221 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1792837537372221*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 434
#261024 17:25:37 server id 1  end_log_pos 551 CRC32 0x551c917e 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 5
SET TIMESTAMP=1792837537/*!*/;
/*!80016 SET @@session.default_table_encryption=0*//*!*/;
CREATE DATABASE sekolah
/*!*/;
# at 551
#261024 17:25:37 server id 1  end_log_pos 630 CRC32 0x5dfd5129 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=no	original_committed_timestamp=1792837537382755	immediate_commit_timestamp=1792837537382755	transaction_length=298
# original_commit_timestamp=1792837537382755 (2026-10-24 17:25:37.382755 SE Asia Standard Time)
# immediate_commit_timestamp=1792837537382755 (2026-10-24 17:25:37.382755 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1792837537382755*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 630
#261024 17:25:37 server id 1  end_log_pos 849 CRC32 0xedd6b20a 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 8
use `sekolah`/*!*/;
SET TIMESTAMP=1792837537/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE Kelas (
  id_kelas INT AUTO_INCREMENT PRIMARY KEY,
  nama_kelas VARCHAR(50) NOT NULL,
  wali_kelas VARCHAR(50)
)
/*!*/;
# at 849
#261024 17:25:37 server id 1  end_log_pos 928 CRC32 0xe2426d51 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=no	original_committed_timestamp=1792837537417547	immediate_commit_timestamp=1792837537417547	transaction_length=401
# original_commit_timestamp=1792837537417547 (2026-10-24 17:25:37.417547 SE Asia Standard Time)
# immediate_commit_timestamp=1792837537417547 (2026-10-24 17:25:37.417547 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1792837537417547*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 928
#261024 17:25:37 server id 1  end_log_pos 1250 CRC32 0x5d2a99f2 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 9
SET TIMESTAMP=1792837537/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE Siswa (
  id_siswa INT AUTO_INCREMENT PRIMARY KEY,
  nis VARCHAR(20) NOT NULL UNIQUE,
  nama_siswa VARCHAR(50) NOT NULL,
  jenis_kelamin CHAR(1),
  id_kelas INT,
  FOREIGN KEY (id_kelas) REFERENCES Kelas(id_kelas)
)
/*!*/;
# at 1250
#261024 17:25:37 server id 1  end_log_pos 1329 CRC32 0xbdc29b07 	Anonymous_GTID	last_committed=4	sequence_number=5	rbr_only=yes	original_committed_timestamp=1792837537516081	immediate_commit_timestamp=1792837537516081	transaction_length=335
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1792837537516081 (2026-10-24 17:25:37.516081 SE Asia Standard Time)
# immediate_commit_timestamp=1792837537516081 (2026-10-24 17:25:37.516081 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1792837537516081*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1329
#261024 17:25:37 server id 1  end_log_pos 1409 CRC32 0x20bd8641 	Query	thread_id=10	exec_time=0	error_code=0
SET TIMESTAMP=1792837537/*!*/;
BEGIN
/*!*/;
# at 1409
#261024 17:25:37 server id 1  end_log_pos 1474 CRC32 0xf84c8072 	Table_map: `sekolah`.`kelas` mapped to number 94
# at 1474
#261024 17:25:37 server id 1  end_log_pos 1554 CRC32 0xf1551bf3 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `sekolah`.`kelas`
### SET
###   @1=1
###   @2='X IPA 1'
###   @3='Ibu Ani'
### INSERT INTO `sekolah`.`kelas`
### SET
###   @1=2
###   @2='X IPA 2'
###   @3='Bapak Budi'
# at 1554
#261024 17:25:37 server id 1  end_log_pos 1585 CRC32 0x7e1e0d52 	Xid = 17
COMMIT/*!*/;
# at 1585
#261024 17:25:37 server id 1  end_log_pos 1664 CRC32 0x08129f76 	Anonymous_GTID	last_committed=5	sequence_number=6	rbr_only=yes	original_committed_timestamp=1792837537518706	immediate_commit_timestamp=1792837537518706	transaction_length=406
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1792837537518706 (2026-10-24 17:25:37.518706 SE Asia Standard Time)
# immediate_commit_timestamp=1792837537518706 (2026-10-24 17:25:37.518706 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1792837537518706*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1664
#261024 17:25:37 server id 1  end_log_pos 1742 CRC32 0x2858779d 	Query	thread_id=10	exec_time=0	error_code=0
SET TIMESTAMP=1792837537/*!*/;
BEGIN
/*!*/;
# at 1742
#261024 17:25:37 server id 1  end_log_pos 1811 CRC32 0x59a24ca1 	Table_map: `sekolah`.`siswa` mapped to number 95
# at 1811
#261024 17:25:37 server id 1  end_log_pos 1960 CRC32 0x2309102e 	Write_rows: table id 95 flags: STMT_END_F
### INSERT INTO `sekolah`.`siswa`
### SET
###   @1=1
###   @2='1001'
###   @3='Andi Pratama'
###   @4='L'
###   @5=1
### INSERT INTO `sekolah`.`siswa`
### SET
###   @1=2
###   @2='1002'
###   @3='Siti Rahma'
###   @4='P'
###   @5=1
### INSERT INTO `sekolah`.`siswa`
### SET
###   @1=3
###   @2='1003'
###   @3='Budi Santoso'
###   @4='L'
###   @5=2
### INSERT INTO `sekolah`.`siswa`
### SET
###   @1=4
###   @2='1004'
###   @3='Dewi Lestari'
###   @4='P'
###   @5=2
# at 1960
#261024 17:25:37 server id 1  end_log_pos 1991 CRC32 0xbcd9c425 	Xid = 18
COMMIT/*!*/;
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
