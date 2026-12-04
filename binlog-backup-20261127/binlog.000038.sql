# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261121 10:45:35 server id 1  end_log_pos 126 CRC32 0xd875129a 	Start: binlog v 4, server v 8.0.30 created 261121 10:45:35 at startup
ROLLBACK/*!*/;
# at 126
#261121 10:45:35 server id 1  end_log_pos 157 CRC32 0xc8912682 	Previous-GTIDs
# [empty]
# at 157
#261121 10:46:23 server id 1  end_log_pos 234 CRC32 0x02f235c3 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=no	original_committed_timestamp=1795232783788197	immediate_commit_timestamp=1795232783788197	transaction_length=250
# original_commit_timestamp=1795232783788197 (2026-11-21 10:46:23.788197 SE Asia Standard Time)
# immediate_commit_timestamp=1795232783788197 (2026-11-21 10:46:23.788197 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232783788197*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 234
#261121 10:46:23 server id 1  end_log_pos 407 CRC32 0x211a2103 	Query	thread_id=8	exec_time=0	error_code=0	Xid = 3
use `db_lomba`/*!*/;
SET TIMESTAMP=1795232783/*!*/;
SET @@session.pseudo_thread_id=8/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE kegiatan ADD COLUMN kontak_wa VARCHAR(20) NULL AFTER biaya_daftar
/*!*/;
# at 407
#261121 10:47:25 server id 1  end_log_pos 486 CRC32 0xf97ba2ae 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=yes	original_committed_timestamp=1795232845926165	immediate_commit_timestamp=1795232845926165	transaction_length=408
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232845926165 (2026-11-21 10:47:25.926165 SE Asia Standard Time)
# immediate_commit_timestamp=1795232845926165 (2026-11-21 10:47:25.926165 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232845926165*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 486
#261121 10:47:25 server id 1  end_log_pos 567 CRC32 0x269a4607 	Query	thread_id=14	exec_time=0	error_code=0
SET TIMESTAMP=1795232845/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 567
#261121 10:47:25 server id 1  end_log_pos 648 CRC32 0x86276972 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 648
#261121 10:47:25 server id 1  end_log_pos 784 CRC32 0xc0ebf986 	Write_rows: table id 87 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=33
###   @2='UJI Verifikasi Terima'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=25000.00
###   @9='0812-3456-7890'
###   @10=1
###   @11=1
# at 784
#261121 10:47:25 server id 1  end_log_pos 815 CRC32 0x50aa1169 	Xid = 22
COMMIT/*!*/;
# at 815
#261121 10:47:25 server id 1  end_log_pos 894 CRC32 0x3db99c05 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=yes	original_committed_timestamp=1795232845946999	immediate_commit_timestamp=1795232845946999	transaction_length=407
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232845946999 (2026-11-21 10:47:25.946999 SE Asia Standard Time)
# immediate_commit_timestamp=1795232845946999 (2026-11-21 10:47:25.946999 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232845946999*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 894
#261121 10:47:25 server id 1  end_log_pos 975 CRC32 0xdbd52fd9 	Query	thread_id=15	exec_time=0	error_code=0
SET TIMESTAMP=1795232845/*!*/;
BEGIN
/*!*/;
# at 975
#261121 10:47:25 server id 1  end_log_pos 1056 CRC32 0xd38533c0 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 1056
#261121 10:47:25 server id 1  end_log_pos 1191 CRC32 0xb6387864 	Write_rows: table id 87 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=34
###   @2='UJI Verifikasi Tolak'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=20000.00
###   @9='0812-3456-7890'
###   @10=1
###   @11=1
# at 1191
#261121 10:47:25 server id 1  end_log_pos 1222 CRC32 0xdb8e9df5 	Xid = 26
COMMIT/*!*/;
# at 1222
#261121 10:47:25 server id 1  end_log_pos 1301 CRC32 0xa8c69e9b 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=yes	original_committed_timestamp=1795232845981315	immediate_commit_timestamp=1795232845981315	transaction_length=408
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232845981315 (2026-11-21 10:47:25.981315 SE Asia Standard Time)
# immediate_commit_timestamp=1795232845981315 (2026-11-21 10:47:25.981315 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232845981315*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1301
#261121 10:47:25 server id 1  end_log_pos 1382 CRC32 0x629beaab 	Query	thread_id=16	exec_time=0	error_code=0
SET TIMESTAMP=1795232845/*!*/;
BEGIN
/*!*/;
# at 1382
#261121 10:47:25 server id 1  end_log_pos 1463 CRC32 0x2e69d406 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 1463
#261121 10:47:25 server id 1  end_log_pos 1599 CRC32 0x652c06dd 	Write_rows: table id 87 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=35
###   @2='UJI Lomba Ormawa Lain'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=15000.00
###   @9='0813-9999-0000'
###   @10=2
###   @11=1
# at 1599
#261121 10:47:25 server id 1  end_log_pos 1630 CRC32 0xe900ebfc 	Xid = 30
COMMIT/*!*/;
# at 1630
#261121 10:47:25 server id 1  end_log_pos 1709 CRC32 0xee71f4a4 	Anonymous_GTID	last_committed=4	sequence_number=5	rbr_only=yes	original_committed_timestamp=1795232845997902	immediate_commit_timestamp=1795232845997902	transaction_length=406
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232845997902 (2026-11-21 10:47:25.997902 SE Asia Standard Time)
# immediate_commit_timestamp=1795232845997902 (2026-11-21 10:47:25.997902 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232845997902*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1709
#261121 10:47:25 server id 1  end_log_pos 1790 CRC32 0xcd306201 	Query	thread_id=17	exec_time=0	error_code=0
SET TIMESTAMP=1795232845/*!*/;
BEGIN
/*!*/;
# at 1790
#261121 10:47:25 server id 1  end_log_pos 1871 CRC32 0x68340d2f 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 1871
#261121 10:47:25 server id 1  end_log_pos 2005 CRC32 0xc004b0ef 	Write_rows: table id 87 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=36
###   @2='UJI Gratis Langsung'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=0.00
###   @9='0812-3456-7890'
###   @10=1
###   @11=1
# at 2005
#261121 10:47:25 server id 1  end_log_pos 2036 CRC32 0x7ad439ea 	Xid = 34
COMMIT/*!*/;
# at 2036
#261121 10:47:26 server id 1  end_log_pos 2115 CRC32 0x84575a2b 	Anonymous_GTID	last_committed=5	sequence_number=6	rbr_only=yes	original_committed_timestamp=1795232846081731	immediate_commit_timestamp=1795232846081731	transaction_length=321
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846081731 (2026-11-21 10:47:26.081731 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846081731 (2026-11-21 10:47:26.081731 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846081731*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2115
#261121 10:47:26 server id 1  end_log_pos 2204 CRC32 0xf8e1e51e 	Query	thread_id=18	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
SET @@session.time_zone='SYSTEM'/*!*/;
BEGIN
/*!*/;
# at 2204
#261121 10:47:26 server id 1  end_log_pos 2272 CRC32 0x4d8b0b6a 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 2272
#261121 10:47:26 server id 1  end_log_pos 2326 CRC32 0x67061af3 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=62
###   @2='2026-11-21 03:47:26'
###   @3=1
###   @4=1
###   @5=34
# at 2326
#261121 10:47:26 server id 1  end_log_pos 2357 CRC32 0xe829ef06 	Xid = 38
COMMIT/*!*/;
# at 2357
#261121 10:47:26 server id 1  end_log_pos 2436 CRC32 0x07f402a1 	Anonymous_GTID	last_committed=6	sequence_number=7	rbr_only=yes	original_committed_timestamp=1795232846102188	immediate_commit_timestamp=1795232846102188	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846102188 (2026-11-21 10:47:26.102188 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846102188 (2026-11-21 10:47:26.102188 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846102188*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2436
#261121 10:47:26 server id 1  end_log_pos 2523 CRC32 0x2b60c619 	Query	thread_id=19	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
BEGIN
/*!*/;
# at 2523
#261121 10:47:26 server id 1  end_log_pos 2603 CRC32 0xa0556e5b 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 2603
#261121 10:47:26 server id 1  end_log_pos 2693 CRC32 0x90bb13a7 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=25
###   @2=62
###   @3='QRIS'
###   @4=20000.00
###   @5=1
###   @6='QRIS-DEMO-62-20261121034726'
###   @7='2026-11-21 10:47:26'
# at 2693
#261121 10:47:26 server id 1  end_log_pos 2724 CRC32 0x19768e7f 	Xid = 51
COMMIT/*!*/;
# at 2724
#261121 10:47:26 server id 1  end_log_pos 2803 CRC32 0x5e26066a 	Anonymous_GTID	last_committed=7	sequence_number=8	rbr_only=yes	original_committed_timestamp=1795232846208031	immediate_commit_timestamp=1795232846208031	transaction_length=566
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846208031 (2026-11-21 10:47:26.208031 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846208031 (2026-11-21 10:47:26.208031 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846208031*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2803
#261121 10:47:26 server id 1  end_log_pos 2891 CRC32 0xcd7e2491 	Query	thread_id=22	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
BEGIN
/*!*/;
# at 2891
#261121 10:47:26 server id 1  end_log_pos 2971 CRC32 0x50e1bc1a 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 2971
#261121 10:47:26 server id 1  end_log_pos 3117 CRC32 0xc5e62bf5 	Update_rows: table id 93 flags: STMT_END_F
### UPDATE `db_lomba`.`pembayaran`
### WHERE
###   @1=25
###   @2=62
###   @3='QRIS'
###   @4=20000.00
###   @5=1
###   @6='QRIS-DEMO-62-20261121034726'
###   @7='2026-11-21 10:47:26'
### SET
###   @1=25
###   @2=62
###   @3='QRIS'
###   @4=20000.00
###   @5=3
###   @6='QRIS-DEMO-62-20261121034726'
###   @7='2026-11-21 10:47:26'
# at 3117
#261121 10:47:26 server id 1  end_log_pos 3185 CRC32 0x40b69bdd 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 3185
#261121 10:47:26 server id 1  end_log_pos 3259 CRC32 0xe58609e5 	Update_rows: table id 92 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=62
###   @2='2026-11-21 03:47:26'
###   @3=1
###   @4=1
###   @5=34
### SET
###   @1=62
###   @2='2026-11-21 03:47:26'
###   @3=3
###   @4=1
###   @5=34
# at 3259
#261121 10:47:26 server id 1  end_log_pos 3290 CRC32 0x343726f7 	Xid = 67
COMMIT/*!*/;
# at 3290
#261121 10:47:26 server id 1  end_log_pos 3369 CRC32 0x79610372 	Anonymous_GTID	last_committed=8	sequence_number=9	rbr_only=yes	original_committed_timestamp=1795232846292560	immediate_commit_timestamp=1795232846292560	transaction_length=321
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846292560 (2026-11-21 10:47:26.292560 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846292560 (2026-11-21 10:47:26.292560 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846292560*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3369
#261121 10:47:26 server id 1  end_log_pos 3458 CRC32 0x1ccc5abc 	Query	thread_id=26	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
BEGIN
/*!*/;
# at 3458
#261121 10:47:26 server id 1  end_log_pos 3526 CRC32 0x4e105fc3 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 3526
#261121 10:47:26 server id 1  end_log_pos 3580 CRC32 0x3e773244 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=63
###   @2='2026-11-21 03:47:26'
###   @3=1
###   @4=1
###   @5=35
# at 3580
#261121 10:47:26 server id 1  end_log_pos 3611 CRC32 0x629f49c0 	Xid = 93
COMMIT/*!*/;
# at 3611
#261121 10:47:26 server id 1  end_log_pos 3690 CRC32 0x395eaaf5 	Anonymous_GTID	last_committed=9	sequence_number=10	rbr_only=yes	original_committed_timestamp=1795232846309560	immediate_commit_timestamp=1795232846309560	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846309560 (2026-11-21 10:47:26.309560 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846309560 (2026-11-21 10:47:26.309560 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846309560*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3690
#261121 10:47:26 server id 1  end_log_pos 3777 CRC32 0x4d3cecba 	Query	thread_id=27	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
BEGIN
/*!*/;
# at 3777
#261121 10:47:26 server id 1  end_log_pos 3857 CRC32 0xf77e4eba 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 3857
#261121 10:47:26 server id 1  end_log_pos 3947 CRC32 0xc0c543e2 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=26
###   @2=63
###   @3='QRIS'
###   @4=15000.00
###   @5=1
###   @6='QRIS-DEMO-63-20261121034726'
###   @7='2026-11-21 10:47:26'
# at 3947
#261121 10:47:26 server id 1  end_log_pos 3978 CRC32 0x48cff8d9 	Xid = 106
COMMIT/*!*/;
# at 3978
#261121 10:47:26 server id 1  end_log_pos 4057 CRC32 0xc4bd8ba3 	Anonymous_GTID	last_committed=10	sequence_number=11	rbr_only=yes	original_committed_timestamp=1795232846333932	immediate_commit_timestamp=1795232846333932	transaction_length=566
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846333932 (2026-11-21 10:47:26.333932 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846333932 (2026-11-21 10:47:26.333932 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846333932*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4057
#261121 10:47:26 server id 1  end_log_pos 4145 CRC32 0x9d542a7c 	Query	thread_id=29	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
BEGIN
/*!*/;
# at 4145
#261121 10:47:26 server id 1  end_log_pos 4225 CRC32 0x195a9bdf 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 4225
#261121 10:47:26 server id 1  end_log_pos 4371 CRC32 0xe6387b9c 	Update_rows: table id 93 flags: STMT_END_F
### UPDATE `db_lomba`.`pembayaran`
### WHERE
###   @1=26
###   @2=63
###   @3='QRIS'
###   @4=15000.00
###   @5=1
###   @6='QRIS-DEMO-63-20261121034726'
###   @7='2026-11-21 10:47:26'
### SET
###   @1=26
###   @2=63
###   @3='QRIS'
###   @4=15000.00
###   @5=2
###   @6='QRIS-DEMO-63-20261121034726'
###   @7='2026-11-21 10:47:26'
# at 4371
#261121 10:47:26 server id 1  end_log_pos 4439 CRC32 0x97afa727 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 4439
#261121 10:47:26 server id 1  end_log_pos 4513 CRC32 0x9e06df02 	Update_rows: table id 92 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=63
###   @2='2026-11-21 03:47:26'
###   @3=1
###   @4=1
###   @5=35
### SET
###   @1=63
###   @2='2026-11-21 03:47:26'
###   @3=2
###   @4=1
###   @5=35
# at 4513
#261121 10:47:26 server id 1  end_log_pos 4544 CRC32 0xbeb45bbd 	Xid = 118
COMMIT/*!*/;
# at 4544
#261121 10:47:26 server id 1  end_log_pos 4623 CRC32 0x77c26b69 	Anonymous_GTID	last_committed=11	sequence_number=12	rbr_only=yes	original_committed_timestamp=1795232846380941	immediate_commit_timestamp=1795232846380941	transaction_length=321
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846380941 (2026-11-21 10:47:26.380941 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846380941 (2026-11-21 10:47:26.380941 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846380941*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4623
#261121 10:47:26 server id 1  end_log_pos 4712 CRC32 0x1609896a 	Query	thread_id=32	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
BEGIN
/*!*/;
# at 4712
#261121 10:47:26 server id 1  end_log_pos 4780 CRC32 0x64911065 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 4780
#261121 10:47:26 server id 1  end_log_pos 4834 CRC32 0x5bbe45c5 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=64
###   @2='2026-11-21 03:47:26'
###   @3=1
###   @4=1
###   @5=36
# at 4834
#261121 10:47:26 server id 1  end_log_pos 4865 CRC32 0x610918f2 	Xid = 143
COMMIT/*!*/;
# at 4865
#261121 10:47:26 server id 1  end_log_pos 4944 CRC32 0x3b26cf74 	Anonymous_GTID	last_committed=12	sequence_number=13	rbr_only=yes	original_committed_timestamp=1795232846398124	immediate_commit_timestamp=1795232846398124	transaction_length=485
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232846398124 (2026-11-21 10:47:26.398124 SE Asia Standard Time)
# immediate_commit_timestamp=1795232846398124 (2026-11-21 10:47:26.398124 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232846398124*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4944
#261121 10:47:26 server id 1  end_log_pos 5025 CRC32 0x3c4052b3 	Query	thread_id=33	exec_time=0	error_code=0
SET TIMESTAMP=1795232846/*!*/;
BEGIN
/*!*/;
# at 5025
#261121 10:47:26 server id 1  end_log_pos 5093 CRC32 0x9a0c7e36 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 5093
#261121 10:47:26 server id 1  end_log_pos 5167 CRC32 0x493432de 	Update_rows: table id 92 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=64
###   @2='2026-11-21 03:47:26'
###   @3=1
###   @4=1
###   @5=36
### SET
###   @1=64
###   @2='2026-11-21 03:47:26'
###   @3=2
###   @4=1
###   @5=36
# at 5167
#261121 10:47:26 server id 1  end_log_pos 5247 CRC32 0x175dfe5b 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 5247
#261121 10:47:26 server id 1  end_log_pos 5319 CRC32 0x35c20ba5 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=27
###   @2=64
###   @3='QRIS'
###   @4=0.00
###   @5=2
###   @6='GRATIS-64'
###   @7='2026-11-21 10:47:26'
# at 5319
#261121 10:47:26 server id 1  end_log_pos 5350 CRC32 0x4887e2f7 	Xid = 157
COMMIT/*!*/;
# at 5350
#261121 10:47:29 server id 1  end_log_pos 5429 CRC32 0xa1d99788 	Anonymous_GTID	last_committed=13	sequence_number=14	rbr_only=yes	original_committed_timestamp=1795232849423859	immediate_commit_timestamp=1795232849423859	transaction_length=321
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232849423859 (2026-11-21 10:47:29.423859 SE Asia Standard Time)
# immediate_commit_timestamp=1795232849423859 (2026-11-21 10:47:29.423859 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232849423859*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5429
#261121 10:47:29 server id 1  end_log_pos 5518 CRC32 0xbd9ec160 	Query	thread_id=47	exec_time=0	error_code=0
SET TIMESTAMP=1795232849/*!*/;
BEGIN
/*!*/;
# at 5518
#261121 10:47:29 server id 1  end_log_pos 5586 CRC32 0x36f6b5ff 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 5586
#261121 10:47:29 server id 1  end_log_pos 5640 CRC32 0x9186c85a 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=65
###   @2='2026-11-21 03:47:29'
###   @3=1
###   @4=1
###   @5=33
# at 5640
#261121 10:47:29 server id 1  end_log_pos 5671 CRC32 0x4c4d16bc 	Xid = 226
COMMIT/*!*/;
# at 5671
#261121 10:48:10 server id 1  end_log_pos 5750 CRC32 0xfaadb7c4 	Anonymous_GTID	last_committed=14	sequence_number=15	rbr_only=yes	original_committed_timestamp=1795232890391229	immediate_commit_timestamp=1795232890391229	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232890391229 (2026-11-21 10:48:10.391229 SE Asia Standard Time)
# immediate_commit_timestamp=1795232890391229 (2026-11-21 10:48:10.391229 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232890391229*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5750
#261121 10:48:10 server id 1  end_log_pos 5837 CRC32 0xeadce135 	Query	thread_id=126	exec_time=0	error_code=0
SET TIMESTAMP=1795232890/*!*/;
BEGIN
/*!*/;
# at 5837
#261121 10:48:10 server id 1  end_log_pos 5917 CRC32 0x98f102ad 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 5917
#261121 10:48:10 server id 1  end_log_pos 6007 CRC32 0x7e219feb 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=28
###   @2=65
###   @3='QRIS'
###   @4=25000.00
###   @5=1
###   @6='QRIS-DEMO-65-20261121034810'
###   @7='2026-11-21 10:48:10'
# at 6007
#261121 10:48:10 server id 1  end_log_pos 6038 CRC32 0x4c577080 	Xid = 551
COMMIT/*!*/;
# at 6038
#261121 10:48:10 server id 1  end_log_pos 6117 CRC32 0x92356442 	Anonymous_GTID	last_committed=15	sequence_number=16	rbr_only=yes	original_committed_timestamp=1795232890926971	immediate_commit_timestamp=1795232890926971	transaction_length=566
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232890926971 (2026-11-21 10:48:10.926971 SE Asia Standard Time)
# immediate_commit_timestamp=1795232890926971 (2026-11-21 10:48:10.926971 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232890926971*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6117
#261121 10:48:10 server id 1  end_log_pos 6205 CRC32 0xb6f50dd5 	Query	thread_id=161	exec_time=0	error_code=0
SET TIMESTAMP=1795232890/*!*/;
BEGIN
/*!*/;
# at 6205
#261121 10:48:10 server id 1  end_log_pos 6285 CRC32 0xccb4f107 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 6285
#261121 10:48:10 server id 1  end_log_pos 6431 CRC32 0x68e78e00 	Update_rows: table id 93 flags: STMT_END_F
### UPDATE `db_lomba`.`pembayaran`
### WHERE
###   @1=28
###   @2=65
###   @3='QRIS'
###   @4=25000.00
###   @5=1
###   @6='QRIS-DEMO-65-20261121034810'
###   @7='2026-11-21 10:48:10'
### SET
###   @1=28
###   @2=65
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-65-20261121034810'
###   @7='2026-11-21 10:48:10'
# at 6431
#261121 10:48:10 server id 1  end_log_pos 6499 CRC32 0xe5821b1b 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 6499
#261121 10:48:10 server id 1  end_log_pos 6573 CRC32 0x10560894 	Update_rows: table id 92 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=65
###   @2='2026-11-21 03:47:29'
###   @3=1
###   @4=1
###   @5=33
### SET
###   @1=65
###   @2='2026-11-21 03:47:29'
###   @3=2
###   @4=1
###   @5=33
# at 6573
#261121 10:48:10 server id 1  end_log_pos 6604 CRC32 0x6c0dd9c7 	Xid = 695
COMMIT/*!*/;
# at 6604
#261121 10:48:24 server id 1  end_log_pos 6683 CRC32 0x5b6b4576 	Anonymous_GTID	last_committed=16	sequence_number=17	rbr_only=yes	original_committed_timestamp=1795232904587825	immediate_commit_timestamp=1795232904587825	transaction_length=508
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232904587825 (2026-11-21 10:48:24.587825 SE Asia Standard Time)
# immediate_commit_timestamp=1795232904587825 (2026-11-21 10:48:24.587825 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232904587825*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6683
#261121 10:48:24 server id 1  end_log_pos 6764 CRC32 0xa67bb496 	Query	thread_id=171	exec_time=0	error_code=0
SET TIMESTAMP=1795232904/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 6764
#261121 10:48:24 server id 1  end_log_pos 6844 CRC32 0x240c4f06 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 6844
#261121 10:48:24 server id 1  end_log_pos 7081 CRC32 0x383ba3f7 	Delete_rows: table id 93 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=25
###   @2=62
###   @3='QRIS'
###   @4=20000.00
###   @5=3
###   @6='QRIS-DEMO-62-20261121034726'
###   @7='2026-11-21 10:47:26'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=26
###   @2=63
###   @3='QRIS'
###   @4=15000.00
###   @5=2
###   @6='QRIS-DEMO-63-20261121034726'
###   @7='2026-11-21 10:47:26'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=27
###   @2=64
###   @3='QRIS'
###   @4=0.00
###   @5=2
###   @6='GRATIS-64'
###   @7='2026-11-21 10:47:26'
### DELETE FROM `db_lomba`.`pembayaran`
### WHERE
###   @1=28
###   @2=65
###   @3='QRIS'
###   @4=25000.00
###   @5=2
###   @6='QRIS-DEMO-65-20261121034810'
###   @7='2026-11-21 10:48:10'
# at 7081
#261121 10:48:24 server id 1  end_log_pos 7112 CRC32 0x1ea13c04 	Xid = 748
COMMIT/*!*/;
# at 7112
#261121 10:48:24 server id 1  end_log_pos 7191 CRC32 0x9e290c81 	Anonymous_GTID	last_committed=17	sequence_number=18	rbr_only=yes	original_committed_timestamp=1795232904591396	immediate_commit_timestamp=1795232904591396	transaction_length=370
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232904591396 (2026-11-21 10:48:24.591396 SE Asia Standard Time)
# immediate_commit_timestamp=1795232904591396 (2026-11-21 10:48:24.591396 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232904591396*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7191
#261121 10:48:24 server id 1  end_log_pos 7272 CRC32 0xcfe67088 	Query	thread_id=171	exec_time=0	error_code=0
SET TIMESTAMP=1795232904/*!*/;
BEGIN
/*!*/;
# at 7272
#261121 10:48:24 server id 1  end_log_pos 7340 CRC32 0x98521cea 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 7340
#261121 10:48:24 server id 1  end_log_pos 7451 CRC32 0x26b6d42b 	Delete_rows: table id 92 flags: STMT_END_F
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=65
###   @2='2026-11-21 03:47:29'
###   @3=2
###   @4=1
###   @5=33
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=62
###   @2='2026-11-21 03:47:26'
###   @3=3
###   @4=1
###   @5=34
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=63
###   @2='2026-11-21 03:47:26'
###   @3=2
###   @4=1
###   @5=35
### DELETE FROM `db_lomba`.`pendaftaran`
### WHERE
###   @1=64
###   @2='2026-11-21 03:47:26'
###   @3=2
###   @4=1
###   @5=36
# at 7451
#261121 10:48:24 server id 1  end_log_pos 7482 CRC32 0xfa9c7b4d 	Xid = 749
COMMIT/*!*/;
# at 7482
#261121 10:48:24 server id 1  end_log_pos 7561 CRC32 0x57238726 	Anonymous_GTID	last_committed=18	sequence_number=19	rbr_only=yes	original_committed_timestamp=1795232904592798	immediate_commit_timestamp=1795232904592798	transaction_length=705
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795232904592798 (2026-11-21 10:48:24.592798 SE Asia Standard Time)
# immediate_commit_timestamp=1795232904592798 (2026-11-21 10:48:24.592798 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795232904592798*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7561
#261121 10:48:24 server id 1  end_log_pos 7642 CRC32 0x0bd6e837 	Query	thread_id=171	exec_time=0	error_code=0
SET TIMESTAMP=1795232904/*!*/;
BEGIN
/*!*/;
# at 7642
#261121 10:48:24 server id 1  end_log_pos 7723 CRC32 0x8092558c 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 7723
#261121 10:48:24 server id 1  end_log_pos 8156 CRC32 0xbdcfb691 	Delete_rows: table id 87 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=33
###   @2='UJI Verifikasi Terima'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=25000.00
###   @9='0812-3456-7890'
###   @10=1
###   @11=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=34
###   @2='UJI Verifikasi Tolak'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=20000.00
###   @9='0812-3456-7890'
###   @10=1
###   @11=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=35
###   @2='UJI Lomba Ormawa Lain'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=15000.00
###   @9='0813-9999-0000'
###   @10=2
###   @11=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=36
###   @2='UJI Gratis Langsung'
###   @3='Lomba uji verifikasi'
###   @4='2027:01:10'
###   @5='2027:01:11'
###   @6='Aula Uji'
###   @7=5
###   @8=0.00
###   @9='0812-3456-7890'
###   @10=1
###   @11=1
# at 8156
#261121 10:48:24 server id 1  end_log_pos 8187 CRC32 0x4b8a3080 	Xid = 750
COMMIT/*!*/;
# at 8187
#261121 10:56:21 server id 1  end_log_pos 8266 CRC32 0x29333d70 	Anonymous_GTID	last_committed=19	sequence_number=20	rbr_only=yes	original_committed_timestamp=1795233381224245	immediate_commit_timestamp=1795233381224245	transaction_length=321
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795233381224245 (2026-11-21 10:56:21.224245 SE Asia Standard Time)
# immediate_commit_timestamp=1795233381224245 (2026-11-21 10:56:21.224245 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795233381224245*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8266
#261121 10:56:21 server id 1  end_log_pos 8355 CRC32 0xcdbce7cf 	Query	thread_id=216	exec_time=0	error_code=0
SET TIMESTAMP=1795233381/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 8355
#261121 10:56:21 server id 1  end_log_pos 8423 CRC32 0x5e3e57f7 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 8423
#261121 10:56:21 server id 1  end_log_pos 8477 CRC32 0xd963ba53 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=66
###   @2='2026-11-21 03:56:21'
###   @3=1
###   @4=1
###   @5=19
# at 8477
#261121 10:56:21 server id 1  end_log_pos 8508 CRC32 0x9cb7516a 	Xid = 1071
COMMIT/*!*/;
# at 8508
#261121 10:56:36 server id 1  end_log_pos 8587 CRC32 0x583302f9 	Anonymous_GTID	last_committed=20	sequence_number=21	rbr_only=yes	original_committed_timestamp=1795233396890348	immediate_commit_timestamp=1795233396890348	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795233396890348 (2026-11-21 10:56:36.890348 SE Asia Standard Time)
# immediate_commit_timestamp=1795233396890348 (2026-11-21 10:56:36.890348 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795233396890348*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8587
#261121 10:56:36 server id 1  end_log_pos 8674 CRC32 0x51042331 	Query	thread_id=228	exec_time=0	error_code=0
SET TIMESTAMP=1795233396/*!*/;
BEGIN
/*!*/;
# at 8674
#261121 10:56:36 server id 1  end_log_pos 8754 CRC32 0x01f489bd 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 8754
#261121 10:56:36 server id 1  end_log_pos 8844 CRC32 0x744c3056 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=29
###   @2=66
###   @3='QRIS'
###   @4=75000.00
###   @5=1
###   @6='QRIS-DEMO-66-20261121035636'
###   @7='2026-11-21 10:56:36'
# at 8844
#261121 10:56:36 server id 1  end_log_pos 8875 CRC32 0xb2d13f0a 	Xid = 1128
COMMIT/*!*/;
# at 8875
#261121 10:58:59 server id 1  end_log_pos 8954 CRC32 0x54e789b5 	Anonymous_GTID	last_committed=21	sequence_number=22	rbr_only=yes	original_committed_timestamp=1795233539576341	immediate_commit_timestamp=1795233539576341	transaction_length=380
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795233539576341 (2026-11-21 10:58:59.576341 SE Asia Standard Time)
# immediate_commit_timestamp=1795233539576341 (2026-11-21 10:58:59.576341 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795233539576341*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8954
#261121 10:58:59 server id 1  end_log_pos 9035 CRC32 0x0a6f24e4 	Query	thread_id=262	exec_time=0	error_code=0
SET TIMESTAMP=1795233539/*!*/;
BEGIN
/*!*/;
# at 9035
#261121 10:58:59 server id 1  end_log_pos 9116 CRC32 0xd8dee24c 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 9116
#261121 10:58:59 server id 1  end_log_pos 9224 CRC32 0x8dfa393d 	Write_rows: table id 87 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=37
###   @2='macul'
###   @3='macul sawah'
###   @4='2026:11:25'
###   @5='2026:11:25'
###   @6='di sawah'
###   @7=12
###   @8=50000.00
###   @9='08210092173'
###   @10=1
###   @11=2
# at 9224
#261121 10:58:59 server id 1  end_log_pos 9255 CRC32 0x322187a7 	Xid = 1264
COMMIT/*!*/;
# at 9255
#261121 12:26:17 server id 1  end_log_pos 9334 CRC32 0x2fef5f6c 	Anonymous_GTID	last_committed=22	sequence_number=23	rbr_only=yes	original_committed_timestamp=1795238777250309	immediate_commit_timestamp=1795238777250309	transaction_length=321
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795238777250309 (2026-11-21 12:26:17.250309 SE Asia Standard Time)
# immediate_commit_timestamp=1795238777250309 (2026-11-21 12:26:17.250309 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795238777250309*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9334
#261121 12:26:17 server id 1  end_log_pos 9423 CRC32 0xf637e943 	Query	thread_id=523	exec_time=0	error_code=0
SET TIMESTAMP=1795238777/*!*/;
BEGIN
/*!*/;
# at 9423
#261121 12:26:17 server id 1  end_log_pos 9491 CRC32 0xae2f8395 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 9491
#261121 12:26:17 server id 1  end_log_pos 9545 CRC32 0x241fc0f9 	Write_rows: table id 92 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=67
###   @2='2026-11-21 05:26:17'
###   @3=1
###   @4=1
###   @5=37
# at 9545
#261121 12:26:17 server id 1  end_log_pos 9576 CRC32 0xf278922e 	Xid = 2314
COMMIT/*!*/;
# at 9576
#261121 12:26:24 server id 1  end_log_pos 9655 CRC32 0x3fa2b1df 	Anonymous_GTID	last_committed=23	sequence_number=24	rbr_only=yes	original_committed_timestamp=1795238784382645	immediate_commit_timestamp=1795238784382645	transaction_length=367
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795238784382645 (2026-11-21 12:26:24.382645 SE Asia Standard Time)
# immediate_commit_timestamp=1795238784382645 (2026-11-21 12:26:24.382645 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795238784382645*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9655
#261121 12:26:24 server id 1  end_log_pos 9742 CRC32 0xb224ae0f 	Query	thread_id=535	exec_time=0	error_code=0
SET TIMESTAMP=1795238784/*!*/;
BEGIN
/*!*/;
# at 9742
#261121 12:26:24 server id 1  end_log_pos 9822 CRC32 0x90ccccc7 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 9822
#261121 12:26:24 server id 1  end_log_pos 9912 CRC32 0x2f18e213 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pembayaran`
### SET
###   @1=30
###   @2=67
###   @3='QRIS'
###   @4=50000.00
###   @5=1
###   @6='QRIS-DEMO-67-20261121052624'
###   @7='2026-11-21 12:26:24'
# at 9912
#261121 12:26:24 server id 1  end_log_pos 9943 CRC32 0x7557f3cc 	Xid = 2371
COMMIT/*!*/;
# at 9943
#261121 12:26:55 server id 1  end_log_pos 10022 CRC32 0xe581dbf6 	Anonymous_GTID	last_committed=24	sequence_number=25	rbr_only=yes	original_committed_timestamp=1795238815033556	immediate_commit_timestamp=1795238815033556	transaction_length=566
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795238815033556 (2026-11-21 12:26:55.033556 SE Asia Standard Time)
# immediate_commit_timestamp=1795238815033556 (2026-11-21 12:26:55.033556 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795238815033556*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10022
#261121 12:26:55 server id 1  end_log_pos 10110 CRC32 0x54eafa48 	Query	thread_id=556	exec_time=0	error_code=0
SET TIMESTAMP=1795238815/*!*/;
BEGIN
/*!*/;
# at 10110
#261121 12:26:55 server id 1  end_log_pos 10190 CRC32 0x4bb1db6b 	Table_map: `db_lomba`.`pembayaran` mapped to number 93
# at 10190
#261121 12:26:55 server id 1  end_log_pos 10336 CRC32 0x2c77fb41 	Update_rows: table id 93 flags: STMT_END_F
### UPDATE `db_lomba`.`pembayaran`
### WHERE
###   @1=30
###   @2=67
###   @3='QRIS'
###   @4=50000.00
###   @5=1
###   @6='QRIS-DEMO-67-20261121052624'
###   @7='2026-11-21 12:26:24'
### SET
###   @1=30
###   @2=67
###   @3='QRIS'
###   @4=50000.00
###   @5=2
###   @6='QRIS-DEMO-67-20261121052624'
###   @7='2026-11-21 12:26:24'
# at 10336
#261121 12:26:55 server id 1  end_log_pos 10404 CRC32 0x68f790dc 	Table_map: `db_lomba`.`pendaftaran` mapped to number 92
# at 10404
#261121 12:26:55 server id 1  end_log_pos 10478 CRC32 0x226a13d4 	Update_rows: table id 92 flags: STMT_END_F
### UPDATE `db_lomba`.`pendaftaran`
### WHERE
###   @1=67
###   @2='2026-11-21 05:26:17'
###   @3=1
###   @4=1
###   @5=37
### SET
###   @1=67
###   @2='2026-11-21 05:26:17'
###   @3=2
###   @4=1
###   @5=37
# at 10478
#261121 12:26:55 server id 1  end_log_pos 10509 CRC32 0x79dc876a 	Xid = 2461
COMMIT/*!*/;
# at 10509
#261121 12:33:53 server id 1  end_log_pos 10588 CRC32 0x44e32881 	Anonymous_GTID	last_committed=25	sequence_number=26	rbr_only=yes	original_committed_timestamp=1795239233670799	immediate_commit_timestamp=1795239233670799	transaction_length=331
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795239233670799 (2026-11-21 12:33:53.670799 SE Asia Standard Time)
# immediate_commit_timestamp=1795239233670799 (2026-11-21 12:33:53.670799 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795239233670799*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10588
#261121 12:33:53 server id 1  end_log_pos 10669 CRC32 0xc9553c56 	Query	thread_id=657	exec_time=0	error_code=0
SET TIMESTAMP=1795239233/*!*/;
BEGIN
/*!*/;
# at 10669
#261121 12:33:53 server id 1  end_log_pos 10737 CRC32 0xfaf52655 	Table_map: `db_lomba`.`ormawa` mapped to number 96
# at 10737
#261121 12:33:53 server id 1  end_log_pos 10809 CRC32 0xf9fd8f2b 	Write_rows: table id 96 flags: STMT_END_F
### INSERT INTO `db_lomba`.`ormawa`
### SET
###   @1=7
###   @2='UKM Uji Coba'
###   @3='UKM'
###   @4='081200000000'
# at 10809
#261121 12:33:53 server id 1  end_log_pos 10840 CRC32 0xf707b9c5 	Xid = 2878
COMMIT/*!*/;
# at 10840
#261121 12:34:16 server id 1  end_log_pos 10919 CRC32 0xcecf8ef4 	Anonymous_GTID	last_committed=26	sequence_number=27	rbr_only=yes	original_committed_timestamp=1795239256756320	immediate_commit_timestamp=1795239256756320	transaction_length=331
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795239256756320 (2026-11-21 12:34:16.756320 SE Asia Standard Time)
# immediate_commit_timestamp=1795239256756320 (2026-11-21 12:34:16.756320 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795239256756320*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10919
#261121 12:34:16 server id 1  end_log_pos 11000 CRC32 0xd3d3d5d7 	Query	thread_id=700	exec_time=0	error_code=0
SET TIMESTAMP=1795239256/*!*/;
BEGIN
/*!*/;
# at 11000
#261121 12:34:16 server id 1  end_log_pos 11068 CRC32 0xd12609e4 	Table_map: `db_lomba`.`ormawa` mapped to number 96
# at 11068
#261121 12:34:16 server id 1  end_log_pos 11140 CRC32 0x1f5e15f3 	Delete_rows: table id 96 flags: STMT_END_F
### DELETE FROM `db_lomba`.`ormawa`
### WHERE
###   @1=7
###   @2='UKM Uji Coba'
###   @3='UKM'
###   @4='081200000000'
# at 11140
#261121 12:34:16 server id 1  end_log_pos 11171 CRC32 0x7c981972 	Xid = 3050
COMMIT/*!*/;
# at 11171
#261121 14:24:52 server id 1  end_log_pos 11250 CRC32 0x71a9fd16 	Anonymous_GTID	last_committed=27	sequence_number=28	rbr_only=yes	original_committed_timestamp=1795245892257009	immediate_commit_timestamp=1795245892257009	transaction_length=463
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795245892257009 (2026-11-21 14:24:52.257009 SE Asia Standard Time)
# immediate_commit_timestamp=1795245892257009 (2026-11-21 14:24:52.257009 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795245892257009*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11250
#261121 14:24:52 server id 1  end_log_pos 11340 CRC32 0x91b6b792 	Query	thread_id=935	exec_time=0	error_code=0
SET TIMESTAMP=1795245892/*!*/;
BEGIN
/*!*/;
# at 11340
#261121 14:24:52 server id 1  end_log_pos 11421 CRC32 0xf160f79f 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 11421
#261121 14:24:52 server id 1  end_log_pos 11603 CRC32 0xb7a68f24 	Update_rows: table id 87 flags: STMT_END_F
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=37
###   @2='macul'
###   @3='macul sawah'
###   @4='2026:11:25'
###   @5='2026:11:25'
###   @6='di sawah'
###   @7=12
###   @8=50000.00
###   @9='08210092173'
###   @10=1
###   @11=2
### SET
###   @1=37
###   @2='tekno'
###   @3='pemograman'
###   @4='2026:11:25'
###   @5='2026:11:25'
###   @6='di kampus'
###   @7=12
###   @8=50000.00
###   @9='08210092173'
###   @10=1
###   @11=1
# at 11603
#261121 14:24:52 server id 1  end_log_pos 11634 CRC32 0x10ef8b5b 	Xid = 4171
COMMIT/*!*/;
# at 11634
#261121 14:26:55 server id 1  end_log_pos 11713 CRC32 0xd1b21ce8 	Anonymous_GTID	last_committed=28	sequence_number=29	rbr_only=no	original_committed_timestamp=1795246015995596	immediate_commit_timestamp=1795246015995596	transaction_length=253
# original_commit_timestamp=1795246015995596 (2026-11-21 14:26:55.995596 SE Asia Standard Time)
# immediate_commit_timestamp=1795246015995596 (2026-11-21 14:26:55.995596 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246015995596*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11713
#261121 14:26:55 server id 1  end_log_pos 11887 CRC32 0xbcb9b67b 	Query	thread_id=966	exec_time=0	error_code=0	Xid = 4295
SET TIMESTAMP=1795246015/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE kegiatan ADD COLUMN tujuan_bayar VARCHAR(150) NULL AFTER kontak_wa
/*!*/;
# at 11887
#261121 14:26:56 server id 1  end_log_pos 11966 CRC32 0xb2d9aac8 	Anonymous_GTID	last_committed=29	sequence_number=30	rbr_only=yes	original_committed_timestamp=1795246016025026	immediate_commit_timestamp=1795246016025026	transaction_length=4129
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246016025026 (2026-11-21 14:26:56.025026 SE Asia Standard Time)
# immediate_commit_timestamp=1795246016025026 (2026-11-21 14:26:56.025026 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246016025026*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11966
#261121 14:26:56 server id 1  end_log_pos 12056 CRC32 0x7c152c4b 	Query	thread_id=966	exec_time=0	error_code=0
SET TIMESTAMP=1795246016/*!*/;
BEGIN
/*!*/;
# at 12056
#261121 14:26:56 server id 1  end_log_pos 12140 CRC32 0x5a1d61a4 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 12140
#261121 14:26:56 server id 1  end_log_pos 15985 CRC32 0x38e04fc4 	Update_rows: table id 113 flags: STMT_END_F
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=1
###   @2='Lomba Coding'
###   @3='Kompetisi pemrograman tingkat kampus'
###   @4='2026:11:10'
###   @5='2026:11:12'
###   @6='Lab Komputer'
###   @7=30
###   @8=25000.00
###   @9=NULL
###   @10=NULL
###   @11=1
###   @12=1
### SET
###   @1=1
###   @2='Lomba Coding'
###   @3='Kompetisi pemrograman tingkat kampus'
###   @4='2026:11:10'
###   @5='2026:11:12'
###   @6='Lab Komputer'
###   @7=30
###   @8=25000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. BEM'
###   @11=1
###   @12=1
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=17
###   @2='Turnamen Futsal Antar Jurusan'
###   @3='Turnamen futsal antar jurusan se-fakultas. Setiap tim berisi 8 pemain (5 inti + 3 cadangan). Sistem gugur, juara 1-3 dapat hadiah uang pembinaan + trofi.'
###   @4='2026:11:24'
###   @5='2026:11:25'
###   @6='Lapangan Futsal Kampus'
###   @7=32
###   @8=50000.00
###   @9=NULL
###   @10=NULL
###   @11=2
###   @12=2
### SET
###   @1=17
###   @2='Turnamen Futsal Antar Jurusan'
###   @3='Turnamen futsal antar jurusan se-fakultas. Setiap tim berisi 8 pemain (5 inti + 3 cadangan). Sistem gugur, juara 1-3 dapat hadiah uang pembinaan + trofi.'
###   @4='2026:11:24'
###   @5='2026:11:25'
###   @6='Lapangan Futsal Kampus'
###   @7=32
###   @8=50000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. BEM FICT'
###   @11=2
###   @12=2
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=19
###   @2='Kompetisi Robot Line Follower'
###   @3='Kompetisi robot line follower: rakit dan program robotmu untuk menyelesaikan lintasan tercepat. Terbuka untuk tim 2-3 orang, robot disediakan sendiri.'
###   @4='2026:12:02'
###   @5='2026:12:03'
###   @6='Lab Robotik'
###   @7=40
###   @8=75000.00
###   @9=NULL
###   @10=NULL
###   @11=4
###   @12=5
### SET
###   @1=19
###   @2='Kompetisi Robot Line Follower'
###   @3='Kompetisi robot line follower: rakit dan program robotmu untuk menyelesaikan lintasan tercepat. Terbuka untuk tim 2-3 orang, robot disediakan sendiri.'
###   @4='2026:12:02'
###   @5='2026:12:03'
###   @6='Lab Robotik'
###   @7=40
###   @8=75000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. UKM Robotik'
###   @11=4
###   @12=5
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=20
###   @2='Festival Band Kampus'
###   @3='Festival band antar fakultas. Setiap band membawakan 2 lagu (1 lagu wajib + 1 lagu bebas). Penilaian: aransemen, kekompakan, dan penampilan panggung.'
###   @4='2026:12:05'
###   @5='2026:12:05'
###   @6='Panggung Utama'
###   @7=20
###   @8=25000.00
###   @9=NULL
###   @10=NULL
###   @11=5
###   @12=3
### SET
###   @1=20
###   @2='Festival Band Kampus'
###   @3='Festival band antar fakultas. Setiap band membawakan 2 lagu (1 lagu wajib + 1 lagu bebas). Penilaian: aransemen, kekompakan, dan penampilan panggung.'
###   @4='2026:12:05'
###   @5='2026:12:05'
###   @6='Panggung Utama'
###   @7=20
###   @8=25000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. BEM FEB'
###   @11=5
###   @12=3
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=21
###   @2='Lomba Debat Bahasa Inggris'
###   @3='Lomba debat Bahasa Inggris sistem British Parliamentary. Terbuka untuk mahasiswa semua jurusan; tim berisi 2 orang. Motion diumumkan 30 menit sebelum babak.'
###   @4='2026:11:26'
###   @5='2026:11:27'
###   @6='Ruang Seminar Lt. 2'
###   @7=48
###   @8=10000.00
###   @9=NULL
###   @10=NULL
###   @11=3
###   @12=4
### SET
###   @1=21
###   @2='Lomba Debat Bahasa Inggris'
###   @3='Lomba debat Bahasa Inggris sistem British Parliamentary. Terbuka untuk mahasiswa semua jurusan; tim berisi 2 orang. Motion diumumkan 30 menit sebelum babak.'
###   @4='2026:11:26'
###   @5='2026:11:27'
###   @6='Ruang Seminar Lt. 2'
###   @7=48
###   @8=10000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. HMJ TI'
###   @11=3
###   @12=4
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=22
###   @2='Hackathon 24 Jam "CodeFest"'
###   @3='Hackathon 24 jam: bangun aplikasi dalam sehari semalam. Tema diumumkan saat pembukaan. Tim 3-4 orang, disediakan makan dan tempat istirahat selama acara.'
###   @4='2026:12:12'
###   @5='2026:12:13'
###   @6='Lab Komputer 3'
###   @7=60
###   @8=100000.00
###   @9=NULL
###   @10=NULL
###   @11=3
###   @12=1
### SET
###   @1=22
###   @2='Hackathon 24 Jam "CodeFest"'
###   @3='Hackathon 24 jam: bangun aplikasi dalam sehari semalam. Tema diumumkan saat pembukaan. Tim 3-4 orang, disediakan makan dan tempat istirahat selama acara.'
###   @4='2026:12:12'
###   @5='2026:12:13'
###   @6='Lab Komputer 3'
###   @7=60
###   @8=100000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. HMJ TI'
###   @11=3
###   @12=1
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=24
###   @2='Olimpiade Matematika Kampus'
###   @3='Olimpiade matematika tingkat kampus: babak penyisihan pilihan ganda dan final uraian. Materi aljabar, geometri, kombinatorik, dan teori bilangan.'
###   @4='2026:12:08'
###   @5='2026:12:08'
###   @6='Gedung Kuliah A'
###   @7=120
###   @8=15000.00
###   @9=NULL
###   @10=NULL
###   @11=5
###   @12=4
### SET
###   @1=24
###   @2='Olimpiade Matematika Kampus'
###   @3='Olimpiade matematika tingkat kampus: babak penyisihan pilihan ganda dan final uraian. Materi aljabar, geometri, kombinatorik, dan teori bilangan.'
###   @4='2026:12:08'
###   @5='2026:12:08'
###   @6='Gedung Kuliah A'
###   @7=120
###   @8=15000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. BEM FEB'
###   @11=5
###   @12=4
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=25
###   @2='Turnamen E-Sport Mobile Legends'
###   @3='Turnamen e-sport Mobile Legends antar tim kampus. Setiap tim 5 pemain + 1 cadangan. Sistem best of 3 dari babak penyisihan, final best of 5.'
###   @4='2026:12:15'
###   @5='2026:12:16'
###   @6='Aula Utama'
###   @7=64
###   @8=20000.00
###   @9=NULL
###   @10=NULL
###   @11=4
###   @12=5
### SET
###   @1=25
###   @2='Turnamen E-Sport Mobile Legends'
###   @3='Turnamen e-sport Mobile Legends antar tim kampus. Setiap tim 5 pemain + 1 cadangan. Sistem best of 3 dari babak penyisihan, final best of 5.'
###   @4='2026:12:15'
###   @5='2026:12:16'
###   @6='Aula Utama'
###   @7=64
###   @8=20000.00
###   @9=NULL
###   @10='DANA 081234567890 a.n. UKM Robotik'
###   @11=4
###   @12=5
### UPDATE `db_lomba`.`kegiatan`
### WHERE
###   @1=37
###   @2='tekno'
###   @3='pemograman'
###   @4='2026:11:25'
###   @5='2026:11:25'
###   @6='di kampus'
###   @7=12
###   @8=50000.00
###   @9='08210092173'
###   @10=NULL
###   @11=1
###   @12=1
### SET
###   @1=37
###   @2='tekno'
###   @3='pemograman'
###   @4='2026:11:25'
###   @5='2026:11:25'
###   @6='di kampus'
###   @7=12
###   @8=50000.00
###   @9='08210092173'
###   @10='DANA 081234567890 a.n. BEM'
###   @11=1
###   @12=1
# at 15985
#261121 14:26:56 server id 1  end_log_pos 16016 CRC32 0xd5215c3e 	Xid = 4296
COMMIT/*!*/;
# at 16016
#261121 14:33:22 server id 1  end_log_pos 16095 CRC32 0xa9d5fc5c 	Anonymous_GTID	last_committed=30	sequence_number=31	rbr_only=yes	original_committed_timestamp=1795246402831553	immediate_commit_timestamp=1795246402831553	transaction_length=403
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246402831553 (2026-11-21 14:33:22.831553 SE Asia Standard Time)
# immediate_commit_timestamp=1795246402831553 (2026-11-21 14:33:22.831553 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246402831553*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 16095
#261121 14:33:22 server id 1  end_log_pos 16176 CRC32 0xf6648864 	Query	thread_id=979	exec_time=0	error_code=0
SET TIMESTAMP=1795246402/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 16176
#261121 14:33:22 server id 1  end_log_pos 16260 CRC32 0xe6d83459 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 16260
#261121 14:33:22 server id 1  end_log_pos 16388 CRC32 0x37f44d84 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=38
###   @2='Uji Tujuan Bayar'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=15000.00
###   @9='081234567890'
###   @10='SeaBank 901234567890 a.n. BEM'
###   @11=1
###   @12=1
# at 16388
#261121 14:33:22 server id 1  end_log_pos 16419 CRC32 0xa1496780 	Xid = 4345
COMMIT/*!*/;
# at 16419
#261121 14:33:22 server id 1  end_log_pos 16498 CRC32 0x9476070c 	Anonymous_GTID	last_committed=31	sequence_number=32	rbr_only=yes	original_committed_timestamp=1795246402846594	immediate_commit_timestamp=1795246402846594	transaction_length=373
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246402846594 (2026-11-21 14:33:22.846594 SE Asia Standard Time)
# immediate_commit_timestamp=1795246402846594 (2026-11-21 14:33:22.846594 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246402846594*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 16498
#261121 14:33:22 server id 1  end_log_pos 16579 CRC32 0x669fd1fe 	Query	thread_id=980	exec_time=0	error_code=0
SET TIMESTAMP=1795246402/*!*/;
BEGIN
/*!*/;
# at 16579
#261121 14:33:22 server id 1  end_log_pos 16663 CRC32 0x9499f2a9 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 16663
#261121 14:33:22 server id 1  end_log_pos 16761 CRC32 0x82bcc394 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=39
###   @2='Uji Tujuan Gratis'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=0.00
###   @9='081234567890'
###   @10=NULL
###   @11=1
###   @12=1
# at 16761
#261121 14:33:22 server id 1  end_log_pos 16792 CRC32 0x9f082044 	Xid = 4349
COMMIT/*!*/;
# at 16792
#261121 14:33:45 server id 1  end_log_pos 16871 CRC32 0x2faab80f 	Anonymous_GTID	last_committed=32	sequence_number=33	rbr_only=yes	original_committed_timestamp=1795246425357509	immediate_commit_timestamp=1795246425357509	transaction_length=465
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246425357509 (2026-11-21 14:33:45.357509 SE Asia Standard Time)
# immediate_commit_timestamp=1795246425357509 (2026-11-21 14:33:45.357509 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246425357509*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 16871
#261121 14:33:45 server id 1  end_log_pos 16952 CRC32 0x08cb5624 	Query	thread_id=981	exec_time=0	error_code=0
SET TIMESTAMP=1795246425/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 16952
#261121 14:33:45 server id 1  end_log_pos 17036 CRC32 0x1f0aca83 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 17036
#261121 14:33:45 server id 1  end_log_pos 17226 CRC32 0x2b783900 	Delete_rows: table id 113 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=38
###   @2='Uji Tujuan Bayar'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=15000.00
###   @9='081234567890'
###   @10='SeaBank 901234567890 a.n. BEM'
###   @11=1
###   @12=1
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=39
###   @2='Uji Tujuan Gratis'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=0.00
###   @9='081234567890'
###   @10=NULL
###   @11=1
###   @12=1
# at 17226
#261121 14:33:45 server id 1  end_log_pos 17257 CRC32 0x2a967273 	Xid = 4353
COMMIT/*!*/;
# at 17257
#261121 14:34:14 server id 1  end_log_pos 17336 CRC32 0xdf7fa61d 	Anonymous_GTID	last_committed=33	sequence_number=34	rbr_only=yes	original_committed_timestamp=1795246454806269	immediate_commit_timestamp=1795246454806269	transaction_length=403
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246454806269 (2026-11-21 14:34:14.806269 SE Asia Standard Time)
# immediate_commit_timestamp=1795246454806269 (2026-11-21 14:34:14.806269 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246454806269*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17336
#261121 14:34:14 server id 1  end_log_pos 17417 CRC32 0xfc195413 	Query	thread_id=984	exec_time=0	error_code=0
SET TIMESTAMP=1795246454/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=45,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 17417
#261121 14:34:14 server id 1  end_log_pos 17501 CRC32 0x83e554ac 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 17501
#261121 14:34:14 server id 1  end_log_pos 17629 CRC32 0x16781b18 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=40
###   @2='Uji Tujuan Bayar'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=15000.00
###   @9='081234567890'
###   @10='SeaBank 901234567890 a.n. BEM'
###   @11=1
###   @12=1
# at 17629
#261121 14:34:14 server id 1  end_log_pos 17660 CRC32 0x0bf913a6 	Xid = 4363
COMMIT/*!*/;
# at 17660
#261121 14:34:14 server id 1  end_log_pos 17739 CRC32 0x05b68f0c 	Anonymous_GTID	last_committed=34	sequence_number=35	rbr_only=yes	original_committed_timestamp=1795246454825936	immediate_commit_timestamp=1795246454825936	transaction_length=373
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246454825936 (2026-11-21 14:34:14.825936 SE Asia Standard Time)
# immediate_commit_timestamp=1795246454825936 (2026-11-21 14:34:14.825936 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246454825936*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17739
#261121 14:34:14 server id 1  end_log_pos 17820 CRC32 0x8e29e12d 	Query	thread_id=985	exec_time=0	error_code=0
SET TIMESTAMP=1795246454/*!*/;
BEGIN
/*!*/;
# at 17820
#261121 14:34:14 server id 1  end_log_pos 17904 CRC32 0xce8b337a 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 17904
#261121 14:34:14 server id 1  end_log_pos 18002 CRC32 0xd1394301 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=41
###   @2='Uji Tujuan Gratis'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=0.00
###   @9='081234567890'
###   @10=NULL
###   @11=1
###   @12=1
# at 18002
#261121 14:34:14 server id 1  end_log_pos 18033 CRC32 0xdb6637ae 	Xid = 4367
COMMIT/*!*/;
# at 18033
#261121 14:34:14 server id 1  end_log_pos 18112 CRC32 0x71142fa9 	Anonymous_GTID	last_committed=35	sequence_number=36	rbr_only=yes	original_committed_timestamp=1795246454849152	immediate_commit_timestamp=1795246454849152	transaction_length=373
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246454849152 (2026-11-21 14:34:14.849152 SE Asia Standard Time)
# immediate_commit_timestamp=1795246454849152 (2026-11-21 14:34:14.849152 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246454849152*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18112
#261121 14:34:14 server id 1  end_log_pos 18193 CRC32 0xee6576f1 	Query	thread_id=987	exec_time=0	error_code=0
SET TIMESTAMP=1795246454/*!*/;
BEGIN
/*!*/;
# at 18193
#261121 14:34:14 server id 1  end_log_pos 18277 CRC32 0xf8e22bdd 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 18277
#261121 14:34:14 server id 1  end_log_pos 18375 CRC32 0xf0aba7c1 	Delete_rows: table id 113 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=41
###   @2='Uji Tujuan Gratis'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=0.00
###   @9='081234567890'
###   @10=NULL
###   @11=1
###   @12=1
# at 18375
#261121 14:34:14 server id 1  end_log_pos 18406 CRC32 0x29a2bdfb 	Xid = 4375
COMMIT/*!*/;
# at 18406
#261121 14:34:14 server id 1  end_log_pos 18485 CRC32 0x3189171a 	Anonymous_GTID	last_committed=36	sequence_number=37	rbr_only=yes	original_committed_timestamp=1795246454871390	immediate_commit_timestamp=1795246454871390	transaction_length=403
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795246454871390 (2026-11-21 14:34:14.871390 SE Asia Standard Time)
# immediate_commit_timestamp=1795246454871390 (2026-11-21 14:34:14.871390 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795246454871390*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18485
#261121 14:34:14 server id 1  end_log_pos 18566 CRC32 0xec7f9d25 	Query	thread_id=988	exec_time=0	error_code=0
SET TIMESTAMP=1795246454/*!*/;
BEGIN
/*!*/;
# at 18566
#261121 14:34:14 server id 1  end_log_pos 18650 CRC32 0x8087600f 	Table_map: `db_lomba`.`kegiatan` mapped to number 113
# at 18650
#261121 14:34:14 server id 1  end_log_pos 18778 CRC32 0x1580c82c 	Delete_rows: table id 113 flags: STMT_END_F
### DELETE FROM `db_lomba`.`kegiatan`
### WHERE
###   @1=40
###   @2='Uji Tujuan Bayar'
###   @3=NULL
###   @4='2026:12:01'
###   @5='2026:12:02'
###   @6=NULL
###   @7=10
###   @8=15000.00
###   @9='081234567890'
###   @10='SeaBank 901234567890 a.n. BEM'
###   @11=1
###   @12=1
# at 18778
#261121 14:34:14 server id 1  end_log_pos 18809 CRC32 0x37bec37c 	Xid = 4379
COMMIT/*!*/;
# at 18809
#261121 15:03:07 server id 1  end_log_pos 18888 CRC32 0x91310526 	Anonymous_GTID	last_committed=37	sequence_number=38	rbr_only=yes	original_committed_timestamp=1795248187607510	immediate_commit_timestamp=1795248187607510	transaction_length=339
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795248187607510 (2026-11-21 15:03:07.607510 SE Asia Standard Time)
# immediate_commit_timestamp=1795248187607510 (2026-11-21 15:03:07.607510 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795248187607510*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18888
#261121 15:03:07 server id 1  end_log_pos 18969 CRC32 0x0ccd50dc 	Query	thread_id=1072	exec_time=0	error_code=0
SET TIMESTAMP=1795248187/*!*/;
SET @@session.foreign_key_checks=0/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 18969
#261121 15:03:07 server id 1  end_log_pos 19044 CRC32 0x0f65601b 	Table_map: `db_lomba`.`peserta` mapped to number 95
# at 19044
#261121 15:03:07 server id 1  end_log_pos 19117 CRC32 0x1310b729 	Delete_rows: table id 95 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=7
###   @2='fajril'
###   @3='defcedcec'
###   @4='deffcs'
###   @5='frfwew'
###   @6=NULL
# at 19117
#261121 15:03:07 server id 1  end_log_pos 19148 CRC32 0x85037095 	Xid = 5187
COMMIT/*!*/;
# at 19148
#261121 15:03:07 server id 1  end_log_pos 19227 CRC32 0xc00c96b8 	Anonymous_GTID	last_committed=38	sequence_number=39	rbr_only=yes	original_committed_timestamp=1795248187611140	immediate_commit_timestamp=1795248187611140	transaction_length=333
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795248187611140 (2026-11-21 15:03:07.611140 SE Asia Standard Time)
# immediate_commit_timestamp=1795248187611140 (2026-11-21 15:03:07.611140 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795248187611140*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19227
#261121 15:03:07 server id 1  end_log_pos 19308 CRC32 0xefe16bd3 	Query	thread_id=1072	exec_time=0	error_code=0
SET TIMESTAMP=1795248187/*!*/;
BEGIN
/*!*/;
# at 19308
#261121 15:03:07 server id 1  end_log_pos 19383 CRC32 0xb5af93d7 	Table_map: `db_lomba`.`peserta` mapped to number 95
# at 19383
#261121 15:03:07 server id 1  end_log_pos 19450 CRC32 0xd403b1ff 	Delete_rows: table id 95 flags: STMT_END_F
### DELETE FROM `db_lomba`.`peserta`
### WHERE
###   @1=49
###   @2='raka'
###   @3='1234567'
###   @4='Informatika'
###   @5=NULL
###   @6=NULL
# at 19450
#261121 15:03:07 server id 1  end_log_pos 19481 CRC32 0xc352ecdd 	Xid = 5189
COMMIT/*!*/;
# at 19481
#261121 16:14:13 server id 1  end_log_pos 19560 CRC32 0x39314ba7 	Anonymous_GTID	last_committed=39	sequence_number=40	rbr_only=yes	original_committed_timestamp=1795252453472056	immediate_commit_timestamp=1795252453472056	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795252453472056 (2026-11-21 16:14:13.472056 SE Asia Standard Time)
# immediate_commit_timestamp=1795252453472056 (2026-11-21 16:14:13.472056 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795252453472056*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19560
#261121 16:14:13 server id 1  end_log_pos 19657 CRC32 0x726c9b45 	Query	thread_id=1079	exec_time=0	error_code=0
SET TIMESTAMP=1795252453/*!*/;
SET @@session.foreign_key_checks=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 19657
#261121 16:14:13 server id 1  end_log_pos 19737 CRC32 0xae6d84c7 	Table_map: `db_stack_underflow`.`revoked_tokens` mapped to number 123
# at 19737
#261121 16:14:13 server id 1  end_log_pos 19848 CRC32 0x8adcb7ad 	Write_rows: table id 123 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`revoked_tokens`
### SET
###   @1='327451a9b97a183f8c9c52abe2b9b7b03eb2b21943b4fc26ae0ab9cd631be582'
###   @2='2026-11-21 17:25:21'
###   @3=1795252453
# at 19848
#261121 16:14:13 server id 1  end_log_pos 19879 CRC32 0x9eb7ccec 	Xid = 5290
COMMIT/*!*/;
# at 19879
#261121 16:16:51 server id 1  end_log_pos 19958 CRC32 0xb3be8f1b 	Anonymous_GTID	last_committed=40	sequence_number=41	rbr_only=yes	original_committed_timestamp=1795252611016394	immediate_commit_timestamp=1795252611016394	transaction_length=844
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795252611016394 (2026-11-21 16:16:51.016394 SE Asia Standard Time)
# immediate_commit_timestamp=1795252611016394 (2026-11-21 16:16:51.016394 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795252611016394*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19958
#261121 16:16:51 server id 1  end_log_pos 20056 CRC32 0xe5f0bae2 	Query	thread_id=1122	exec_time=0	error_code=0
SET TIMESTAMP=1795252611/*!*/;
BEGIN
/*!*/;
# at 20056
#261121 16:16:51 server id 1  end_log_pos 20149 CRC32 0x394e1ed3 	Table_map: `db_stack_underflow`.`profiles` mapped to number 119
# at 20149
#261121 16:16:51 server id 1  end_log_pos 20692 CRC32 0x1ff20ebe 	Update_rows: table id 119 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`profiles`
### WHERE
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4='aku hidup'
###   @5='aku suka makan nasi\nbagaimna\nsuaguigs\n'
###   @6='https://lh3.googleusercontent.com/a/ACg8ocLnS7vrO8hJ_WiBTD3fbeAVsEPTF0Czr8VC2tLJ6oWo-vuv-A=s96-c'
###   @7=''
###   @8='light'
###   @9='2026-11-10 21:13:56'
### SET
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4='aku hidup'
###   @5='aku suka makan nasi\nbagaimna\nsuaguigs\n'
###   @6='https://lh3.googleusercontent.com/a/ACg8ocLnS7vrO8hJ_WiBTD3fbeAVsEPTF0Czr8VC2tLJ6oWo-vuv-A=s96-c'
###   @7=''
###   @8='dark'
###   @9='2026-11-10 21:13:56'
# at 20692
#261121 16:16:51 server id 1  end_log_pos 20723 CRC32 0xcfb5b24d 	Xid = 5896
COMMIT/*!*/;
# at 20723
#261121 16:21:38 server id 1  end_log_pos 20802 CRC32 0xbd37579d 	Anonymous_GTID	last_committed=41	sequence_number=42	rbr_only=yes	original_committed_timestamp=1795252898501670	immediate_commit_timestamp=1795252898501670	transaction_length=1498
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795252898501670 (2026-11-21 16:21:38.501670 SE Asia Standard Time)
# immediate_commit_timestamp=1795252898501670 (2026-11-21 16:21:38.501670 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795252898501670*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 20802
#261121 16:21:38 server id 1  end_log_pos 20900 CRC32 0x6afa180b 	Query	thread_id=1146	exec_time=0	error_code=0
SET TIMESTAMP=1795252898/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 20900
#261121 16:21:38 server id 1  end_log_pos 20990 CRC32 0x5cd5a415 	Table_map: `db_stack_underflow`.`dm_messages` mapped to number 130
# at 20990
#261121 16:21:38 server id 1  end_log_pos 22020 CRC32 0xbc2a3616 	Update_rows: table id 130 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`dm_messages`
### WHERE
###   @1='0e4a37bd-7e24-4e4b-b830-8d39596dd21c'
###   @2='603533ef-a536-40f3-93ba-b72934be6820'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='yoooooooooo'
###   @5=NULL
###   @6=1
###   @7=1795186971
### SET
###   @1='0e4a37bd-7e24-4e4b-b830-8d39596dd21c'
###   @2='7fb42818-3298-43e9-bb5a-ed7108703b65'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='yoooooooooo'
###   @5=NULL
###   @6=1
###   @7=1795186971
### UPDATE `db_stack_underflow`.`dm_messages`
### WHERE
###   @1='1fa96f6c-63ba-48db-bc14-82f1784fa10d'
###   @2='603533ef-a536-40f3-93ba-b72934be6820'
###   @3='d6e87286-6d5a-41a8-9992-92ec1d31b4c9'
###   @4='y'
###   @5=NULL
###   @6=1
###   @7=1795186930
### SET
###   @1='1fa96f6c-63ba-48db-bc14-82f1784fa10d'
###   @2='7fb42818-3298-43e9-bb5a-ed7108703b65'
###   @3='d6e87286-6d5a-41a8-9992-92ec1d31b4c9'
###   @4='y'
###   @5=NULL
###   @6=1
###   @7=1795186930
### UPDATE `db_stack_underflow`.`dm_messages`
### WHERE
###   @1='58d0fc26-33a8-49e0-bb79-11bc44ac8770'
###   @2='603533ef-a536-40f3-93ba-b72934be6820'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='jutek'
###   @5=NULL
###   @6=1
###   @7=1795186934
### SET
###   @1='58d0fc26-33a8-49e0-bb79-11bc44ac8770'
###   @2='7fb42818-3298-43e9-bb5a-ed7108703b65'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='jutek'
###   @5=NULL
###   @6=1
###   @7=1795186934
### UPDATE `db_stack_underflow`.`dm_messages`
### WHERE
###   @1='9766d50b-7022-46e8-9f41-c5f09fa1ea90'
###   @2='603533ef-a536-40f3-93ba-b72934be6820'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='halo'
###   @5=NULL
###   @6=1
###   @7=1795186923
### SET
###   @1='9766d50b-7022-46e8-9f41-c5f09fa1ea90'
###   @2='7fb42818-3298-43e9-bb5a-ed7108703b65'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4='halo'
###   @5=NULL
###   @6=1
###   @7=1795186923
# at 22020
#261121 16:21:38 server id 1  end_log_pos 22108 CRC32 0x30af5424 	Table_map: `db_stack_underflow`.`dm_conversations` mapped to number 131
# at 22108
#261121 16:21:38 server id 1  end_log_pos 22190 CRC32 0xbaaa552d 	Delete_rows: table id 131 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`dm_conversations`
### WHERE
###   @1='603533ef-a536-40f3-93ba-b72934be6820'
###   @2=NULL
###   @3=1
###   @4=1795186918
###   @5=1795186971
# at 22190
#261121 16:21:38 server id 1  end_log_pos 22221 CRC32 0xccedbe6c 	Xid = 6150
COMMIT/*!*/;
# at 22221
#261121 16:28:14 server id 1  end_log_pos 22300 CRC32 0x4739e5f4 	Anonymous_GTID	last_committed=42	sequence_number=43	rbr_only=yes	original_committed_timestamp=1795253294152522	immediate_commit_timestamp=1795253294152522	transaction_length=374
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795253294152522 (2026-11-21 16:28:14.152522 SE Asia Standard Time)
# immediate_commit_timestamp=1795253294152522 (2026-11-21 16:28:14.152522 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795253294152522*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22300
#261121 16:28:14 server id 1  end_log_pos 22397 CRC32 0xe82e439a 	Query	thread_id=1201	exec_time=0	error_code=0
SET TIMESTAMP=1795253294/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 22397
#261121 16:28:14 server id 1  end_log_pos 22478 CRC32 0xb1395cfb 	Table_map: `db_stack_underflow`.`upload_grants` mapped to number 142
# at 22478
#261121 16:28:14 server id 1  end_log_pos 22564 CRC32 0x727f4579 	Write_rows: table id 142 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`upload_grants`
### SET
###   @1=87
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='2026-11-21 16:28:14'
# at 22564
#261121 16:28:14 server id 1  end_log_pos 22595 CRC32 0x97c80793 	Xid = 7183
COMMIT/*!*/;
# at 22595
#261121 16:28:15 server id 1  end_log_pos 22674 CRC32 0xf284794a 	Anonymous_GTID	last_committed=43	sequence_number=44	rbr_only=yes	original_committed_timestamp=1795253295998338	immediate_commit_timestamp=1795253295998338	transaction_length=873
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1795253295998338 (2026-11-21 16:28:15.998338 SE Asia Standard Time)
# immediate_commit_timestamp=1795253295998338 (2026-11-21 16:28:15.998338 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795253295998338*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22674
#261121 16:28:15 server id 1  end_log_pos 22772 CRC32 0x2ad1d4c8 	Query	thread_id=1202	exec_time=0	error_code=0
SET TIMESTAMP=1795253295/*!*/;
BEGIN
/*!*/;
# at 22772
#261121 16:28:15 server id 1  end_log_pos 22865 CRC32 0xdb24ba9b 	Table_map: `db_stack_underflow`.`profiles` mapped to number 119
# at 22865
#261121 16:28:15 server id 1  end_log_pos 23437 CRC32 0x3ebc9946 	Update_rows: table id 119 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`profiles`
### WHERE
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4='aku hidup'
###   @5='aku suka makan nasi\nbagaimna\nsuaguigs\n'
###   @6='https://lh3.googleusercontent.com/a/ACg8ocLnS7vrO8hJ_WiBTD3fbeAVsEPTF0Czr8VC2tLJ6oWo-vuv-A=s96-c'
###   @7=''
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
###   @8='dark'
###   @9='2026-11-10 21:13:56'
# at 23437
#261121 16:28:15 server id 1  end_log_pos 23468 CRC32 0xada59594 	Xid = 7198
COMMIT/*!*/;
# at 23468
#261121 17:22:18 server id 1  end_log_pos 23545 CRC32 0x0ea952dd 	Anonymous_GTID	last_committed=44	sequence_number=45	rbr_only=no	original_committed_timestamp=1795256538388676	immediate_commit_timestamp=1795256538388676	transaction_length=214
# original_commit_timestamp=1795256538388676 (2026-11-21 17:22:18.388676 SE Asia Standard Time)
# immediate_commit_timestamp=1795256538388676 (2026-11-21 17:22:18.388676 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1795256538388676*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23545
#261121 17:22:18 server id 1  end_log_pos 23682 CRC32 0x2eaaa627 	Query	thread_id=1365	exec_time=0	error_code=0	Xid = 9804
use `fict`/*!*/;
SET TIMESTAMP=1795256538/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE users ADD INDEX idx_users_nama (nama)
/*!*/;
# at 23682
#261121 18:26:42 server id 1  end_log_pos 23705 CRC32 0x19c29f7e 	Stop
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
