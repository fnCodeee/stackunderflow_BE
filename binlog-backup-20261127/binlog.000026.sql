# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261107 14:05:29 server id 1  end_log_pos 126 CRC32 0xc5a65da1 	Start: binlog v 4, server v 8.0.30 created 261107 14:05:29 at startup
ROLLBACK/*!*/;
# at 126
#261107 14:05:29 server id 1  end_log_pos 157 CRC32 0xf96f6c05 	Previous-GTIDs
# [empty]
# at 157
#261107 14:22:30 server id 1  end_log_pos 236 CRC32 0xb61f76af 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=yes	original_committed_timestamp=1794036151104015	immediate_commit_timestamp=1794036151104015	transaction_length=353
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036151104015 (2026-11-07 14:22:31.104015 SE Asia Standard Time)
# immediate_commit_timestamp=1794036151104015 (2026-11-07 14:22:31.104015 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036151104015*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 236
#261107 14:22:30 server id 1  end_log_pos 317 CRC32 0xf53bdd69 	Query	thread_id=11	exec_time=1	error_code=0
SET TIMESTAMP=1794036150/*!*/;
SET @@session.pseudo_thread_id=11/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113704/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
BEGIN
/*!*/;
# at 317
#261107 14:22:30 server id 1  end_log_pos 389 CRC32 0x1b3ad3ce 	Table_map: `db_lomba`.`peserta` mapped to number 90
# at 389
#261107 14:22:30 server id 1  end_log_pos 479 CRC32 0x65828240 	Write_rows: table id 90 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=3
###   @2='Tes Verifikasi'
###   @3='TEST999'
###   @4='Informatika'
###   @5='081234567899'
# at 479
#261107 14:22:30 server id 1  end_log_pos 510 CRC32 0xfd3f5fa9 	Xid = 120
COMMIT/*!*/;
# at 510
#261107 14:22:31 server id 1  end_log_pos 589 CRC32 0x9775ef10 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=yes	original_committed_timestamp=1794036151273356	immediate_commit_timestamp=1794036151273356	transaction_length=318
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036151273356 (2026-11-07 14:22:31.273356 SE Asia Standard Time)
# immediate_commit_timestamp=1794036151273356 (2026-11-07 14:22:31.273356 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036151273356*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 589
#261107 14:22:31 server id 1  end_log_pos 678 CRC32 0xb0e9ec6f 	Query	thread_id=11	exec_time=0	error_code=0
SET TIMESTAMP=1794036151/*!*/;
SET @@session.time_zone='SYSTEM'/*!*/;
BEGIN
/*!*/;
# at 678
#261107 14:22:31 server id 1  end_log_pos 745 CRC32 0x44f19426 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 745
#261107 14:22:31 server id 1  end_log_pos 797 CRC32 0xddb80954 	Write_rows: table id 91 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=4
###   @2='2026:11:07'
###   @3=1
###   @4=3
###   @5=1
# at 797
#261107 14:22:31 server id 1  end_log_pos 828 CRC32 0x926e2a60 	Xid = 122
COMMIT/*!*/;
# at 828
#261107 14:22:31 server id 1  end_log_pos 907 CRC32 0x83119f45 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=yes	original_committed_timestamp=1794036152061101	immediate_commit_timestamp=1794036152061101	transaction_length=328
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036152061101 (2026-11-07 14:22:32.061101 SE Asia Standard Time)
# immediate_commit_timestamp=1794036152061101 (2026-11-07 14:22:32.061101 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036152061101*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 907
#261107 14:22:31 server id 1  end_log_pos 988 CRC32 0xc15cfbfc 	Query	thread_id=11	exec_time=1	error_code=0
SET TIMESTAMP=1794036151/*!*/;
BEGIN
/*!*/;
# at 988
#261107 14:22:31 server id 1  end_log_pos 1055 CRC32 0x1f54a950 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 1055
#261107 14:22:31 server id 1  end_log_pos 1125 CRC32 0xd916240e 	Update_rows: table id 91 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=4
###   @2='2026:11:07'
###   @3=1
###   @4=3
###   @5=1
### SET
###   @1=4
###   @2='2026:11:07'
###   @3=2
###   @4=3
###   @5=1
# at 1125
#261107 14:22:31 server id 1  end_log_pos 1156 CRC32 0xae11ae95 	Xid = 149
COMMIT/*!*/;
# at 1156
#261107 14:22:32 server id 1  end_log_pos 1235 CRC32 0x7ba64280 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=yes	original_committed_timestamp=1794036152456567	immediate_commit_timestamp=1794036152456567	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036152456567 (2026-11-07 14:22:32.456567 SE Asia Standard Time)
# immediate_commit_timestamp=1794036152456567 (2026-11-07 14:22:32.456567 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036152456567*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1235
#261107 14:22:32 server id 1  end_log_pos 1316 CRC32 0x6e7fd5fc 	Query	thread_id=24	exec_time=0	error_code=0
SET TIMESTAMP=1794036152/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 1316
#261107 14:22:32 server id 1  end_log_pos 1383 CRC32 0x20040da8 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 1383
#261107 14:22:32 server id 1  end_log_pos 1435 CRC32 0x9bc5a001 	Delete_rows: table id 91 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=4
###   @2='2026:11:07'
###   @3=2
###   @4=3
###   @5=1
# at 1435
#261107 14:22:32 server id 1  end_log_pos 1466 CRC32 0x5f70b7f9 	Xid = 170
COMMIT/*!*/;
# at 1466
#261107 14:22:32 server id 1  end_log_pos 1545 CRC32 0xb10e9909 	Anonymous_GTID	last_committed=4	sequence_number=5	rbr_only=yes	original_committed_timestamp=1794036152506553	immediate_commit_timestamp=1794036152506553	transaction_length=353
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036152506553 (2026-11-07 14:22:32.506553 SE Asia Standard Time)
# immediate_commit_timestamp=1794036152506553 (2026-11-07 14:22:32.506553 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036152506553*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1545
#261107 14:22:32 server id 1  end_log_pos 1626 CRC32 0xc494329b 	Query	thread_id=24	exec_time=0	error_code=0
SET TIMESTAMP=1794036152/*!*/;
BEGIN
/*!*/;
# at 1626
#261107 14:22:32 server id 1  end_log_pos 1698 CRC32 0x70ea7a25 	Table_map: `db_lomba`.`peserta` mapped to number 90
# at 1698
#261107 14:22:32 server id 1  end_log_pos 1788 CRC32 0x02b3359a 	Delete_rows: table id 90 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=3
###   @2='Tes Verifikasi'
###   @3='TEST999'
###   @4='Informatika'
###   @5='081234567899'
# at 1788
#261107 14:22:32 server id 1  end_log_pos 1819 CRC32 0x209e7460 	Xid = 171
COMMIT/*!*/;
# at 1819
#261107 14:23:12 server id 1  end_log_pos 1898 CRC32 0x51d86cc9 	Anonymous_GTID	last_committed=5	sequence_number=6	rbr_only=yes	original_committed_timestamp=1794036192866716	immediate_commit_timestamp=1794036192866716	transaction_length=388
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036192866716 (2026-11-07 14:23:12.866716 SE Asia Standard Time)
# immediate_commit_timestamp=1794036192866716 (2026-11-07 14:23:12.866716 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036192866716*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1898
#261107 14:23:12 server id 1  end_log_pos 1979 CRC32 0xff77765f 	Query	thread_id=11	exec_time=0	error_code=0
SET TIMESTAMP=1794036192/*!*/;
SET @@session.sql_mode=1168113704/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 1979
#261107 14:23:12 server id 1  end_log_pos 2057 CRC32 0xea6c124e 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 2057
#261107 14:23:12 server id 1  end_log_pos 2176 CRC32 0x1ca1e578 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=2
###   @2='Lomba Tes Admin'
###   @3='Lomba tes dari verifikasi'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Lab Tes'
###   @7=10
###   @8=0.00
###   @9=1
###   @10=1
# at 2176
#261107 14:23:12 server id 1  end_log_pos 2207 CRC32 0xc0903d66 	Xid = 178
COMMIT/*!*/;
# at 2207
#261107 14:23:13 server id 1  end_log_pos 2286 CRC32 0x6c78f4e5 	Anonymous_GTID	last_committed=6	sequence_number=7	rbr_only=yes	original_committed_timestamp=1794036193101464	immediate_commit_timestamp=1794036193101464	transaction_length=388
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036193101464 (2026-11-07 14:23:13.101464 SE Asia Standard Time)
# immediate_commit_timestamp=1794036193101464 (2026-11-07 14:23:13.101464 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036193101464*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2286
#261107 14:23:13 server id 1  end_log_pos 2367 CRC32 0xe26d988e 	Query	thread_id=26	exec_time=0	error_code=0
SET TIMESTAMP=1794036193/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 2367
#261107 14:23:13 server id 1  end_log_pos 2445 CRC32 0x63650b40 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 2445
#261107 14:23:13 server id 1  end_log_pos 2564 CRC32 0x979a5e2b 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=2
###   @2='Lomba Tes Admin'
###   @3='Lomba tes dari verifikasi'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Lab Tes'
###   @7=10
###   @8=0.00
###   @9=1
###   @10=1
# at 2564
#261107 14:23:13 server id 1  end_log_pos 2595 CRC32 0x1530bbbb 	Xid = 189
COMMIT/*!*/;
# at 2595
#261107 14:33:49 server id 1  end_log_pos 2674 CRC32 0x302c99f9 	Anonymous_GTID	last_committed=7	sequence_number=8	rbr_only=yes	original_committed_timestamp=1794036829742394	immediate_commit_timestamp=1794036829742394	transaction_length=328
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036829742394 (2026-11-07 14:33:49.742394 SE Asia Standard Time)
# immediate_commit_timestamp=1794036829742394 (2026-11-07 14:33:49.742394 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036829742394*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2674
#261107 14:33:49 server id 1  end_log_pos 2755 CRC32 0x42be7157 	Query	thread_id=39	exec_time=0	error_code=0
SET TIMESTAMP=1794036829/*!*/;
SET @@session.sql_mode=1168113704/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 2755
#261107 14:33:49 server id 1  end_log_pos 2822 CRC32 0xdeabe2d5 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 2822
#261107 14:33:49 server id 1  end_log_pos 2892 CRC32 0x60b9ffea 	Update_rows: table id 91 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=1
###   @2='2026:11:01'
###   @3=1
###   @4=1
###   @5=1
### SET
###   @1=1
###   @2='2026:11:01'
###   @3=2
###   @4=1
###   @5=1
# at 2892
#261107 14:33:49 server id 1  end_log_pos 2923 CRC32 0xc6ee3054 	Xid = 304
COMMIT/*!*/;
# at 2923
#261107 14:34:10 server id 1  end_log_pos 3002 CRC32 0x65b347c8 	Anonymous_GTID	last_committed=8	sequence_number=9	rbr_only=yes	original_committed_timestamp=1794036850726444	immediate_commit_timestamp=1794036850726444	transaction_length=334
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036850726444 (2026-11-07 14:34:10.726444 SE Asia Standard Time)
# immediate_commit_timestamp=1794036850726444 (2026-11-07 14:34:10.726444 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036850726444*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3002
#261107 14:34:10 server id 1  end_log_pos 3083 CRC32 0xdc0d224a 	Query	thread_id=43	exec_time=0	error_code=0
SET TIMESTAMP=1794036850/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 3083
#261107 14:34:10 server id 1  end_log_pos 3161 CRC32 0x306122eb 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 3161
#261107 14:34:10 server id 1  end_log_pos 3226 CRC32 0xd7693f0d 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=3
###   @2='TES'
###   @3=NULL
###   @4='2099:01:10'
###   @5='2099:01:11'
###   @6=NULL
###   @7=1
###   @8=NULL
###   @9=1
###   @10=1
# at 3226
#261107 14:34:10 server id 1  end_log_pos 3257 CRC32 0x0c51b720 	Xid = 339
COMMIT/*!*/;
# at 3257
#261107 14:34:12 server id 1  end_log_pos 3336 CRC32 0x9e685e79 	Anonymous_GTID	last_committed=9	sequence_number=10	rbr_only=yes	original_committed_timestamp=1794036852795619	immediate_commit_timestamp=1794036852795619	transaction_length=312
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036852795619 (2026-11-07 14:34:12.795619 SE Asia Standard Time)
# immediate_commit_timestamp=1794036852795619 (2026-11-07 14:34:12.795619 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036852795619*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3336
#261107 14:34:12 server id 1  end_log_pos 3417 CRC32 0x0532db70 	Query	thread_id=44	exec_time=0	error_code=0
SET TIMESTAMP=1794036852/*!*/;
BEGIN
/*!*/;
# at 3417
#261107 14:34:12 server id 1  end_log_pos 3489 CRC32 0x798147e5 	Table_map: `db_lomba`.`peserta` mapped to number 90
# at 3489
#261107 14:34:12 server id 1  end_log_pos 3538 CRC32 0x611862b9 	Write_rows: table id 90 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=4
###   @2='A'
###   @3='TES-1'
###   @4=NULL
###   @5=NULL
# at 3538
#261107 14:34:12 server id 1  end_log_pos 3569 CRC32 0x9b34d45f 	Xid = 343
COMMIT/*!*/;
# at 3569
#261107 14:34:14 server id 1  end_log_pos 3648 CRC32 0x995fdcaf 	Anonymous_GTID	last_committed=10	sequence_number=11	rbr_only=yes	original_committed_timestamp=1794036854844198	immediate_commit_timestamp=1794036854844198	transaction_length=312
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036854844198 (2026-11-07 14:34:14.844198 SE Asia Standard Time)
# immediate_commit_timestamp=1794036854844198 (2026-11-07 14:34:14.844198 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036854844198*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3648
#261107 14:34:14 server id 1  end_log_pos 3729 CRC32 0x7875c505 	Query	thread_id=45	exec_time=0	error_code=0
SET TIMESTAMP=1794036854/*!*/;
BEGIN
/*!*/;
# at 3729
#261107 14:34:14 server id 1  end_log_pos 3801 CRC32 0x4151b6b2 	Table_map: `db_lomba`.`peserta` mapped to number 90
# at 3801
#261107 14:34:14 server id 1  end_log_pos 3850 CRC32 0xf41ee131 	Write_rows: table id 90 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=5
###   @2='B'
###   @3='TES-2'
###   @4=NULL
###   @5=NULL
# at 3850
#261107 14:34:14 server id 1  end_log_pos 3881 CRC32 0xe6fe7890 	Xid = 347
COMMIT/*!*/;
# at 3881
#261107 14:34:21 server id 1  end_log_pos 3960 CRC32 0x531e8ada 	Anonymous_GTID	last_committed=11	sequence_number=12	rbr_only=yes	original_committed_timestamp=1794036861058784	immediate_commit_timestamp=1794036861058784	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036861058784 (2026-11-07 14:34:21.058784 SE Asia Standard Time)
# immediate_commit_timestamp=1794036861058784 (2026-11-07 14:34:21.058784 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036861058784*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3960
#261107 14:34:21 server id 1  end_log_pos 4041 CRC32 0xd6d255d4 	Query	thread_id=48	exec_time=0	error_code=0
SET TIMESTAMP=1794036861/*!*/;
BEGIN
/*!*/;
# at 4041
#261107 14:34:21 server id 1  end_log_pos 4108 CRC32 0x9214b761 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 4108
#261107 14:34:21 server id 1  end_log_pos 4160 CRC32 0xb4a2fd90 	Write_rows: table id 91 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=6
###   @2='2099:01:01'
###   @3=1
###   @4=4
###   @5=3
# at 4160
#261107 14:34:21 server id 1  end_log_pos 4191 CRC32 0xdb1f55dc 	Xid = 366
COMMIT/*!*/;
# at 4191
#261107 14:34:25 server id 1  end_log_pos 4270 CRC32 0x13a70927 	Anonymous_GTID	last_committed=12	sequence_number=13	rbr_only=yes	original_committed_timestamp=1794036865151642	immediate_commit_timestamp=1794036865151642	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036865151642 (2026-11-07 14:34:25.151642 SE Asia Standard Time)
# immediate_commit_timestamp=1794036865151642 (2026-11-07 14:34:25.151642 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036865151642*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4270
#261107 14:34:25 server id 1  end_log_pos 4351 CRC32 0x861afc6a 	Query	thread_id=50	exec_time=0	error_code=0
SET TIMESTAMP=1794036865/*!*/;
BEGIN
/*!*/;
# at 4351
#261107 14:34:25 server id 1  end_log_pos 4418 CRC32 0xeb89e893 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 4418
#261107 14:34:25 server id 1  end_log_pos 4470 CRC32 0x6cf9a906 	Write_rows: table id 91 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=8
###   @2='2026:11:07'
###   @3=1
###   @4=5
###   @5=3
# at 4470
#261107 14:34:25 server id 1  end_log_pos 4501 CRC32 0xbfc0c5b1 	Xid = 386
COMMIT/*!*/;
# at 4501
#261107 14:34:27 server id 1  end_log_pos 4580 CRC32 0x5eb09fef 	Anonymous_GTID	last_committed=13	sequence_number=14	rbr_only=yes	original_committed_timestamp=1794036867240366	immediate_commit_timestamp=1794036867240366	transaction_length=328
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036867240366 (2026-11-07 14:34:27.240366 SE Asia Standard Time)
# immediate_commit_timestamp=1794036867240366 (2026-11-07 14:34:27.240366 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036867240366*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4580
#261107 14:34:27 server id 1  end_log_pos 4661 CRC32 0x6ef5d5a8 	Query	thread_id=51	exec_time=0	error_code=0
SET TIMESTAMP=1794036867/*!*/;
BEGIN
/*!*/;
# at 4661
#261107 14:34:27 server id 1  end_log_pos 4728 CRC32 0x5bbe7315 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 4728
#261107 14:34:27 server id 1  end_log_pos 4798 CRC32 0x85391ef3 	Update_rows: table id 91 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=6
###   @2='2099:01:01'
###   @3=1
###   @4=4
###   @5=3
### SET
###   @1=6
###   @2='2099:01:01'
###   @3=2
###   @4=4
###   @5=3
# at 4798
#261107 14:34:27 server id 1  end_log_pos 4829 CRC32 0xb8786408 	Xid = 396
COMMIT/*!*/;
# at 4829
#261107 14:34:41 server id 1  end_log_pos 4908 CRC32 0x18a6ec50 	Anonymous_GTID	last_committed=14	sequence_number=15	rbr_only=yes	original_committed_timestamp=1794036881672809	immediate_commit_timestamp=1794036881672809	transaction_length=308
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036881672809 (2026-11-07 14:34:41.672809 SE Asia Standard Time)
# immediate_commit_timestamp=1794036881672809 (2026-11-07 14:34:41.672809 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036881672809*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4908
#261107 14:34:41 server id 1  end_log_pos 4987 CRC32 0x6274a7d7 	Query	thread_id=58	exec_time=0	error_code=0
SET TIMESTAMP=1794036881/*!*/;
BEGIN
/*!*/;
# at 4987
#261107 14:34:41 server id 1  end_log_pos 5054 CRC32 0x0263cf45 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 5054
#261107 14:34:41 server id 1  end_log_pos 5106 CRC32 0x346d6c6f 	Delete_rows: table id 91 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=6
###   @2='2099:01:01'
###   @3=2
###   @4=4
###   @5=3
# at 5106
#261107 14:34:41 server id 1  end_log_pos 5137 CRC32 0x3aa9fcdf 	Xid = 445
COMMIT/*!*/;
# at 5137
#261107 14:34:43 server id 1  end_log_pos 5216 CRC32 0xc0336b88 	Anonymous_GTID	last_committed=15	sequence_number=16	rbr_only=yes	original_committed_timestamp=1794036883731734	immediate_commit_timestamp=1794036883731734	transaction_length=308
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036883731734 (2026-11-07 14:34:43.731734 SE Asia Standard Time)
# immediate_commit_timestamp=1794036883731734 (2026-11-07 14:34:43.731734 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036883731734*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5216
#261107 14:34:43 server id 1  end_log_pos 5295 CRC32 0xaeeac10b 	Query	thread_id=59	exec_time=0	error_code=0
SET TIMESTAMP=1794036883/*!*/;
BEGIN
/*!*/;
# at 5295
#261107 14:34:43 server id 1  end_log_pos 5362 CRC32 0x8624a57b 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 5362
#261107 14:34:43 server id 1  end_log_pos 5414 CRC32 0xbf8d617b 	Delete_rows: table id 91 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=8
###   @2='2026:11:07'
###   @3=1
###   @4=5
###   @5=3
# at 5414
#261107 14:34:43 server id 1  end_log_pos 5445 CRC32 0xff7fd381 	Xid = 449
COMMIT/*!*/;
# at 5445
#261107 14:34:45 server id 1  end_log_pos 5524 CRC32 0xf508794a 	Anonymous_GTID	last_committed=16	sequence_number=17	rbr_only=yes	original_committed_timestamp=1794036885785753	immediate_commit_timestamp=1794036885785753	transaction_length=312
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036885785753 (2026-11-07 14:34:45.785753 SE Asia Standard Time)
# immediate_commit_timestamp=1794036885785753 (2026-11-07 14:34:45.785753 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036885785753*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5524
#261107 14:34:45 server id 1  end_log_pos 5605 CRC32 0xf117032e 	Query	thread_id=60	exec_time=0	error_code=0
SET TIMESTAMP=1794036885/*!*/;
BEGIN
/*!*/;
# at 5605
#261107 14:34:45 server id 1  end_log_pos 5677 CRC32 0x3ecdc226 	Table_map: `db_lomba`.`peserta` mapped to number 90
# at 5677
#261107 14:34:45 server id 1  end_log_pos 5726 CRC32 0x6e848b9c 	Delete_rows: table id 90 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=4
###   @2='A'
###   @3='TES-1'
###   @4=NULL
###   @5=NULL
# at 5726
#261107 14:34:45 server id 1  end_log_pos 5757 CRC32 0xa00cb18d 	Xid = 455
COMMIT/*!*/;
# at 5757
#261107 14:34:47 server id 1  end_log_pos 5836 CRC32 0x1199ece4 	Anonymous_GTID	last_committed=17	sequence_number=18	rbr_only=yes	original_committed_timestamp=1794036887848471	immediate_commit_timestamp=1794036887848471	transaction_length=312
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036887848471 (2026-11-07 14:34:47.848471 SE Asia Standard Time)
# immediate_commit_timestamp=1794036887848471 (2026-11-07 14:34:47.848471 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036887848471*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5836
#261107 14:34:47 server id 1  end_log_pos 5917 CRC32 0xa5226de1 	Query	thread_id=61	exec_time=0	error_code=0
SET TIMESTAMP=1794036887/*!*/;
BEGIN
/*!*/;
# at 5917
#261107 14:34:47 server id 1  end_log_pos 5989 CRC32 0xd3ae2c58 	Table_map: `db_lomba`.`peserta` mapped to number 90
# at 5989
#261107 14:34:47 server id 1  end_log_pos 6038 CRC32 0xf5f35f8e 	Delete_rows: table id 90 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=5
###   @2='B'
###   @3='TES-2'
###   @4=NULL
###   @5=NULL
# at 6038
#261107 14:34:47 server id 1  end_log_pos 6069 CRC32 0x06be4de0 	Xid = 459
COMMIT/*!*/;
# at 6069
#261107 14:34:49 server id 1  end_log_pos 6148 CRC32 0x7a3bac7a 	Anonymous_GTID	last_committed=18	sequence_number=19	rbr_only=yes	original_committed_timestamp=1794036889912108	immediate_commit_timestamp=1794036889912108	transaction_length=334
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036889912108 (2026-11-07 14:34:49.912108 SE Asia Standard Time)
# immediate_commit_timestamp=1794036889912108 (2026-11-07 14:34:49.912108 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036889912108*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6148
#261107 14:34:49 server id 1  end_log_pos 6229 CRC32 0x1c96bfb1 	Query	thread_id=62	exec_time=0	error_code=0
SET TIMESTAMP=1794036889/*!*/;
BEGIN
/*!*/;
# at 6229
#261107 14:34:49 server id 1  end_log_pos 6307 CRC32 0xb797c226 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 6307
#261107 14:34:49 server id 1  end_log_pos 6372 CRC32 0xcb46adb6 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=3
###   @2='TES'
###   @3=NULL
###   @4='2099:01:10'
###   @5='2099:01:11'
###   @6=NULL
###   @7=1
###   @8=NULL
###   @9=1
###   @10=1
# at 6372
#261107 14:34:49 server id 1  end_log_pos 6403 CRC32 0xd6ae2407 	Xid = 463
COMMIT/*!*/;
# at 6403
#261107 14:35:42 server id 1  end_log_pos 6482 CRC32 0xc6b1ac45 	Anonymous_GTID	last_committed=19	sequence_number=20	rbr_only=yes	original_committed_timestamp=1794036942726326	immediate_commit_timestamp=1794036942726326	transaction_length=336
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036942726326 (2026-11-07 14:35:42.726326 SE Asia Standard Time)
# immediate_commit_timestamp=1794036942726326 (2026-11-07 14:35:42.726326 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036942726326*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6482
#261107 14:35:42 server id 1  end_log_pos 6563 CRC32 0x3d073263 	Query	thread_id=39	exec_time=0	error_code=0
SET TIMESTAMP=1794036942/*!*/;
SET @@session.sql_mode=1168113704/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 6563
#261107 14:35:42 server id 1  end_log_pos 6635 CRC32 0xe0e6c5e5 	Table_map: `db_lomba`.`peserta` mapped to number 90
# at 6635
#261107 14:35:42 server id 1  end_log_pos 6708 CRC32 0x10d00c9b 	Write_rows: table id 90 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=7
###   @2='fajril'
###   @3='defcedcec'
###   @4='deffcs'
###   @5='frfwew'
# at 6708
#261107 14:35:42 server id 1  end_log_pos 6739 CRC32 0x91deaedd 	Xid = 488
COMMIT/*!*/;
# at 6739
#261107 14:35:42 server id 1  end_log_pos 6818 CRC32 0x492b475f 	Anonymous_GTID	last_committed=20	sequence_number=21	rbr_only=yes	original_committed_timestamp=1794036942732432	immediate_commit_timestamp=1794036942732432	transaction_length=318
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794036942732432 (2026-11-07 14:35:42.732432 SE Asia Standard Time)
# immediate_commit_timestamp=1794036942732432 (2026-11-07 14:35:42.732432 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794036942732432*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6818
#261107 14:35:42 server id 1  end_log_pos 6907 CRC32 0xb1781457 	Query	thread_id=39	exec_time=0	error_code=0
SET TIMESTAMP=1794036942/*!*/;
BEGIN
/*!*/;
# at 6907
#261107 14:35:42 server id 1  end_log_pos 6974 CRC32 0x6f76c31a 	Table_map: `db_lomba`.`pendaftaran` mapped to number 91
# at 6974
#261107 14:35:42 server id 1  end_log_pos 7026 CRC32 0xfe296ca2 	Write_rows: table id 91 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=9
###   @2='2026:11:07'
###   @3=1
###   @4=7
###   @5=1
# at 7026
#261107 14:35:42 server id 1  end_log_pos 7057 CRC32 0x2dc9ac9b 	Xid = 490
COMMIT/*!*/;
# at 7057
#261107 14:42:30 server id 1  end_log_pos 7134 CRC32 0xa6795368 	Anonymous_GTID	last_committed=21	sequence_number=22	rbr_only=no	original_committed_timestamp=1794037350729367	immediate_commit_timestamp=1794037350729367	transaction_length=235
# original_commit_timestamp=1794037350729367 (2026-11-07 14:42:30.729367 SE Asia Standard Time)
# immediate_commit_timestamp=1794037350729367 (2026-11-07 14:42:30.729367 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037350729367*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7134
#261107 14:42:30 server id 1  end_log_pos 7292 CRC32 0x4811e591 	Query	thread_id=64	exec_time=0	error_code=0	Xid = 512
use `db_lomba`/*!*/;
SET TIMESTAMP=1794037350/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE peserta ADD COLUMN password_hash VARCHAR(255) NULL
/*!*/;
# at 7292
#261107 14:43:03 server id 1  end_log_pos 7371 CRC32 0x6443e838 	Anonymous_GTID	last_committed=22	sequence_number=23	rbr_only=yes	original_committed_timestamp=1794037383935052	immediate_commit_timestamp=1794037383935052	transaction_length=479
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037383935052 (2026-11-07 14:43:03.935052 SE Asia Standard Time)
# immediate_commit_timestamp=1794037383935052 (2026-11-07 14:43:03.935052 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037383935052*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7371
#261107 14:43:03 server id 1  end_log_pos 7461 CRC32 0x90bc84f7 	Query	thread_id=65	exec_time=0	error_code=0
SET TIMESTAMP=1794037383/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 7461
#261107 14:43:03 server id 1  end_log_pos 7536 CRC32 0x70984e20 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 7536
#261107 14:43:03 server id 1  end_log_pos 7740 CRC32 0x942f23f6 	Update_rows: table id 94 flags: STMT_END_F
### UPDATE `db_lomba`.`peserta`
### WHERE
###   @1=1
###   @2='Andi Saputra'
###   @3='2024001'
###   @4='Informatika'
###   @5='081111111111'
###   @6=NULL
### SET
###   @1=1
###   @2='Andi Saputra'
###   @3='2024001'
###   @4='Informatika'
###   @5='081111111111'
###   @6='$2y$10$zKEaHl7eY1Ny/oQ4Bv.e.uyZ4Vp9ZppOtLdTtaQreeDu9NRyvAT7G'
# at 7740
#261107 14:43:03 server id 1  end_log_pos 7771 CRC32 0x50e4dde1 	Xid = 517
COMMIT/*!*/;
# at 7771
#261107 14:47:53 server id 1  end_log_pos 7850 CRC32 0xcfb3e7d2 	Anonymous_GTID	last_committed=23	sequence_number=24	rbr_only=yes	original_committed_timestamp=1794037673971645	immediate_commit_timestamp=1794037673971645	transaction_length=408
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037673971645 (2026-11-07 14:47:53.971645 SE Asia Standard Time)
# immediate_commit_timestamp=1794037673971645 (2026-11-07 14:47:53.971645 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037673971645*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7850
#261107 14:47:53 server id 1  end_log_pos 7931 CRC32 0x0c269a79 	Query	thread_id=98	exec_time=0	error_code=0
SET TIMESTAMP=1794037673/*!*/;
BEGIN
/*!*/;
# at 7931
#261107 14:47:53 server id 1  end_log_pos 8006 CRC32 0x74514291 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 8006
#261107 14:47:53 server id 1  end_log_pos 8148 CRC32 0x7bb9ad88 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=8
###   @2='Tes Dua'
###   @3='TES998'
###   @4='Informatika'
###   @5='0800000001'
###   @6='$2y$10$9Y/UlK/./8fdNWjygGnI8uYzc0e8GNleoAL.GBzOn9cbMnaZr1UCm'
# at 8148
#261107 14:47:53 server id 1  end_log_pos 8179 CRC32 0x862873c2 	Xid = 645
COMMIT/*!*/;
# at 8179
#261107 14:47:53 server id 1  end_log_pos 8258 CRC32 0xde16f1be 	Anonymous_GTID	last_committed=24	sequence_number=25	rbr_only=yes	original_committed_timestamp=1794037673996357	immediate_commit_timestamp=1794037673996357	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037673996357 (2026-11-07 14:47:53.996357 SE Asia Standard Time)
# immediate_commit_timestamp=1794037673996357 (2026-11-07 14:47:53.996357 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037673996357*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8258
#261107 14:47:53 server id 1  end_log_pos 8339 CRC32 0xda9c3eab 	Query	thread_id=99	exec_time=0	error_code=0
SET TIMESTAMP=1794037673/*!*/;
BEGIN
/*!*/;
# at 8339
#261107 14:47:53 server id 1  end_log_pos 8406 CRC32 0x44b9ceb8 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 8406
#261107 14:47:53 server id 1  end_log_pos 8458 CRC32 0xacb14be3 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=10
###   @2='2026:11:07'
###   @3=1
###   @4=8
###   @5=1
# at 8458
#261107 14:47:53 server id 1  end_log_pos 8489 CRC32 0x5a5779f6 	Xid = 649
COMMIT/*!*/;
# at 8489
#261107 14:47:55 server id 1  end_log_pos 8568 CRC32 0x7129b2f9 	Anonymous_GTID	last_committed=25	sequence_number=26	rbr_only=yes	original_committed_timestamp=1794037675160629	immediate_commit_timestamp=1794037675160629	transaction_length=328
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037675160629 (2026-11-07 14:47:55.160629 SE Asia Standard Time)
# immediate_commit_timestamp=1794037675160629 (2026-11-07 14:47:55.160629 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037675160629*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8568
#261107 14:47:55 server id 1  end_log_pos 8649 CRC32 0x04fc90b6 	Query	thread_id=107	exec_time=0	error_code=0
SET TIMESTAMP=1794037675/*!*/;
BEGIN
/*!*/;
# at 8649
#261107 14:47:55 server id 1  end_log_pos 8716 CRC32 0x3529434a 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 8716
#261107 14:47:55 server id 1  end_log_pos 8786 CRC32 0x07bac3a3 	Update_rows: table id 97 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=10
###   @2='2026:11:07'
###   @3=1
###   @4=8
###   @5=1
### SET
###   @1=10
###   @2='2026:11:07'
###   @3=2
###   @4=8
###   @5=1
# at 8786
#261107 14:47:55 server id 1  end_log_pos 8817 CRC32 0x723ab7c0 	Xid = 694
COMMIT/*!*/;
# at 8817
#261107 14:47:55 server id 1  end_log_pos 8896 CRC32 0xc836cdfd 	Anonymous_GTID	last_committed=26	sequence_number=27	rbr_only=yes	original_committed_timestamp=1794037675455721	immediate_commit_timestamp=1794037675455721	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037675455721 (2026-11-07 14:47:55.455721 SE Asia Standard Time)
# immediate_commit_timestamp=1794037675455721 (2026-11-07 14:47:55.455721 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037675455721*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8896
#261107 14:47:55 server id 1  end_log_pos 8977 CRC32 0x03b4da95 	Query	thread_id=114	exec_time=0	error_code=0
SET TIMESTAMP=1794037675/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 8977
#261107 14:47:55 server id 1  end_log_pos 9044 CRC32 0xd641cd7e 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 9044
#261107 14:47:55 server id 1  end_log_pos 9096 CRC32 0x0dd7cac1 	Delete_rows: table id 97 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=10
###   @2='2026:11:07'
###   @3=2
###   @4=8
###   @5=1
# at 9096
#261107 14:47:55 server id 1  end_log_pos 9127 CRC32 0xf018ba82 	Xid = 734
COMMIT/*!*/;
# at 9127
#261107 14:47:55 server id 1  end_log_pos 9206 CRC32 0x1b904b4b 	Anonymous_GTID	last_committed=27	sequence_number=28	rbr_only=yes	original_committed_timestamp=1794037675457936	immediate_commit_timestamp=1794037675457936	transaction_length=408
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037675457936 (2026-11-07 14:47:55.457936 SE Asia Standard Time)
# immediate_commit_timestamp=1794037675457936 (2026-11-07 14:47:55.457936 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037675457936*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9206
#261107 14:47:55 server id 1  end_log_pos 9287 CRC32 0x75c20796 	Query	thread_id=114	exec_time=0	error_code=0
SET TIMESTAMP=1794037675/*!*/;
BEGIN
/*!*/;
# at 9287
#261107 14:47:55 server id 1  end_log_pos 9362 CRC32 0x88da759f 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 9362
#261107 14:47:55 server id 1  end_log_pos 9504 CRC32 0x784ec63d 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=8
###   @2='Tes Dua'
###   @3='TES998'
###   @4='Informatika'
###   @5='0800000001'
###   @6='$2y$10$9Y/UlK/./8fdNWjygGnI8uYzc0e8GNleoAL.GBzOn9cbMnaZr1UCm'
# at 9504
#261107 14:47:55 server id 1  end_log_pos 9535 CRC32 0x4acfa879 	Xid = 735
COMMIT/*!*/;
# at 9535
#261107 14:51:56 server id 1  end_log_pos 9614 CRC32 0x43b01ae4 	Anonymous_GTID	last_committed=28	sequence_number=29	rbr_only=yes	original_committed_timestamp=1794037916254366	immediate_commit_timestamp=1794037916254366	transaction_length=410
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037916254366 (2026-11-07 14:51:56.254366 SE Asia Standard Time)
# immediate_commit_timestamp=1794037916254366 (2026-11-07 14:51:56.254366 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037916254366*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9614
#261107 14:51:56 server id 1  end_log_pos 9695 CRC32 0x4ce12053 	Query	thread_id=134	exec_time=0	error_code=0
SET TIMESTAMP=1794037916/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 9695
#261107 14:51:56 server id 1  end_log_pos 9770 CRC32 0x073cf92b 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 9770
#261107 14:51:56 server id 1  end_log_pos 9914 CRC32 0x377062fd 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=9
###   @2='Tes Tujuh'
###   @3='TES997'
###   @4='Informatika'
###   @5='0800000007'
###   @6='$2y$10$ZmFW.z21dw0OaaTG.6Vdu.ev5ogz83AeBVZyBl9CBeGPuG37QlMDq'
# at 9914
#261107 14:51:56 server id 1  end_log_pos 9945 CRC32 0x414c3e50 	Xid = 816
COMMIT/*!*/;
# at 9945
#261107 14:51:56 server id 1  end_log_pos 10024 CRC32 0xb0e440e6 	Anonymous_GTID	last_committed=29	sequence_number=30	rbr_only=yes	original_committed_timestamp=1794037916283429	immediate_commit_timestamp=1794037916283429	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037916283429 (2026-11-07 14:51:56.283429 SE Asia Standard Time)
# immediate_commit_timestamp=1794037916283429 (2026-11-07 14:51:56.283429 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037916283429*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10024
#261107 14:51:56 server id 1  end_log_pos 10105 CRC32 0xfceb4091 	Query	thread_id=135	exec_time=0	error_code=0
SET TIMESTAMP=1794037916/*!*/;
BEGIN
/*!*/;
# at 10105
#261107 14:51:56 server id 1  end_log_pos 10172 CRC32 0x4301f551 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 10172
#261107 14:51:56 server id 1  end_log_pos 10224 CRC32 0x051fc268 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=12
###   @2='2026:11:07'
###   @3=1
###   @4=9
###   @5=1
# at 10224
#261107 14:51:56 server id 1  end_log_pos 10255 CRC32 0x635a53d3 	Xid = 820
COMMIT/*!*/;
# at 10255
#261107 14:51:56 server id 1  end_log_pos 10334 CRC32 0x6e8af208 	Anonymous_GTID	last_committed=30	sequence_number=31	rbr_only=yes	original_committed_timestamp=1794037916738850	immediate_commit_timestamp=1794037916738850	transaction_length=328
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037916738850 (2026-11-07 14:51:56.738850 SE Asia Standard Time)
# immediate_commit_timestamp=1794037916738850 (2026-11-07 14:51:56.738850 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037916738850*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10334
#261107 14:51:56 server id 1  end_log_pos 10415 CRC32 0x71670284 	Query	thread_id=143	exec_time=0	error_code=0
SET TIMESTAMP=1794037916/*!*/;
BEGIN
/*!*/;
# at 10415
#261107 14:51:56 server id 1  end_log_pos 10482 CRC32 0x14d4126a 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 10482
#261107 14:51:56 server id 1  end_log_pos 10552 CRC32 0xc30a27f2 	Update_rows: table id 97 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=12
###   @2='2026:11:07'
###   @3=1
###   @4=9
###   @5=1
### SET
###   @1=12
###   @2='2026:11:07'
###   @3=2
###   @4=9
###   @5=1
# at 10552
#261107 14:51:56 server id 1  end_log_pos 10583 CRC32 0xb758a25f 	Xid = 865
COMMIT/*!*/;
# at 10583
#261107 14:51:56 server id 1  end_log_pos 10662 CRC32 0xfb8eddda 	Anonymous_GTID	last_committed=31	sequence_number=32	rbr_only=yes	original_committed_timestamp=1794037916978079	immediate_commit_timestamp=1794037916978079	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037916978079 (2026-11-07 14:51:56.978079 SE Asia Standard Time)
# immediate_commit_timestamp=1794037916978079 (2026-11-07 14:51:56.978079 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037916978079*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10662
#261107 14:51:56 server id 1  end_log_pos 10743 CRC32 0xafa342ad 	Query	thread_id=150	exec_time=0	error_code=0
SET TIMESTAMP=1794037916/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 10743
#261107 14:51:56 server id 1  end_log_pos 10810 CRC32 0x391dcdde 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 10810
#261107 14:51:56 server id 1  end_log_pos 10862 CRC32 0xd2d3146d 	Delete_rows: table id 97 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=12
###   @2='2026:11:07'
###   @3=2
###   @4=9
###   @5=1
# at 10862
#261107 14:51:56 server id 1  end_log_pos 10893 CRC32 0x2ce80ea1 	Xid = 905
COMMIT/*!*/;
# at 10893
#261107 14:51:56 server id 1  end_log_pos 10972 CRC32 0xfe837d92 	Anonymous_GTID	last_committed=32	sequence_number=33	rbr_only=yes	original_committed_timestamp=1794037916998105	immediate_commit_timestamp=1794037916998105	transaction_length=410
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794037916998105 (2026-11-07 14:51:56.998105 SE Asia Standard Time)
# immediate_commit_timestamp=1794037916998105 (2026-11-07 14:51:56.998105 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794037916998105*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10972
#261107 14:51:56 server id 1  end_log_pos 11053 CRC32 0xcb4b2894 	Query	thread_id=150	exec_time=0	error_code=0
SET TIMESTAMP=1794037916/*!*/;
BEGIN
/*!*/;
# at 11053
#261107 14:51:56 server id 1  end_log_pos 11128 CRC32 0x5c99b6f6 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 11128
#261107 14:51:56 server id 1  end_log_pos 11272 CRC32 0x791a3947 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=9
###   @2='Tes Tujuh'
###   @3='TES997'
###   @4='Informatika'
###   @5='0800000007'
###   @6='$2y$10$ZmFW.z21dw0OaaTG.6Vdu.ev5ogz83AeBVZyBl9CBeGPuG37QlMDq'
# at 11272
#261107 14:51:56 server id 1  end_log_pos 11303 CRC32 0x9ea29b3e 	Xid = 906
COMMIT/*!*/;
# at 11303
#261107 15:04:49 server id 1  end_log_pos 11382 CRC32 0x4c12c37b 	Anonymous_GTID	last_committed=33	sequence_number=34	rbr_only=yes	original_committed_timestamp=1794038689372207	immediate_commit_timestamp=1794038689372207	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038689372207 (2026-11-07 15:04:49.372207 SE Asia Standard Time)
# immediate_commit_timestamp=1794038689372207 (2026-11-07 15:04:49.372207 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038689372207*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11382
#261107 15:04:49 server id 1  end_log_pos 11463 CRC32 0x1d17d206 	Query	thread_id=281	exec_time=0	error_code=0
SET TIMESTAMP=1794038689/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 11463
#261107 15:04:49 server id 1  end_log_pos 11538 CRC32 0x4941200b 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 11538
#261107 15:04:49 server id 1  end_log_pos 11686 CRC32 0x7aa6d6d4 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=10
###   @2='Gate Dua'
###   @3='TESTGATE2'
###   @4='Informatika'
###   @5='081000000002'
###   @6='$2y$10$wJs2m8D1Mcrc2sO6esT5rOmjMM9waeo7fdV/K/vZqIAg6384IX8A6'
# at 11686
#261107 15:04:49 server id 1  end_log_pos 11717 CRC32 0xff5d150a 	Xid = 1444
COMMIT/*!*/;
# at 11717
#261107 15:04:49 server id 1  end_log_pos 11796 CRC32 0x200902fb 	Anonymous_GTID	last_committed=34	sequence_number=35	rbr_only=yes	original_committed_timestamp=1794038689489084	immediate_commit_timestamp=1794038689489084	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038689489084 (2026-11-07 15:04:49.489084 SE Asia Standard Time)
# immediate_commit_timestamp=1794038689489084 (2026-11-07 15:04:49.489084 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038689489084*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11796
#261107 15:04:49 server id 1  end_log_pos 11877 CRC32 0x69d41175 	Query	thread_id=282	exec_time=0	error_code=0
SET TIMESTAMP=1794038689/*!*/;
BEGIN
/*!*/;
# at 11877
#261107 15:04:49 server id 1  end_log_pos 11944 CRC32 0x033d1710 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 11944
#261107 15:04:49 server id 1  end_log_pos 11996 CRC32 0xfafc257a 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=14
###   @2='2026:11:07'
###   @3=1
###   @4=10
###   @5=1
# at 11996
#261107 15:04:49 server id 1  end_log_pos 12027 CRC32 0x75757dbf 	Xid = 1448
COMMIT/*!*/;
# at 12027
#261107 15:04:49 server id 1  end_log_pos 12106 CRC32 0xbd67dbad 	Anonymous_GTID	last_committed=35	sequence_number=36	rbr_only=yes	original_committed_timestamp=1794038689697511	immediate_commit_timestamp=1794038689697511	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038689697511 (2026-11-07 15:04:49.697511 SE Asia Standard Time)
# immediate_commit_timestamp=1794038689697511 (2026-11-07 15:04:49.697511 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038689697511*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 12106
#261107 15:04:49 server id 1  end_log_pos 12187 CRC32 0xc5a55673 	Query	thread_id=285	exec_time=0	error_code=0
SET TIMESTAMP=1794038689/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 12187
#261107 15:04:49 server id 1  end_log_pos 12254 CRC32 0xe8e67f34 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 12254
#261107 15:04:49 server id 1  end_log_pos 12306 CRC32 0xf7ef7665 	Delete_rows: table id 97 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=14
###   @2='2026:11:07'
###   @3=1
###   @4=10
###   @5=1
# at 12306
#261107 15:04:49 server id 1  end_log_pos 12337 CRC32 0x1f322a12 	Xid = 1469
COMMIT/*!*/;
# at 12337
#261107 15:04:49 server id 1  end_log_pos 12416 CRC32 0x975cd3ca 	Anonymous_GTID	last_committed=36	sequence_number=37	rbr_only=yes	original_committed_timestamp=1794038689714904	immediate_commit_timestamp=1794038689714904	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038689714904 (2026-11-07 15:04:49.714904 SE Asia Standard Time)
# immediate_commit_timestamp=1794038689714904 (2026-11-07 15:04:49.714904 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038689714904*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 12416
#261107 15:04:49 server id 1  end_log_pos 12497 CRC32 0x3d1d58f0 	Query	thread_id=285	exec_time=0	error_code=0
SET TIMESTAMP=1794038689/*!*/;
BEGIN
/*!*/;
# at 12497
#261107 15:04:49 server id 1  end_log_pos 12572 CRC32 0xe1288bca 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 12572
#261107 15:04:49 server id 1  end_log_pos 12720 CRC32 0x78ea1f33 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=10
###   @2='Gate Dua'
###   @3='TESTGATE2'
###   @4='Informatika'
###   @5='081000000002'
###   @6='$2y$10$wJs2m8D1Mcrc2sO6esT5rOmjMM9waeo7fdV/K/vZqIAg6384IX8A6'
# at 12720
#261107 15:04:49 server id 1  end_log_pos 12751 CRC32 0xeeacfd53 	Xid = 1470
COMMIT/*!*/;
# at 12751
#261107 15:05:31 server id 1  end_log_pos 12830 CRC32 0x366c4f16 	Anonymous_GTID	last_committed=37	sequence_number=38	rbr_only=yes	original_committed_timestamp=1794038731425647	immediate_commit_timestamp=1794038731425647	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038731425647 (2026-11-07 15:05:31.425647 SE Asia Standard Time)
# immediate_commit_timestamp=1794038731425647 (2026-11-07 15:05:31.425647 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038731425647*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 12830
#261107 15:05:31 server id 1  end_log_pos 12911 CRC32 0x39e6d22f 	Query	thread_id=291	exec_time=0	error_code=0
SET TIMESTAMP=1794038731/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 12911
#261107 15:05:31 server id 1  end_log_pos 12986 CRC32 0x8c16d378 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 12986
#261107 15:05:31 server id 1  end_log_pos 13135 CRC32 0x126878a8 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=11
###   @2='Gate Satu'
###   @3='TESTGATE1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$Hh4L8l7x3nbWml1S5i1xweulZH59vwhRnSQhny2UTbYB9IStGNLYO'
# at 13135
#261107 15:05:31 server id 1  end_log_pos 13166 CRC32 0x08998da2 	Xid = 1498
COMMIT/*!*/;
# at 13166
#261107 15:05:32 server id 1  end_log_pos 13245 CRC32 0x4f01bf00 	Anonymous_GTID	last_committed=38	sequence_number=39	rbr_only=yes	original_committed_timestamp=1794038732364200	immediate_commit_timestamp=1794038732364200	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038732364200 (2026-11-07 15:05:32.364200 SE Asia Standard Time)
# immediate_commit_timestamp=1794038732364200 (2026-11-07 15:05:32.364200 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038732364200*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 13245
#261107 15:05:32 server id 1  end_log_pos 13326 CRC32 0x6e3f5221 	Query	thread_id=299	exec_time=0	error_code=0
SET TIMESTAMP=1794038732/*!*/;
BEGIN
/*!*/;
# at 13326
#261107 15:05:32 server id 1  end_log_pos 13393 CRC32 0xfbaaa90d 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 13393
#261107 15:05:32 server id 1  end_log_pos 13445 CRC32 0xefa5db60 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=15
###   @2='2026:11:07'
###   @3=1
###   @4=11
###   @5=1
# at 13445
#261107 15:05:32 server id 1  end_log_pos 13476 CRC32 0x4eb46da2 	Xid = 1530
COMMIT/*!*/;
# at 13476
#261107 15:05:33 server id 1  end_log_pos 13555 CRC32 0x615d6e6b 	Anonymous_GTID	last_committed=39	sequence_number=40	rbr_only=yes	original_committed_timestamp=1794038733003133	immediate_commit_timestamp=1794038733003133	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038733003133 (2026-11-07 15:05:33.003133 SE Asia Standard Time)
# immediate_commit_timestamp=1794038733003133 (2026-11-07 15:05:33.003133 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038733003133*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 13555
#261107 15:05:33 server id 1  end_log_pos 13636 CRC32 0xef022b40 	Query	thread_id=308	exec_time=0	error_code=0
SET TIMESTAMP=1794038733/*!*/;
BEGIN
/*!*/;
# at 13636
#261107 15:05:33 server id 1  end_log_pos 13711 CRC32 0x551422b3 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 13711
#261107 15:05:33 server id 1  end_log_pos 13859 CRC32 0x5ab46e8c 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=12
###   @2='Gate Dua'
###   @3='TESTGATE2'
###   @4='Informatika'
###   @5='081000000002'
###   @6='$2y$10$shUDfhAS70uJ8UmcVvizsuvKTzO7/sxsOtIAoyXi9./FLKfVEKH.W'
# at 13859
#261107 15:05:33 server id 1  end_log_pos 13890 CRC32 0x4c5784ca 	Xid = 1579
COMMIT/*!*/;
# at 13890
#261107 15:05:33 server id 1  end_log_pos 13969 CRC32 0x98cbee54 	Anonymous_GTID	last_committed=40	sequence_number=41	rbr_only=yes	original_committed_timestamp=1794038733099653	immediate_commit_timestamp=1794038733099653	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038733099653 (2026-11-07 15:05:33.099653 SE Asia Standard Time)
# immediate_commit_timestamp=1794038733099653 (2026-11-07 15:05:33.099653 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038733099653*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 13969
#261107 15:05:33 server id 1  end_log_pos 14050 CRC32 0x0fbb215e 	Query	thread_id=309	exec_time=0	error_code=0
SET TIMESTAMP=1794038733/*!*/;
BEGIN
/*!*/;
# at 14050
#261107 15:05:33 server id 1  end_log_pos 14117 CRC32 0x5610c631 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 14117
#261107 15:05:33 server id 1  end_log_pos 14169 CRC32 0x880e8cd0 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=17
###   @2='2026:11:07'
###   @3=1
###   @4=12
###   @5=1
# at 14169
#261107 15:05:33 server id 1  end_log_pos 14200 CRC32 0x6c6acd9a 	Xid = 1583
COMMIT/*!*/;
# at 14200
#261107 15:05:33 server id 1  end_log_pos 14279 CRC32 0xee70b87d 	Anonymous_GTID	last_committed=41	sequence_number=42	rbr_only=yes	original_committed_timestamp=1794038733730438	immediate_commit_timestamp=1794038733730438	transaction_length=327
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038733730438 (2026-11-07 15:05:33.730438 SE Asia Standard Time)
# immediate_commit_timestamp=1794038733730438 (2026-11-07 15:05:33.730438 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038733730438*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 14279
#261107 15:05:33 server id 1  end_log_pos 14360 CRC32 0xdcc9fdc4 	Query	thread_id=312	exec_time=0	error_code=0
SET TIMESTAMP=1794038733/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 14360
#261107 15:05:33 server id 1  end_log_pos 14427 CRC32 0x73b0f7ed 	Table_map: `db_lomba`.`pendaftaran` mapped to number 97
# at 14427
#261107 15:05:33 server id 1  end_log_pos 14496 CRC32 0x97cddf9b 	Delete_rows: table id 97 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=15
###   @2='2026:11:07'
###   @3=1
###   @4=11
###   @5=1
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=17
###   @2='2026:11:07'
###   @3=1
###   @4=12
###   @5=1
# at 14496
#261107 15:05:33 server id 1  end_log_pos 14527 CRC32 0x619c1691 	Xid = 1604
COMMIT/*!*/;
# at 14527
#261107 15:05:33 server id 1  end_log_pos 14606 CRC32 0xa4ea9f32 	Anonymous_GTID	last_committed=42	sequence_number=43	rbr_only=yes	original_committed_timestamp=1794038733733662	immediate_commit_timestamp=1794038733733662	transaction_length=528
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794038733733662 (2026-11-07 15:05:33.733662 SE Asia Standard Time)
# immediate_commit_timestamp=1794038733733662 (2026-11-07 15:05:33.733662 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038733733662*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 14606
#261107 15:05:33 server id 1  end_log_pos 14687 CRC32 0x833f81c6 	Query	thread_id=312	exec_time=0	error_code=0
SET TIMESTAMP=1794038733/*!*/;
BEGIN
/*!*/;
# at 14687
#261107 15:05:33 server id 1  end_log_pos 14762 CRC32 0xa6ee16f1 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 14762
#261107 15:05:33 server id 1  end_log_pos 15024 CRC32 0xac71a4b5 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=11
###   @2='Gate Satu'
###   @3='TESTGATE1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$Hh4L8l7x3nbWml1S5i1xweulZH59vwhRnSQhny2UTbYB9IStGNLYO'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=12
###   @2='Gate Dua'
###   @3='TESTGATE2'
###   @4='Informatika'
###   @5='081000000002'
###   @6='$2y$10$shUDfhAS70uJ8UmcVvizsuvKTzO7/sxsOtIAoyXi9./FLKfVEKH.W'
# at 15024
#261107 15:05:33 server id 1  end_log_pos 15055 CRC32 0x27051001 	Xid = 1605
COMMIT/*!*/;
# at 15055
#261107 15:07:59 server id 1  end_log_pos 15134 CRC32 0x5ed58923 	Anonymous_GTID	last_committed=43	sequence_number=44	rbr_only=no	original_committed_timestamp=1794038880195172	immediate_commit_timestamp=1794038880195172	transaction_length=777
# original_commit_timestamp=1794038880195172 (2026-11-07 15:08:00.195172 SE Asia Standard Time)
# immediate_commit_timestamp=1794038880195172 (2026-11-07 15:08:00.195172 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794038880195172*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 15134
#261107 15:07:59 server id 1  end_log_pos 15832 CRC32 0x6f308b4c 	Query	thread_id=324	exec_time=0	error_code=0	Xid = 1655
SET TIMESTAMP=1794038879/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS pembayaran (
  id_pembayaran INT NOT NULL AUTO_INCREMENT,
  id_pendaftaran INT NOT NULL,
  metode VARCHAR(20) NOT NULL DEFAULT 'QRIS',
  jumlah DECIMAL(12,2) NOT NULL,
  status ENUM('Menunggu','Terverifikasi','Ditolak') NOT NULL DEFAULT 'Menunggu',
  referensi VARCHAR(100) DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_pembayaran),
  UNIQUE KEY unik_pembayaran_pendaftaran (id_pendaftaran),
  CONSTRAINT pembayaran_ibfk_1 FOREIGN KEY (id_pendaftaran) REFERENCES pendaftaran (id_pendaftaran)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
/*!*/;
# at 15832
#261107 15:13:23 server id 1  end_log_pos 15911 CRC32 0x30bd84d4 	Anonymous_GTID	last_committed=44	sequence_number=45	rbr_only=no	original_committed_timestamp=1794039203165665	immediate_commit_timestamp=1794039203165665	transaction_length=768
# original_commit_timestamp=1794039203165665 (2026-11-07 15:13:23.165665 SE Asia Standard Time)
# immediate_commit_timestamp=1794039203165665 (2026-11-07 15:13:23.165665 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039203165665*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 15911
#261107 15:13:23 server id 1  end_log_pos 16600 CRC32 0x955d1eb6 	Query	thread_id=330	exec_time=0	error_code=0
SET TIMESTAMP=1794039203/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS pembayaran (
  id_pembayaran INT NOT NULL AUTO_INCREMENT,
  id_pendaftaran INT NOT NULL,
  metode VARCHAR(20) NOT NULL DEFAULT 'QRIS',
  jumlah DECIMAL(12,2) NOT NULL,
  status ENUM('Menunggu','Terverifikasi','Ditolak') NOT NULL DEFAULT 'Menunggu',
  referensi VARCHAR(100) DEFAULT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_pembayaran),
  UNIQUE KEY unik_pembayaran_pendaftaran (id_pendaftaran),
  CONSTRAINT pembayaran_ibfk_1 FOREIGN KEY (id_pendaftaran) REFERENCES pendaftaran (id_pendaftaran)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
/*!*/;
# at 16600
#261107 15:15:11 server id 1  end_log_pos 16679 CRC32 0xa60902e4 	Anonymous_GTID	last_committed=45	sequence_number=46	rbr_only=yes	original_committed_timestamp=1794039311278869	immediate_commit_timestamp=1794039311278869	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039311278869 (2026-11-07 15:15:11.278869 SE Asia Standard Time)
# immediate_commit_timestamp=1794039311278869 (2026-11-07 15:15:11.278869 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039311278869*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 16679
#261107 15:15:11 server id 1  end_log_pos 16760 CRC32 0x65aeb15d 	Query	thread_id=341	exec_time=0	error_code=0
SET TIMESTAMP=1794039311/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 16760
#261107 15:15:11 server id 1  end_log_pos 16835 CRC32 0x508dc002 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 16835
#261107 15:15:11 server id 1  end_log_pos 16984 CRC32 0x7599c091 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=13
###   @2='Qris Satu'
###   @3='TESTQRIS1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$dFsBeNnNv43rm4QFWY420u.04xnaBJMtXIcsFmvsrFKJVqNhPP0c.'
# at 16984
#261107 15:15:11 server id 1  end_log_pos 17015 CRC32 0xebd17c83 	Xid = 1728
COMMIT/*!*/;
# at 17015
#261107 15:15:11 server id 1  end_log_pos 17094 CRC32 0x4f21df51 	Anonymous_GTID	last_committed=46	sequence_number=47	rbr_only=yes	original_committed_timestamp=1794039311702258	immediate_commit_timestamp=1794039311702258	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039311702258 (2026-11-07 15:15:11.702258 SE Asia Standard Time)
# immediate_commit_timestamp=1794039311702258 (2026-11-07 15:15:11.702258 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039311702258*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17094
#261107 15:15:11 server id 1  end_log_pos 17175 CRC32 0xd0e4b41e 	Query	thread_id=347	exec_time=0	error_code=0
SET TIMESTAMP=1794039311/*!*/;
BEGIN
/*!*/;
# at 17175
#261107 15:15:11 server id 1  end_log_pos 17242 CRC32 0x59f951d9 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 17242
#261107 15:15:11 server id 1  end_log_pos 17294 CRC32 0x8e2054e9 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=18
###   @2='2026:11:07'
###   @3=1
###   @4=13
###   @5=1
# at 17294
#261107 15:15:11 server id 1  end_log_pos 17325 CRC32 0xef56717c 	Xid = 1752
COMMIT/*!*/;
# at 17325
#261107 15:15:12 server id 1  end_log_pos 17404 CRC32 0xcf10daf8 	Anonymous_GTID	last_committed=47	sequence_number=48	rbr_only=yes	original_committed_timestamp=1794039312294715	immediate_commit_timestamp=1794039312294715	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039312294715 (2026-11-07 15:15:12.294715 SE Asia Standard Time)
# immediate_commit_timestamp=1794039312294715 (2026-11-07 15:15:12.294715 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039312294715*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17404
#261107 15:15:12 server id 1  end_log_pos 17485 CRC32 0xbf582f96 	Query	thread_id=362	exec_time=0	error_code=0
SET TIMESTAMP=1794039312/*!*/;
BEGIN
/*!*/;
# at 17485
#261107 15:15:12 server id 1  end_log_pos 17552 CRC32 0xf388d223 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 17552
#261107 15:15:12 server id 1  end_log_pos 17622 CRC32 0x7f937f5a 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=18
###   @2='2026:11:07'
###   @3=1
###   @4=13
###   @5=1
### SET
###   @1=18
###   @2='2026:11:07'
###   @3=2
###   @4=13
###   @5=1
# at 17622
#261107 15:15:12 server id 1  end_log_pos 17702 CRC32 0x020c9fa3 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 17702
#261107 15:15:12 server id 1  end_log_pos 17792 CRC32 0xbe8e081d 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=1
###   @2=18
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-18-20261107081512'
###   @7='2026-11-07 15:15:12'
# at 17792
#261107 15:15:12 server id 1  end_log_pos 17823 CRC32 0xdf195706 	Xid = 1821
COMMIT/*!*/;
# at 17823
#261107 15:15:12 server id 1  end_log_pos 17902 CRC32 0xf61c62ab 	Anonymous_GTID	last_committed=48	sequence_number=49	rbr_only=yes	original_committed_timestamp=1794039312852271	immediate_commit_timestamp=1794039312852271	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039312852271 (2026-11-07 15:15:12.852271 SE Asia Standard Time)
# immediate_commit_timestamp=1794039312852271 (2026-11-07 15:15:12.852271 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039312852271*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17902
#261107 15:15:12 server id 1  end_log_pos 17983 CRC32 0x0c523223 	Query	thread_id=388	exec_time=0	error_code=0
SET TIMESTAMP=1794039312/*!*/;
BEGIN
/*!*/;
# at 17983
#261107 15:15:12 server id 1  end_log_pos 18061 CRC32 0xe933d194 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 18061
#261107 15:15:12 server id 1  end_log_pos 18190 CRC32 0x0146e7d1 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=4
###   @2='Lomba Gratis Tes'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
# at 18190
#261107 15:15:12 server id 1  end_log_pos 18221 CRC32 0x3b7d4ec0 	Xid = 1952
COMMIT/*!*/;
# at 18221
#261107 15:15:12 server id 1  end_log_pos 18300 CRC32 0x3be7c378 	Anonymous_GTID	last_committed=49	sequence_number=50	rbr_only=yes	original_committed_timestamp=1794039312950737	immediate_commit_timestamp=1794039312950737	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039312950737 (2026-11-07 15:15:12.950737 SE Asia Standard Time)
# immediate_commit_timestamp=1794039312950737 (2026-11-07 15:15:12.950737 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039312950737*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18300
#261107 15:15:12 server id 1  end_log_pos 18381 CRC32 0x96897fb8 	Query	thread_id=389	exec_time=0	error_code=0
SET TIMESTAMP=1794039312/*!*/;
BEGIN
/*!*/;
# at 18381
#261107 15:15:12 server id 1  end_log_pos 18456 CRC32 0xd608fce1 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 18456
#261107 15:15:12 server id 1  end_log_pos 18604 CRC32 0xcb08747a 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=14
###   @2='Qris Dua'
###   @3='TESTQRIS2'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$pLlpdue3DF9htxFPDxzmc.wZ.8TB889seTFPBwmhdFEmlI7jT78ea'
# at 18604
#261107 15:15:12 server id 1  end_log_pos 18635 CRC32 0x6f2bbe72 	Xid = 1956
COMMIT/*!*/;
# at 18635
#261107 15:15:13 server id 1  end_log_pos 18714 CRC32 0x3946cd1d 	Anonymous_GTID	last_committed=50	sequence_number=51	rbr_only=yes	original_committed_timestamp=1794039313174752	immediate_commit_timestamp=1794039313174752	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039313174752 (2026-11-07 15:15:13.174752 SE Asia Standard Time)
# immediate_commit_timestamp=1794039313174752 (2026-11-07 15:15:13.174752 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039313174752*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18714
#261107 15:15:13 server id 1  end_log_pos 18795 CRC32 0x8257ef91 	Query	thread_id=395	exec_time=0	error_code=0
SET TIMESTAMP=1794039313/*!*/;
BEGIN
/*!*/;
# at 18795
#261107 15:15:13 server id 1  end_log_pos 18862 CRC32 0xfbe81830 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 18862
#261107 15:15:13 server id 1  end_log_pos 18914 CRC32 0xf9e68586 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=19
###   @2='2026:11:07'
###   @3=2
###   @4=14
###   @5=4
# at 18914
#261107 15:15:13 server id 1  end_log_pos 18945 CRC32 0xde58f86e 	Xid = 1980
COMMIT/*!*/;
# at 18945
#261107 15:15:13 server id 1  end_log_pos 19024 CRC32 0x3377ba40 	Anonymous_GTID	last_committed=51	sequence_number=52	rbr_only=yes	original_committed_timestamp=1794039313389542	immediate_commit_timestamp=1794039313389542	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039313389542 (2026-11-07 15:15:13.389542 SE Asia Standard Time)
# immediate_commit_timestamp=1794039313389542 (2026-11-07 15:15:13.389542 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039313389542*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19024
#261107 15:15:13 server id 1  end_log_pos 19105 CRC32 0xf1109ea2 	Query	thread_id=401	exec_time=0	error_code=0
SET TIMESTAMP=1794039313/*!*/;
BEGIN
/*!*/;
# at 19105
#261107 15:15:13 server id 1  end_log_pos 19183 CRC32 0x98e34588 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 19183
#261107 15:15:13 server id 1  end_log_pos 19312 CRC32 0xf63cfa31 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=5
###   @2='Lomba Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=0.00
###   @9=1
###   @10=1
# at 19312
#261107 15:15:13 server id 1  end_log_pos 19343 CRC32 0xd9e83c4f 	Xid = 2014
COMMIT/*!*/;
# at 19343
#261107 15:15:13 server id 1  end_log_pos 19422 CRC32 0x427544b8 	Anonymous_GTID	last_committed=52	sequence_number=53	rbr_only=yes	original_committed_timestamp=1794039313521681	immediate_commit_timestamp=1794039313521681	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039313521681 (2026-11-07 15:15:13.521681 SE Asia Standard Time)
# immediate_commit_timestamp=1794039313521681 (2026-11-07 15:15:13.521681 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039313521681*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19422
#261107 15:15:13 server id 1  end_log_pos 19503 CRC32 0x0809db22 	Query	thread_id=402	exec_time=0	error_code=0
SET TIMESTAMP=1794039313/*!*/;
BEGIN
/*!*/;
# at 19503
#261107 15:15:13 server id 1  end_log_pos 19578 CRC32 0x1393194a 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 19578
#261107 15:15:13 server id 1  end_log_pos 19727 CRC32 0xa2888870 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=15
###   @2='Qris Tiga'
###   @3='TESTQRIS3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$F/hpndDnAgBqyCkvrwxmbOFE4K2dP1B4zfaFeOIt17aHRUFWSCnuG'
# at 19727
#261107 15:15:13 server id 1  end_log_pos 19758 CRC32 0x7877d3ec 	Xid = 2018
COMMIT/*!*/;
# at 19758
#261107 15:15:13 server id 1  end_log_pos 19837 CRC32 0xc742c3a3 	Anonymous_GTID	last_committed=53	sequence_number=54	rbr_only=yes	original_committed_timestamp=1794039313750546	immediate_commit_timestamp=1794039313750546	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039313750546 (2026-11-07 15:15:13.750546 SE Asia Standard Time)
# immediate_commit_timestamp=1794039313750546 (2026-11-07 15:15:13.750546 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039313750546*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19837
#261107 15:15:13 server id 1  end_log_pos 19918 CRC32 0xa27174b4 	Query	thread_id=408	exec_time=0	error_code=0
SET TIMESTAMP=1794039313/*!*/;
BEGIN
/*!*/;
# at 19918
#261107 15:15:13 server id 1  end_log_pos 19985 CRC32 0xe93800de 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 19985
#261107 15:15:13 server id 1  end_log_pos 20037 CRC32 0x017a603c 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=20
###   @2='2026:11:07'
###   @3=2
###   @4=15
###   @5=5
# at 20037
#261107 15:15:13 server id 1  end_log_pos 20068 CRC32 0xf96db8d6 	Xid = 2042
COMMIT/*!*/;
# at 20068
#261107 15:15:13 server id 1  end_log_pos 20147 CRC32 0x6e4456a1 	Anonymous_GTID	last_committed=54	sequence_number=55	rbr_only=yes	original_committed_timestamp=1794039313866628	immediate_commit_timestamp=1794039313866628	transaction_length=416
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039313866628 (2026-11-07 15:15:13.866628 SE Asia Standard Time)
# immediate_commit_timestamp=1794039313866628 (2026-11-07 15:15:13.866628 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039313866628*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 20147
#261107 15:15:13 server id 1  end_log_pos 20228 CRC32 0x1231e503 	Query	thread_id=409	exec_time=0	error_code=0
SET TIMESTAMP=1794039313/*!*/;
BEGIN
/*!*/;
# at 20228
#261107 15:15:13 server id 1  end_log_pos 20303 CRC32 0x193d6da2 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 20303
#261107 15:15:13 server id 1  end_log_pos 20453 CRC32 0x4d30191e 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=16
###   @2='Qris Empat'
###   @3='TESTQRIS4'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$ER2K6HLJ8mJ9XNztYua1GuQAkh3IaXU.UkitqzAYjYcV0cdp.drSu'
# at 20453
#261107 15:15:13 server id 1  end_log_pos 20484 CRC32 0xa977ece7 	Xid = 2055
COMMIT/*!*/;
# at 20484
#261107 15:15:14 server id 1  end_log_pos 20563 CRC32 0x54ee76cf 	Anonymous_GTID	last_committed=55	sequence_number=56	rbr_only=yes	original_committed_timestamp=1794039314119934	immediate_commit_timestamp=1794039314119934	transaction_length=404
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039314119934 (2026-11-07 15:15:14.119934 SE Asia Standard Time)
# immediate_commit_timestamp=1794039314119934 (2026-11-07 15:15:14.119934 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039314119934*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 20563
#261107 15:15:14 server id 1  end_log_pos 20644 CRC32 0x6dd6ea89 	Query	thread_id=417	exec_time=0	error_code=0
SET TIMESTAMP=1794039314/*!*/;
BEGIN
/*!*/;
# at 20644
#261107 15:15:14 server id 1  end_log_pos 20722 CRC32 0x678f1071 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 20722
#261107 15:15:14 server id 1  end_log_pos 20857 CRC32 0x2c3c7667 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=6
###   @2='Lomba Bayar Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=10000.00
###   @9=1
###   @10=1
# at 20857
#261107 15:15:14 server id 1  end_log_pos 20888 CRC32 0x22d223e1 	Xid = 2095
COMMIT/*!*/;
# at 20888
#261107 15:15:14 server id 1  end_log_pos 20967 CRC32 0x16a410e4 	Anonymous_GTID	last_committed=56	sequence_number=57	rbr_only=yes	original_committed_timestamp=1794039314209851	immediate_commit_timestamp=1794039314209851	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039314209851 (2026-11-07 15:15:14.209851 SE Asia Standard Time)
# immediate_commit_timestamp=1794039314209851 (2026-11-07 15:15:14.209851 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039314209851*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 20967
#261107 15:15:14 server id 1  end_log_pos 21048 CRC32 0x5607ab4e 	Query	thread_id=418	exec_time=0	error_code=0
SET TIMESTAMP=1794039314/*!*/;
BEGIN
/*!*/;
# at 21048
#261107 15:15:14 server id 1  end_log_pos 21123 CRC32 0x8334b3f3 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 21123
#261107 15:15:14 server id 1  end_log_pos 21272 CRC32 0xcae0c85e 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=17
###   @2='Qris Lima'
###   @3='TESTQRIS5'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$0zVEFxp7ahXfcCaQdWB3bu58akIE6gKYIbuhb1DEovqnRbRwEeOSO'
# at 21272
#261107 15:15:14 server id 1  end_log_pos 21303 CRC32 0x71199102 	Xid = 2099
COMMIT/*!*/;
# at 21303
#261107 15:15:14 server id 1  end_log_pos 21382 CRC32 0xc8e425fe 	Anonymous_GTID	last_committed=57	sequence_number=58	rbr_only=yes	original_committed_timestamp=1794039314417353	immediate_commit_timestamp=1794039314417353	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039314417353 (2026-11-07 15:15:14.417353 SE Asia Standard Time)
# immediate_commit_timestamp=1794039314417353 (2026-11-07 15:15:14.417353 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039314417353*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 21382
#261107 15:15:14 server id 1  end_log_pos 21463 CRC32 0xcaac9c0a 	Query	thread_id=424	exec_time=0	error_code=0
SET TIMESTAMP=1794039314/*!*/;
BEGIN
/*!*/;
# at 21463
#261107 15:15:14 server id 1  end_log_pos 21530 CRC32 0x49f8a0e2 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 21530
#261107 15:15:14 server id 1  end_log_pos 21582 CRC32 0x798edfd9 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=21
###   @2='2026:11:07'
###   @3=1
###   @4=17
###   @5=6
# at 21582
#261107 15:15:14 server id 1  end_log_pos 21613 CRC32 0x86e30c79 	Xid = 2123
COMMIT/*!*/;
# at 21613
#261107 15:15:14 server id 1  end_log_pos 21692 CRC32 0xb6a8e87b 	Anonymous_GTID	last_committed=58	sequence_number=59	rbr_only=yes	original_committed_timestamp=1794039314522168	immediate_commit_timestamp=1794039314522168	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039314522168 (2026-11-07 15:15:14.522168 SE Asia Standard Time)
# immediate_commit_timestamp=1794039314522168 (2026-11-07 15:15:14.522168 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039314522168*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 21692
#261107 15:15:14 server id 1  end_log_pos 21773 CRC32 0x7d3f5491 	Query	thread_id=425	exec_time=0	error_code=0
SET TIMESTAMP=1794039314/*!*/;
BEGIN
/*!*/;
# at 21773
#261107 15:15:14 server id 1  end_log_pos 21848 CRC32 0x51abdb3c 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 21848
#261107 15:15:14 server id 1  end_log_pos 21997 CRC32 0x7f235d0a 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=18
###   @2='Qris Enam'
###   @3='TESTQRIS6'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$C/6mDV.FajUidv4Fkkl/8eV4Qpe8C1DxKi1fy/GHDkdr9nBDaqdkO'
# at 21997
#261107 15:15:14 server id 1  end_log_pos 22028 CRC32 0x9e5cf474 	Xid = 2133
COMMIT/*!*/;
# at 22028
#261107 15:15:14 server id 1  end_log_pos 22107 CRC32 0x2f7ea2c4 	Anonymous_GTID	last_committed=59	sequence_number=60	rbr_only=yes	original_committed_timestamp=1794039314768968	immediate_commit_timestamp=1794039314768968	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039314768968 (2026-11-07 15:15:14.768968 SE Asia Standard Time)
# immediate_commit_timestamp=1794039314768968 (2026-11-07 15:15:14.768968 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039314768968*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22107
#261107 15:15:14 server id 1  end_log_pos 22188 CRC32 0xa9cbba5e 	Query	thread_id=431	exec_time=0	error_code=0
SET TIMESTAMP=1794039314/*!*/;
BEGIN
/*!*/;
# at 22188
#261107 15:15:14 server id 1  end_log_pos 22255 CRC32 0x158c0749 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 22255
#261107 15:15:14 server id 1  end_log_pos 22307 CRC32 0x4562e506 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=22
###   @2='2026:11:07'
###   @3=1
###   @4=18
###   @5=6
# at 22307
#261107 15:15:14 server id 1  end_log_pos 22338 CRC32 0x9fc0c748 	Xid = 2157
COMMIT/*!*/;
# at 22338
#261107 15:15:14 server id 1  end_log_pos 22417 CRC32 0x637de083 	Anonymous_GTID	last_committed=60	sequence_number=61	rbr_only=yes	original_committed_timestamp=1794039314909064	immediate_commit_timestamp=1794039314909064	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039314909064 (2026-11-07 15:15:14.909064 SE Asia Standard Time)
# immediate_commit_timestamp=1794039314909064 (2026-11-07 15:15:14.909064 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039314909064*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22417
#261107 15:15:14 server id 1  end_log_pos 22498 CRC32 0xddbd0799 	Query	thread_id=438	exec_time=0	error_code=0
SET TIMESTAMP=1794039314/*!*/;
BEGIN
/*!*/;
# at 22498
#261107 15:15:14 server id 1  end_log_pos 22565 CRC32 0x1a4236cf 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 22565
#261107 15:15:14 server id 1  end_log_pos 22635 CRC32 0xf34eabb0 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=21
###   @2='2026:11:07'
###   @3=1
###   @4=17
###   @5=6
### SET
###   @1=21
###   @2='2026:11:07'
###   @3=2
###   @4=17
###   @5=6
# at 22635
#261107 15:15:14 server id 1  end_log_pos 22715 CRC32 0xbd9d7394 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 22715
#261107 15:15:14 server id 1  end_log_pos 22805 CRC32 0xcf4a13af 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=3
###   @2=21
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-21-20261107081514'
###   @7='2026-11-07 15:15:14'
# at 22805
#261107 15:15:14 server id 1  end_log_pos 22836 CRC32 0xdf4f320e 	Xid = 2193
COMMIT/*!*/;
# at 22836
#261107 15:15:15 server id 1  end_log_pos 22915 CRC32 0x972075ad 	Anonymous_GTID	last_committed=61	sequence_number=62	rbr_only=yes	original_committed_timestamp=1794039315064125	immediate_commit_timestamp=1794039315064125	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039315064125 (2026-11-07 15:15:15.064125 SE Asia Standard Time)
# immediate_commit_timestamp=1794039315064125 (2026-11-07 15:15:15.064125 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039315064125*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22915
#261107 15:15:15 server id 1  end_log_pos 23002 CRC32 0xe1e51533 	Query	thread_id=446	exec_time=0	error_code=0
SET TIMESTAMP=1794039315/*!*/;
BEGIN
/*!*/;
# at 23002
#261107 15:15:15 server id 1  end_log_pos 23082 CRC32 0x844620e8 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 23082
#261107 15:15:15 server id 1  end_log_pos 23172 CRC32 0xbfabfdcc 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=4
###   @2=22
###   @3='QRIS'
###   @4=10000.00
###   @5=1
###   @6='QRIS-DEMO-22-20261107081515'
###   @7='2026-11-07 15:15:15'
# at 23172
#261107 15:15:15 server id 1  end_log_pos 23203 CRC32 0x4226dad8 	Xid = 2252
COMMIT/*!*/;
# at 23203
#261107 15:15:15 server id 1  end_log_pos 23282 CRC32 0x37c69f41 	Anonymous_GTID	last_committed=62	sequence_number=63	rbr_only=yes	original_committed_timestamp=1794039315330084	immediate_commit_timestamp=1794039315330084	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039315330084 (2026-11-07 15:15:15.330084 SE Asia Standard Time)
# immediate_commit_timestamp=1794039315330084 (2026-11-07 15:15:15.330084 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039315330084*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23282
#261107 15:15:15 server id 1  end_log_pos 23363 CRC32 0x4c3ce72d 	Query	thread_id=456	exec_time=0	error_code=0
SET TIMESTAMP=1794039315/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 23363
#261107 15:15:15 server id 1  end_log_pos 23443 CRC32 0x83452531 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 23443
#261107 15:15:15 server id 1  end_log_pos 23643 CRC32 0x3cb4bc1f 	Delete_rows: table id 212 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=1
###   @2=18
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-18-20261107081512'
###   @7='2026-11-07 15:15:12'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=3
###   @2=21
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-21-20261107081514'
###   @7='2026-11-07 15:15:14'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=4
###   @2=22
###   @3='QRIS'
###   @4=10000.00
###   @5=1
###   @6='QRIS-DEMO-22-20261107081515'
###   @7='2026-11-07 15:15:15'
# at 23643
#261107 15:15:15 server id 1  end_log_pos 23674 CRC32 0xe96a83bd 	Xid = 2296
COMMIT/*!*/;
# at 23674
#261107 15:15:15 server id 1  end_log_pos 23753 CRC32 0x4e53f091 	Anonymous_GTID	last_committed=63	sequence_number=64	rbr_only=yes	original_committed_timestamp=1794039315331482	immediate_commit_timestamp=1794039315331482	transaction_length=378
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039315331482 (2026-11-07 15:15:15.331482 SE Asia Standard Time)
# immediate_commit_timestamp=1794039315331482 (2026-11-07 15:15:15.331482 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039315331482*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23753
#261107 15:15:15 server id 1  end_log_pos 23834 CRC32 0xd31fe5b5 	Query	thread_id=456	exec_time=0	error_code=0
SET TIMESTAMP=1794039315/*!*/;
BEGIN
/*!*/;
# at 23834
#261107 15:15:15 server id 1  end_log_pos 23901 CRC32 0xa5330012 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 23901
#261107 15:15:15 server id 1  end_log_pos 24021 CRC32 0x839e61bf 	Delete_rows: table id 213 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=18
###   @2='2026:11:07'
###   @3=2
###   @4=13
###   @5=1
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=19
###   @2='2026:11:07'
###   @3=2
###   @4=14
###   @5=4
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=20
###   @2='2026:11:07'
###   @3=2
###   @4=15
###   @5=5
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=21
###   @2='2026:11:07'
###   @3=2
###   @4=17
###   @5=6
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=22
###   @2='2026:11:07'
###   @3=1
###   @4=18
###   @5=6
# at 24021
#261107 15:15:15 server id 1  end_log_pos 24052 CRC32 0xb0bee0c4 	Xid = 2297
COMMIT/*!*/;
# at 24052
#261107 15:15:15 server id 1  end_log_pos 24131 CRC32 0xa91cc458 	Anonymous_GTID	last_committed=64	sequence_number=65	rbr_only=yes	original_committed_timestamp=1794039315332530	immediate_commit_timestamp=1794039315332530	transaction_length=985
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039315332530 (2026-11-07 15:15:15.332530 SE Asia Standard Time)
# immediate_commit_timestamp=1794039315332530 (2026-11-07 15:15:15.332530 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039315332530*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24131
#261107 15:15:15 server id 1  end_log_pos 24212 CRC32 0x3c40776d 	Query	thread_id=456	exec_time=0	error_code=0
SET TIMESTAMP=1794039315/*!*/;
BEGIN
/*!*/;
# at 24212
#261107 15:15:15 server id 1  end_log_pos 24287 CRC32 0x444aa1d2 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 24287
#261107 15:15:15 server id 1  end_log_pos 25006 CRC32 0x8802d5ad 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=13
###   @2='Qris Satu'
###   @3='TESTQRIS1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$dFsBeNnNv43rm4QFWY420u.04xnaBJMtXIcsFmvsrFKJVqNhPP0c.'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=14
###   @2='Qris Dua'
###   @3='TESTQRIS2'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$pLlpdue3DF9htxFPDxzmc.wZ.8TB889seTFPBwmhdFEmlI7jT78ea'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=15
###   @2='Qris Tiga'
###   @3='TESTQRIS3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$F/hpndDnAgBqyCkvrwxmbOFE4K2dP1B4zfaFeOIt17aHRUFWSCnuG'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=16
###   @2='Qris Empat'
###   @3='TESTQRIS4'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$ER2K6HLJ8mJ9XNztYua1GuQAkh3IaXU.UkitqzAYjYcV0cdp.drSu'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=17
###   @2='Qris Lima'
###   @3='TESTQRIS5'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$0zVEFxp7ahXfcCaQdWB3bu58akIE6gKYIbuhb1DEovqnRbRwEeOSO'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=18
###   @2='Qris Enam'
###   @3='TESTQRIS6'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$C/6mDV.FajUidv4Fkkl/8eV4Qpe8C1DxKi1fy/GHDkdr9nBDaqdkO'
# at 25006
#261107 15:15:15 server id 1  end_log_pos 25037 CRC32 0xa6720807 	Xid = 2298
COMMIT/*!*/;
# at 25037
#261107 15:15:15 server id 1  end_log_pos 25116 CRC32 0xe6f53c0f 	Anonymous_GTID	last_committed=65	sequence_number=66	rbr_only=yes	original_committed_timestamp=1794039315333521	immediate_commit_timestamp=1794039315333521	transaction_length=590
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039315333521 (2026-11-07 15:15:15.333521 SE Asia Standard Time)
# immediate_commit_timestamp=1794039315333521 (2026-11-07 15:15:15.333521 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039315333521*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25116
#261107 15:15:15 server id 1  end_log_pos 25197 CRC32 0x38586572 	Query	thread_id=456	exec_time=0	error_code=0
SET TIMESTAMP=1794039315/*!*/;
BEGIN
/*!*/;
# at 25197
#261107 15:15:15 server id 1  end_log_pos 25275 CRC32 0x6fe7936e 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 25275
#261107 15:15:15 server id 1  end_log_pos 25596 CRC32 0x81564771 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=4
###   @2='Lomba Gratis Tes'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=5
###   @2='Lomba Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=0.00
###   @9=1
###   @10=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=6
###   @2='Lomba Bayar Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=10000.00
###   @9=1
###   @10=1
# at 25596
#261107 15:15:15 server id 1  end_log_pos 25627 CRC32 0x2b4dd443 	Xid = 2299
COMMIT/*!*/;
# at 25627
#261107 15:16:43 server id 1  end_log_pos 25706 CRC32 0x9361faaf 	Anonymous_GTID	last_committed=66	sequence_number=67	rbr_only=yes	original_committed_timestamp=1794039403278581	immediate_commit_timestamp=1794039403278581	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039403278581 (2026-11-07 15:16:43.278581 SE Asia Standard Time)
# immediate_commit_timestamp=1794039403278581 (2026-11-07 15:16:43.278581 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039403278581*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25706
#261107 15:16:43 server id 1  end_log_pos 25787 CRC32 0x8f1d8027 	Query	thread_id=464	exec_time=0	error_code=0
SET TIMESTAMP=1794039403/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 25787
#261107 15:16:43 server id 1  end_log_pos 25862 CRC32 0x34edbe78 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 25862
#261107 15:16:43 server id 1  end_log_pos 26011 CRC32 0x019453a8 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=19
###   @2='Qris Satu'
###   @3='TESTQRIS1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$tspYeGVFDZg4Cq6Agw6ASul6o//Rgzg2RH3jHddOr.BtnFITLsVrS'
# at 26011
#261107 15:16:43 server id 1  end_log_pos 26042 CRC32 0x96d59a8a 	Xid = 2337
COMMIT/*!*/;
# at 26042
#261107 15:16:43 server id 1  end_log_pos 26121 CRC32 0x9f88bd1d 	Anonymous_GTID	last_committed=67	sequence_number=68	rbr_only=yes	original_committed_timestamp=1794039403473891	immediate_commit_timestamp=1794039403473891	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039403473891 (2026-11-07 15:16:43.473891 SE Asia Standard Time)
# immediate_commit_timestamp=1794039403473891 (2026-11-07 15:16:43.473891 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039403473891*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26121
#261107 15:16:43 server id 1  end_log_pos 26202 CRC32 0x1f76de83 	Query	thread_id=470	exec_time=0	error_code=0
SET TIMESTAMP=1794039403/*!*/;
BEGIN
/*!*/;
# at 26202
#261107 15:16:43 server id 1  end_log_pos 26269 CRC32 0xf6764355 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 26269
#261107 15:16:43 server id 1  end_log_pos 26321 CRC32 0x437d216b 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=23
###   @2='2026:11:07'
###   @3=1
###   @4=19
###   @5=1
# at 26321
#261107 15:16:43 server id 1  end_log_pos 26352 CRC32 0x17cff1b0 	Xid = 2361
COMMIT/*!*/;
# at 26352
#261107 15:16:43 server id 1  end_log_pos 26431 CRC32 0x24d1e48a 	Anonymous_GTID	last_committed=68	sequence_number=69	rbr_only=yes	original_committed_timestamp=1794039403830158	immediate_commit_timestamp=1794039403830158	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039403830158 (2026-11-07 15:16:43.830158 SE Asia Standard Time)
# immediate_commit_timestamp=1794039403830158 (2026-11-07 15:16:43.830158 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039403830158*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26431
#261107 15:16:43 server id 1  end_log_pos 26512 CRC32 0x5296daac 	Query	thread_id=485	exec_time=0	error_code=0
SET TIMESTAMP=1794039403/*!*/;
BEGIN
/*!*/;
# at 26512
#261107 15:16:43 server id 1  end_log_pos 26579 CRC32 0x95762798 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 26579
#261107 15:16:43 server id 1  end_log_pos 26649 CRC32 0xe339fb00 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=23
###   @2='2026:11:07'
###   @3=1
###   @4=19
###   @5=1
### SET
###   @1=23
###   @2='2026:11:07'
###   @3=2
###   @4=19
###   @5=1
# at 26649
#261107 15:16:43 server id 1  end_log_pos 26729 CRC32 0x5a32e596 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 26729
#261107 15:16:43 server id 1  end_log_pos 26819 CRC32 0x9171857d 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=5
###   @2=23
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-23-20261107081643'
###   @7='2026-11-07 15:16:43'
# at 26819
#261107 15:16:43 server id 1  end_log_pos 26850 CRC32 0x49adce35 	Xid = 2430
COMMIT/*!*/;
# at 26850
#261107 15:16:44 server id 1  end_log_pos 26929 CRC32 0x6c40e9e5 	Anonymous_GTID	last_committed=69	sequence_number=70	rbr_only=yes	original_committed_timestamp=1794039404330010	immediate_commit_timestamp=1794039404330010	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039404330010 (2026-11-07 15:16:44.330010 SE Asia Standard Time)
# immediate_commit_timestamp=1794039404330010 (2026-11-07 15:16:44.330010 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039404330010*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26929
#261107 15:16:44 server id 1  end_log_pos 27010 CRC32 0x285c453e 	Query	thread_id=511	exec_time=0	error_code=0
SET TIMESTAMP=1794039404/*!*/;
BEGIN
/*!*/;
# at 27010
#261107 15:16:44 server id 1  end_log_pos 27088 CRC32 0xb1f32836 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 27088
#261107 15:16:44 server id 1  end_log_pos 27217 CRC32 0xfc1c1022 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=7
###   @2='Lomba Gratis Tes'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
# at 27217
#261107 15:16:44 server id 1  end_log_pos 27248 CRC32 0xbb13b37a 	Xid = 2561
COMMIT/*!*/;
# at 27248
#261107 15:16:44 server id 1  end_log_pos 27327 CRC32 0x5ff37a5d 	Anonymous_GTID	last_committed=70	sequence_number=71	rbr_only=yes	original_committed_timestamp=1794039404425148	immediate_commit_timestamp=1794039404425148	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039404425148 (2026-11-07 15:16:44.425148 SE Asia Standard Time)
# immediate_commit_timestamp=1794039404425148 (2026-11-07 15:16:44.425148 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039404425148*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 27327
#261107 15:16:44 server id 1  end_log_pos 27408 CRC32 0x54e34ca0 	Query	thread_id=512	exec_time=0	error_code=0
SET TIMESTAMP=1794039404/*!*/;
BEGIN
/*!*/;
# at 27408
#261107 15:16:44 server id 1  end_log_pos 27483 CRC32 0x3906cbb1 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 27483
#261107 15:16:44 server id 1  end_log_pos 27631 CRC32 0x5810e0c0 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=20
###   @2='Qris Dua'
###   @3='TESTQRIS2'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$8KLtl9Eq9DsSEwYNq.YhJ.W5ki1qjf6LG0BIU6QhrN787SuMUd49u'
# at 27631
#261107 15:16:44 server id 1  end_log_pos 27662 CRC32 0xbe488498 	Xid = 2565
COMMIT/*!*/;
# at 27662
#261107 15:16:44 server id 1  end_log_pos 27741 CRC32 0x9ae17802 	Anonymous_GTID	last_committed=71	sequence_number=72	rbr_only=yes	original_committed_timestamp=1794039404602610	immediate_commit_timestamp=1794039404602610	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039404602610 (2026-11-07 15:16:44.602610 SE Asia Standard Time)
# immediate_commit_timestamp=1794039404602610 (2026-11-07 15:16:44.602610 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039404602610*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 27741
#261107 15:16:44 server id 1  end_log_pos 27822 CRC32 0x3e224e04 	Query	thread_id=518	exec_time=0	error_code=0
SET TIMESTAMP=1794039404/*!*/;
BEGIN
/*!*/;
# at 27822
#261107 15:16:44 server id 1  end_log_pos 27889 CRC32 0x992b7ebe 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 27889
#261107 15:16:44 server id 1  end_log_pos 27941 CRC32 0x57097667 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=24
###   @2='2026:11:07'
###   @3=2
###   @4=20
###   @5=7
# at 27941
#261107 15:16:44 server id 1  end_log_pos 27972 CRC32 0x5f0e5ae9 	Xid = 2589
COMMIT/*!*/;
# at 27972
#261107 15:16:44 server id 1  end_log_pos 28051 CRC32 0x52949237 	Anonymous_GTID	last_committed=72	sequence_number=73	rbr_only=yes	original_committed_timestamp=1794039404749036	immediate_commit_timestamp=1794039404749036	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039404749036 (2026-11-07 15:16:44.749036 SE Asia Standard Time)
# immediate_commit_timestamp=1794039404749036 (2026-11-07 15:16:44.749036 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039404749036*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 28051
#261107 15:16:44 server id 1  end_log_pos 28132 CRC32 0xb30cb357 	Query	thread_id=524	exec_time=0	error_code=0
SET TIMESTAMP=1794039404/*!*/;
BEGIN
/*!*/;
# at 28132
#261107 15:16:44 server id 1  end_log_pos 28210 CRC32 0xcb91e7fb 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 28210
#261107 15:16:44 server id 1  end_log_pos 28339 CRC32 0xccf3ec6f 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=8
###   @2='Lomba Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=0.00
###   @9=1
###   @10=1
# at 28339
#261107 15:16:44 server id 1  end_log_pos 28370 CRC32 0x4494cb34 	Xid = 2623
COMMIT/*!*/;
# at 28370
#261107 15:16:44 server id 1  end_log_pos 28449 CRC32 0x57500c26 	Anonymous_GTID	last_committed=73	sequence_number=74	rbr_only=yes	original_committed_timestamp=1794039404829884	immediate_commit_timestamp=1794039404829884	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039404829884 (2026-11-07 15:16:44.829884 SE Asia Standard Time)
# immediate_commit_timestamp=1794039404829884 (2026-11-07 15:16:44.829884 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039404829884*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 28449
#261107 15:16:44 server id 1  end_log_pos 28530 CRC32 0x7ac7c9f3 	Query	thread_id=525	exec_time=0	error_code=0
SET TIMESTAMP=1794039404/*!*/;
BEGIN
/*!*/;
# at 28530
#261107 15:16:44 server id 1  end_log_pos 28605 CRC32 0xda9ca1cd 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 28605
#261107 15:16:44 server id 1  end_log_pos 28754 CRC32 0x8f585a33 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=21
###   @2='Qris Tiga'
###   @3='TESTQRIS3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$sBoZtsSSoUxEMkvDYUr6/Oqp7/8ek3wmLICTjb7Qo11ohVTCdOxLi'
# at 28754
#261107 15:16:44 server id 1  end_log_pos 28785 CRC32 0xc3fc5760 	Xid = 2627
COMMIT/*!*/;
# at 28785
#261107 15:16:45 server id 1  end_log_pos 28864 CRC32 0x2f69fefb 	Anonymous_GTID	last_committed=74	sequence_number=75	rbr_only=yes	original_committed_timestamp=1794039405067797	immediate_commit_timestamp=1794039405067797	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039405067797 (2026-11-07 15:16:45.067797 SE Asia Standard Time)
# immediate_commit_timestamp=1794039405067797 (2026-11-07 15:16:45.067797 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039405067797*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 28864
#261107 15:16:45 server id 1  end_log_pos 28945 CRC32 0xf029f5b0 	Query	thread_id=531	exec_time=0	error_code=0
SET TIMESTAMP=1794039405/*!*/;
BEGIN
/*!*/;
# at 28945
#261107 15:16:45 server id 1  end_log_pos 29012 CRC32 0x2040b878 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 29012
#261107 15:16:45 server id 1  end_log_pos 29064 CRC32 0x18318c0a 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=25
###   @2='2026:11:07'
###   @3=2
###   @4=21
###   @5=8
# at 29064
#261107 15:16:45 server id 1  end_log_pos 29095 CRC32 0x8302d0f3 	Xid = 2651
COMMIT/*!*/;
# at 29095
#261107 15:16:45 server id 1  end_log_pos 29174 CRC32 0x3e0fad61 	Anonymous_GTID	last_committed=75	sequence_number=76	rbr_only=yes	original_committed_timestamp=1794039405157592	immediate_commit_timestamp=1794039405157592	transaction_length=416
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039405157592 (2026-11-07 15:16:45.157592 SE Asia Standard Time)
# immediate_commit_timestamp=1794039405157592 (2026-11-07 15:16:45.157592 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039405157592*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 29174
#261107 15:16:45 server id 1  end_log_pos 29255 CRC32 0x30c7ad3a 	Query	thread_id=532	exec_time=0	error_code=0
SET TIMESTAMP=1794039405/*!*/;
BEGIN
/*!*/;
# at 29255
#261107 15:16:45 server id 1  end_log_pos 29330 CRC32 0x140cd07f 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 29330
#261107 15:16:45 server id 1  end_log_pos 29480 CRC32 0x3195d04b 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=22
###   @2='Qris Empat'
###   @3='TESTQRIS4'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$GMrL9Ojb4sz66ZqRQk/fJO2r71RcSysEQbESNF5h0ArFqjkGGDDde'
# at 29480
#261107 15:16:45 server id 1  end_log_pos 29511 CRC32 0xe7b251ed 	Xid = 2664
COMMIT/*!*/;
# at 29511
#261107 15:16:45 server id 1  end_log_pos 29590 CRC32 0xf017d9d4 	Anonymous_GTID	last_committed=76	sequence_number=77	rbr_only=yes	original_committed_timestamp=1794039405431471	immediate_commit_timestamp=1794039405431471	transaction_length=404
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039405431471 (2026-11-07 15:16:45.431471 SE Asia Standard Time)
# immediate_commit_timestamp=1794039405431471 (2026-11-07 15:16:45.431471 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039405431471*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 29590
#261107 15:16:45 server id 1  end_log_pos 29671 CRC32 0x9428eaa8 	Query	thread_id=540	exec_time=0	error_code=0
SET TIMESTAMP=1794039405/*!*/;
BEGIN
/*!*/;
# at 29671
#261107 15:16:45 server id 1  end_log_pos 29749 CRC32 0x33114305 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 29749
#261107 15:16:45 server id 1  end_log_pos 29884 CRC32 0x715f628e 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=9
###   @2='Lomba Bayar Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=10000.00
###   @9=1
###   @10=1
# at 29884
#261107 15:16:45 server id 1  end_log_pos 29915 CRC32 0x797b1ae9 	Xid = 2704
COMMIT/*!*/;
# at 29915
#261107 15:16:45 server id 1  end_log_pos 29994 CRC32 0xa5f167ce 	Anonymous_GTID	last_committed=77	sequence_number=78	rbr_only=yes	original_committed_timestamp=1794039405520115	immediate_commit_timestamp=1794039405520115	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039405520115 (2026-11-07 15:16:45.520115 SE Asia Standard Time)
# immediate_commit_timestamp=1794039405520115 (2026-11-07 15:16:45.520115 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039405520115*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 29994
#261107 15:16:45 server id 1  end_log_pos 30075 CRC32 0xa3cb1978 	Query	thread_id=541	exec_time=0	error_code=0
SET TIMESTAMP=1794039405/*!*/;
BEGIN
/*!*/;
# at 30075
#261107 15:16:45 server id 1  end_log_pos 30150 CRC32 0xde498f61 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 30150
#261107 15:16:45 server id 1  end_log_pos 30299 CRC32 0x93dad09a 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=23
###   @2='Qris Lima'
###   @3='TESTQRIS5'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$2Nfn9lngPq7YquJYv/J6UuQeJ2DBSJNe4cSojX1ZYMwoTLL8PflnC'
# at 30299
#261107 15:16:45 server id 1  end_log_pos 30330 CRC32 0x4e75d714 	Xid = 2708
COMMIT/*!*/;
# at 30330
#261107 15:16:45 server id 1  end_log_pos 30409 CRC32 0xf7f60707 	Anonymous_GTID	last_committed=78	sequence_number=79	rbr_only=yes	original_committed_timestamp=1794039405710887	immediate_commit_timestamp=1794039405710887	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039405710887 (2026-11-07 15:16:45.710887 SE Asia Standard Time)
# immediate_commit_timestamp=1794039405710887 (2026-11-07 15:16:45.710887 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039405710887*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 30409
#261107 15:16:45 server id 1  end_log_pos 30490 CRC32 0xb9a9b133 	Query	thread_id=547	exec_time=0	error_code=0
SET TIMESTAMP=1794039405/*!*/;
BEGIN
/*!*/;
# at 30490
#261107 15:16:45 server id 1  end_log_pos 30557 CRC32 0xcbed956f 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 30557
#261107 15:16:45 server id 1  end_log_pos 30609 CRC32 0x63c17017 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=26
###   @2='2026:11:07'
###   @3=1
###   @4=23
###   @5=9
# at 30609
#261107 15:16:45 server id 1  end_log_pos 30640 CRC32 0xd53684d1 	Xid = 2732
COMMIT/*!*/;
# at 30640
#261107 15:16:45 server id 1  end_log_pos 30719 CRC32 0x6b45d7a1 	Anonymous_GTID	last_committed=79	sequence_number=80	rbr_only=yes	original_committed_timestamp=1794039405808047	immediate_commit_timestamp=1794039405808047	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039405808047 (2026-11-07 15:16:45.808047 SE Asia Standard Time)
# immediate_commit_timestamp=1794039405808047 (2026-11-07 15:16:45.808047 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039405808047*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 30719
#261107 15:16:45 server id 1  end_log_pos 30800 CRC32 0x6554290f 	Query	thread_id=548	exec_time=0	error_code=0
SET TIMESTAMP=1794039405/*!*/;
BEGIN
/*!*/;
# at 30800
#261107 15:16:45 server id 1  end_log_pos 30875 CRC32 0x91639e5f 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 30875
#261107 15:16:45 server id 1  end_log_pos 31024 CRC32 0x2dfa3421 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=24
###   @2='Qris Enam'
###   @3='TESTQRIS6'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$U9Vv6uKvwpHXnqw3b.ZjX.Q5779dwfeGNp9NJJ3eq2ny2mhQVBb2e'
# at 31024
#261107 15:16:45 server id 1  end_log_pos 31055 CRC32 0xfd234dd3 	Xid = 2742
COMMIT/*!*/;
# at 31055
#261107 15:16:45 server id 1  end_log_pos 31134 CRC32 0x6d1ec3e4 	Anonymous_GTID	last_committed=80	sequence_number=81	rbr_only=yes	original_committed_timestamp=1794039405990509	immediate_commit_timestamp=1794039405990509	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039405990509 (2026-11-07 15:16:45.990509 SE Asia Standard Time)
# immediate_commit_timestamp=1794039405990509 (2026-11-07 15:16:45.990509 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039405990509*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 31134
#261107 15:16:45 server id 1  end_log_pos 31215 CRC32 0x83d108ec 	Query	thread_id=554	exec_time=0	error_code=0
SET TIMESTAMP=1794039405/*!*/;
BEGIN
/*!*/;
# at 31215
#261107 15:16:45 server id 1  end_log_pos 31282 CRC32 0x81915778 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 31282
#261107 15:16:45 server id 1  end_log_pos 31334 CRC32 0x78fff7a5 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=27
###   @2='2026:11:07'
###   @3=1
###   @4=24
###   @5=9
# at 31334
#261107 15:16:45 server id 1  end_log_pos 31365 CRC32 0x2fa169b0 	Xid = 2766
COMMIT/*!*/;
# at 31365
#261107 15:16:46 server id 1  end_log_pos 31444 CRC32 0x5a257212 	Anonymous_GTID	last_committed=81	sequence_number=82	rbr_only=yes	original_committed_timestamp=1794039406109408	immediate_commit_timestamp=1794039406109408	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039406109408 (2026-11-07 15:16:46.109408 SE Asia Standard Time)
# immediate_commit_timestamp=1794039406109408 (2026-11-07 15:16:46.109408 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039406109408*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 31444
#261107 15:16:46 server id 1  end_log_pos 31525 CRC32 0x73a2fbff 	Query	thread_id=561	exec_time=0	error_code=0
SET TIMESTAMP=1794039406/*!*/;
BEGIN
/*!*/;
# at 31525
#261107 15:16:46 server id 1  end_log_pos 31592 CRC32 0x403f538b 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 31592
#261107 15:16:46 server id 1  end_log_pos 31662 CRC32 0xf08a815a 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=26
###   @2='2026:11:07'
###   @3=1
###   @4=23
###   @5=9
### SET
###   @1=26
###   @2='2026:11:07'
###   @3=2
###   @4=23
###   @5=9
# at 31662
#261107 15:16:46 server id 1  end_log_pos 31742 CRC32 0x03d0c6e7 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 31742
#261107 15:16:46 server id 1  end_log_pos 31832 CRC32 0x52f41182 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=7
###   @2=26
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-26-20261107081646'
###   @7='2026-11-07 15:16:46'
# at 31832
#261107 15:16:46 server id 1  end_log_pos 31863 CRC32 0x66c04596 	Xid = 2802
COMMIT/*!*/;
# at 31863
#261107 15:16:46 server id 1  end_log_pos 31942 CRC32 0xb8e16ae8 	Anonymous_GTID	last_committed=82	sequence_number=83	rbr_only=yes	original_committed_timestamp=1794039406250347	immediate_commit_timestamp=1794039406250347	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039406250347 (2026-11-07 15:16:46.250347 SE Asia Standard Time)
# immediate_commit_timestamp=1794039406250347 (2026-11-07 15:16:46.250347 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039406250347*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 31942
#261107 15:16:46 server id 1  end_log_pos 32029 CRC32 0x71f15bd0 	Query	thread_id=569	exec_time=0	error_code=0
SET TIMESTAMP=1794039406/*!*/;
BEGIN
/*!*/;
# at 32029
#261107 15:16:46 server id 1  end_log_pos 32109 CRC32 0xa0d37a1e 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 32109
#261107 15:16:46 server id 1  end_log_pos 32199 CRC32 0x37fbcd2c 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=8
###   @2=27
###   @3='QRIS'
###   @4=10000.00
###   @5=1
###   @6='QRIS-DEMO-27-20261107081646'
###   @7='2026-11-07 15:16:46'
# at 32199
#261107 15:16:46 server id 1  end_log_pos 32230 CRC32 0xbad2c1ef 	Xid = 2861
COMMIT/*!*/;
# at 32230
#261107 15:16:46 server id 1  end_log_pos 32309 CRC32 0x24c41fe2 	Anonymous_GTID	last_committed=83	sequence_number=84	rbr_only=yes	original_committed_timestamp=1794039406472064	immediate_commit_timestamp=1794039406472064	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039406472064 (2026-11-07 15:16:46.472064 SE Asia Standard Time)
# immediate_commit_timestamp=1794039406472064 (2026-11-07 15:16:46.472064 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039406472064*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32309
#261107 15:16:46 server id 1  end_log_pos 32390 CRC32 0x95aa6193 	Query	thread_id=579	exec_time=0	error_code=0
SET TIMESTAMP=1794039406/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 32390
#261107 15:16:46 server id 1  end_log_pos 32470 CRC32 0xb1f06cde 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 32470
#261107 15:16:46 server id 1  end_log_pos 32670 CRC32 0x1d74b862 	Delete_rows: table id 212 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=5
###   @2=23
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-23-20261107081643'
###   @7='2026-11-07 15:16:43'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=7
###   @2=26
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-26-20261107081646'
###   @7='2026-11-07 15:16:46'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=8
###   @2=27
###   @3='QRIS'
###   @4=10000.00
###   @5=1
###   @6='QRIS-DEMO-27-20261107081646'
###   @7='2026-11-07 15:16:46'
# at 32670
#261107 15:16:46 server id 1  end_log_pos 32701 CRC32 0x9aa71bbe 	Xid = 2905
COMMIT/*!*/;
# at 32701
#261107 15:16:46 server id 1  end_log_pos 32780 CRC32 0x910eecc3 	Anonymous_GTID	last_committed=84	sequence_number=85	rbr_only=yes	original_committed_timestamp=1794039406474215	immediate_commit_timestamp=1794039406474215	transaction_length=378
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039406474215 (2026-11-07 15:16:46.474215 SE Asia Standard Time)
# immediate_commit_timestamp=1794039406474215 (2026-11-07 15:16:46.474215 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039406474215*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32780
#261107 15:16:46 server id 1  end_log_pos 32861 CRC32 0x64ea1d00 	Query	thread_id=579	exec_time=0	error_code=0
SET TIMESTAMP=1794039406/*!*/;
BEGIN
/*!*/;
# at 32861
#261107 15:16:46 server id 1  end_log_pos 32928 CRC32 0x204c21ad 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 32928
#261107 15:16:46 server id 1  end_log_pos 33048 CRC32 0xc569818b 	Delete_rows: table id 213 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=23
###   @2='2026:11:07'
###   @3=2
###   @4=19
###   @5=1
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=24
###   @2='2026:11:07'
###   @3=2
###   @4=20
###   @5=7
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=25
###   @2='2026:11:07'
###   @3=2
###   @4=21
###   @5=8
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=26
###   @2='2026:11:07'
###   @3=2
###   @4=23
###   @5=9
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=27
###   @2='2026:11:07'
###   @3=1
###   @4=24
###   @5=9
# at 33048
#261107 15:16:46 server id 1  end_log_pos 33079 CRC32 0xa5147c07 	Xid = 2906
COMMIT/*!*/;
# at 33079
#261107 15:16:46 server id 1  end_log_pos 33158 CRC32 0x55b79ecf 	Anonymous_GTID	last_committed=85	sequence_number=86	rbr_only=yes	original_committed_timestamp=1794039406476244	immediate_commit_timestamp=1794039406476244	transaction_length=985
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039406476244 (2026-11-07 15:16:46.476244 SE Asia Standard Time)
# immediate_commit_timestamp=1794039406476244 (2026-11-07 15:16:46.476244 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039406476244*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33158
#261107 15:16:46 server id 1  end_log_pos 33239 CRC32 0x7b94e6f7 	Query	thread_id=579	exec_time=0	error_code=0
SET TIMESTAMP=1794039406/*!*/;
BEGIN
/*!*/;
# at 33239
#261107 15:16:46 server id 1  end_log_pos 33314 CRC32 0xb98e0563 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 33314
#261107 15:16:46 server id 1  end_log_pos 34033 CRC32 0xebd78ec4 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=19
###   @2='Qris Satu'
###   @3='TESTQRIS1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$tspYeGVFDZg4Cq6Agw6ASul6o//Rgzg2RH3jHddOr.BtnFITLsVrS'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=20
###   @2='Qris Dua'
###   @3='TESTQRIS2'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$8KLtl9Eq9DsSEwYNq.YhJ.W5ki1qjf6LG0BIU6QhrN787SuMUd49u'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=21
###   @2='Qris Tiga'
###   @3='TESTQRIS3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$sBoZtsSSoUxEMkvDYUr6/Oqp7/8ek3wmLICTjb7Qo11ohVTCdOxLi'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=22
###   @2='Qris Empat'
###   @3='TESTQRIS4'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$GMrL9Ojb4sz66ZqRQk/fJO2r71RcSysEQbESNF5h0ArFqjkGGDDde'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=23
###   @2='Qris Lima'
###   @3='TESTQRIS5'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$2Nfn9lngPq7YquJYv/J6UuQeJ2DBSJNe4cSojX1ZYMwoTLL8PflnC'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=24
###   @2='Qris Enam'
###   @3='TESTQRIS6'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$U9Vv6uKvwpHXnqw3b.ZjX.Q5779dwfeGNp9NJJ3eq2ny2mhQVBb2e'
# at 34033
#261107 15:16:46 server id 1  end_log_pos 34064 CRC32 0x01aec417 	Xid = 2907
COMMIT/*!*/;
# at 34064
#261107 15:16:46 server id 1  end_log_pos 34143 CRC32 0x48fec2e8 	Anonymous_GTID	last_committed=86	sequence_number=87	rbr_only=yes	original_committed_timestamp=1794039406477965	immediate_commit_timestamp=1794039406477965	transaction_length=590
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039406477965 (2026-11-07 15:16:46.477965 SE Asia Standard Time)
# immediate_commit_timestamp=1794039406477965 (2026-11-07 15:16:46.477965 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039406477965*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34143
#261107 15:16:46 server id 1  end_log_pos 34224 CRC32 0x0ac3b363 	Query	thread_id=579	exec_time=0	error_code=0
SET TIMESTAMP=1794039406/*!*/;
BEGIN
/*!*/;
# at 34224
#261107 15:16:46 server id 1  end_log_pos 34302 CRC32 0x6c488e10 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 34302
#261107 15:16:46 server id 1  end_log_pos 34623 CRC32 0xee95bea2 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=7
###   @2='Lomba Gratis Tes'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=8
###   @2='Lomba Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=0.00
###   @9=1
###   @10=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=9
###   @2='Lomba Bayar Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=10000.00
###   @9=1
###   @10=1
# at 34623
#261107 15:16:46 server id 1  end_log_pos 34654 CRC32 0xe115da34 	Xid = 2908
COMMIT/*!*/;
# at 34654
#261107 15:17:18 server id 1  end_log_pos 34733 CRC32 0xa20cf631 	Anonymous_GTID	last_committed=87	sequence_number=88	rbr_only=yes	original_committed_timestamp=1794039438386845	immediate_commit_timestamp=1794039438386845	transaction_length=366
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039438386845 (2026-11-07 15:17:18.386845 SE Asia Standard Time)
# immediate_commit_timestamp=1794039438386845 (2026-11-07 15:17:18.386845 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039438386845*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34733
#261107 15:17:18 server id 1  end_log_pos 34814 CRC32 0xce9c4938 	Query	thread_id=584	exec_time=0	error_code=0
SET TIMESTAMP=1794039438/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 34814
#261107 15:17:18 server id 1  end_log_pos 34892 CRC32 0x8e25294d 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 34892
#261107 15:17:18 server id 1  end_log_pos 34989 CRC32 0xcad65437 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=10
###   @2='Repro Gratis'
###   @3='repro'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
# at 34989
#261107 15:17:18 server id 1  end_log_pos 35020 CRC32 0x62e0c50c 	Xid = 2931
COMMIT/*!*/;
# at 35020
#261107 15:17:18 server id 1  end_log_pos 35099 CRC32 0x86d90b8f 	Anonymous_GTID	last_committed=88	sequence_number=89	rbr_only=yes	original_committed_timestamp=1794039438494848	immediate_commit_timestamp=1794039438494848	transaction_length=416
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039438494848 (2026-11-07 15:17:18.494848 SE Asia Standard Time)
# immediate_commit_timestamp=1794039438494848 (2026-11-07 15:17:18.494848 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039438494848*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35099
#261107 15:17:18 server id 1  end_log_pos 35180 CRC32 0x27a47e19 	Query	thread_id=585	exec_time=0	error_code=0
SET TIMESTAMP=1794039438/*!*/;
BEGIN
/*!*/;
# at 35180
#261107 15:17:18 server id 1  end_log_pos 35255 CRC32 0x9e26271f 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 35255
#261107 15:17:18 server id 1  end_log_pos 35405 CRC32 0xaccae6b8 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=25
###   @2='Repro Satu'
###   @3='TESTFREE1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$bBGbyo4OIshFVdVStD3pFeRvOMkV49mogBWvpv94HmEa/iF10bne6'
# at 35405
#261107 15:17:18 server id 1  end_log_pos 35436 CRC32 0xc8e1e987 	Xid = 2935
COMMIT/*!*/;
# at 35436
#261107 15:17:18 server id 1  end_log_pos 35515 CRC32 0xbbe47864 	Anonymous_GTID	last_committed=89	sequence_number=90	rbr_only=yes	original_committed_timestamp=1794039438701129	immediate_commit_timestamp=1794039438701129	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039438701129 (2026-11-07 15:17:18.701129 SE Asia Standard Time)
# immediate_commit_timestamp=1794039438701129 (2026-11-07 15:17:18.701129 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039438701129*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35515
#261107 15:17:18 server id 1  end_log_pos 35596 CRC32 0x10a3b846 	Query	thread_id=591	exec_time=0	error_code=0
SET TIMESTAMP=1794039438/*!*/;
BEGIN
/*!*/;
# at 35596
#261107 15:17:18 server id 1  end_log_pos 35663 CRC32 0x355eedd1 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 35663
#261107 15:17:18 server id 1  end_log_pos 35715 CRC32 0x4e510b52 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=28
###   @2='2026:11:07'
###   @3=2
###   @4=25
###   @5=10
# at 35715
#261107 15:17:18 server id 1  end_log_pos 35746 CRC32 0x30a8726e 	Xid = 2959
COMMIT/*!*/;
# at 35746
#261107 15:17:18 server id 1  end_log_pos 35825 CRC32 0x6f846acd 	Anonymous_GTID	last_committed=90	sequence_number=91	rbr_only=yes	original_committed_timestamp=1794039438859365	immediate_commit_timestamp=1794039438859365	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039438859365 (2026-11-07 15:17:18.859365 SE Asia Standard Time)
# immediate_commit_timestamp=1794039438859365 (2026-11-07 15:17:18.859365 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039438859365*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35825
#261107 15:17:18 server id 1  end_log_pos 35906 CRC32 0xd3aabdbf 	Query	thread_id=593	exec_time=0	error_code=0
SET TIMESTAMP=1794039438/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 35906
#261107 15:17:18 server id 1  end_log_pos 35973 CRC32 0x142f9e5a 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 35973
#261107 15:17:18 server id 1  end_log_pos 36025 CRC32 0x13583fa0 	Delete_rows: table id 213 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=28
###   @2='2026:11:07'
###   @3=2
###   @4=25
###   @5=10
# at 36025
#261107 15:17:18 server id 1  end_log_pos 36056 CRC32 0xdb5a6af1 	Xid = 2979
COMMIT/*!*/;
# at 36056
#261107 15:17:18 server id 1  end_log_pos 36135 CRC32 0x9a4779f2 	Anonymous_GTID	last_committed=91	sequence_number=92	rbr_only=yes	original_committed_timestamp=1794039438860453	immediate_commit_timestamp=1794039438860453	transaction_length=416
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039438860453 (2026-11-07 15:17:18.860453 SE Asia Standard Time)
# immediate_commit_timestamp=1794039438860453 (2026-11-07 15:17:18.860453 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039438860453*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 36135
#261107 15:17:18 server id 1  end_log_pos 36216 CRC32 0x9d4ce940 	Query	thread_id=593	exec_time=0	error_code=0
SET TIMESTAMP=1794039438/*!*/;
BEGIN
/*!*/;
# at 36216
#261107 15:17:18 server id 1  end_log_pos 36291 CRC32 0x9331d7c1 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 36291
#261107 15:17:18 server id 1  end_log_pos 36441 CRC32 0x828375f1 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=25
###   @2='Repro Satu'
###   @3='TESTFREE1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$bBGbyo4OIshFVdVStD3pFeRvOMkV49mogBWvpv94HmEa/iF10bne6'
# at 36441
#261107 15:17:18 server id 1  end_log_pos 36472 CRC32 0xffd44199 	Xid = 2980
COMMIT/*!*/;
# at 36472
#261107 15:17:18 server id 1  end_log_pos 36551 CRC32 0x5f57190f 	Anonymous_GTID	last_committed=92	sequence_number=93	rbr_only=yes	original_committed_timestamp=1794039438861434	immediate_commit_timestamp=1794039438861434	transaction_length=366
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039438861434 (2026-11-07 15:17:18.861434 SE Asia Standard Time)
# immediate_commit_timestamp=1794039438861434 (2026-11-07 15:17:18.861434 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039438861434*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 36551
#261107 15:17:18 server id 1  end_log_pos 36632 CRC32 0xcfa80834 	Query	thread_id=593	exec_time=0	error_code=0
SET TIMESTAMP=1794039438/*!*/;
BEGIN
/*!*/;
# at 36632
#261107 15:17:18 server id 1  end_log_pos 36710 CRC32 0x8dcee68e 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 36710
#261107 15:17:18 server id 1  end_log_pos 36807 CRC32 0xbd15b198 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=10
###   @2='Repro Gratis'
###   @3='repro'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
# at 36807
#261107 15:17:18 server id 1  end_log_pos 36838 CRC32 0xc0b21e8c 	Xid = 2981
COMMIT/*!*/;
# at 36838
#261107 15:18:37 server id 1  end_log_pos 36917 CRC32 0x9aa29cce 	Anonymous_GTID	last_committed=93	sequence_number=94	rbr_only=yes	original_committed_timestamp=1794039517670728	immediate_commit_timestamp=1794039517670728	transaction_length=366
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039517670728 (2026-11-07 15:18:37.670728 SE Asia Standard Time)
# immediate_commit_timestamp=1794039517670728 (2026-11-07 15:18:37.670728 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039517670728*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 36917
#261107 15:18:37 server id 1  end_log_pos 36998 CRC32 0x4403d835 	Query	thread_id=594	exec_time=0	error_code=0
SET TIMESTAMP=1794039517/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 36998
#261107 15:18:37 server id 1  end_log_pos 37076 CRC32 0x99faef95 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 37076
#261107 15:18:37 server id 1  end_log_pos 37173 CRC32 0x7b962f91 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=11
###   @2='Probe Gratis'
###   @3='probe'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
# at 37173
#261107 15:18:37 server id 1  end_log_pos 37204 CRC32 0x93dee34f 	Xid = 2984
COMMIT/*!*/;
# at 37204
#261107 15:18:37 server id 1  end_log_pos 37283 CRC32 0xd10ead08 	Anonymous_GTID	last_committed=94	sequence_number=95	rbr_only=yes	original_committed_timestamp=1794039517838794	immediate_commit_timestamp=1794039517838794	transaction_length=417
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039517838794 (2026-11-07 15:18:37.838794 SE Asia Standard Time)
# immediate_commit_timestamp=1794039517838794 (2026-11-07 15:18:37.838794 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039517838794*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 37283
#261107 15:18:37 server id 1  end_log_pos 37364 CRC32 0xd9a50878 	Query	thread_id=596	exec_time=0	error_code=0
SET TIMESTAMP=1794039517/*!*/;
BEGIN
/*!*/;
# at 37364
#261107 15:18:37 server id 1  end_log_pos 37439 CRC32 0xe25c0422 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 37439
#261107 15:18:37 server id 1  end_log_pos 37590 CRC32 0xd8414874 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=26
###   @2='Probe Satu'
###   @3='TESTPROBE1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$p6DUfdYMNRUu4cH8wPQhCOwOyMngd0W/b2tJsbQERsxBaChgv3O4S'
# at 37590
#261107 15:18:37 server id 1  end_log_pos 37621 CRC32 0x5252d353 	Xid = 2992
COMMIT/*!*/;
# at 37621
#261107 15:18:38 server id 1  end_log_pos 37700 CRC32 0x069045dd 	Anonymous_GTID	last_committed=95	sequence_number=96	rbr_only=yes	original_committed_timestamp=1794039518186681	immediate_commit_timestamp=1794039518186681	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039518186681 (2026-11-07 15:18:38.186681 SE Asia Standard Time)
# immediate_commit_timestamp=1794039518186681 (2026-11-07 15:18:38.186681 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039518186681*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 37700
#261107 15:18:38 server id 1  end_log_pos 37781 CRC32 0xf4a22e21 	Query	thread_id=608	exec_time=0	error_code=0
SET TIMESTAMP=1794039518/*!*/;
BEGIN
/*!*/;
# at 37781
#261107 15:18:38 server id 1  end_log_pos 37848 CRC32 0x84ac7d08 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 37848
#261107 15:18:38 server id 1  end_log_pos 37900 CRC32 0x2963fdbb 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=29
###   @2='2026:11:07'
###   @3=2
###   @4=26
###   @5=11
# at 37900
#261107 15:18:38 server id 1  end_log_pos 37931 CRC32 0x7be6a374 	Xid = 3040
COMMIT/*!*/;
# at 37931
#261107 15:18:38 server id 1  end_log_pos 38010 CRC32 0xa7a89853 	Anonymous_GTID	last_committed=96	sequence_number=97	rbr_only=yes	original_committed_timestamp=1794039518377787	immediate_commit_timestamp=1794039518377787	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039518377787 (2026-11-07 15:18:38.377787 SE Asia Standard Time)
# immediate_commit_timestamp=1794039518377787 (2026-11-07 15:18:38.377787 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039518377787*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 38010
#261107 15:18:38 server id 1  end_log_pos 38091 CRC32 0x3a70559d 	Query	thread_id=613	exec_time=0	error_code=0
SET TIMESTAMP=1794039518/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 38091
#261107 15:18:38 server id 1  end_log_pos 38158 CRC32 0x835024c4 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 38158
#261107 15:18:38 server id 1  end_log_pos 38210 CRC32 0x136ba7ef 	Delete_rows: table id 213 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=29
###   @2='2026:11:07'
###   @3=2
###   @4=26
###   @5=11
# at 38210
#261107 15:18:38 server id 1  end_log_pos 38241 CRC32 0x9065741c 	Xid = 3071
COMMIT/*!*/;
# at 38241
#261107 15:18:38 server id 1  end_log_pos 38320 CRC32 0x3013412a 	Anonymous_GTID	last_committed=97	sequence_number=98	rbr_only=yes	original_committed_timestamp=1794039518395713	immediate_commit_timestamp=1794039518395713	transaction_length=417
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039518395713 (2026-11-07 15:18:38.395713 SE Asia Standard Time)
# immediate_commit_timestamp=1794039518395713 (2026-11-07 15:18:38.395713 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039518395713*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 38320
#261107 15:18:38 server id 1  end_log_pos 38401 CRC32 0xc0f7cbb9 	Query	thread_id=613	exec_time=0	error_code=0
SET TIMESTAMP=1794039518/*!*/;
BEGIN
/*!*/;
# at 38401
#261107 15:18:38 server id 1  end_log_pos 38476 CRC32 0x7554b93d 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 38476
#261107 15:18:38 server id 1  end_log_pos 38627 CRC32 0x11d4a5dd 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=26
###   @2='Probe Satu'
###   @3='TESTPROBE1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$p6DUfdYMNRUu4cH8wPQhCOwOyMngd0W/b2tJsbQERsxBaChgv3O4S'
# at 38627
#261107 15:18:38 server id 1  end_log_pos 38658 CRC32 0xe36953cd 	Xid = 3072
COMMIT/*!*/;
# at 38658
#261107 15:18:38 server id 1  end_log_pos 38737 CRC32 0xcc930956 	Anonymous_GTID	last_committed=98	sequence_number=99	rbr_only=yes	original_committed_timestamp=1794039518397759	immediate_commit_timestamp=1794039518397759	transaction_length=366
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039518397759 (2026-11-07 15:18:38.397759 SE Asia Standard Time)
# immediate_commit_timestamp=1794039518397759 (2026-11-07 15:18:38.397759 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039518397759*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 38737
#261107 15:18:38 server id 1  end_log_pos 38818 CRC32 0x159d8a8e 	Query	thread_id=613	exec_time=0	error_code=0
SET TIMESTAMP=1794039518/*!*/;
BEGIN
/*!*/;
# at 38818
#261107 15:18:38 server id 1  end_log_pos 38896 CRC32 0xe7e6c843 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 38896
#261107 15:18:38 server id 1  end_log_pos 38993 CRC32 0x06d4f12f 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=11
###   @2='Probe Gratis'
###   @3='probe'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
# at 38993
#261107 15:18:38 server id 1  end_log_pos 39024 CRC32 0x03b2f18e 	Xid = 3073
COMMIT/*!*/;
# at 39024
#261107 15:19:23 server id 1  end_log_pos 39103 CRC32 0xd0c9a147 	Anonymous_GTID	last_committed=99	sequence_number=100	rbr_only=yes	original_committed_timestamp=1794039563207760	immediate_commit_timestamp=1794039563207760	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039563207760 (2026-11-07 15:19:23.207760 SE Asia Standard Time)
# immediate_commit_timestamp=1794039563207760 (2026-11-07 15:19:23.207760 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039563207760*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 39103
#261107 15:19:23 server id 1  end_log_pos 39184 CRC32 0xe59eda4b 	Query	thread_id=617	exec_time=0	error_code=0
SET TIMESTAMP=1794039563/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 39184
#261107 15:19:23 server id 1  end_log_pos 39259 CRC32 0x7cbf433b 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 39259
#261107 15:19:23 server id 1  end_log_pos 39408 CRC32 0xee9a5123 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=27
###   @2='Qris Satu'
###   @3='TESTQRIS1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$2ZhR9HIbumTEADRQdy4UHedgAJIzpg9NPqe6hk1omvVeiofS35XpK'
# at 39408
#261107 15:19:23 server id 1  end_log_pos 39439 CRC32 0x6bbaf398 	Xid = 3091
COMMIT/*!*/;
# at 39439
#261107 15:19:23 server id 1  end_log_pos 39518 CRC32 0x54a03d63 	Anonymous_GTID	last_committed=100	sequence_number=101	rbr_only=yes	original_committed_timestamp=1794039563399672	immediate_commit_timestamp=1794039563399672	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039563399672 (2026-11-07 15:19:23.399672 SE Asia Standard Time)
# immediate_commit_timestamp=1794039563399672 (2026-11-07 15:19:23.399672 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039563399672*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 39518
#261107 15:19:23 server id 1  end_log_pos 39599 CRC32 0x99d6584b 	Query	thread_id=623	exec_time=0	error_code=0
SET TIMESTAMP=1794039563/*!*/;
BEGIN
/*!*/;
# at 39599
#261107 15:19:23 server id 1  end_log_pos 39666 CRC32 0xdd0925ac 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 39666
#261107 15:19:23 server id 1  end_log_pos 39718 CRC32 0xf1543d17 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=30
###   @2='2026:11:07'
###   @3=1
###   @4=27
###   @5=1
# at 39718
#261107 15:19:23 server id 1  end_log_pos 39749 CRC32 0x738a4fbf 	Xid = 3115
COMMIT/*!*/;
# at 39749
#261107 15:19:23 server id 1  end_log_pos 39828 CRC32 0x7aa8db68 	Anonymous_GTID	last_committed=101	sequence_number=102	rbr_only=yes	original_committed_timestamp=1794039563780231	immediate_commit_timestamp=1794039563780231	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039563780231 (2026-11-07 15:19:23.780231 SE Asia Standard Time)
# immediate_commit_timestamp=1794039563780231 (2026-11-07 15:19:23.780231 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039563780231*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 39828
#261107 15:19:23 server id 1  end_log_pos 39909 CRC32 0x874c2f40 	Query	thread_id=638	exec_time=0	error_code=0
SET TIMESTAMP=1794039563/*!*/;
BEGIN
/*!*/;
# at 39909
#261107 15:19:23 server id 1  end_log_pos 39976 CRC32 0x5d0ccb69 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 39976
#261107 15:19:23 server id 1  end_log_pos 40046 CRC32 0xea5efb7a 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=30
###   @2='2026:11:07'
###   @3=1
###   @4=27
###   @5=1
### SET
###   @1=30
###   @2='2026:11:07'
###   @3=2
###   @4=27
###   @5=1
# at 40046
#261107 15:19:23 server id 1  end_log_pos 40126 CRC32 0xc41e5f42 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 40126
#261107 15:19:23 server id 1  end_log_pos 40216 CRC32 0x08781b7a 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=9
###   @2=30
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-30-20261107081923'
###   @7='2026-11-07 15:19:23'
# at 40216
#261107 15:19:23 server id 1  end_log_pos 40247 CRC32 0xd022081a 	Xid = 3184
COMMIT/*!*/;
# at 40247
#261107 15:19:24 server id 1  end_log_pos 40326 CRC32 0x8f4935f1 	Anonymous_GTID	last_committed=102	sequence_number=103	rbr_only=yes	original_committed_timestamp=1794039564270966	immediate_commit_timestamp=1794039564270966	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039564270966 (2026-11-07 15:19:24.270966 SE Asia Standard Time)
# immediate_commit_timestamp=1794039564270966 (2026-11-07 15:19:24.270966 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039564270966*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 40326
#261107 15:19:24 server id 1  end_log_pos 40407 CRC32 0xaa62a4ad 	Query	thread_id=664	exec_time=0	error_code=0
SET TIMESTAMP=1794039564/*!*/;
BEGIN
/*!*/;
# at 40407
#261107 15:19:24 server id 1  end_log_pos 40485 CRC32 0xea7df896 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 40485
#261107 15:19:24 server id 1  end_log_pos 40614 CRC32 0x3327ff6d 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=12
###   @2='Lomba Gratis Tes'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
# at 40614
#261107 15:19:24 server id 1  end_log_pos 40645 CRC32 0xeafb3861 	Xid = 3315
COMMIT/*!*/;
# at 40645
#261107 15:19:24 server id 1  end_log_pos 40724 CRC32 0xb3ac9f8f 	Anonymous_GTID	last_committed=103	sequence_number=104	rbr_only=yes	original_committed_timestamp=1794039564363868	immediate_commit_timestamp=1794039564363868	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039564363868 (2026-11-07 15:19:24.363868 SE Asia Standard Time)
# immediate_commit_timestamp=1794039564363868 (2026-11-07 15:19:24.363868 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039564363868*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 40724
#261107 15:19:24 server id 1  end_log_pos 40805 CRC32 0xd5408ce5 	Query	thread_id=665	exec_time=0	error_code=0
SET TIMESTAMP=1794039564/*!*/;
BEGIN
/*!*/;
# at 40805
#261107 15:19:24 server id 1  end_log_pos 40880 CRC32 0x444fde11 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 40880
#261107 15:19:24 server id 1  end_log_pos 41028 CRC32 0xc7438fe7 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=28
###   @2='Qris Dua'
###   @3='TESTQRIS2'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$.5HNCP.K4uDEKJnbnK9PsuReGIn7lBCaJ95nHHDS7USjjRAqKiBs2'
# at 41028
#261107 15:19:24 server id 1  end_log_pos 41059 CRC32 0x25fb0b88 	Xid = 3319
COMMIT/*!*/;
# at 41059
#261107 15:19:24 server id 1  end_log_pos 41138 CRC32 0x74b74136 	Anonymous_GTID	last_committed=104	sequence_number=105	rbr_only=yes	original_committed_timestamp=1794039564590967	immediate_commit_timestamp=1794039564590967	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039564590967 (2026-11-07 15:19:24.590967 SE Asia Standard Time)
# immediate_commit_timestamp=1794039564590967 (2026-11-07 15:19:24.590967 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039564590967*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 41138
#261107 15:19:24 server id 1  end_log_pos 41219 CRC32 0x1a0d985d 	Query	thread_id=671	exec_time=0	error_code=0
SET TIMESTAMP=1794039564/*!*/;
BEGIN
/*!*/;
# at 41219
#261107 15:19:24 server id 1  end_log_pos 41286 CRC32 0x8999601c 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 41286
#261107 15:19:24 server id 1  end_log_pos 41338 CRC32 0x1f0b616a 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=31
###   @2='2026:11:07'
###   @3=2
###   @4=28
###   @5=12
# at 41338
#261107 15:19:24 server id 1  end_log_pos 41369 CRC32 0xc9bf507a 	Xid = 3343
COMMIT/*!*/;
# at 41369
#261107 15:19:24 server id 1  end_log_pos 41448 CRC32 0xe9841d08 	Anonymous_GTID	last_committed=105	sequence_number=106	rbr_only=yes	original_committed_timestamp=1794039564856825	immediate_commit_timestamp=1794039564856825	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039564856825 (2026-11-07 15:19:24.856825 SE Asia Standard Time)
# immediate_commit_timestamp=1794039564856825 (2026-11-07 15:19:24.856825 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039564856825*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 41448
#261107 15:19:24 server id 1  end_log_pos 41529 CRC32 0x9c1b14cd 	Query	thread_id=683	exec_time=0	error_code=0
SET TIMESTAMP=1794039564/*!*/;
BEGIN
/*!*/;
# at 41529
#261107 15:19:24 server id 1  end_log_pos 41607 CRC32 0x708798e8 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 41607
#261107 15:19:24 server id 1  end_log_pos 41736 CRC32 0x45496749 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=13
###   @2='Lomba Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=0.00
###   @9=1
###   @10=1
# at 41736
#261107 15:19:24 server id 1  end_log_pos 41767 CRC32 0xa52fd08d 	Xid = 3401
COMMIT/*!*/;
# at 41767
#261107 15:19:24 server id 1  end_log_pos 41846 CRC32 0x2cdc0f3d 	Anonymous_GTID	last_committed=106	sequence_number=107	rbr_only=yes	original_committed_timestamp=1794039564971046	immediate_commit_timestamp=1794039564971046	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039564971046 (2026-11-07 15:19:24.971046 SE Asia Standard Time)
# immediate_commit_timestamp=1794039564971046 (2026-11-07 15:19:24.971046 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039564971046*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 41846
#261107 15:19:24 server id 1  end_log_pos 41927 CRC32 0x90ebbbc4 	Query	thread_id=684	exec_time=0	error_code=0
SET TIMESTAMP=1794039564/*!*/;
BEGIN
/*!*/;
# at 41927
#261107 15:19:24 server id 1  end_log_pos 42002 CRC32 0x2df4f4e6 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 42002
#261107 15:19:24 server id 1  end_log_pos 42151 CRC32 0x7d8d95a5 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=29
###   @2='Qris Tiga'
###   @3='TESTQRIS3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$wFrBALcSn9niG.BrXtlqquG2UGGRUAQSrmXxRfy9hic4uvtBO4vZ.'
# at 42151
#261107 15:19:24 server id 1  end_log_pos 42182 CRC32 0xceb75992 	Xid = 3405
COMMIT/*!*/;
# at 42182
#261107 15:19:25 server id 1  end_log_pos 42261 CRC32 0x299659bf 	Anonymous_GTID	last_committed=107	sequence_number=108	rbr_only=yes	original_committed_timestamp=1794039565226957	immediate_commit_timestamp=1794039565226957	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039565226957 (2026-11-07 15:19:25.226957 SE Asia Standard Time)
# immediate_commit_timestamp=1794039565226957 (2026-11-07 15:19:25.226957 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039565226957*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 42261
#261107 15:19:25 server id 1  end_log_pos 42342 CRC32 0x00025711 	Query	thread_id=690	exec_time=0	error_code=0
SET TIMESTAMP=1794039565/*!*/;
BEGIN
/*!*/;
# at 42342
#261107 15:19:25 server id 1  end_log_pos 42409 CRC32 0x17fd1e73 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 42409
#261107 15:19:25 server id 1  end_log_pos 42461 CRC32 0x35ab41fa 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=32
###   @2='2026:11:07'
###   @3=2
###   @4=29
###   @5=13
# at 42461
#261107 15:19:25 server id 1  end_log_pos 42492 CRC32 0x2edf7c9a 	Xid = 3429
COMMIT/*!*/;
# at 42492
#261107 15:19:25 server id 1  end_log_pos 42571 CRC32 0x2b9fa325 	Anonymous_GTID	last_committed=108	sequence_number=109	rbr_only=yes	original_committed_timestamp=1794039565314839	immediate_commit_timestamp=1794039565314839	transaction_length=416
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039565314839 (2026-11-07 15:19:25.314839 SE Asia Standard Time)
# immediate_commit_timestamp=1794039565314839 (2026-11-07 15:19:25.314839 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039565314839*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 42571
#261107 15:19:25 server id 1  end_log_pos 42652 CRC32 0x9930b61c 	Query	thread_id=691	exec_time=0	error_code=0
SET TIMESTAMP=1794039565/*!*/;
BEGIN
/*!*/;
# at 42652
#261107 15:19:25 server id 1  end_log_pos 42727 CRC32 0xefb65129 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 42727
#261107 15:19:25 server id 1  end_log_pos 42877 CRC32 0xfa07630c 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=30
###   @2='Qris Empat'
###   @3='TESTQRIS4'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$z2EHLqiwRGjJMlyuadFp0ekdJ/wwa2HO67POx.1OFkIWC8IDSZ6GS'
# at 42877
#261107 15:19:25 server id 1  end_log_pos 42908 CRC32 0xb4207eca 	Xid = 3442
COMMIT/*!*/;
# at 42908
#261107 15:19:25 server id 1  end_log_pos 42987 CRC32 0xb70f841d 	Anonymous_GTID	last_committed=109	sequence_number=110	rbr_only=yes	original_committed_timestamp=1794039565541633	immediate_commit_timestamp=1794039565541633	transaction_length=404
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039565541633 (2026-11-07 15:19:25.541633 SE Asia Standard Time)
# immediate_commit_timestamp=1794039565541633 (2026-11-07 15:19:25.541633 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039565541633*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 42987
#261107 15:19:25 server id 1  end_log_pos 43068 CRC32 0xbdbebff8 	Query	thread_id=699	exec_time=0	error_code=0
SET TIMESTAMP=1794039565/*!*/;
BEGIN
/*!*/;
# at 43068
#261107 15:19:25 server id 1  end_log_pos 43146 CRC32 0x30361329 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 43146
#261107 15:19:25 server id 1  end_log_pos 43281 CRC32 0xc0c3814f 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=14
###   @2='Lomba Bayar Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=10000.00
###   @9=1
###   @10=1
# at 43281
#261107 15:19:25 server id 1  end_log_pos 43312 CRC32 0x7a114ab9 	Xid = 3482
COMMIT/*!*/;
# at 43312
#261107 15:19:25 server id 1  end_log_pos 43391 CRC32 0x33203fe4 	Anonymous_GTID	last_committed=110	sequence_number=111	rbr_only=yes	original_committed_timestamp=1794039565620297	immediate_commit_timestamp=1794039565620297	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039565620297 (2026-11-07 15:19:25.620297 SE Asia Standard Time)
# immediate_commit_timestamp=1794039565620297 (2026-11-07 15:19:25.620297 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039565620297*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 43391
#261107 15:19:25 server id 1  end_log_pos 43472 CRC32 0xea3ab987 	Query	thread_id=700	exec_time=0	error_code=0
SET TIMESTAMP=1794039565/*!*/;
BEGIN
/*!*/;
# at 43472
#261107 15:19:25 server id 1  end_log_pos 43547 CRC32 0x10092dbe 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 43547
#261107 15:19:25 server id 1  end_log_pos 43696 CRC32 0x4a93fafb 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=31
###   @2='Qris Lima'
###   @3='TESTQRIS5'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$Q4ydwNY32/Og71dFZmsbfO3wLIFjSmDbumkgcyp0xrMzm17KGodWa'
# at 43696
#261107 15:19:25 server id 1  end_log_pos 43727 CRC32 0x7c19c0dc 	Xid = 3486
COMMIT/*!*/;
# at 43727
#261107 15:19:25 server id 1  end_log_pos 43806 CRC32 0x4d200278 	Anonymous_GTID	last_committed=111	sequence_number=112	rbr_only=yes	original_committed_timestamp=1794039565855889	immediate_commit_timestamp=1794039565855889	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039565855889 (2026-11-07 15:19:25.855889 SE Asia Standard Time)
# immediate_commit_timestamp=1794039565855889 (2026-11-07 15:19:25.855889 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039565855889*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 43806
#261107 15:19:25 server id 1  end_log_pos 43887 CRC32 0x62bba643 	Query	thread_id=706	exec_time=0	error_code=0
SET TIMESTAMP=1794039565/*!*/;
BEGIN
/*!*/;
# at 43887
#261107 15:19:25 server id 1  end_log_pos 43954 CRC32 0xa088d984 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 43954
#261107 15:19:25 server id 1  end_log_pos 44006 CRC32 0x47287eb9 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=33
###   @2='2026:11:07'
###   @3=1
###   @4=31
###   @5=14
# at 44006
#261107 15:19:25 server id 1  end_log_pos 44037 CRC32 0xe692a46a 	Xid = 3510
COMMIT/*!*/;
# at 44037
#261107 15:19:25 server id 1  end_log_pos 44116 CRC32 0x3f0dc7c6 	Anonymous_GTID	last_committed=112	sequence_number=113	rbr_only=yes	original_committed_timestamp=1794039565949382	immediate_commit_timestamp=1794039565949382	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039565949382 (2026-11-07 15:19:25.949382 SE Asia Standard Time)
# immediate_commit_timestamp=1794039565949382 (2026-11-07 15:19:25.949382 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039565949382*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44116
#261107 15:19:25 server id 1  end_log_pos 44197 CRC32 0x1bf4f019 	Query	thread_id=707	exec_time=0	error_code=0
SET TIMESTAMP=1794039565/*!*/;
BEGIN
/*!*/;
# at 44197
#261107 15:19:25 server id 1  end_log_pos 44272 CRC32 0x43c7a2cf 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 44272
#261107 15:19:25 server id 1  end_log_pos 44421 CRC32 0x581cde17 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=32
###   @2='Qris Enam'
###   @3='TESTQRIS6'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$nVybsaIkIuLTYC1f2tFepuVm1vg16sV6KuzBT5vryWBMelNa6kaEq'
# at 44421
#261107 15:19:25 server id 1  end_log_pos 44452 CRC32 0x822393b4 	Xid = 3520
COMMIT/*!*/;
# at 44452
#261107 15:19:26 server id 1  end_log_pos 44531 CRC32 0x0c6efd8c 	Anonymous_GTID	last_committed=113	sequence_number=114	rbr_only=yes	original_committed_timestamp=1794039566166861	immediate_commit_timestamp=1794039566166861	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039566166861 (2026-11-07 15:19:26.166861 SE Asia Standard Time)
# immediate_commit_timestamp=1794039566166861 (2026-11-07 15:19:26.166861 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039566166861*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44531
#261107 15:19:26 server id 1  end_log_pos 44612 CRC32 0xd9190784 	Query	thread_id=713	exec_time=0	error_code=0
SET TIMESTAMP=1794039566/*!*/;
BEGIN
/*!*/;
# at 44612
#261107 15:19:26 server id 1  end_log_pos 44679 CRC32 0x05e55d6d 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 44679
#261107 15:19:26 server id 1  end_log_pos 44731 CRC32 0xe4771d59 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=34
###   @2='2026:11:07'
###   @3=1
###   @4=32
###   @5=14
# at 44731
#261107 15:19:26 server id 1  end_log_pos 44762 CRC32 0x02d71ee2 	Xid = 3544
COMMIT/*!*/;
# at 44762
#261107 15:19:26 server id 1  end_log_pos 44841 CRC32 0xdbbb94f3 	Anonymous_GTID	last_committed=114	sequence_number=115	rbr_only=yes	original_committed_timestamp=1794039566303071	immediate_commit_timestamp=1794039566303071	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039566303071 (2026-11-07 15:19:26.303071 SE Asia Standard Time)
# immediate_commit_timestamp=1794039566303071 (2026-11-07 15:19:26.303071 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039566303071*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44841
#261107 15:19:26 server id 1  end_log_pos 44922 CRC32 0xc0827a92 	Query	thread_id=720	exec_time=0	error_code=0
SET TIMESTAMP=1794039566/*!*/;
BEGIN
/*!*/;
# at 44922
#261107 15:19:26 server id 1  end_log_pos 44989 CRC32 0xd1754b34 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 44989
#261107 15:19:26 server id 1  end_log_pos 45059 CRC32 0x6f9972ae 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=33
###   @2='2026:11:07'
###   @3=1
###   @4=31
###   @5=14
### SET
###   @1=33
###   @2='2026:11:07'
###   @3=2
###   @4=31
###   @5=14
# at 45059
#261107 15:19:26 server id 1  end_log_pos 45139 CRC32 0xf54d1f38 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 45139
#261107 15:19:26 server id 1  end_log_pos 45229 CRC32 0xc1c2ca14 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=11
###   @2=33
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-33-20261107081926'
###   @7='2026-11-07 15:19:26'
# at 45229
#261107 15:19:26 server id 1  end_log_pos 45260 CRC32 0xaf7aaffe 	Xid = 3580
COMMIT/*!*/;
# at 45260
#261107 15:19:26 server id 1  end_log_pos 45339 CRC32 0x005e30ee 	Anonymous_GTID	last_committed=115	sequence_number=116	rbr_only=yes	original_committed_timestamp=1794039566450496	immediate_commit_timestamp=1794039566450496	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039566450496 (2026-11-07 15:19:26.450496 SE Asia Standard Time)
# immediate_commit_timestamp=1794039566450496 (2026-11-07 15:19:26.450496 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039566450496*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 45339
#261107 15:19:26 server id 1  end_log_pos 45426 CRC32 0x6cb88d36 	Query	thread_id=728	exec_time=0	error_code=0
SET TIMESTAMP=1794039566/*!*/;
BEGIN
/*!*/;
# at 45426
#261107 15:19:26 server id 1  end_log_pos 45506 CRC32 0x4389dbab 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 45506
#261107 15:19:26 server id 1  end_log_pos 45596 CRC32 0xd3474b53 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=12
###   @2=34
###   @3='QRIS'
###   @4=10000.00
###   @5=1
###   @6='QRIS-DEMO-34-20261107081926'
###   @7='2026-11-07 15:19:26'
# at 45596
#261107 15:19:26 server id 1  end_log_pos 45627 CRC32 0xd5d3ad2e 	Xid = 3639
COMMIT/*!*/;
# at 45627
#261107 15:19:26 server id 1  end_log_pos 45706 CRC32 0xe91d06b0 	Anonymous_GTID	last_committed=116	sequence_number=117	rbr_only=yes	original_committed_timestamp=1794039566915885	immediate_commit_timestamp=1794039566915885	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039566915885 (2026-11-07 15:19:26.915885 SE Asia Standard Time)
# immediate_commit_timestamp=1794039566915885 (2026-11-07 15:19:26.915885 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039566915885*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 45706
#261107 15:19:26 server id 1  end_log_pos 45787 CRC32 0xe2308dc6 	Query	thread_id=745	exec_time=0	error_code=0
SET TIMESTAMP=1794039566/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 45787
#261107 15:19:26 server id 1  end_log_pos 45867 CRC32 0x6330beb8 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 45867
#261107 15:19:26 server id 1  end_log_pos 46067 CRC32 0x079cec03 	Delete_rows: table id 212 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=9
###   @2=30
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-30-20261107081923'
###   @7='2026-11-07 15:19:23'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=11
###   @2=33
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-33-20261107081926'
###   @7='2026-11-07 15:19:26'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=12
###   @2=34
###   @3='QRIS'
###   @4=10000.00
###   @5=1
###   @6='QRIS-DEMO-34-20261107081926'
###   @7='2026-11-07 15:19:26'
# at 46067
#261107 15:19:26 server id 1  end_log_pos 46098 CRC32 0xec7c2c33 	Xid = 3711
COMMIT/*!*/;
# at 46098
#261107 15:19:26 server id 1  end_log_pos 46177 CRC32 0x52d9a146 	Anonymous_GTID	last_committed=117	sequence_number=118	rbr_only=yes	original_committed_timestamp=1794039566917119	immediate_commit_timestamp=1794039566917119	transaction_length=378
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039566917119 (2026-11-07 15:19:26.917119 SE Asia Standard Time)
# immediate_commit_timestamp=1794039566917119 (2026-11-07 15:19:26.917119 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039566917119*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 46177
#261107 15:19:26 server id 1  end_log_pos 46258 CRC32 0x04d29538 	Query	thread_id=745	exec_time=0	error_code=0
SET TIMESTAMP=1794039566/*!*/;
BEGIN
/*!*/;
# at 46258
#261107 15:19:26 server id 1  end_log_pos 46325 CRC32 0xe0a89e59 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 46325
#261107 15:19:26 server id 1  end_log_pos 46445 CRC32 0xa0299f25 	Delete_rows: table id 213 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=30
###   @2='2026:11:07'
###   @3=2
###   @4=27
###   @5=1
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=31
###   @2='2026:11:07'
###   @3=2
###   @4=28
###   @5=12
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=32
###   @2='2026:11:07'
###   @3=2
###   @4=29
###   @5=13
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=33
###   @2='2026:11:07'
###   @3=2
###   @4=31
###   @5=14
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=34
###   @2='2026:11:07'
###   @3=1
###   @4=32
###   @5=14
# at 46445
#261107 15:19:26 server id 1  end_log_pos 46476 CRC32 0x39fb755e 	Xid = 3712
COMMIT/*!*/;
# at 46476
#261107 15:19:26 server id 1  end_log_pos 46555 CRC32 0x17638d87 	Anonymous_GTID	last_committed=118	sequence_number=119	rbr_only=yes	original_committed_timestamp=1794039566918133	immediate_commit_timestamp=1794039566918133	transaction_length=985
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039566918133 (2026-11-07 15:19:26.918133 SE Asia Standard Time)
# immediate_commit_timestamp=1794039566918133 (2026-11-07 15:19:26.918133 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039566918133*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 46555
#261107 15:19:26 server id 1  end_log_pos 46636 CRC32 0x25519921 	Query	thread_id=745	exec_time=0	error_code=0
SET TIMESTAMP=1794039566/*!*/;
BEGIN
/*!*/;
# at 46636
#261107 15:19:26 server id 1  end_log_pos 46711 CRC32 0x705291d5 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 46711
#261107 15:19:26 server id 1  end_log_pos 47430 CRC32 0x564d7488 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=27
###   @2='Qris Satu'
###   @3='TESTQRIS1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$2ZhR9HIbumTEADRQdy4UHedgAJIzpg9NPqe6hk1omvVeiofS35XpK'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=28
###   @2='Qris Dua'
###   @3='TESTQRIS2'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$.5HNCP.K4uDEKJnbnK9PsuReGIn7lBCaJ95nHHDS7USjjRAqKiBs2'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=29
###   @2='Qris Tiga'
###   @3='TESTQRIS3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$wFrBALcSn9niG.BrXtlqquG2UGGRUAQSrmXxRfy9hic4uvtBO4vZ.'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=30
###   @2='Qris Empat'
###   @3='TESTQRIS4'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$z2EHLqiwRGjJMlyuadFp0ekdJ/wwa2HO67POx.1OFkIWC8IDSZ6GS'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=31
###   @2='Qris Lima'
###   @3='TESTQRIS5'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$Q4ydwNY32/Og71dFZmsbfO3wLIFjSmDbumkgcyp0xrMzm17KGodWa'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=32
###   @2='Qris Enam'
###   @3='TESTQRIS6'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$nVybsaIkIuLTYC1f2tFepuVm1vg16sV6KuzBT5vryWBMelNa6kaEq'
# at 47430
#261107 15:19:26 server id 1  end_log_pos 47461 CRC32 0xce1353b0 	Xid = 3713
COMMIT/*!*/;
# at 47461
#261107 15:19:26 server id 1  end_log_pos 47540 CRC32 0x680b21c3 	Anonymous_GTID	last_committed=119	sequence_number=120	rbr_only=yes	original_committed_timestamp=1794039566919408	immediate_commit_timestamp=1794039566919408	transaction_length=590
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039566919408 (2026-11-07 15:19:26.919408 SE Asia Standard Time)
# immediate_commit_timestamp=1794039566919408 (2026-11-07 15:19:26.919408 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039566919408*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 47540
#261107 15:19:26 server id 1  end_log_pos 47621 CRC32 0x9ef1d2f3 	Query	thread_id=745	exec_time=0	error_code=0
SET TIMESTAMP=1794039566/*!*/;
BEGIN
/*!*/;
# at 47621
#261107 15:19:26 server id 1  end_log_pos 47699 CRC32 0x22367a24 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 47699
#261107 15:19:26 server id 1  end_log_pos 48020 CRC32 0x5ad080b6 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=12
###   @2='Lomba Gratis Tes'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=0.00
###   @9=1
###   @10=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=13
###   @2='Lomba Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=0.00
###   @9=1
###   @10=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=14
###   @2='Lomba Bayar Kuota Satu'
###   @3='Kegiatan sementara untuk tes QRIS'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=1
###   @8=10000.00
###   @9=1
###   @10=1
# at 48020
#261107 15:19:26 server id 1  end_log_pos 48051 CRC32 0x7c7a8ed1 	Xid = 3714
COMMIT/*!*/;
# at 48051
#261107 15:21:43 server id 1  end_log_pos 48130 CRC32 0x23b10b60 	Anonymous_GTID	last_committed=120	sequence_number=121	rbr_only=yes	original_committed_timestamp=1794039703473134	immediate_commit_timestamp=1794039703473134	transaction_length=373
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039703473134 (2026-11-07 15:21:43.473134 SE Asia Standard Time)
# immediate_commit_timestamp=1794039703473134 (2026-11-07 15:21:43.473134 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039703473134*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 48130
#261107 15:21:43 server id 1  end_log_pos 48211 CRC32 0xec83160d 	Query	thread_id=758	exec_time=0	error_code=0
SET TIMESTAMP=1794039703/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 48211
#261107 15:21:43 server id 1  end_log_pos 48289 CRC32 0x47f30aaa 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 48289
#261107 15:21:43 server id 1  end_log_pos 48393 CRC32 0xad32dac7 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=16
###   @2='Lomba Admin Tes'
###   @3='Tes admin'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=10000.00
###   @9=1
###   @10=1
# at 48393
#261107 15:21:43 server id 1  end_log_pos 48424 CRC32 0x46c7ce4b 	Xid = 3773
COMMIT/*!*/;
# at 48424
#261107 15:21:44 server id 1  end_log_pos 48503 CRC32 0xa3c6d9bf 	Anonymous_GTID	last_committed=121	sequence_number=122	rbr_only=yes	original_committed_timestamp=1794039704287182	immediate_commit_timestamp=1794039704287182	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039704287182 (2026-11-07 15:21:44.287182 SE Asia Standard Time)
# immediate_commit_timestamp=1794039704287182 (2026-11-07 15:21:44.287182 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039704287182*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 48503
#261107 15:21:44 server id 1  end_log_pos 48584 CRC32 0xf8597e77 	Query	thread_id=774	exec_time=0	error_code=0
SET TIMESTAMP=1794039704/*!*/;
BEGIN
/*!*/;
# at 48584
#261107 15:21:44 server id 1  end_log_pos 48659 CRC32 0x1315d4a1 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 48659
#261107 15:21:44 server id 1  end_log_pos 48808 CRC32 0xee9989c6 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=33
###   @2='Admin Satu'
###   @3='TESTADM1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$gXa9On2JCa43fvIDvAzbWO5ZpQNW6XsUtZWjMRCaLZbTNVxzl4Nd6'
# at 48808
#261107 15:21:44 server id 1  end_log_pos 48839 CRC32 0x157223ba 	Xid = 3838
COMMIT/*!*/;
# at 48839
#261107 15:21:44 server id 1  end_log_pos 48918 CRC32 0x7ccf25d9 	Anonymous_GTID	last_committed=122	sequence_number=123	rbr_only=yes	original_committed_timestamp=1794039704539892	immediate_commit_timestamp=1794039704539892	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039704539892 (2026-11-07 15:21:44.539892 SE Asia Standard Time)
# immediate_commit_timestamp=1794039704539892 (2026-11-07 15:21:44.539892 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039704539892*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 48918
#261107 15:21:44 server id 1  end_log_pos 48999 CRC32 0x810b2ce0 	Query	thread_id=780	exec_time=0	error_code=0
SET TIMESTAMP=1794039704/*!*/;
BEGIN
/*!*/;
# at 48999
#261107 15:21:44 server id 1  end_log_pos 49066 CRC32 0x252552f7 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 49066
#261107 15:21:44 server id 1  end_log_pos 49118 CRC32 0x327392e6 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=35
###   @2='2026:11:07'
###   @3=1
###   @4=33
###   @5=16
# at 49118
#261107 15:21:44 server id 1  end_log_pos 49149 CRC32 0x47475170 	Xid = 3862
COMMIT/*!*/;
# at 49149
#261107 15:21:44 server id 1  end_log_pos 49228 CRC32 0x5cef53da 	Anonymous_GTID	last_committed=123	sequence_number=124	rbr_only=yes	original_committed_timestamp=1794039704878787	immediate_commit_timestamp=1794039704878787	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039704878787 (2026-11-07 15:21:44.878787 SE Asia Standard Time)
# immediate_commit_timestamp=1794039704878787 (2026-11-07 15:21:44.878787 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039704878787*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 49228
#261107 15:21:44 server id 1  end_log_pos 49309 CRC32 0x01dbc2e4 	Query	thread_id=794	exec_time=0	error_code=0
SET TIMESTAMP=1794039704/*!*/;
BEGIN
/*!*/;
# at 49309
#261107 15:21:44 server id 1  end_log_pos 49376 CRC32 0x727ac13a 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 49376
#261107 15:21:44 server id 1  end_log_pos 49446 CRC32 0xc3de33ba 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=35
###   @2='2026:11:07'
###   @3=1
###   @4=33
###   @5=16
### SET
###   @1=35
###   @2='2026:11:07'
###   @3=2
###   @4=33
###   @5=16
# at 49446
#261107 15:21:44 server id 1  end_log_pos 49526 CRC32 0x84b3cc01 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 49526
#261107 15:21:44 server id 1  end_log_pos 49616 CRC32 0x83d24bad 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=13
###   @2=35
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-35-20261107082144'
###   @7='2026-11-07 15:21:44'
# at 49616
#261107 15:21:44 server id 1  end_log_pos 49647 CRC32 0xa9141b68 	Xid = 3926
COMMIT/*!*/;
# at 49647
#261107 15:21:45 server id 1  end_log_pos 49726 CRC32 0xf684fabe 	Anonymous_GTID	last_committed=124	sequence_number=125	rbr_only=yes	original_committed_timestamp=1794039705263506	immediate_commit_timestamp=1794039705263506	transaction_length=361
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039705263506 (2026-11-07 15:21:45.263506 SE Asia Standard Time)
# immediate_commit_timestamp=1794039705263506 (2026-11-07 15:21:45.263506 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039705263506*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 49726
#261107 15:21:45 server id 1  end_log_pos 49807 CRC32 0x2a428123 	Query	thread_id=820	exec_time=0	error_code=0
SET TIMESTAMP=1794039705/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 49807
#261107 15:21:45 server id 1  end_log_pos 49887 CRC32 0xb1d50040 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 49887
#261107 15:21:45 server id 1  end_log_pos 49977 CRC32 0x79f7c434 	Delete_rows: table id 212 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=13
###   @2=35
###   @3='QRIS'
###   @4=10000.00
###   @5=2
###   @6='QRIS-DEMO-35-20261107082144'
###   @7='2026-11-07 15:21:44'
# at 49977
#261107 15:21:45 server id 1  end_log_pos 50008 CRC32 0x98461c53 	Xid = 4045
COMMIT/*!*/;
# at 50008
#261107 15:21:45 server id 1  end_log_pos 50087 CRC32 0x333d2704 	Anonymous_GTID	last_committed=125	sequence_number=126	rbr_only=yes	original_committed_timestamp=1794039705269696	immediate_commit_timestamp=1794039705269696	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039705269696 (2026-11-07 15:21:45.269696 SE Asia Standard Time)
# immediate_commit_timestamp=1794039705269696 (2026-11-07 15:21:45.269696 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039705269696*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 50087
#261107 15:21:45 server id 1  end_log_pos 50168 CRC32 0x0c75e747 	Query	thread_id=820	exec_time=0	error_code=0
SET TIMESTAMP=1794039705/*!*/;
BEGIN
/*!*/;
# at 50168
#261107 15:21:45 server id 1  end_log_pos 50235 CRC32 0xe33c04b5 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 50235
#261107 15:21:45 server id 1  end_log_pos 50287 CRC32 0xadf946ca 	Delete_rows: table id 213 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=35
###   @2='2026:11:07'
###   @3=2
###   @4=33
###   @5=16
# at 50287
#261107 15:21:45 server id 1  end_log_pos 50318 CRC32 0x37007221 	Xid = 4046
COMMIT/*!*/;
# at 50318
#261107 15:21:45 server id 1  end_log_pos 50397 CRC32 0xc536cd8f 	Anonymous_GTID	last_committed=126	sequence_number=127	rbr_only=yes	original_committed_timestamp=1794039705286911	immediate_commit_timestamp=1794039705286911	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039705286911 (2026-11-07 15:21:45.286911 SE Asia Standard Time)
# immediate_commit_timestamp=1794039705286911 (2026-11-07 15:21:45.286911 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039705286911*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 50397
#261107 15:21:45 server id 1  end_log_pos 50478 CRC32 0x02e9e5f6 	Query	thread_id=820	exec_time=0	error_code=0
SET TIMESTAMP=1794039705/*!*/;
BEGIN
/*!*/;
# at 50478
#261107 15:21:45 server id 1  end_log_pos 50553 CRC32 0x0d420d0b 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 50553
#261107 15:21:45 server id 1  end_log_pos 50702 CRC32 0xf7b7c922 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=33
###   @2='Admin Satu'
###   @3='TESTADM1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$gXa9On2JCa43fvIDvAzbWO5ZpQNW6XsUtZWjMRCaLZbTNVxzl4Nd6'
# at 50702
#261107 15:21:45 server id 1  end_log_pos 50733 CRC32 0xa9807515 	Xid = 4047
COMMIT/*!*/;
# at 50733
#261107 15:21:45 server id 1  end_log_pos 50812 CRC32 0x9c1c564f 	Anonymous_GTID	last_committed=127	sequence_number=128	rbr_only=yes	original_committed_timestamp=1794039705317093	immediate_commit_timestamp=1794039705317093	transaction_length=373
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039705317093 (2026-11-07 15:21:45.317093 SE Asia Standard Time)
# immediate_commit_timestamp=1794039705317093 (2026-11-07 15:21:45.317093 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039705317093*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 50812
#261107 15:21:45 server id 1  end_log_pos 50893 CRC32 0x62c9abce 	Query	thread_id=820	exec_time=0	error_code=0
SET TIMESTAMP=1794039705/*!*/;
BEGIN
/*!*/;
# at 50893
#261107 15:21:45 server id 1  end_log_pos 50971 CRC32 0x283f781d 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 50971
#261107 15:21:45 server id 1  end_log_pos 51075 CRC32 0xddb056fb 	Delete_rows: table id 83 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=16
###   @2='Lomba Admin Tes'
###   @3='Tes admin'
###   @4='2026:11:20'
###   @5='2026:11:21'
###   @6='Aula Tes'
###   @7=5
###   @8=10000.00
###   @9=1
###   @10=1
# at 51075
#261107 15:21:45 server id 1  end_log_pos 51106 CRC32 0x046ad403 	Xid = 4048
COMMIT/*!*/;
# at 51106
#261107 15:23:00 server id 1  end_log_pos 51185 CRC32 0x09539a51 	Anonymous_GTID	last_committed=128	sequence_number=129	rbr_only=yes	original_committed_timestamp=1794039780351978	immediate_commit_timestamp=1794039780351978	transaction_length=358
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780351978 (2026-11-07 15:23:00.351978 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780351978 (2026-11-07 15:23:00.351978 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780351978*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 51185
#261107 15:23:00 server id 1  end_log_pos 51266 CRC32 0x58f964cb 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 51266
#261107 15:23:00 server id 1  end_log_pos 51338 CRC32 0xce4b2029 	Table_map: `db_lomba`.`kategori_lomba` mapped to number 93
# at 51338
#261107 15:23:00 server id 1  end_log_pos 51433 CRC32 0x7b6bf60d 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kategori_lomba`
### SET
###   @1=2
###   @2='Olahraga'
###   @3='Lomba dan turnamen olahraga antar mahasiswa'
# at 51433
#261107 15:23:00 server id 1  end_log_pos 51464 CRC32 0x16ab0720 	Xid = 4080
COMMIT/*!*/;
# at 51464
#261107 15:23:00 server id 1  end_log_pos 51543 CRC32 0x526a38ca 	Anonymous_GTID	last_committed=129	sequence_number=130	rbr_only=yes	original_committed_timestamp=1794039780353870	immediate_commit_timestamp=1794039780353870	transaction_length=348
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780353870 (2026-11-07 15:23:00.353870 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780353870 (2026-11-07 15:23:00.353870 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780353870*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 51543
#261107 15:23:00 server id 1  end_log_pos 51624 CRC32 0xb405abf0 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 51624
#261107 15:23:00 server id 1  end_log_pos 51696 CRC32 0x7bacd476 	Table_map: `db_lomba`.`kategori_lomba` mapped to number 93
# at 51696
#261107 15:23:00 server id 1  end_log_pos 51781 CRC32 0x404a8510 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kategori_lomba`
### SET
###   @1=3
###   @2='Seni'
###   @3='Lomba seni, musik, dan desain kreatif'
# at 51781
#261107 15:23:00 server id 1  end_log_pos 51812 CRC32 0xc1e37574 	Xid = 4081
COMMIT/*!*/;
# at 51812
#261107 15:23:00 server id 1  end_log_pos 51891 CRC32 0x7aeec22c 	Anonymous_GTID	last_committed=130	sequence_number=131	rbr_only=yes	original_committed_timestamp=1794039780367763	immediate_commit_timestamp=1794039780367763	transaction_length=357
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780367763 (2026-11-07 15:23:00.367763 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780367763 (2026-11-07 15:23:00.367763 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780367763*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 51891
#261107 15:23:00 server id 1  end_log_pos 51972 CRC32 0x295ce0e4 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 51972
#261107 15:23:00 server id 1  end_log_pos 52044 CRC32 0xedaf4d05 	Table_map: `db_lomba`.`kategori_lomba` mapped to number 93
# at 52044
#261107 15:23:00 server id 1  end_log_pos 52138 CRC32 0xdc926823 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kategori_lomba`
### SET
###   @1=4
###   @2='Akademik'
###   @3='Lomba akademik: esai, debat, dan olimpiade'
# at 52138
#261107 15:23:00 server id 1  end_log_pos 52169 CRC32 0x6b174c73 	Xid = 4082
COMMIT/*!*/;
# at 52169
#261107 15:23:00 server id 1  end_log_pos 52248 CRC32 0xb34ea302 	Anonymous_GTID	last_committed=131	sequence_number=132	rbr_only=yes	original_committed_timestamp=1794039780368958	immediate_commit_timestamp=1794039780368958	transaction_length=368
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780368958 (2026-11-07 15:23:00.368958 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780368958 (2026-11-07 15:23:00.368958 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780368958*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 52248
#261107 15:23:00 server id 1  end_log_pos 52329 CRC32 0xce4a2e51 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 52329
#261107 15:23:00 server id 1  end_log_pos 52401 CRC32 0xb34d8145 	Table_map: `db_lomba`.`kategori_lomba` mapped to number 93
# at 52401
#261107 15:23:00 server id 1  end_log_pos 52506 CRC32 0xc71b2ddb 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kategori_lomba`
### SET
###   @1=5
###   @2='Teknologi'
###   @3='Lomba teknologi: robotik, e-sport, dan karya digital'
# at 52506
#261107 15:23:00 server id 1  end_log_pos 52537 CRC32 0x6e44cf97 	Xid = 4083
COMMIT/*!*/;
# at 52537
#261107 15:23:00 server id 1  end_log_pos 52616 CRC32 0x63385ee3 	Anonymous_GTID	last_committed=132	sequence_number=133	rbr_only=yes	original_committed_timestamp=1794039780371225	immediate_commit_timestamp=1794039780371225	transaction_length=322
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780371225 (2026-11-07 15:23:00.371225 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780371225 (2026-11-07 15:23:00.371225 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780371225*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 52616
#261107 15:23:00 server id 1  end_log_pos 52697 CRC32 0xcf61eb85 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 52697
#261107 15:23:00 server id 1  end_log_pos 52765 CRC32 0xdb10d187 	Table_map: `db_lomba`.`ormawa` mapped to number 92
# at 52765
#261107 15:23:00 server id 1  end_log_pos 52828 CRC32 0xb22a90af 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`ormawa`
### SET
###   @1=2
###   @2='BEM FICT'
###   @3='BEM Fakultas'
###   @4=NULL
# at 52828
#261107 15:23:00 server id 1  end_log_pos 52859 CRC32 0x799c991c 	Xid = 4084
COMMIT/*!*/;
# at 52859
#261107 15:23:00 server id 1  end_log_pos 52938 CRC32 0xccceaab4 	Anonymous_GTID	last_committed=133	sequence_number=134	rbr_only=yes	original_committed_timestamp=1794039780372522	immediate_commit_timestamp=1794039780372522	transaction_length=326
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780372522 (2026-11-07 15:23:00.372522 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780372522 (2026-11-07 15:23:00.372522 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780372522*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 52938
#261107 15:23:00 server id 1  end_log_pos 53019 CRC32 0x97690c8f 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 53019
#261107 15:23:00 server id 1  end_log_pos 53087 CRC32 0x47fd2efd 	Table_map: `db_lomba`.`ormawa` mapped to number 92
# at 53087
#261107 15:23:00 server id 1  end_log_pos 53154 CRC32 0x4ba27a5d 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`ormawa`
### SET
###   @1=3
###   @2='HMJ TI'
###   @3='Himpunan Mahasiswa'
###   @4=NULL
# at 53154
#261107 15:23:00 server id 1  end_log_pos 53185 CRC32 0x923231ca 	Xid = 4085
COMMIT/*!*/;
# at 53185
#261107 15:23:00 server id 1  end_log_pos 53264 CRC32 0x9bc4d911 	Anonymous_GTID	last_committed=134	sequence_number=135	rbr_only=yes	original_committed_timestamp=1794039780373893	immediate_commit_timestamp=1794039780373893	transaction_length=336
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780373893 (2026-11-07 15:23:00.373893 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780373893 (2026-11-07 15:23:00.373893 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780373893*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 53264
#261107 15:23:00 server id 1  end_log_pos 53345 CRC32 0x1610186a 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 53345
#261107 15:23:00 server id 1  end_log_pos 53413 CRC32 0xd7286f78 	Table_map: `db_lomba`.`ormawa` mapped to number 92
# at 53413
#261107 15:23:00 server id 1  end_log_pos 53490 CRC32 0x2421711d 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`ormawa`
### SET
###   @1=4
###   @2='UKM Robotik'
###   @3='Unit Kegiatan Mahasiswa'
###   @4=NULL
# at 53490
#261107 15:23:00 server id 1  end_log_pos 53521 CRC32 0xf624b83c 	Xid = 4086
COMMIT/*!*/;
# at 53521
#261107 15:23:00 server id 1  end_log_pos 53600 CRC32 0x1c21f240 	Anonymous_GTID	last_committed=135	sequence_number=136	rbr_only=yes	original_committed_timestamp=1794039780375491	immediate_commit_timestamp=1794039780375491	transaction_length=321
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780375491 (2026-11-07 15:23:00.375491 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780375491 (2026-11-07 15:23:00.375491 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780375491*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 53600
#261107 15:23:00 server id 1  end_log_pos 53681 CRC32 0xe4b9e972 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 53681
#261107 15:23:00 server id 1  end_log_pos 53749 CRC32 0x113d709e 	Table_map: `db_lomba`.`ormawa` mapped to number 92
# at 53749
#261107 15:23:00 server id 1  end_log_pos 53811 CRC32 0xf6217e08 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`ormawa`
### SET
###   @1=5
###   @2='BEM FEB'
###   @3='BEM Fakultas'
###   @4=NULL
# at 53811
#261107 15:23:00 server id 1  end_log_pos 53842 CRC32 0xba9c0646 	Xid = 4087
COMMIT/*!*/;
# at 53842
#261107 15:23:00 server id 1  end_log_pos 53921 CRC32 0x2d00c835 	Anonymous_GTID	last_committed=136	sequence_number=137	rbr_only=yes	original_committed_timestamp=1794039780376801	immediate_commit_timestamp=1794039780376801	transaction_length=326
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780376801 (2026-11-07 15:23:00.376801 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780376801 (2026-11-07 15:23:00.376801 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780376801*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 53921
#261107 15:23:00 server id 1  end_log_pos 54002 CRC32 0x4b6efc5f 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 54002
#261107 15:23:00 server id 1  end_log_pos 54070 CRC32 0xbf6c5ffd 	Table_map: `db_lomba`.`ormawa` mapped to number 92
# at 54070
#261107 15:23:00 server id 1  end_log_pos 54137 CRC32 0xef90a9a0 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`ormawa`
### SET
###   @1=6
###   @2='HMJ SI'
###   @3='Himpunan Mahasiswa'
###   @4=NULL
# at 54137
#261107 15:23:00 server id 1  end_log_pos 54168 CRC32 0xaed70fe7 	Xid = 4088
COMMIT/*!*/;
# at 54168
#261107 15:23:00 server id 1  end_log_pos 54247 CRC32 0x21d24a5a 	Anonymous_GTID	last_committed=137	sequence_number=138	rbr_only=yes	original_committed_timestamp=1794039780377909	immediate_commit_timestamp=1794039780377909	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780377909 (2026-11-07 15:23:00.377909 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780377909 (2026-11-07 15:23:00.377909 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780377909*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 54247
#261107 15:23:00 server id 1  end_log_pos 54328 CRC32 0x2855cf4a 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 54328
#261107 15:23:00 server id 1  end_log_pos 54406 CRC32 0xe650285e 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 54406
#261107 15:23:00 server id 1  end_log_pos 54682 CRC32 0x9f8a9cb9 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=17
###   @2='Turnamen Futsal Antar Jurusan'
###   @3='Turnamen futsal antar jurusan se-fakultas. Setiap tim berisi 8 pemain (5 inti + 3 cadangan). Sistem gugur, juara 1-3 dapat hadiah uang pembinaan + trofi.'
###   @4='2026:11:24'
###   @5='2026:11:25'
###   @6='Lapangan Futsal Kampus'
###   @7=32
###   @8=50000.00
###   @9=2
###   @10=2
# at 54682
#261107 15:23:00 server id 1  end_log_pos 54713 CRC32 0x92f3490a 	Xid = 4089
COMMIT/*!*/;
# at 54713
#261107 15:23:00 server id 1  end_log_pos 54792 CRC32 0x60e8b543 	Anonymous_GTID	last_committed=138	sequence_number=139	rbr_only=yes	original_committed_timestamp=1794039780379329	immediate_commit_timestamp=1794039780379329	transaction_length=537
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780379329 (2026-11-07 15:23:00.379329 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780379329 (2026-11-07 15:23:00.379329 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780379329*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 54792
#261107 15:23:00 server id 1  end_log_pos 54873 CRC32 0xf58403ab 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 54873
#261107 15:23:00 server id 1  end_log_pos 54951 CRC32 0x6c1bed97 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 54951
#261107 15:23:00 server id 1  end_log_pos 55219 CRC32 0x8910b733 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=18
###   @2='Lomba Esai Ilmiah Nasional'
###   @3='Lomba esai ilmiah tingkat nasional bertema teknologi untuk pendidikan. Naskah 1500-2500 kata, dikirim daring; 10 finalis terbaik presentasi di depan juri.'
###   @4='2026:11:28'
###   @5='2026:12:05'
###   @6='Gedung Serbaguna'
###   @7=100
###   @8=0.00
###   @9=6
###   @10=4
# at 55219
#261107 15:23:00 server id 1  end_log_pos 55250 CRC32 0xbfc54f66 	Xid = 4090
COMMIT/*!*/;
# at 55250
#261107 15:23:00 server id 1  end_log_pos 55329 CRC32 0x2b172b75 	Anonymous_GTID	last_committed=139	sequence_number=140	rbr_only=yes	original_committed_timestamp=1794039780381075	immediate_commit_timestamp=1794039780381075	transaction_length=531
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780381075 (2026-11-07 15:23:00.381075 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780381075 (2026-11-07 15:23:00.381075 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780381075*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 55329
#261107 15:23:00 server id 1  end_log_pos 55410 CRC32 0x2a59c0aa 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 55410
#261107 15:23:00 server id 1  end_log_pos 55488 CRC32 0xe5dbfc0d 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 55488
#261107 15:23:00 server id 1  end_log_pos 55750 CRC32 0x2d38f57f 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=19
###   @2='Kompetisi Robot Line Follower'
###   @3='Kompetisi robot line follower: rakit dan program robotmu untuk menyelesaikan lintasan tercepat. Terbuka untuk tim 2-3 orang, robot disediakan sendiri.'
###   @4='2026:12:02'
###   @5='2026:12:03'
###   @6='Lab Robotik'
###   @7=40
###   @8=75000.00
###   @9=4
###   @10=5
# at 55750
#261107 15:23:00 server id 1  end_log_pos 55781 CRC32 0x4792ad3c 	Xid = 4091
COMMIT/*!*/;
# at 55781
#261107 15:23:00 server id 1  end_log_pos 55860 CRC32 0x03c0208d 	Anonymous_GTID	last_committed=140	sequence_number=141	rbr_only=yes	original_committed_timestamp=1794039780382791	immediate_commit_timestamp=1794039780382791	transaction_length=524
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780382791 (2026-11-07 15:23:00.382791 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780382791 (2026-11-07 15:23:00.382791 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780382791*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 55860
#261107 15:23:00 server id 1  end_log_pos 55941 CRC32 0xd5e2acc4 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 55941
#261107 15:23:00 server id 1  end_log_pos 56019 CRC32 0x9c4afae7 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 56019
#261107 15:23:00 server id 1  end_log_pos 56274 CRC32 0x76287ed6 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=20
###   @2='Festival Band Kampus'
###   @3='Festival band antar fakultas. Setiap band membawakan 2 lagu (1 lagu wajib + 1 lagu bebas). Penilaian: aransemen, kekompakan, dan penampilan panggung.'
###   @4='2026:12:05'
###   @5='2026:12:05'
###   @6='Panggung Utama'
###   @7=20
###   @8=25000.00
###   @9=5
###   @10=3
# at 56274
#261107 15:23:00 server id 1  end_log_pos 56305 CRC32 0x5215a219 	Xid = 4092
COMMIT/*!*/;
# at 56305
#261107 15:23:00 server id 1  end_log_pos 56384 CRC32 0xe5e80f36 	Anonymous_GTID	last_committed=141	sequence_number=142	rbr_only=yes	original_committed_timestamp=1794039780383825	immediate_commit_timestamp=1794039780383825	transaction_length=542
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780383825 (2026-11-07 15:23:00.383825 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780383825 (2026-11-07 15:23:00.383825 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780383825*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 56384
#261107 15:23:00 server id 1  end_log_pos 56465 CRC32 0x22109cc7 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 56465
#261107 15:23:00 server id 1  end_log_pos 56543 CRC32 0x3bfc80c1 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 56543
#261107 15:23:00 server id 1  end_log_pos 56816 CRC32 0xa67f083c 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=21
###   @2='Lomba Debat Bahasa Inggris'
###   @3='Lomba debat Bahasa Inggris sistem British Parliamentary. Terbuka untuk mahasiswa semua jurusan; tim berisi 2 orang. Motion diumumkan 30 menit sebelum babak.'
###   @4='2026:11:26'
###   @5='2026:11:27'
###   @6='Ruang Seminar Lt. 2'
###   @7=48
###   @8=10000.00
###   @9=3
###   @10=4
# at 56816
#261107 15:23:00 server id 1  end_log_pos 56847 CRC32 0x211718b3 	Xid = 4093
COMMIT/*!*/;
# at 56847
#261107 15:23:00 server id 1  end_log_pos 56926 CRC32 0xe117c7e7 	Anonymous_GTID	last_committed=142	sequence_number=143	rbr_only=yes	original_committed_timestamp=1794039780385082	immediate_commit_timestamp=1794039780385082	transaction_length=535
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780385082 (2026-11-07 15:23:00.385082 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780385082 (2026-11-07 15:23:00.385082 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780385082*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 56926
#261107 15:23:00 server id 1  end_log_pos 57007 CRC32 0xcc64cbcb 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 57007
#261107 15:23:00 server id 1  end_log_pos 57085 CRC32 0x37e09249 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 57085
#261107 15:23:00 server id 1  end_log_pos 57351 CRC32 0xd7cb5e84 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=22
###   @2='Hackathon 24 Jam "CodeFest"'
###   @3='Hackathon 24 jam: bangun aplikasi dalam sehari semalam. Tema diumumkan saat pembukaan. Tim 3-4 orang, disediakan makan dan tempat istirahat selama acara.'
###   @4='2026:12:12'
###   @5='2026:12:13'
###   @6='Lab Komputer 3'
###   @7=60
###   @8=100000.00
###   @9=3
###   @10=1
# at 57351
#261107 15:23:00 server id 1  end_log_pos 57382 CRC32 0x31357957 	Xid = 4094
COMMIT/*!*/;
# at 57382
#261107 15:23:00 server id 1  end_log_pos 57461 CRC32 0x5ce03e39 	Anonymous_GTID	last_committed=143	sequence_number=144	rbr_only=yes	original_committed_timestamp=1794039780386684	immediate_commit_timestamp=1794039780386684	transaction_length=523
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780386684 (2026-11-07 15:23:00.386684 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780386684 (2026-11-07 15:23:00.386684 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780386684*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 57461
#261107 15:23:00 server id 1  end_log_pos 57542 CRC32 0xdf2c4d1f 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 57542
#261107 15:23:00 server id 1  end_log_pos 57620 CRC32 0x5e10f4cf 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 57620
#261107 15:23:00 server id 1  end_log_pos 57874 CRC32 0x9c7fb096 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=23
###   @2='Lomba Desain Poster Digital'
###   @3='Lomba desain poster digital bertema kampus hijau. Karya dikumpulkan daring dalam format PNG/JPG; 10 karya terbaik dipamerkan di galeri kampus.'
###   @4='2026:11:30'
###   @5='2026:12:10'
###   @6='Galeri Kampus'
###   @7=80
###   @8=0.00
###   @9=2
###   @10=3
# at 57874
#261107 15:23:00 server id 1  end_log_pos 57905 CRC32 0x9ebc5a2e 	Xid = 4095
COMMIT/*!*/;
# at 57905
#261107 15:23:00 server id 1  end_log_pos 57984 CRC32 0xb5b7dea4 	Anonymous_GTID	last_committed=144	sequence_number=145	rbr_only=yes	original_committed_timestamp=1794039780388108	immediate_commit_timestamp=1794039780388108	transaction_length=528
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780388108 (2026-11-07 15:23:00.388108 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780388108 (2026-11-07 15:23:00.388108 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780388108*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 57984
#261107 15:23:00 server id 1  end_log_pos 58065 CRC32 0xfb4ca0d3 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 58065
#261107 15:23:00 server id 1  end_log_pos 58143 CRC32 0xce195dab 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 58143
#261107 15:23:00 server id 1  end_log_pos 58402 CRC32 0xb2a2e6c0 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=24
###   @2='Olimpiade Matematika Kampus'
###   @3='Olimpiade matematika tingkat kampus: babak penyisihan pilihan ganda dan final uraian. Materi aljabar, geometri, kombinatorik, dan teori bilangan.'
###   @4='2026:12:08'
###   @5='2026:12:08'
###   @6='Gedung Kuliah A'
###   @7=120
###   @8=15000.00
###   @9=5
###   @10=4
# at 58402
#261107 15:23:00 server id 1  end_log_pos 58433 CRC32 0x63ebdc77 	Xid = 4096
COMMIT/*!*/;
# at 58433
#261107 15:23:00 server id 1  end_log_pos 58512 CRC32 0xffa818d6 	Anonymous_GTID	last_committed=145	sequence_number=146	rbr_only=yes	original_committed_timestamp=1794039780389585	immediate_commit_timestamp=1794039780389585	transaction_length=522
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794039780389585 (2026-11-07 15:23:00.389585 SE Asia Standard Time)
# immediate_commit_timestamp=1794039780389585 (2026-11-07 15:23:00.389585 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794039780389585*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 58512
#261107 15:23:00 server id 1  end_log_pos 58593 CRC32 0xba57c23c 	Query	thread_id=826	exec_time=0	error_code=0
SET TIMESTAMP=1794039780/*!*/;
BEGIN
/*!*/;
# at 58593
#261107 15:23:00 server id 1  end_log_pos 58671 CRC32 0x15232917 	Table_map: `db_lomba`.`kegiatan` mapped to number 83
# at 58671
#261107 15:23:00 server id 1  end_log_pos 58924 CRC32 0xf7662bba 	Write_rows: table id 83 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=25
###   @2='Turnamen E-Sport Mobile Legends'
###   @3='Turnamen e-sport Mobile Legends antar tim kampus. Setiap tim 5 pemain + 1 cadangan. Sistem best of 3 dari babak penyisihan, final best of 5.'
###   @4='2026:12:15'
###   @5='2026:12:16'
###   @6='Aula Utama'
###   @7=64
###   @8=20000.00
###   @9=4
###   @10=5
# at 58924
#261107 15:23:00 server id 1  end_log_pos 58955 CRC32 0x1d2ab339 	Xid = 4097
COMMIT/*!*/;
# at 58955
#261107 16:02:04 server id 1  end_log_pos 59034 CRC32 0x42033cb3 	Anonymous_GTID	last_committed=146	sequence_number=147	rbr_only=yes	original_committed_timestamp=1794042124162028	immediate_commit_timestamp=1794042124162028	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042124162028 (2026-11-07 16:02:04.162028 SE Asia Standard Time)
# immediate_commit_timestamp=1794042124162028 (2026-11-07 16:02:04.162028 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042124162028*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 59034
#261107 16:02:04 server id 1  end_log_pos 59115 CRC32 0x9c66acad 	Query	thread_id=893	exec_time=0	error_code=0
SET TIMESTAMP=1794042124/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 59115
#261107 16:02:04 server id 1  end_log_pos 59190 CRC32 0xebc3cb8d 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 59190
#261107 16:02:04 server id 1  end_log_pos 59339 CRC32 0x45ca8633 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=34
###   @2='Dash Satu'
###   @3='TESTDASH1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$9q3wpyK5StKEwlBOrjJUMeLmbj.LFXkuhW.LZ.md8.Cro0h9b1kMy'
# at 59339
#261107 16:02:04 server id 1  end_log_pos 59370 CRC32 0x5d656bd7 	Xid = 4368
COMMIT/*!*/;
# at 59370
#261107 16:02:04 server id 1  end_log_pos 59449 CRC32 0x45521cbe 	Anonymous_GTID	last_committed=147	sequence_number=148	rbr_only=yes	original_committed_timestamp=1794042124973117	immediate_commit_timestamp=1794042124973117	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042124973117 (2026-11-07 16:02:04.973117 SE Asia Standard Time)
# immediate_commit_timestamp=1794042124973117 (2026-11-07 16:02:04.973117 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042124973117*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 59449
#261107 16:02:04 server id 1  end_log_pos 59530 CRC32 0x24bcad94 	Query	thread_id=921	exec_time=0	error_code=0
SET TIMESTAMP=1794042124/*!*/;
BEGIN
/*!*/;
# at 59530
#261107 16:02:04 server id 1  end_log_pos 59597 CRC32 0xb8ba1b61 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 59597
#261107 16:02:04 server id 1  end_log_pos 59649 CRC32 0x3cdac192 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=36
###   @2='2026:11:07'
###   @3=1
###   @4=34
###   @5=1
# at 59649
#261107 16:02:04 server id 1  end_log_pos 59680 CRC32 0x98fe111e 	Xid = 4480
COMMIT/*!*/;
# at 59680
#261107 16:02:05 server id 1  end_log_pos 59759 CRC32 0xd6ace6e0 	Anonymous_GTID	last_committed=148	sequence_number=149	rbr_only=yes	original_committed_timestamp=1794042125037582	immediate_commit_timestamp=1794042125037582	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042125037582 (2026-11-07 16:02:05.037582 SE Asia Standard Time)
# immediate_commit_timestamp=1794042125037582 (2026-11-07 16:02:05.037582 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042125037582*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 59759
#261107 16:02:05 server id 1  end_log_pos 59840 CRC32 0xe97c4e18 	Query	thread_id=926	exec_time=0	error_code=0
SET TIMESTAMP=1794042125/*!*/;
BEGIN
/*!*/;
# at 59840
#261107 16:02:05 server id 1  end_log_pos 59907 CRC32 0x6b84f6ad 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 59907
#261107 16:02:05 server id 1  end_log_pos 59959 CRC32 0xa57d3d9f 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=37
###   @2='2026:11:07'
###   @3=2
###   @4=34
###   @5=18
# at 59959
#261107 16:02:05 server id 1  end_log_pos 59990 CRC32 0xb46eb381 	Xid = 4506
COMMIT/*!*/;
# at 59990
#261107 16:02:05 server id 1  end_log_pos 60069 CRC32 0x6361485e 	Anonymous_GTID	last_committed=149	sequence_number=150	rbr_only=yes	original_committed_timestamp=1794042125216697	immediate_commit_timestamp=1794042125216697	transaction_length=498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042125216697 (2026-11-07 16:02:05.216697 SE Asia Standard Time)
# immediate_commit_timestamp=1794042125216697 (2026-11-07 16:02:05.216697 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042125216697*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 60069
#261107 16:02:05 server id 1  end_log_pos 60150 CRC32 0xb3862f89 	Query	thread_id=941	exec_time=0	error_code=0
SET TIMESTAMP=1794042125/*!*/;
BEGIN
/*!*/;
# at 60150
#261107 16:02:05 server id 1  end_log_pos 60217 CRC32 0xbf14e0f4 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 60217
#261107 16:02:05 server id 1  end_log_pos 60287 CRC32 0x3435ca3e 	Update_rows: table id 213 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=36
###   @2='2026:11:07'
###   @3=1
###   @4=34
###   @5=1
### SET
###   @1=36
###   @2='2026:11:07'
###   @3=2
###   @4=34
###   @5=1
# at 60287
#261107 16:02:05 server id 1  end_log_pos 60367 CRC32 0xe29bbfd7 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 60367
#261107 16:02:05 server id 1  end_log_pos 60457 CRC32 0x62cee0fc 	Write_rows: table id 212 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=14
###   @2=36
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-36-20261107090205'
###   @7='2026-11-07 16:02:05'
# at 60457
#261107 16:02:05 server id 1  end_log_pos 60488 CRC32 0x48988876 	Xid = 4577
COMMIT/*!*/;
# at 60488
#261107 16:02:05 server id 1  end_log_pos 60567 CRC32 0xf321b839 	Anonymous_GTID	last_committed=150	sequence_number=151	rbr_only=yes	original_committed_timestamp=1794042125443682	immediate_commit_timestamp=1794042125443682	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042125443682 (2026-11-07 16:02:05.443682 SE Asia Standard Time)
# immediate_commit_timestamp=1794042125443682 (2026-11-07 16:02:05.443682 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042125443682*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 60567
#261107 16:02:05 server id 1  end_log_pos 60648 CRC32 0xfa93be04 	Query	thread_id=951	exec_time=0	error_code=0
SET TIMESTAMP=1794042125/*!*/;
BEGIN
/*!*/;
# at 60648
#261107 16:02:05 server id 1  end_log_pos 60723 CRC32 0x7f531513 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 60723
#261107 16:02:05 server id 1  end_log_pos 60871 CRC32 0x5ff7a1fe 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=35
###   @2='Dash Dua'
###   @3='TESTDASH2'
###   @4='Informatika'
###   @5='081000000002'
###   @6='$2y$10$kQTQqEwF0unvZQ3oyCa9Z./CzzOpktMWTveAzEuH51jGFO2rAqNYC'
# at 60871
#261107 16:02:05 server id 1  end_log_pos 60902 CRC32 0x186e9419 	Xid = 4631
COMMIT/*!*/;
# at 60902
#261107 16:02:05 server id 1  end_log_pos 60981 CRC32 0xdda057e0 	Anonymous_GTID	last_committed=151	sequence_number=152	rbr_only=yes	original_committed_timestamp=1794042125741227	immediate_commit_timestamp=1794042125741227	transaction_length=415
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042125741227 (2026-11-07 16:02:05.741227 SE Asia Standard Time)
# immediate_commit_timestamp=1794042125741227 (2026-11-07 16:02:05.741227 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042125741227*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 60981
#261107 16:02:05 server id 1  end_log_pos 61062 CRC32 0xc0ec96d2 	Query	thread_id=953	exec_time=0	error_code=0
SET TIMESTAMP=1794042125/*!*/;
BEGIN
/*!*/;
# at 61062
#261107 16:02:05 server id 1  end_log_pos 61137 CRC32 0x27f0785e 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 61137
#261107 16:02:05 server id 1  end_log_pos 61286 CRC32 0x0c98d5f0 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=36
###   @2='Dash Tiga'
###   @3='TESTDASH3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$TKb33Ud7.2Z74whi2l/gIeZVOTFHZz77Hxh/Ht1LhlvVfDvZcfsCy'
# at 61286
#261107 16:02:05 server id 1  end_log_pos 61317 CRC32 0x5b6b9015 	Xid = 4639
COMMIT/*!*/;
# at 61317
#261107 16:02:05 server id 1  end_log_pos 61396 CRC32 0x08775f79 	Anonymous_GTID	last_committed=152	sequence_number=153	rbr_only=yes	original_committed_timestamp=1794042125939218	immediate_commit_timestamp=1794042125939218	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042125939218 (2026-11-07 16:02:05.939218 SE Asia Standard Time)
# immediate_commit_timestamp=1794042125939218 (2026-11-07 16:02:05.939218 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042125939218*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 61396
#261107 16:02:05 server id 1  end_log_pos 61477 CRC32 0xfb6500bf 	Query	thread_id=959	exec_time=0	error_code=0
SET TIMESTAMP=1794042125/*!*/;
BEGIN
/*!*/;
# at 61477
#261107 16:02:05 server id 1  end_log_pos 61544 CRC32 0xde7a443b 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 61544
#261107 16:02:05 server id 1  end_log_pos 61596 CRC32 0x6e094f71 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=38
###   @2='2026:11:07'
###   @3=1
###   @4=36
###   @5=1
# at 61596
#261107 16:02:05 server id 1  end_log_pos 61627 CRC32 0x82c28b2d 	Xid = 4663
COMMIT/*!*/;
# at 61627
#261107 16:02:06 server id 1  end_log_pos 61706 CRC32 0x5112cd99 	Anonymous_GTID	last_committed=153	sequence_number=154	rbr_only=yes	original_committed_timestamp=1794042126048578	immediate_commit_timestamp=1794042126048578	transaction_length=310
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042126048578 (2026-11-07 16:02:06.048578 SE Asia Standard Time)
# immediate_commit_timestamp=1794042126048578 (2026-11-07 16:02:06.048578 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042126048578*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 61706
#261107 16:02:06 server id 1  end_log_pos 61787 CRC32 0x129b32a2 	Query	thread_id=964	exec_time=0	error_code=0
SET TIMESTAMP=1794042126/*!*/;
BEGIN
/*!*/;
# at 61787
#261107 16:02:06 server id 1  end_log_pos 61854 CRC32 0x6e6007d2 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 61854
#261107 16:02:06 server id 1  end_log_pos 61906 CRC32 0x10222136 	Write_rows: table id 213 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=39
###   @2='2026:11:07'
###   @3=1
###   @4=36
###   @5=17
# at 61906
#261107 16:02:06 server id 1  end_log_pos 61937 CRC32 0x69cafb3d 	Xid = 4689
COMMIT/*!*/;
# at 61937
#261107 16:02:06 server id 1  end_log_pos 62016 CRC32 0xbe993d06 	Anonymous_GTID	last_committed=154	sequence_number=155	rbr_only=yes	original_committed_timestamp=1794042126282219	immediate_commit_timestamp=1794042126282219	transaction_length=361
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042126282219 (2026-11-07 16:02:06.282219 SE Asia Standard Time)
# immediate_commit_timestamp=1794042126282219 (2026-11-07 16:02:06.282219 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042126282219*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 62016
#261107 16:02:06 server id 1  end_log_pos 62097 CRC32 0xfccc48bb 	Query	thread_id=975	exec_time=0	error_code=0
SET TIMESTAMP=1794042126/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 62097
#261107 16:02:06 server id 1  end_log_pos 62177 CRC32 0x9ec205ef 	Table_map: `db_lomba`.`pembayaran` mapped to number 212
# at 62177
#261107 16:02:06 server id 1  end_log_pos 62267 CRC32 0x7510f0ad 	Delete_rows: table id 212 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=14
###   @2=36
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-36-20261107090205'
###   @7='2026-11-07 16:02:05'
# at 62267
#261107 16:02:06 server id 1  end_log_pos 62298 CRC32 0xc8cb9d3a 	Xid = 4743
COMMIT/*!*/;
# at 62298
#261107 16:02:06 server id 1  end_log_pos 62377 CRC32 0x064cfc38 	Anonymous_GTID	last_committed=155	sequence_number=156	rbr_only=yes	original_committed_timestamp=1794042126284725	immediate_commit_timestamp=1794042126284725	transaction_length=361
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042126284725 (2026-11-07 16:02:06.284725 SE Asia Standard Time)
# immediate_commit_timestamp=1794042126284725 (2026-11-07 16:02:06.284725 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042126284725*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 62377
#261107 16:02:06 server id 1  end_log_pos 62458 CRC32 0xb75c1f7b 	Query	thread_id=975	exec_time=0	error_code=0
SET TIMESTAMP=1794042126/*!*/;
BEGIN
/*!*/;
# at 62458
#261107 16:02:06 server id 1  end_log_pos 62525 CRC32 0x10a4420f 	Table_map: `db_lomba`.`pendaftaran` mapped to number 213
# at 62525
#261107 16:02:06 server id 1  end_log_pos 62628 CRC32 0xba8fd653 	Delete_rows: table id 213 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=36
###   @2='2026:11:07'
###   @3=2
###   @4=34
###   @5=1
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=37
###   @2='2026:11:07'
###   @3=2
###   @4=34
###   @5=18
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=38
###   @2='2026:11:07'
###   @3=1
###   @4=36
###   @5=1
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=39
###   @2='2026:11:07'
###   @3=1
###   @4=36
###   @5=17
# at 62628
#261107 16:02:06 server id 1  end_log_pos 62659 CRC32 0x270fa500 	Xid = 4744
COMMIT/*!*/;
# at 62659
#261107 16:02:06 server id 1  end_log_pos 62738 CRC32 0x668f9715 	Anonymous_GTID	last_committed=156	sequence_number=157	rbr_only=yes	original_committed_timestamp=1794042126286236	immediate_commit_timestamp=1794042126286236	transaction_length=642
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042126286236 (2026-11-07 16:02:06.286236 SE Asia Standard Time)
# immediate_commit_timestamp=1794042126286236 (2026-11-07 16:02:06.286236 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042126286236*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 62738
#261107 16:02:06 server id 1  end_log_pos 62819 CRC32 0x140a723a 	Query	thread_id=975	exec_time=0	error_code=0
SET TIMESTAMP=1794042126/*!*/;
BEGIN
/*!*/;
# at 62819
#261107 16:02:06 server id 1  end_log_pos 62894 CRC32 0xa4e0070a 	Table_map: `db_lomba`.`peserta` mapped to number 94
# at 62894
#261107 16:02:06 server id 1  end_log_pos 63270 CRC32 0xf38feef9 	Delete_rows: table id 94 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=34
###   @2='Dash Satu'
###   @3='TESTDASH1'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$9q3wpyK5StKEwlBOrjJUMeLmbj.LFXkuhW.LZ.md8.Cro0h9b1kMy'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=35
###   @2='Dash Dua'
###   @3='TESTDASH2'
###   @4='Informatika'
###   @5='081000000002'
###   @6='$2y$10$kQTQqEwF0unvZQ3oyCa9Z./CzzOpktMWTveAzEuH51jGFO2rAqNYC'
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=36
###   @2='Dash Tiga'
###   @3='TESTDASH3'
###   @4='Informatika'
###   @5='081000000001'
###   @6='$2y$10$TKb33Ud7.2Z74whi2l/gIeZVOTFHZz77Hxh/Ht1LhlvVfDvZcfsCy'
# at 63270
#261107 16:02:06 server id 1  end_log_pos 63301 CRC32 0x2dde6d04 	Xid = 4745
COMMIT/*!*/;
# at 63301
#261107 16:09:36 server id 1  end_log_pos 63380 CRC32 0x93081e4a 	Anonymous_GTID	last_committed=157	sequence_number=158	rbr_only=yes	original_committed_timestamp=1794042576597396	immediate_commit_timestamp=1794042576597396	transaction_length=311
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042576597396 (2026-11-07 16:09:36.597396 SE Asia Standard Time)
# immediate_commit_timestamp=1794042576597396 (2026-11-07 16:09:36.597396 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042576597396*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 63380
#261107 16:09:36 server id 1  end_log_pos 63455 CRC32 0xe6e2fa9e 	Query	thread_id=1030	exec_time=0	error_code=0
SET TIMESTAMP=1794042576/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 63455
#261107 16:09:36 server id 1  end_log_pos 63523 CRC32 0x3bd846b9 	Table_map: `fict`.`mata_kuliah` mapped to number 220
# at 63523
#261107 16:09:36 server id 1  end_log_pos 63581 CRC32 0x45f2432a 	Delete_rows: table id 220 flags: STMT_END_F
### DELETE FROM `fict`.`mata_kuliah`
### WHERE
###   @1=4
###   @2='ui/ux'
###   @3=3
###   @4=4
###   @5=1
# at 63581
#261107 16:09:36 server id 1  end_log_pos 63612 CRC32 0x61b9b40e 	Xid = 5144
COMMIT/*!*/;
# at 63612
#261107 16:16:37 server id 1  end_log_pos 63691 CRC32 0x9c4d9cbb 	Anonymous_GTID	last_committed=158	sequence_number=159	rbr_only=yes	original_committed_timestamp=1794042997309084	immediate_commit_timestamp=1794042997309084	transaction_length=440
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042997309084 (2026-11-07 16:16:37.309084 SE Asia Standard Time)
# immediate_commit_timestamp=1794042997309084 (2026-11-07 16:16:37.309084 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042997309084*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 63691
#261107 16:16:37 server id 1  end_log_pos 63766 CRC32 0x2b789146 	Query	thread_id=1035	exec_time=0	error_code=0
SET TIMESTAMP=1794042997/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 63766
#261107 16:16:37 server id 1  end_log_pos 63834 CRC32 0xd2069879 	Table_map: `fict`.`mata_kuliah` mapped to number 220
# at 63834
#261107 16:16:37 server id 1  end_log_pos 64021 CRC32 0x7ac7b51e 	Delete_rows: table id 220 flags: STMT_END_F
### DELETE FROM `fict`.`mata_kuliah`
### WHERE
###   @1=1
###   @2='Jarkom'
###   @3=2
###   @4=2
###   @5=NULL
### DELETE FROM `fict`.`mata_kuliah`
### WHERE
###   @1=2
###   @2='Pemograman web'
###   @3=3
###   @4=4
###   @5=1
### DELETE FROM `fict`.`mata_kuliah`
### WHERE
###   @1=3
###   @2='ui/ux'
###   @3=3
###   @4=4
###   @5=1
### DELETE FROM `fict`.`mata_kuliah`
### WHERE
###   @1=5
###   @2='algoritma'
###   @3=3
###   @4=4
###   @5=1
### DELETE FROM `fict`.`mata_kuliah`
### WHERE
###   @1=6
###   @2='basis data'
###   @3=3
###   @4=4
###   @5=1
### DELETE FROM `fict`.`mata_kuliah`
### WHERE
###   @1=7
###   @2='gwep'
###   @3=3
###   @4=4
###   @5=1
# at 64021
#261107 16:16:37 server id 1  end_log_pos 64052 CRC32 0xcf1034ef 	Xid = 5172
COMMIT/*!*/;
# at 64052
#261107 16:16:37 server id 1  end_log_pos 64129 CRC32 0xff2f71ba 	Anonymous_GTID	last_committed=159	sequence_number=160	rbr_only=no	original_committed_timestamp=1794042997410991	immediate_commit_timestamp=1794042997410991	transaction_length=207
# original_commit_timestamp=1794042997410991 (2026-11-07 16:16:37.410991 SE Asia Standard Time)
# immediate_commit_timestamp=1794042997410991 (2026-11-07 16:16:37.410991 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042997410991*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64129
#261107 16:16:37 server id 1  end_log_pos 64259 CRC32 0xffe520ba 	Query	thread_id=1035	exec_time=0	error_code=0	Xid = 5173
use `fict`/*!*/;
SET TIMESTAMP=1794042997/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE mata_kuliah AUTO_INCREMENT = 1
/*!*/;
# at 64259
#261107 16:16:37 server id 1  end_log_pos 64338 CRC32 0x4f48e939 	Anonymous_GTID	last_committed=160	sequence_number=161	rbr_only=yes	original_committed_timestamp=1794042997433594	immediate_commit_timestamp=1794042997433594	transaction_length=549
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794042997433594 (2026-11-07 16:16:37.433594 SE Asia Standard Time)
# immediate_commit_timestamp=1794042997433594 (2026-11-07 16:16:37.433594 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794042997433594*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64338
#261107 16:16:37 server id 1  end_log_pos 64413 CRC32 0xf29a3a52 	Query	thread_id=1035	exec_time=0	error_code=0
SET TIMESTAMP=1794042997/*!*/;
BEGIN
/*!*/;
# at 64413
#261107 16:16:37 server id 1  end_log_pos 64481 CRC32 0xdbfc7879 	Table_map: `fict`.`mata_kuliah` mapped to number 226
# at 64481
#261107 16:16:37 server id 1  end_log_pos 64777 CRC32 0x9d7cb0e1 	Write_rows: table id 226 flags: STMT_END_F
### INSERT INTO `fict`.`mata_kuliah`
### SET
###   @1=1
###   @2='Global Workplace English Program III'
###   @3=3
###   @4=2
###   @5=1
### INSERT INTO `fict`.`mata_kuliah`
### SET
###   @1=2
###   @2='Pemrograman Mobile 1'
###   @3=3
###   @4=3
###   @5=1
### INSERT INTO `fict`.`mata_kuliah`
### SET
###   @1=3
###   @2='Sistem Basis Data 1'
###   @3=3
###   @4=3
###   @5=1
### INSERT INTO `fict`.`mata_kuliah`
### SET
###   @1=4
###   @2='Desain UI/UX 2'
###   @3=3
###   @4=3
###   @5=1
### INSERT INTO `fict`.`mata_kuliah`
### SET
###   @1=5
###   @2='Pemrograman Web 1'
###   @3=3
###   @4=3
###   @5=1
### INSERT INTO `fict`.`mata_kuliah`
### SET
###   @1=6
###   @2='Jaringan Komputer 1'
###   @3=3
###   @4=3
###   @5=1
### INSERT INTO `fict`.`mata_kuliah`
### SET
###   @1=7
###   @2='Proyek Web'
###   @3=3
###   @4=3
###   @5=1
# at 64777
#261107 16:16:37 server id 1  end_log_pos 64808 CRC32 0xbc01988b 	Xid = 5174
COMMIT/*!*/;
# at 64808
#261107 16:24:40 server id 1  end_log_pos 64887 CRC32 0xe5206381 	Anonymous_GTID	last_committed=161	sequence_number=162	rbr_only=no	original_committed_timestamp=1794043480789503	immediate_commit_timestamp=1794043480789503	transaction_length=432
# original_commit_timestamp=1794043480789503 (2026-11-07 16:24:40.789503 SE Asia Standard Time)
# immediate_commit_timestamp=1794043480789503 (2026-11-07 16:24:40.789503 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794043480789503*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64887
#261107 16:24:40 server id 1  end_log_pos 65240 CRC32 0x959d3992 	Query	thread_id=1053	exec_time=0	error_code=0	Xid = 5354
SET TIMESTAMP=1794043480/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE mahasiswa_mata_kuliah (
  mahasiswa_id INT NOT NULL,
  mata_kuliah_kode INT NOT NULL,
  PRIMARY KEY (mahasiswa_id, mata_kuliah_kode),
  FOREIGN KEY (mahasiswa_id) REFERENCES mahasiswa(id),
  FOREIGN KEY (mata_kuliah_kode) REFERENCES mata_kuliah(kode)
)
/*!*/;
# at 65240
#261107 16:24:40 server id 1  end_log_pos 65319 CRC32 0x71f842fa 	Anonymous_GTID	last_committed=162	sequence_number=163	rbr_only=yes	original_committed_timestamp=1794043480803379	immediate_commit_timestamp=1794043480803379	transaction_length=353
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794043480803379 (2026-11-07 16:24:40.803379 SE Asia Standard Time)
# immediate_commit_timestamp=1794043480803379 (2026-11-07 16:24:40.803379 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794043480803379*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 65319
#261107 16:24:40 server id 1  end_log_pos 65396 CRC32 0x991854ad 	Query	thread_id=1053	exec_time=0	error_code=0
SET TIMESTAMP=1794043480/*!*/;
BEGIN
/*!*/;
# at 65396
#261107 16:24:40 server id 1  end_log_pos 65464 CRC32 0x66dc020e 	Table_map: `fict`.`mahasiswa_mata_kuliah` mapped to number 227
# at 65464
#261107 16:24:40 server id 1  end_log_pos 65562 CRC32 0x144abf8b 	Write_rows: table id 227 flags: STMT_END_F
### INSERT INTO `fict`.`mahasiswa_mata_kuliah`
### SET
###   @1=1
###   @2=1
### INSERT INTO `fict`.`mahasiswa_mata_kuliah`
### SET
###   @1=1
###   @2=2
### INSERT INTO `fict`.`mahasiswa_mata_kuliah`
### SET
###   @1=1
###   @2=3
### INSERT INTO `fict`.`mahasiswa_mata_kuliah`
### SET
###   @1=1
###   @2=4
### INSERT INTO `fict`.`mahasiswa_mata_kuliah`
### SET
###   @1=1
###   @2=5
### INSERT INTO `fict`.`mahasiswa_mata_kuliah`
### SET
###   @1=1
###   @2=6
### INSERT INTO `fict`.`mahasiswa_mata_kuliah`
### SET
###   @1=1
###   @2=7
# at 65562
#261107 16:24:40 server id 1  end_log_pos 65593 CRC32 0x785fe895 	Xid = 5355
COMMIT/*!*/;
# at 65593
#261107 16:24:40 server id 1  end_log_pos 65670 CRC32 0x8a177b2c 	Anonymous_GTID	last_committed=163	sequence_number=164	rbr_only=no	original_committed_timestamp=1794043480822636	immediate_commit_timestamp=1794043480822636	transaction_length=230
# original_commit_timestamp=1794043480822636 (2026-11-07 16:24:40.822636 SE Asia Standard Time)
# immediate_commit_timestamp=1794043480822636 (2026-11-07 16:24:40.822636 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794043480822636*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 65670
#261107 16:24:40 server id 1  end_log_pos 65823 CRC32 0xde938595 	Query	thread_id=1053	exec_time=0	error_code=0	Xid = 5358
SET TIMESTAMP=1794043480/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE mata_kuliah DROP FOREIGN KEY fk_mata_kuliah_mahasiswa
/*!*/;
# at 65823
#261107 16:24:40 server id 1  end_log_pos 65900 CRC32 0x70fc89fa 	Anonymous_GTID	last_committed=164	sequence_number=165	rbr_only=no	original_committed_timestamp=1794043480896117	immediate_commit_timestamp=1794043480896117	transaction_length=213
# original_commit_timestamp=1794043480896117 (2026-11-07 16:24:40.896117 SE Asia Standard Time)
# immediate_commit_timestamp=1794043480896117 (2026-11-07 16:24:40.896117 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794043480896117*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 65900
#261107 16:24:40 server id 1  end_log_pos 66036 CRC32 0xfd1867b9 	Query	thread_id=1053	exec_time=0	error_code=0	Xid = 5359
SET TIMESTAMP=1794043480/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE mata_kuliah DROP COLUMN mahasiswa_id
/*!*/;
# at 66036
#261107 16:38:25 server id 1  end_log_pos 66115 CRC32 0x3517e7f6 	Anonymous_GTID	last_committed=165	sequence_number=166	rbr_only=no	original_committed_timestamp=1794044305184196	immediate_commit_timestamp=1794044305184196	transaction_length=418
# original_commit_timestamp=1794044305184196 (2026-11-07 16:38:25.184196 SE Asia Standard Time)
# immediate_commit_timestamp=1794044305184196 (2026-11-07 16:38:25.184196 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794044305184196*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 66115
#261107 16:38:25 server id 1  end_log_pos 66454 CRC32 0x65505b6d 	Query	thread_id=1099	exec_time=0	error_code=0	Xid = 5925
SET TIMESTAMP=1794044305/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE dosen_mata_kuliah (
  dosen_id INT NOT NULL,
  mata_kuliah_kode INT NOT NULL,
  PRIMARY KEY (dosen_id, mata_kuliah_kode),
  FOREIGN KEY (dosen_id) REFERENCES dosen(id_dosen),
  FOREIGN KEY (mata_kuliah_kode) REFERENCES mata_kuliah(kode)
)
/*!*/;
# at 66454
#261107 16:38:38 server id 1  end_log_pos 66533 CRC32 0xb2d9bc23 	Anonymous_GTID	last_committed=166	sequence_number=167	rbr_only=yes	original_committed_timestamp=1794044318323188	immediate_commit_timestamp=1794044318323188	transaction_length=383
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794044318323188 (2026-11-07 16:38:38.323188 SE Asia Standard Time)
# immediate_commit_timestamp=1794044318323188 (2026-11-07 16:38:38.323188 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794044318323188*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 66533
#261107 16:38:38 server id 1  end_log_pos 66608 CRC32 0x29f99d27 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794044318/*!*/;
BEGIN
/*!*/;
# at 66608
#261107 16:38:38 server id 1  end_log_pos 66672 CRC32 0xbc259430 	Table_map: `fict`.`dosen_mata_kuliah` mapped to number 235
# at 66672
#261107 16:38:38 server id 1  end_log_pos 66806 CRC32 0x552a819c 	Write_rows: table id 235 flags: STMT_END_F
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=1
###   @2=1
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=2
###   @2=2
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=8
###   @2=2
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=2
###   @2=3
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=3
###   @2=3
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=6
###   @2=4
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=2
###   @2=5
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=5
###   @2=5
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=7
###   @2=6
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=8
###   @2=6
### INSERT INTO `fict`.`dosen_mata_kuliah`
### SET
###   @1=4
###   @2=7
# at 66806
#261107 16:38:38 server id 1  end_log_pos 66837 CRC32 0xf5de5153 	Xid = 5926
COMMIT/*!*/;
# at 66837
#261107 16:53:22 server id 1  end_log_pos 66916 CRC32 0xde8d8316 	Anonymous_GTID	last_committed=167	sequence_number=168	rbr_only=no	original_committed_timestamp=1794045202626587	immediate_commit_timestamp=1794045202626587	transaction_length=349
# original_commit_timestamp=1794045202626587 (2026-11-07 16:53:22.626587 SE Asia Standard Time)
# immediate_commit_timestamp=1794045202626587 (2026-11-07 16:53:22.626587 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794045202626587*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 66916
#261107 16:53:22 server id 1  end_log_pos 67186 CRC32 0x5e929980 	Query	thread_id=1099	exec_time=0	error_code=0	Xid = 5992
SET TIMESTAMP=1794045202/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE tugas
  ADD COLUMN mata_kuliah_kode INT NULL AFTER id_dosen,
  ADD CONSTRAINT fk_tugas_mata_kuliah
    FOREIGN KEY (mata_kuliah_kode) REFERENCES mata_kuliah(kode)
/*!*/;
# at 67186
#261107 16:53:22 server id 1  end_log_pos 67265 CRC32 0x81cbbfa4 	Anonymous_GTID	last_committed=168	sequence_number=169	rbr_only=yes	original_committed_timestamp=1794045202687266	immediate_commit_timestamp=1794045202687266	transaction_length=795
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794045202687266 (2026-11-07 16:53:22.687266 SE Asia Standard Time)
# immediate_commit_timestamp=1794045202687266 (2026-11-07 16:53:22.687266 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794045202687266*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 67265
#261107 16:53:22 server id 1  end_log_pos 67349 CRC32 0xfb4672d8 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794045202/*!*/;
BEGIN
/*!*/;
# at 67349
#261107 16:53:22 server id 1  end_log_pos 67414 CRC32 0x46239a26 	Table_map: `fict`.`tugas` mapped to number 238
# at 67414
#261107 16:53:22 server id 1  end_log_pos 67950 CRC32 0xa9ac4ccd 	Update_rows: table id 238 flags: STMT_END_F
### UPDATE `fict`.`tugas`
### WHERE
###   @1=1
###   @2=1
###   @3=NULL
###   @4='Essay Writing: Workplace Email'
###   @5='Tulis essay 500 kata tentang etika komunikasi email di tempat kerja.'
###   @6='2026-11-10 23:59:00'
### SET
###   @1=1
###   @2=1
###   @3=1
###   @4='Essay Writing: Workplace Email'
###   @5='Tulis essay 500 kata tentang etika komunikasi email di tempat kerja.'
###   @6='2026-11-10 23:59:00'
### UPDATE `fict`.`tugas`
### WHERE
###   @1=2
###   @2=1
###   @3=NULL
###   @4='Presentation: Job Interview Simulation'
###   @5='Presentasi simulasi wawancara kerja dalam bahasa Inggris, durasi 10 menit.'
###   @6='2026-11-24 23:59:00'
### SET
###   @1=2
###   @2=1
###   @3=1
###   @4='Presentation: Job Interview Simulation'
###   @5='Presentasi simulasi wawancara kerja dalam bahasa Inggris, durasi 10 menit.'
###   @6='2026-11-24 23:59:00'
# at 67950
#261107 16:53:22 server id 1  end_log_pos 67981 CRC32 0x5e208e2b 	Xid = 5993
COMMIT/*!*/;
# at 67981
#261107 16:53:22 server id 1  end_log_pos 68060 CRC32 0xd13535db 	Anonymous_GTID	last_committed=169	sequence_number=170	rbr_only=yes	original_committed_timestamp=1794045202691115	immediate_commit_timestamp=1794045202691115	transaction_length=697
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794045202691115 (2026-11-07 16:53:22.691115 SE Asia Standard Time)
# immediate_commit_timestamp=1794045202691115 (2026-11-07 16:53:22.691115 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794045202691115*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 68060
#261107 16:53:22 server id 1  end_log_pos 68144 CRC32 0x1044a7e1 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794045202/*!*/;
BEGIN
/*!*/;
# at 68144
#261107 16:53:22 server id 1  end_log_pos 68209 CRC32 0xc709e9ac 	Table_map: `fict`.`tugas` mapped to number 238
# at 68209
#261107 16:53:22 server id 1  end_log_pos 68647 CRC32 0xee8d31c7 	Update_rows: table id 238 flags: STMT_END_F
### UPDATE `fict`.`tugas`
### WHERE
###   @1=3
###   @2=2
###   @3=NULL
###   @4='ERD & LRS: Sistem Akademik'
###   @5='Buat ERD dan LRS untuk sistem informasi akademik kampus.'
###   @6='2026-11-08 23:59:00'
### SET
###   @1=3
###   @2=2
###   @3=3
###   @4='ERD & LRS: Sistem Akademik'
###   @5='Buat ERD dan LRS untuk sistem informasi akademik kampus.'
###   @6='2026-11-08 23:59:00'
### UPDATE `fict`.`tugas`
### WHERE
###   @1=5
###   @2=3
###   @3=NULL
###   @4='Latihan Normalisasi Database'
###   @5='Normalisasi tabel yang diberikan hingga bentuk 3NF.'
###   @6='2026-11-05 23:59:00'
### SET
###   @1=5
###   @2=3
###   @3=3
###   @4='Latihan Normalisasi Database'
###   @5='Normalisasi tabel yang diberikan hingga bentuk 3NF.'
###   @6='2026-11-05 23:59:00'
# at 68647
#261107 16:53:22 server id 1  end_log_pos 68678 CRC32 0x40721925 	Xid = 5994
COMMIT/*!*/;
# at 68678
#261107 16:53:22 server id 1  end_log_pos 68757 CRC32 0xde8568ea 	Anonymous_GTID	last_committed=170	sequence_number=171	rbr_only=yes	original_committed_timestamp=1794045202693634	immediate_commit_timestamp=1794045202693634	transaction_length=703
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794045202693634 (2026-11-07 16:53:22.693634 SE Asia Standard Time)
# immediate_commit_timestamp=1794045202693634 (2026-11-07 16:53:22.693634 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794045202693634*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 68757
#261107 16:53:22 server id 1  end_log_pos 68841 CRC32 0xba590869 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794045202/*!*/;
BEGIN
/*!*/;
# at 68841
#261107 16:53:22 server id 1  end_log_pos 68906 CRC32 0x73454818 	Table_map: `fict`.`tugas` mapped to number 238
# at 68906
#261107 16:53:22 server id 1  end_log_pos 69350 CRC32 0x63f967df 	Update_rows: table id 238 flags: STMT_END_F
### UPDATE `fict`.`tugas`
### WHERE
###   @1=4
###   @2=2
###   @3=NULL
###   @4='Aplikasi CRUD PHP Native'
###   @5='Buat aplikasi CRUD sederhana dengan PHP native dan MySQL.'
###   @6='2026-11-15 23:59:00'
### SET
###   @1=4
###   @2=2
###   @3=5
###   @4='Aplikasi CRUD PHP Native'
###   @5='Buat aplikasi CRUD sederhana dengan PHP native dan MySQL.'
###   @6='2026-11-15 23:59:00'
### UPDATE `fict`.`tugas`
### WHERE
###   @1=7
###   @2=5
###   @3=NULL
###   @4='Layout Responsif dengan CSS'
###   @5='Buat halaman web responsif menggunakan flexbox dan grid.'
###   @6='2026-11-07 23:59:00'
### SET
###   @1=7
###   @2=5
###   @3=5
###   @4='Layout Responsif dengan CSS'
###   @5='Buat halaman web responsif menggunakan flexbox dan grid.'
###   @6='2026-11-07 23:59:00'
# at 69350
#261107 16:53:22 server id 1  end_log_pos 69381 CRC32 0x0ccaa75f 	Xid = 5995
COMMIT/*!*/;
# at 69381
#261107 16:53:22 server id 1  end_log_pos 69460 CRC32 0x57c49a61 	Anonymous_GTID	last_committed=171	sequence_number=172	rbr_only=yes	original_committed_timestamp=1794045202696287	immediate_commit_timestamp=1794045202696287	transaction_length=489
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794045202696287 (2026-11-07 16:53:22.696287 SE Asia Standard Time)
# immediate_commit_timestamp=1794045202696287 (2026-11-07 16:53:22.696287 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794045202696287*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 69460
#261107 16:53:22 server id 1  end_log_pos 69544 CRC32 0x643cb2e7 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794045202/*!*/;
BEGIN
/*!*/;
# at 69544
#261107 16:53:22 server id 1  end_log_pos 69609 CRC32 0x52e36e6d 	Table_map: `fict`.`tugas` mapped to number 238
# at 69609
#261107 16:53:22 server id 1  end_log_pos 69839 CRC32 0x4ae794b5 	Update_rows: table id 238 flags: STMT_END_F
### UPDATE `fict`.`tugas`
### WHERE
###   @1=6
###   @2=4
###   @3=NULL
###   @4='Proposal Proyek Web'
###   @5='Buat proposal proyek web kelompok beserta pembagian tugas.'
###   @6='2026-11-12 23:59:00'
### SET
###   @1=6
###   @2=4
###   @3=7
###   @4='Proposal Proyek Web'
###   @5='Buat proposal proyek web kelompok beserta pembagian tugas.'
###   @6='2026-11-12 23:59:00'
# at 69839
#261107 16:53:22 server id 1  end_log_pos 69870 CRC32 0xd5ee868f 	Xid = 5996
COMMIT/*!*/;
# at 69870
#261107 16:53:22 server id 1  end_log_pos 69949 CRC32 0x4c05ceb8 	Anonymous_GTID	last_committed=172	sequence_number=173	rbr_only=yes	original_committed_timestamp=1794045202699617	immediate_commit_timestamp=1794045202699617	transaction_length=503
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794045202699617 (2026-11-07 16:53:22.699617 SE Asia Standard Time)
# immediate_commit_timestamp=1794045202699617 (2026-11-07 16:53:22.699617 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794045202699617*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 69949
#261107 16:53:22 server id 1  end_log_pos 70033 CRC32 0x402690a1 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794045202/*!*/;
BEGIN
/*!*/;
# at 70033
#261107 16:53:22 server id 1  end_log_pos 70098 CRC32 0xe4a2bbce 	Table_map: `fict`.`tugas` mapped to number 238
# at 70098
#261107 16:53:22 server id 1  end_log_pos 70342 CRC32 0xf039164a 	Update_rows: table id 238 flags: STMT_END_F
### UPDATE `fict`.`tugas`
### WHERE
###   @1=8
###   @2=6
###   @3=NULL
###   @4='Wireframe Aplikasi Mobile'
###   @5='Buat wireframe low-fidelity untuk aplikasi mobile di Figma.'
###   @6='2026-11-09 23:59:00'
### SET
###   @1=8
###   @2=6
###   @3=4
###   @4='Wireframe Aplikasi Mobile'
###   @5='Buat wireframe low-fidelity untuk aplikasi mobile di Figma.'
###   @6='2026-11-09 23:59:00'
# at 70342
#261107 16:53:22 server id 1  end_log_pos 70373 CRC32 0x362008b7 	Xid = 5997
COMMIT/*!*/;
# at 70373
#261107 16:53:29 server id 1  end_log_pos 70452 CRC32 0xccb5b63e 	Anonymous_GTID	last_committed=173	sequence_number=174	rbr_only=yes	original_committed_timestamp=1794045209765503	immediate_commit_timestamp=1794045209765503	transaction_length=693
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794045209765503 (2026-11-07 16:53:29.765503 SE Asia Standard Time)
# immediate_commit_timestamp=1794045209765503 (2026-11-07 16:53:29.765503 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794045209765503*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 70452
#261107 16:53:29 server id 1  end_log_pos 70536 CRC32 0x93ea19db 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794045209/*!*/;
BEGIN
/*!*/;
# at 70536
#261107 16:53:29 server id 1  end_log_pos 70601 CRC32 0xf55f8bb8 	Table_map: `fict`.`tugas` mapped to number 238
# at 70601
#261107 16:53:29 server id 1  end_log_pos 71035 CRC32 0x25676bf2 	Update_rows: table id 238 flags: STMT_END_F
### UPDATE `fict`.`tugas`
### WHERE
###   @1=9
###   @2=7
###   @3=NULL
###   @4='Perhitungan Subnetting'
###   @5='Kerjakan soal subnetting IPv4 untuk 4 subnet /26.'
###   @6='2026-11-06 23:59:00'
### SET
###   @1=9
###   @2=7
###   @3=6
###   @4='Perhitungan Subnetting'
###   @5='Kerjakan soal subnetting IPv4 untuk 4 subnet /26.'
###   @6='2026-11-06 23:59:00'
### UPDATE `fict`.`tugas`
### WHERE
###   @1=10
###   @2=8
###   @3=NULL
###   @4='Lab Cisco Packet Tracer'
###   @5='Simulasikan topologi jaringan star dengan 10 PC di Packet Tracer.'
###   @6='2026-11-13 23:59:00'
### SET
###   @1=10
###   @2=8
###   @3=6
###   @4='Lab Cisco Packet Tracer'
###   @5='Simulasikan topologi jaringan star dengan 10 PC di Packet Tracer.'
###   @6='2026-11-13 23:59:00'
# at 71035
#261107 16:53:29 server id 1  end_log_pos 71066 CRC32 0x0831f5f6 	Xid = 5998
COMMIT/*!*/;
# at 71066
#261107 17:15:24 server id 1  end_log_pos 71145 CRC32 0x9831b885 	Anonymous_GTID	last_committed=174	sequence_number=175	rbr_only=no	original_committed_timestamp=1794046524684655	immediate_commit_timestamp=1794046524684655	transaction_length=308
# original_commit_timestamp=1794046524684655 (2026-11-07 17:15:24.684655 SE Asia Standard Time)
# immediate_commit_timestamp=1794046524684655 (2026-11-07 17:15:24.684655 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046524684655*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 71145
#261107 17:15:24 server id 1  end_log_pos 71374 CRC32 0x16b9af5b 	Query	thread_id=1099	exec_time=0	error_code=0	Xid = 6176
use `sekolah`/*!*/;
SET TIMESTAMP=1794046524/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE fakultas (
  id_fakultas INT NOT NULL AUTO_INCREMENT,
  nama_fakultas VARCHAR(100) NOT NULL,
  PRIMARY KEY (id_fakultas)
)
/*!*/;
# at 71374
#261107 17:15:34 server id 1  end_log_pos 71453 CRC32 0x739b2c99 	Anonymous_GTID	last_committed=175	sequence_number=176	rbr_only=no	original_committed_timestamp=1794046534900462	immediate_commit_timestamp=1794046534900462	transaction_length=386
# original_commit_timestamp=1794046534900462 (2026-11-07 17:15:34.900462 SE Asia Standard Time)
# immediate_commit_timestamp=1794046534900462 (2026-11-07 17:15:34.900462 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046534900462*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 71453
#261107 17:15:34 server id 1  end_log_pos 71760 CRC32 0x71a4ab51 	Query	thread_id=1099	exec_time=0	error_code=0	Xid = 6177
SET TIMESTAMP=1794046534/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE prodi (
  id_prodi INT NOT NULL AUTO_INCREMENT,
  nama_prodi VARCHAR(100) NOT NULL,
  id_fakultas INT NOT NULL,
  PRIMARY KEY (id_prodi),
  FOREIGN KEY (id_fakultas) REFERENCES fakultas(id_fakultas)
)
/*!*/;
# at 71760
#261107 17:15:43 server id 1  end_log_pos 71839 CRC32 0x955a07a0 	Anonymous_GTID	last_committed=176	sequence_number=177	rbr_only=no	original_committed_timestamp=1794046543093804	immediate_commit_timestamp=1794046543093804	transaction_length=450
# original_commit_timestamp=1794046543093804 (2026-11-07 17:15:43.093804 SE Asia Standard Time)
# immediate_commit_timestamp=1794046543093804 (2026-11-07 17:15:43.093804 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046543093804*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 71839
#261107 17:15:43 server id 1  end_log_pos 72210 CRC32 0x7717a218 	Query	thread_id=1099	exec_time=0	error_code=0	Xid = 6178
SET TIMESTAMP=1794046543/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE mahasiswa (
  id_mahasiswa INT NOT NULL AUTO_INCREMENT,
  nim VARCHAR(20) NOT NULL UNIQUE,
  nama_mahasiswa VARCHAR(100) NOT NULL,
  jenis_kelamin CHAR(1),
  id_prodi INT NOT NULL,
  PRIMARY KEY (id_mahasiswa),
  FOREIGN KEY (id_prodi) REFERENCES prodi(id_prodi)
)
/*!*/;
# at 72210
#261107 17:20:03 server id 1  end_log_pos 72289 CRC32 0x02423139 	Anonymous_GTID	last_committed=177	sequence_number=178	rbr_only=yes	original_committed_timestamp=1794046803905168	immediate_commit_timestamp=1794046803905168	transaction_length=353
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046803905168 (2026-11-07 17:20:03.905168 SE Asia Standard Time)
# immediate_commit_timestamp=1794046803905168 (2026-11-07 17:20:03.905168 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046803905168*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 72289
#261107 17:20:03 server id 1  end_log_pos 72369 CRC32 0x90d1cf2a 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046803/*!*/;
BEGIN
/*!*/;
# at 72369
#261107 17:20:03 server id 1  end_log_pos 72434 CRC32 0x3918ac44 	Table_map: `sekolah`.`fakultas` mapped to number 242
# at 72434
#261107 17:20:03 server id 1  end_log_pos 72532 CRC32 0xc8657bc8 	Write_rows: table id 242 flags: STMT_END_F
### INSERT INTO `sekolah`.`fakultas`
### SET
###   @1=1
###   @2='Fakultas Ilmu Komputer'
### INSERT INTO `sekolah`.`fakultas`
### SET
###   @1=2
###   @2='Fakultas Ekonomi dan Bisnis'
# at 72532
#261107 17:20:03 server id 1  end_log_pos 72563 CRC32 0xcaf47311 	Xid = 6180
COMMIT/*!*/;
# at 72563
#261107 17:20:03 server id 1  end_log_pos 72642 CRC32 0x2b2a41e9 	Anonymous_GTID	last_committed=178	sequence_number=179	rbr_only=yes	original_committed_timestamp=1794046803929319	immediate_commit_timestamp=1794046803929319	transaction_length=357
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046803929319 (2026-11-07 17:20:03.929319 SE Asia Standard Time)
# immediate_commit_timestamp=1794046803929319 (2026-11-07 17:20:03.929319 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046803929319*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 72642
#261107 17:20:03 server id 1  end_log_pos 72722 CRC32 0x2e70b1da 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046803/*!*/;
BEGIN
/*!*/;
# at 72722
#261107 17:20:03 server id 1  end_log_pos 72785 CRC32 0x5c344a5c 	Table_map: `sekolah`.`prodi` mapped to number 243
# at 72785
#261107 17:20:03 server id 1  end_log_pos 72889 CRC32 0x17344933 	Write_rows: table id 243 flags: STMT_END_F
### INSERT INTO `sekolah`.`prodi`
### SET
###   @1=1
###   @2='Informatika'
###   @3=1
### INSERT INTO `sekolah`.`prodi`
### SET
###   @1=2
###   @2='Sistem Informasi'
###   @3=1
### INSERT INTO `sekolah`.`prodi`
### SET
###   @1=3
###   @2='Manajemen'
###   @3=2
# at 72889
#261107 17:20:03 server id 1  end_log_pos 72920 CRC32 0x7a02d900 	Xid = 6181
COMMIT/*!*/;
# at 72920
#261107 17:20:07 server id 1  end_log_pos 72999 CRC32 0x2ee6d574 	Anonymous_GTID	last_committed=179	sequence_number=180	rbr_only=yes	original_committed_timestamp=1794046807751466	immediate_commit_timestamp=1794046807751466	transaction_length=426
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046807751466 (2026-11-07 17:20:07.751466 SE Asia Standard Time)
# immediate_commit_timestamp=1794046807751466 (2026-11-07 17:20:07.751466 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046807751466*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 72999
#261107 17:20:07 server id 1  end_log_pos 73077 CRC32 0x7fed5e20 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046807/*!*/;
BEGIN
/*!*/;
# at 73077
#261107 17:20:07 server id 1  end_log_pos 73150 CRC32 0xf88c09a1 	Table_map: `sekolah`.`mahasiswa` mapped to number 244
# at 73150
#261107 17:20:07 server id 1  end_log_pos 73315 CRC32 0xb01b8657 	Write_rows: table id 244 flags: STMT_END_F
### INSERT INTO `sekolah`.`mahasiswa`
### SET
###   @1=1
###   @2='2024001'
###   @3='Andi Pratama'
###   @4='L'
###   @5=1
### INSERT INTO `sekolah`.`mahasiswa`
### SET
###   @1=2
###   @2='2024002'
###   @3='Siti Rahma'
###   @4='P'
###   @5=1
### INSERT INTO `sekolah`.`mahasiswa`
### SET
###   @1=3
###   @2='2024003'
###   @3='Budi Santoso'
###   @4='L'
###   @5=2
### INSERT INTO `sekolah`.`mahasiswa`
### SET
###   @1=4
###   @2='2024004'
###   @3='Dewi Lestari'
###   @4='P'
###   @5=3
# at 73315
#261107 17:20:07 server id 1  end_log_pos 73346 CRC32 0x00ac11eb 	Xid = 6182
COMMIT/*!*/;
# at 73346
#261107 17:21:26 server id 1  end_log_pos 73425 CRC32 0x6bb018f9 	Anonymous_GTID	last_committed=180	sequence_number=181	rbr_only=yes	original_committed_timestamp=1794046886878577	immediate_commit_timestamp=1794046886878577	transaction_length=382
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046886878577 (2026-11-07 17:21:26.878577 SE Asia Standard Time)
# immediate_commit_timestamp=1794046886878577 (2026-11-07 17:21:26.878577 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046886878577*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 73425
#261107 17:21:26 server id 1  end_log_pos 73514 CRC32 0x6c6598a3 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046886/*!*/;
BEGIN
/*!*/;
# at 73514
#261107 17:21:26 server id 1  end_log_pos 73579 CRC32 0xe98b84f2 	Table_map: `sekolah`.`fakultas` mapped to number 242
# at 73579
#261107 17:21:26 server id 1  end_log_pos 73697 CRC32 0x3c63815d 	Update_rows: table id 242 flags: STMT_END_F
### UPDATE `sekolah`.`fakultas`
### WHERE
###   @1=1
###   @2='Fakultas Ilmu Komputer'
### SET
###   @1=1
###   @2='Fakultas Ilmu Komputer dan Teknologi Informasi'
# at 73697
#261107 17:21:26 server id 1  end_log_pos 73728 CRC32 0xe300c665 	Xid = 6183
COMMIT/*!*/;
# at 73728
#261107 17:21:26 server id 1  end_log_pos 73807 CRC32 0xa53eaf82 	Anonymous_GTID	last_committed=181	sequence_number=182	rbr_only=yes	original_committed_timestamp=1794046886883012	immediate_commit_timestamp=1794046886883012	transaction_length=349
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046886883012 (2026-11-07 17:21:26.883012 SE Asia Standard Time)
# immediate_commit_timestamp=1794046886883012 (2026-11-07 17:21:26.883012 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046886883012*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 73807
#261107 17:21:26 server id 1  end_log_pos 73896 CRC32 0x02325abf 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046886/*!*/;
BEGIN
/*!*/;
# at 73896
#261107 17:21:26 server id 1  end_log_pos 73959 CRC32 0x3b4829fc 	Table_map: `sekolah`.`prodi` mapped to number 243
# at 73959
#261107 17:21:26 server id 1  end_log_pos 74046 CRC32 0xc914a052 	Update_rows: table id 243 flags: STMT_END_F
### UPDATE `sekolah`.`prodi`
### WHERE
###   @1=1
###   @2='Informatika'
###   @3=1
### SET
###   @1=1
###   @2='Teknik Informatika'
###   @3=1
# at 74046
#261107 17:21:26 server id 1  end_log_pos 74077 CRC32 0x7747b68a 	Xid = 6184
COMMIT/*!*/;
# at 74077
#261107 17:21:30 server id 1  end_log_pos 74156 CRC32 0x0a24ca2b 	Anonymous_GTID	last_committed=182	sequence_number=183	rbr_only=yes	original_committed_timestamp=1794046890537175	immediate_commit_timestamp=1794046890537175	transaction_length=372
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046890537175 (2026-11-07 17:21:30.537175 SE Asia Standard Time)
# immediate_commit_timestamp=1794046890537175 (2026-11-07 17:21:30.537175 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046890537175*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 74156
#261107 17:21:30 server id 1  end_log_pos 74243 CRC32 0x159a7dc0 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046890/*!*/;
BEGIN
/*!*/;
# at 74243
#261107 17:21:30 server id 1  end_log_pos 74316 CRC32 0x879ac2a8 	Table_map: `sekolah`.`mahasiswa` mapped to number 244
# at 74316
#261107 17:21:30 server id 1  end_log_pos 74418 CRC32 0x7ef047ad 	Update_rows: table id 244 flags: STMT_END_F
### UPDATE `sekolah`.`mahasiswa`
### WHERE
###   @1=1
###   @2='2024001'
###   @3='Andi Pratama'
###   @4='L'
###   @5=1
### SET
###   @1=1
###   @2='2024001'
###   @3='Andi Pratama'
###   @4='L'
###   @5=2
# at 74418
#261107 17:21:30 server id 1  end_log_pos 74449 CRC32 0x0c6219da 	Xid = 6185
COMMIT/*!*/;
# at 74449
#261107 17:22:42 server id 1  end_log_pos 74528 CRC32 0x8f7777a8 	Anonymous_GTID	last_committed=183	sequence_number=184	rbr_only=yes	original_committed_timestamp=1794046962145705	immediate_commit_timestamp=1794046962145705	transaction_length=329
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046962145705 (2026-11-07 17:22:42.145705 SE Asia Standard Time)
# immediate_commit_timestamp=1794046962145705 (2026-11-07 17:22:42.145705 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046962145705*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 74528
#261107 17:22:42 server id 1  end_log_pos 74606 CRC32 0x3cfc1ffd 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046962/*!*/;
BEGIN
/*!*/;
# at 74606
#261107 17:22:42 server id 1  end_log_pos 74679 CRC32 0xa73b43a1 	Table_map: `sekolah`.`mahasiswa` mapped to number 244
# at 74679
#261107 17:22:42 server id 1  end_log_pos 74747 CRC32 0x9a51d5ca 	Delete_rows: table id 244 flags: STMT_END_F
### DELETE FROM `sekolah`.`mahasiswa`
### WHERE
###   @1=4
###   @2='2024004'
###   @3='Dewi Lestari'
###   @4='P'
###   @5=3
# at 74747
#261107 17:22:42 server id 1  end_log_pos 74778 CRC32 0x91af34d0 	Xid = 6186
COMMIT/*!*/;
# at 74778
#261107 17:22:47 server id 1  end_log_pos 74857 CRC32 0x1f957be4 	Anonymous_GTID	last_committed=184	sequence_number=185	rbr_only=yes	original_committed_timestamp=1794046967335717	immediate_commit_timestamp=1794046967335717	transaction_length=308
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794046967335717 (2026-11-07 17:22:47.335717 SE Asia Standard Time)
# immediate_commit_timestamp=1794046967335717 (2026-11-07 17:22:47.335717 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794046967335717*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 74857
#261107 17:22:47 server id 1  end_log_pos 74937 CRC32 0xd16af632 	Query	thread_id=1099	exec_time=0	error_code=0
SET TIMESTAMP=1794046967/*!*/;
BEGIN
/*!*/;
# at 74937
#261107 17:22:47 server id 1  end_log_pos 75000 CRC32 0x67917269 	Table_map: `sekolah`.`prodi` mapped to number 243
# at 75000
#261107 17:22:47 server id 1  end_log_pos 75055 CRC32 0x951c0c28 	Delete_rows: table id 243 flags: STMT_END_F
### DELETE FROM `sekolah`.`prodi`
### WHERE
###   @1=3
###   @2='Manajemen'
###   @3=2
# at 75055
#261107 17:22:47 server id 1  end_log_pos 75086 CRC32 0xb1f9d949 	Xid = 6187
COMMIT/*!*/;
# at 75086
#261107 17:36:59 server id 1  end_log_pos 75109 CRC32 0x49907377 	Stop
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
