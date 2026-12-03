# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261031 16:24:57 server id 1  end_log_pos 126 CRC32 0xef524368 	Start: binlog v 4, server v 8.0.30 created 261031 16:24:57 at startup
ROLLBACK/*!*/;
# at 126
#261031 16:24:57 server id 1  end_log_pos 157 CRC32 0x97f43546 	Previous-GTIDs
# [empty]
# at 157
#261031 16:38:09 server id 1  end_log_pos 236 CRC32 0x35dea0bc 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=no	original_committed_timestamp=1793439489248207	immediate_commit_timestamp=1793439489248207	transaction_length=402
# original_commit_timestamp=1793439489248207 (2026-10-31 16:38:09.248207 SE Asia Standard Time)
# immediate_commit_timestamp=1793439489248207 (2026-10-31 16:38:09.248207 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1793439489248207*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 236
#261031 16:38:09 server id 1  end_log_pos 559 CRC32 0x6c66e720 	Query	thread_id=40	exec_time=0	error_code=0	Xid = 290
use `fict`/*!*/;
SET TIMESTAMP=1793439489/*!*/;
SET @@session.pseudo_thread_id=40/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=45,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE `fict`.`dosen` (`id_dosen` INT NOT NULL AUTO_INCREMENT , `NIP_dosen` INT NOT NULL , `nama_dosen` VARCHAR(100) NOT NULL , `email_dosen` VARCHAR(100) NOT NULL , PRIMARY KEY (`id_dosen`), UNIQUE (`NIP_dosen`)) ENGINE = InnoDB
/*!*/;
# at 559
#261031 16:50:26 server id 1  end_log_pos 638 CRC32 0x693748d2 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=no	original_committed_timestamp=1793440226340088	immediate_commit_timestamp=1793440226340088	transaction_length=670
# original_commit_timestamp=1793440226340088 (2026-10-31 16:50:26.340088 SE Asia Standard Time)
# immediate_commit_timestamp=1793440226340088 (2026-10-31 16:50:26.340088 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1793440226340088*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 638
#261031 16:50:26 server id 1  end_log_pos 1229 CRC32 0x6890130f 	Query	thread_id=96	exec_time=0	error_code=0	Xid = 751
SET TIMESTAMP=1793440226/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE `tugas` (
  `id_tugas` INT NOT NULL AUTO_INCREMENT,
  `id_dosen` INT NOT NULL,
  `judul_tugas` VARCHAR(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `deskripsi` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `deadline` DATETIME DEFAULT NULL,
  PRIMARY KEY (`id_tugas`),
  KEY `fk_tugas_dosen` (`id_dosen`),
  CONSTRAINT `fk_tugas_dosen` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
/*!*/;
# at 1229
#261031 16:56:35 server id 1  end_log_pos 1308 CRC32 0x9f56b5c8 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=yes	original_committed_timestamp=1793440595970672	immediate_commit_timestamp=1793440595970672	transaction_length=859
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1793440595970672 (2026-10-31 16:56:35.970672 SE Asia Standard Time)
# immediate_commit_timestamp=1793440595970672 (2026-10-31 16:56:35.970672 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1793440595970672*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1308
#261031 16:56:35 server id 1  end_log_pos 1385 CRC32 0x3e8d17a3 	Query	thread_id=96	exec_time=0	error_code=0
SET TIMESTAMP=1793440595/*!*/;
BEGIN
/*!*/;
# at 1385
#261031 16:56:35 server id 1  end_log_pos 1448 CRC32 0x4b1ebe0a 	Table_map: `fict`.`dosen` mapped to number 108
# at 1448
#261031 16:56:35 server id 1  end_log_pos 2057 CRC32 0x6d362b98 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `fict`.`dosen`
### SET
###   @1=1
###   @2=1982041533
###   @3='Saryati Purwanigara'
###   @4='saryati.purwanigara.fict@horizon.krw.ac.id'
### INSERT INTO `fict`.`dosen`
### SET
###   @1=2
###   @2=1990112078
###   @3='Ibnu Darma Maulana'
###   @4='ibnu.darma.maulana.fict@horizon.krw.ac.id'
### INSERT INTO `fict`.`dosen`
### SET
###   @1=3
###   @2=1992070845
###   @3='Tresa Agustian'
###   @4='tresa.agustian.fict@horizon.krw.ac.id'
### INSERT INTO `fict`.`dosen`
### SET
###   @1=4
###   @2=1995123012
###   @3='Yessica Fara Desvia'
###   @4='yessica.fara.desvia.fict@horizon.krw.ac.id'
### INSERT INTO `fict`.`dosen`
### SET
###   @1=5
###   @2=1987091167
###   @3='Anwar Hilman'
###   @4='anwar.hilman.fict@horizon.krw.ac.id'
### INSERT INTO `fict`.`dosen`
### SET
###   @1=6
###   @2=1994032591
###   @3='Sandi Salvan Nuraliyudin'
###   @4='sandi.salvan.nuraliyudin.fict@horizon.krw.ac.id'
### INSERT INTO `fict`.`dosen`
### SET
###   @1=7
###   @2=1991080834
###   @3='Bayu Sakti Bahar'
###   @4='bayu.sakti.bahar.fict@horizon.krw.ac.id'
### INSERT INTO `fict`.`dosen`
### SET
###   @1=8
###   @2=1988121956
###   @3='Deden Moch Alfiansyah'
###   @4='deden.moch.alfiansyah.fict@horizon.krw.ac.id'
# at 2057
#261031 16:56:35 server id 1  end_log_pos 2088 CRC32 0x22e5fb58 	Xid = 755
COMMIT/*!*/;
# at 2088
#261031 17:06:51 server id 1  end_log_pos 2167 CRC32 0xa702802c 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=yes	original_committed_timestamp=1793441211320903	immediate_commit_timestamp=1793441211320903	transaction_length=1327
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1793441211320903 (2026-10-31 17:06:51.320903 SE Asia Standard Time)
# immediate_commit_timestamp=1793441211320903 (2026-10-31 17:06:51.320903 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1793441211320903*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2167
#261031 17:06:51 server id 1  end_log_pos 2250 CRC32 0x12e15234 	Query	thread_id=96	exec_time=0	error_code=0
SET TIMESTAMP=1793441211/*!*/;
SET @@session.time_zone='SYSTEM'/*!*/;
BEGIN
/*!*/;
# at 2250
#261031 17:06:51 server id 1  end_log_pos 2314 CRC32 0xd4ce7ec7 	Table_map: `fict`.`tugas` mapped to number 107
# at 2314
#261031 17:06:51 server id 1  end_log_pos 3384 CRC32 0x8d0e129a 	Write_rows: table id 107 flags: STMT_END_F
### INSERT INTO `fict`.`tugas`
### SET
###   @1=1
###   @2=1
###   @3='Essay Writing: Workplace Email'
###   @4='Tulis essay 500 kata tentang etika komunikasi email di tempat kerja.'
###   @5='2026-11-10 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=2
###   @2=1
###   @3='Presentation: Job Interview Simulation'
###   @4='Presentasi simulasi wawancara kerja dalam bahasa Inggris, durasi 10 menit.'
###   @5='2026-11-24 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=3
###   @2=2
###   @3='ERD & LRS: Sistem Akademik'
###   @4='Buat ERD dan LRS untuk sistem informasi akademik kampus.'
###   @5='2026-11-08 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=4
###   @2=2
###   @3='Aplikasi CRUD PHP Native'
###   @4='Buat aplikasi CRUD sederhana dengan PHP native dan MySQL.'
###   @5='2026-11-15 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=5
###   @2=3
###   @3='Latihan Normalisasi Database'
###   @4='Normalisasi tabel yang diberikan hingga bentuk 3NF.'
###   @5='2026-11-05 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=6
###   @2=4
###   @3='Proposal Proyek Web'
###   @4='Buat proposal proyek web kelompok beserta pembagian tugas.'
###   @5='2026-11-12 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=7
###   @2=5
###   @3='Layout Responsif dengan CSS'
###   @4='Buat halaman web responsif menggunakan flexbox dan grid.'
###   @5='2026-11-07 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=8
###   @2=6
###   @3='Wireframe Aplikasi Mobile'
###   @4='Buat wireframe low-fidelity untuk aplikasi mobile di Figma.'
###   @5='2026-11-09 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=9
###   @2=7
###   @3='Perhitungan Subnetting'
###   @4='Kerjakan soal subnetting IPv4 untuk 4 subnet /26.'
###   @5='2026-11-06 23:59:00'
### INSERT INTO `fict`.`tugas`
### SET
###   @1=10
###   @2=8
###   @3='Lab Cisco Packet Tracer'
###   @4='Simulasikan topologi jaringan star dengan 10 PC di Packet Tracer.'
###   @5='2026-11-13 23:59:00'
# at 3384
#261031 17:06:51 server id 1  end_log_pos 3415 CRC32 0x626c4460 	Xid = 877
COMMIT/*!*/;
# at 3415
#261031 17:11:17 server id 1  end_log_pos 3438 CRC32 0x84639c49 	Stop
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
