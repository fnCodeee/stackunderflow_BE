# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261114 16:09:05 server id 1  end_log_pos 126 CRC32 0x11f2111b 	Start: binlog v 4, server v 8.0.30 created 261114 16:09:05 at startup
ROLLBACK/*!*/;
# at 126
#261114 16:09:05 server id 1  end_log_pos 157 CRC32 0xdaf49305 	Previous-GTIDs
# [empty]
# at 157
#261114 16:16:04 server id 1  end_log_pos 236 CRC32 0xae92186c 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=yes	original_committed_timestamp=1794647764346596	immediate_commit_timestamp=1794647764346596	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794647764346596 (2026-11-14 16:16:04.346596 SE Asia Standard Time)
# immediate_commit_timestamp=1794647764346596 (2026-11-14 16:16:04.346596 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794647764346596*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 236
#261114 16:16:04 server id 1  end_log_pos 325 CRC32 0xd2c7d067 	Query	thread_id=170	exec_time=0	error_code=0
SET TIMESTAMP=1794647764/*!*/;
SET @@session.pseudo_thread_id=170/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
BEGIN
/*!*/;
# at 325
#261114 16:16:04 server id 1  end_log_pos 405 CRC32 0x634d7b23 	Table_map: `db_stack_underflow`.`post_views` mapped to number 128
# at 405
#261114 16:16:04 server id 1  end_log_pos 556 CRC32 0x727c9b78 	Write_rows: table id 128 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='045e03f6-e00c-11f1-a5eb-00155d5ec5f8'
###   @2='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794647764
# at 556
#261114 16:16:04 server id 1  end_log_pos 587 CRC32 0x67635fcc 	Xid = 2376
COMMIT/*!*/;
# at 587
#261114 16:16:04 server id 1  end_log_pos 666 CRC32 0x321f8501 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=yes	original_committed_timestamp=1794647764361252	immediate_commit_timestamp=1794647764361252	transaction_length=546
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794647764361252 (2026-11-14 16:16:04.361252 SE Asia Standard Time)
# immediate_commit_timestamp=1794647764361252 (2026-11-14 16:16:04.361252 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794647764361252*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 666
#261114 16:16:04 server id 1  end_log_pos 766 CRC32 0x5c90f2c6 	Query	thread_id=170	exec_time=0	error_code=0
SET TIMESTAMP=1794647764/*!*/;
BEGIN
/*!*/;
# at 766
#261114 16:16:04 server id 1  end_log_pos 872 CRC32 0x7013f31d 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 110
# at 872
#261114 16:16:04 server id 1  end_log_pos 1102 CRC32 0xc84765d5 	Update_rows: table id 110 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='test'
###   @4=2
###   @5=NULL
###   @6=3
###   @7=1794398300
###   @8=1794571795
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
### SET
###   @1='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='test'
###   @4=2
###   @5=NULL
###   @6=4
###   @7=1794398300
###   @8=1794647764
###   @9=NULL
###   @10=1
###   @11=NULL
###   @12=NULL
###   @13=NULL
# at 1102
#261114 16:16:04 server id 1  end_log_pos 1133 CRC32 0x7cafb49c 	Xid = 2379
COMMIT/*!*/;
# at 1133
#261114 16:20:08 server id 1  end_log_pos 1212 CRC32 0xf219a5f4 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=yes	original_committed_timestamp=1794648008124231	immediate_commit_timestamp=1794648008124231	transaction_length=472
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648008124231 (2026-11-14 16:20:08.124231 SE Asia Standard Time)
# immediate_commit_timestamp=1794648008124231 (2026-11-14 16:20:08.124231 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648008124231*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1212
#261114 16:20:08 server id 1  end_log_pos 1303 CRC32 0x79404d1f 	Query	thread_id=298	exec_time=0	error_code=0
SET TIMESTAMP=1794648008/*!*/;
BEGIN
/*!*/;
# at 1303
#261114 16:20:08 server id 1  end_log_pos 1398 CRC32 0x530ad1b9 	Table_map: `db_stack_underflow`.`comments` mapped to number 109
# at 1398
#261114 16:20:08 server id 1  end_log_pos 1574 CRC32 0xe8bc6d6e 	Write_rows: table id 109 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='2b3ca481-da5b-4ceb-b543-aa56251fe11f'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @4='CDP scroll probe'
###   @5=1794648008
###   @6=1794648008
###   @7=NULL
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
# at 1574
#261114 16:20:08 server id 1  end_log_pos 1605 CRC32 0x0ba553ae 	Xid = 4223
COMMIT/*!*/;
# at 1605
#261114 16:20:08 server id 1  end_log_pos 1684 CRC32 0xa77cb7fb 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=yes	original_committed_timestamp=1794648008142952	immediate_commit_timestamp=1794648008142952	transaction_length=535
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648008142952 (2026-11-14 16:20:08.142952 SE Asia Standard Time)
# immediate_commit_timestamp=1794648008142952 (2026-11-14 16:20:08.142952 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648008142952*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1684
#261114 16:20:08 server id 1  end_log_pos 1773 CRC32 0xef271cb4 	Query	thread_id=298	exec_time=0	error_code=0
SET TIMESTAMP=1794648008/*!*/;
BEGIN
/*!*/;
# at 1773
#261114 16:20:08 server id 1  end_log_pos 1873 CRC32 0x7a93143b 	Table_map: `db_stack_underflow`.`notifications` mapped to number 108
# at 1873
#261114 16:20:08 server id 1  end_log_pos 2109 CRC32 0x7256d3cf 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='e7c9b2e5-aa15-4af5-b162-f5bb0846cc6c'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment'
###   @7='2b3ca481-da5b-4ceb-b543-aa56251fe11f'
###   @8=0
###   @9=1794648008
# at 2109
#261114 16:20:08 server id 1  end_log_pos 2140 CRC32 0xcc098161 	Xid = 4232
COMMIT/*!*/;
# at 2140
#261114 16:22:31 server id 1  end_log_pos 2219 CRC32 0x70a45554 	Anonymous_GTID	last_committed=4	sequence_number=5	rbr_only=yes	original_committed_timestamp=1794648151671785	immediate_commit_timestamp=1794648151671785	transaction_length=472
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648151671785 (2026-11-14 16:22:31.671785 SE Asia Standard Time)
# immediate_commit_timestamp=1794648151671785 (2026-11-14 16:22:31.671785 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648151671785*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2219
#261114 16:22:31 server id 1  end_log_pos 2310 CRC32 0x843fdbbc 	Query	thread_id=345	exec_time=0	error_code=0
SET TIMESTAMP=1794648151/*!*/;
BEGIN
/*!*/;
# at 2310
#261114 16:22:31 server id 1  end_log_pos 2405 CRC32 0x5a68c2d7 	Table_map: `db_stack_underflow`.`comments` mapped to number 109
# at 2405
#261114 16:22:31 server id 1  end_log_pos 2581 CRC32 0x217f4ac2 	Write_rows: table id 109 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='7cc0f63f-0d78-4ca8-8d2b-0b56c8a66741'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @4='CDP scroll probe'
###   @5=1794648151
###   @6=1794648151
###   @7=NULL
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
# at 2581
#261114 16:22:31 server id 1  end_log_pos 2612 CRC32 0x9fe28d61 	Xid = 4977
COMMIT/*!*/;
# at 2612
#261114 16:22:31 server id 1  end_log_pos 2691 CRC32 0x1ed5ddc6 	Anonymous_GTID	last_committed=5	sequence_number=6	rbr_only=yes	original_committed_timestamp=1794648151681258	immediate_commit_timestamp=1794648151681258	transaction_length=535
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648151681258 (2026-11-14 16:22:31.681258 SE Asia Standard Time)
# immediate_commit_timestamp=1794648151681258 (2026-11-14 16:22:31.681258 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648151681258*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2691
#261114 16:22:31 server id 1  end_log_pos 2780 CRC32 0x2ca95979 	Query	thread_id=345	exec_time=0	error_code=0
SET TIMESTAMP=1794648151/*!*/;
BEGIN
/*!*/;
# at 2780
#261114 16:22:31 server id 1  end_log_pos 2880 CRC32 0x8853289d 	Table_map: `db_stack_underflow`.`notifications` mapped to number 108
# at 2880
#261114 16:22:31 server id 1  end_log_pos 3116 CRC32 0xdf614727 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='2f49aec2-3e36-43ba-99b1-8fec2e6c2795'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment'
###   @7='7cc0f63f-0d78-4ca8-8d2b-0b56c8a66741'
###   @8=0
###   @9=1794648151
# at 3116
#261114 16:22:31 server id 1  end_log_pos 3147 CRC32 0xde964959 	Xid = 4986
COMMIT/*!*/;
# at 3147
#261114 16:22:44 server id 1  end_log_pos 3226 CRC32 0xf14440c7 	Anonymous_GTID	last_committed=6	sequence_number=7	rbr_only=yes	original_committed_timestamp=1794648164554436	immediate_commit_timestamp=1794648164554436	transaction_length=635
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648164554436 (2026-11-14 16:22:44.554436 SE Asia Standard Time)
# immediate_commit_timestamp=1794648164554436 (2026-11-14 16:22:44.554436 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648164554436*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3226
#261114 16:22:44 server id 1  end_log_pos 3334 CRC32 0x6e1ebe6a 	Query	thread_id=354	exec_time=0	error_code=0
SET TIMESTAMP=1794648164/*!*/;
SET @@session.time_zone='SYSTEM'/*!*/;
BEGIN
/*!*/;
# at 3334
#261114 16:22:44 server id 1  end_log_pos 3429 CRC32 0x7f4a8d2e 	Table_map: `db_stack_underflow`.`comments` mapped to number 109
# at 3429
#261114 16:22:44 server id 1  end_log_pos 3751 CRC32 0xaff34147 	Update_rows: table id 109 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='7cc0f63f-0d78-4ca8-8d2b-0b56c8a66741'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @4='CDP scroll probe'
###   @5=1794648151
###   @6=1794648151
###   @7=NULL
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
### SET
###   @1='7cc0f63f-0d78-4ca8-8d2b-0b56c8a66741'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @4='CDP scroll probe'
###   @5=1794648151
###   @6=1794648164
###   @7=1794648164
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
# at 3751
#261114 16:22:44 server id 1  end_log_pos 3782 CRC32 0x86e623c6 	Xid = 5151
COMMIT/*!*/;
# at 3782
#261114 16:22:44 server id 1  end_log_pos 3861 CRC32 0xd08b86d6 	Anonymous_GTID	last_committed=7	sequence_number=8	rbr_only=yes	original_committed_timestamp=1794648164559500	immediate_commit_timestamp=1794648164559500	transaction_length=535
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648164559500 (2026-11-14 16:22:44.559500 SE Asia Standard Time)
# immediate_commit_timestamp=1794648164559500 (2026-11-14 16:22:44.559500 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648164559500*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3861
#261114 16:22:44 server id 1  end_log_pos 3950 CRC32 0x004679cf 	Query	thread_id=354	exec_time=0	error_code=0
SET TIMESTAMP=1794648164/*!*/;
BEGIN
/*!*/;
# at 3950
#261114 16:22:44 server id 1  end_log_pos 4050 CRC32 0x3f30852d 	Table_map: `db_stack_underflow`.`notifications` mapped to number 108
# at 4050
#261114 16:22:44 server id 1  end_log_pos 4286 CRC32 0xf62a03a5 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='2f49aec2-3e36-43ba-99b1-8fec2e6c2795'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment'
###   @7='7cc0f63f-0d78-4ca8-8d2b-0b56c8a66741'
###   @8=0
###   @9=1794648151
# at 4286
#261114 16:22:44 server id 1  end_log_pos 4317 CRC32 0xff45c881 	Xid = 5154
COMMIT/*!*/;
# at 4317
#261114 16:22:44 server id 1  end_log_pos 4396 CRC32 0x41e9773b 	Anonymous_GTID	last_committed=8	sequence_number=9	rbr_only=yes	original_committed_timestamp=1794648164677239	immediate_commit_timestamp=1794648164677239	transaction_length=635
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648164677239 (2026-11-14 16:22:44.677239 SE Asia Standard Time)
# immediate_commit_timestamp=1794648164677239 (2026-11-14 16:22:44.677239 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648164677239*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4396
#261114 16:22:44 server id 1  end_log_pos 4504 CRC32 0xb6ebfd6f 	Query	thread_id=355	exec_time=0	error_code=0
SET TIMESTAMP=1794648164/*!*/;
BEGIN
/*!*/;
# at 4504
#261114 16:22:44 server id 1  end_log_pos 4599 CRC32 0x453c00a5 	Table_map: `db_stack_underflow`.`comments` mapped to number 109
# at 4599
#261114 16:22:44 server id 1  end_log_pos 4921 CRC32 0xb75e9c6e 	Update_rows: table id 109 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='2b3ca481-da5b-4ceb-b543-aa56251fe11f'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @4='CDP scroll probe'
###   @5=1794648008
###   @6=1794648008
###   @7=NULL
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
### SET
###   @1='2b3ca481-da5b-4ceb-b543-aa56251fe11f'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='42bc9b12-3a96-47b7-af71-48189d504ad1'
###   @4='CDP scroll probe'
###   @5=1794648008
###   @6=1794648164
###   @7=1794648164
###   @8=1
###   @9=NULL
###   @10=NULL
###   @11=NULL
# at 4921
#261114 16:22:44 server id 1  end_log_pos 4952 CRC32 0x648e08bd 	Xid = 5177
COMMIT/*!*/;
# at 4952
#261114 16:22:44 server id 1  end_log_pos 5031 CRC32 0x66bb1c18 	Anonymous_GTID	last_committed=9	sequence_number=10	rbr_only=yes	original_committed_timestamp=1794648164679093	immediate_commit_timestamp=1794648164679093	transaction_length=535
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794648164679093 (2026-11-14 16:22:44.679093 SE Asia Standard Time)
# immediate_commit_timestamp=1794648164679093 (2026-11-14 16:22:44.679093 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794648164679093*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5031
#261114 16:22:44 server id 1  end_log_pos 5120 CRC32 0x5a05af5c 	Query	thread_id=355	exec_time=0	error_code=0
SET TIMESTAMP=1794648164/*!*/;
BEGIN
/*!*/;
# at 5120
#261114 16:22:44 server id 1  end_log_pos 5220 CRC32 0x5653c0f3 	Table_map: `db_stack_underflow`.`notifications` mapped to number 108
# at 5220
#261114 16:22:44 server id 1  end_log_pos 5456 CRC32 0xa36af7d7 	Delete_rows: table id 108 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='e7c9b2e5-aa15-4af5-b162-f5bb0846cc6c'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment'
###   @7='2b3ca481-da5b-4ceb-b543-aa56251fe11f'
###   @8=0
###   @9=1794648008
# at 5456
#261114 16:22:44 server id 1  end_log_pos 5487 CRC32 0x42903770 	Xid = 5180
COMMIT/*!*/;
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
