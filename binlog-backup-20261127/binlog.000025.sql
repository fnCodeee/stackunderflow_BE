# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261107 14:04:24 server id 1  end_log_pos 126 CRC32 0xb4bf45f5 	Start: binlog v 4, server v 8.0.30 created 261107 14:04:24 at startup
ROLLBACK/*!*/;
# at 126
#261107 14:04:24 server id 1  end_log_pos 157 CRC32 0xab768c3a 	Previous-GTIDs
# [empty]
# at 157
#261107 14:04:34 server id 1  end_log_pos 236 CRC32 0x15c31f33 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=no	original_committed_timestamp=1794035074019221	immediate_commit_timestamp=1794035074019221	transaction_length=262
# original_commit_timestamp=1794035074019221 (2026-11-07 14:04:34.019221 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074019221 (2026-11-07 14:04:34.019221 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074019221*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 236
#261107 14:04:34 server id 1  end_log_pos 419 CRC32 0x3d41cf50 	Query	thread_id=8	exec_time=0	error_code=0	Xid = 3
SET TIMESTAMP=1794035074/*!*/;
SET @@session.pseudo_thread_id=8/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
/*!80016 SET @@session.default_table_encryption=0*//*!*/;
CREATE DATABASE IF NOT EXISTS db_lomba CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci
/*!*/;
# at 419
#261107 14:04:34 server id 1  end_log_pos 498 CRC32 0xb410715e 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=no	original_committed_timestamp=1794035074118237	immediate_commit_timestamp=1794035074118237	transaction_length=417
# original_commit_timestamp=1794035074118237 (2026-11-07 14:04:34.118237 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074118237 (2026-11-07 14:04:34.118237 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074118237*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 498
#261107 14:04:34 server id 1  end_log_pos 836 CRC32 0xb1259b47 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 15
use `db_lomba`/*!*/;
SET TIMESTAMP=1794035074/*!*/;
SET @@session.sql_mode=524288/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=255,@@session.collation_connection=255,@@session.collation_server=255/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE `kategori_lomba` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_general_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
/*!*/;
# at 836
#261107 14:04:34 server id 1  end_log_pos 915 CRC32 0x78e0ba0c 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=yes	original_committed_timestamp=1794035074129174	immediate_commit_timestamp=1794035074129174	transaction_length=343
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794035074129174 (2026-11-07 14:04:34.129174 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074129174 (2026-11-07 14:04:34.129174 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074129174*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 915
#261107 14:04:34 server id 1  end_log_pos 994 CRC32 0xb1014728 	Query	thread_id=9	exec_time=0	error_code=0
SET TIMESTAMP=1794035074/*!*/;
BEGIN
/*!*/;
# at 994
#261107 14:04:34 server id 1  end_log_pos 1066 CRC32 0x05d9eb58 	Table_map: `db_lomba`.`kategori_lomba` mapped to number 85
# at 1066
#261107 14:04:34 server id 1  end_log_pos 1148 CRC32 0x4947a3dc 	Write_rows: table id 85 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kategori_lomba`
### SET
###   @1=1
###   @2='Pemrograman'
###   @3='Lomba di bidang pemrograman'
# at 1148
#261107 14:04:34 server id 1  end_log_pos 1179 CRC32 0xbd53c050 	Xid = 16
COMMIT/*!*/;
# at 1179
#261107 14:04:34 server id 1  end_log_pos 1258 CRC32 0x4e207cfc 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=no	original_committed_timestamp=1794035074137936	immediate_commit_timestamp=1794035074137936	transaction_length=683
# original_commit_timestamp=1794035074137936 (2026-11-07 14:04:34.137936 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074137936 (2026-11-07 14:04:34.137936 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074137936*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1258
#261107 14:04:34 server id 1  end_log_pos 1862 CRC32 0x38820c8a 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 17
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE `kegiatan` (
  `id_kegiatan` int NOT NULL,
  `nama_kegiatan` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_general_ci,
  `tgl_mulai` date DEFAULT NULL,
  `tgl_selesai` date DEFAULT NULL,
  `lokasi` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `kuota` int DEFAULT NULL,
  `biaya_daftar` decimal(12,2) DEFAULT NULL,
  `id_ormawa` int DEFAULT NULL,
  `id_kategori` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
/*!*/;
# at 1862
#261107 14:04:34 server id 1  end_log_pos 1941 CRC32 0x725f179a 	Anonymous_GTID	last_committed=4	sequence_number=5	rbr_only=yes	original_committed_timestamp=1794035074139879	immediate_commit_timestamp=1794035074139879	transaction_length=399
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794035074139879 (2026-11-07 14:04:34.139879 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074139879 (2026-11-07 14:04:34.139879 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074139879*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1941
#261107 14:04:34 server id 1  end_log_pos 2020 CRC32 0x9fff3837 	Query	thread_id=9	exec_time=0	error_code=0
SET TIMESTAMP=1794035074/*!*/;
BEGIN
/*!*/;
# at 2020
#261107 14:04:34 server id 1  end_log_pos 2098 CRC32 0xf74d058d 	Table_map: `db_lomba`.`kegiatan` mapped to number 87
# at 2098
#261107 14:04:34 server id 1  end_log_pos 2230 CRC32 0xf56caad8 	Write_rows: table id 87 flags: STMT_END_F
### INSERT INTO `db_lomba`.`kegiatan`
### SET
###   @1=1
###   @2='Lomba Coding'
###   @3='Kompetisi pemrograman tingkat kampus'
###   @4='2026:11:10'
###   @5='2026:11:12'
###   @6='Lab Komputer'
###   @7=30
###   @8=25000.00
###   @9=1
###   @10=1
# at 2230
#261107 14:04:34 server id 1  end_log_pos 2261 CRC32 0xefeedca7 	Xid = 18
COMMIT/*!*/;
# at 2261
#261107 14:04:34 server id 1  end_log_pos 2340 CRC32 0xccd1c7d5 	Anonymous_GTID	last_committed=5	sequence_number=6	rbr_only=no	original_committed_timestamp=1794035074152719	immediate_commit_timestamp=1794035074152719	transaction_length=493
# original_commit_timestamp=1794035074152719 (2026-11-07 14:04:34.152719 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074152719 (2026-11-07 14:04:34.152719 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074152719*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2340
#261107 14:04:34 server id 1  end_log_pos 2754 CRC32 0x2ad4d298 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 19
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE `ormawa` (
  `id_ormawa` int NOT NULL,
  `nama_ormawa` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `jenis_ormawa` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `kontak` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
/*!*/;
# at 2754
#261107 14:04:34 server id 1  end_log_pos 2833 CRC32 0xa5d4cc5c 	Anonymous_GTID	last_committed=6	sequence_number=7	rbr_only=yes	original_committed_timestamp=1794035074154635	immediate_commit_timestamp=1794035074154635	transaction_length=337
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794035074154635 (2026-11-07 14:04:34.154635 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074154635 (2026-11-07 14:04:34.154635 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074154635*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2833
#261107 14:04:34 server id 1  end_log_pos 2912 CRC32 0x8d91c14c 	Query	thread_id=9	exec_time=0	error_code=0
SET TIMESTAMP=1794035074/*!*/;
BEGIN
/*!*/;
# at 2912
#261107 14:04:34 server id 1  end_log_pos 2980 CRC32 0x3f108719 	Table_map: `db_lomba`.`ormawa` mapped to number 88
# at 2980
#261107 14:04:34 server id 1  end_log_pos 3060 CRC32 0x59542cf8 	Write_rows: table id 88 flags: STMT_END_F
### INSERT INTO `db_lomba`.`ormawa`
### SET
###   @1=1
###   @2='BEM'
###   @3='Organisasi Mahasiswa'
###   @4='081234567890'
# at 3060
#261107 14:04:34 server id 1  end_log_pos 3091 CRC32 0xd330ec13 	Xid = 20
COMMIT/*!*/;
# at 3091
#261107 14:04:34 server id 1  end_log_pos 3170 CRC32 0xdd424459 	Anonymous_GTID	last_committed=7	sequence_number=8	rbr_only=no	original_committed_timestamp=1794035074167883	immediate_commit_timestamp=1794035074167883	transaction_length=526
# original_commit_timestamp=1794035074167883 (2026-11-07 14:04:34.167883 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074167883 (2026-11-07 14:04:34.167883 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074167883*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3170
#261107 14:04:34 server id 1  end_log_pos 3617 CRC32 0x4841697a 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 21
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE `pendaftaran` (
  `id_pendaftaran` int NOT NULL,
  `tgl_daftar` date DEFAULT NULL,
  `status` enum('Menunggu','Terverifikasi','Ditolak','Dibatalkan') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Menunggu',
  `id_peserta` int DEFAULT NULL,
  `id_kegiatan` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
/*!*/;
# at 3617
#261107 14:04:34 server id 1  end_log_pos 3696 CRC32 0xfbaadfdf 	Anonymous_GTID	last_committed=8	sequence_number=9	rbr_only=yes	original_committed_timestamp=1794035074170428	immediate_commit_timestamp=1794035074170428	transaction_length=308
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794035074170428 (2026-11-07 14:04:34.170428 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074170428 (2026-11-07 14:04:34.170428 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074170428*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3696
#261107 14:04:34 server id 1  end_log_pos 3775 CRC32 0x351991d4 	Query	thread_id=9	exec_time=0	error_code=0
SET TIMESTAMP=1794035074/*!*/;
BEGIN
/*!*/;
# at 3775
#261107 14:04:34 server id 1  end_log_pos 3842 CRC32 0x26469ab1 	Table_map: `db_lomba`.`pendaftaran` mapped to number 89
# at 3842
#261107 14:04:34 server id 1  end_log_pos 3894 CRC32 0xa017d134 	Write_rows: table id 89 flags: STMT_END_F
### INSERT INTO `db_lomba`.`pendaftaran`
### SET
###   @1=1
###   @2='2026:11:01'
###   @3=1
###   @4=1
###   @5=1
# at 3894
#261107 14:04:34 server id 1  end_log_pos 3925 CRC32 0x95a43be7 	Xid = 22
COMMIT/*!*/;
# at 3925
#261107 14:04:34 server id 1  end_log_pos 4004 CRC32 0xa1c5706c 	Anonymous_GTID	last_committed=9	sequence_number=10	rbr_only=no	original_committed_timestamp=1794035074182505	immediate_commit_timestamp=1794035074182505	transaction_length=846
# original_commit_timestamp=1794035074182505 (2026-11-07 14:04:34.182505 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074182505 (2026-11-07 14:04:34.182505 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074182505*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4004
#261107 14:04:34 server id 1  end_log_pos 4771 CRC32 0xa67b8eb0 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 23
SET TIMESTAMP=1794035074.171294/*!*/;
CREATE DEFINER=`root`@`localhost` TRIGGER `cek_kuota_pendaftaran` BEFORE INSERT ON `pendaftaran` FOR EACH ROW BEGIN
    DECLARE jumlah_peserta INT;
    DECLARE batas_kuota INT;

    IF NEW.status = 'Terverifikasi' THEN

        SELECT kuota INTO batas_kuota
        FROM kegiatan
        WHERE id_kegiatan = NEW.id_kegiatan;

        SELECT COUNT(*) INTO jumlah_peserta
        FROM pendaftaran
        WHERE id_kegiatan = NEW.id_kegiatan
        AND status = 'Terverifikasi';

        IF jumlah_peserta >= batas_kuota THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Kuota kegiatan sudah penuh';
        END IF;

    END IF;
END
/*!*/;
# at 4771
#261107 14:04:34 server id 1  end_log_pos 4850 CRC32 0xad0d2d1c 	Anonymous_GTID	last_committed=10	sequence_number=11	rbr_only=no	original_committed_timestamp=1794035074186430	immediate_commit_timestamp=1794035074186430	transaction_length=882
# original_commit_timestamp=1794035074186430 (2026-11-07 14:04:34.186430 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074186430 (2026-11-07 14:04:34.186430 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074186430*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4850
#261107 14:04:34 server id 1  end_log_pos 5653 CRC32 0xf9117f30 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 24
SET TIMESTAMP=1794035074.183924/*!*/;
CREATE DEFINER=`root`@`localhost` TRIGGER `cek_kuota_update` BEFORE UPDATE ON `pendaftaran` FOR EACH ROW BEGIN
    DECLARE jumlah_peserta INT;
    DECLARE batas_kuota INT;

    IF NEW.status = 'Terverifikasi'
       AND OLD.status <> 'Terverifikasi' THEN

        SELECT kuota INTO batas_kuota
        FROM kegiatan
        WHERE id_kegiatan = NEW.id_kegiatan;

        SELECT COUNT(*) INTO jumlah_peserta
        FROM pendaftaran
        WHERE id_kegiatan = NEW.id_kegiatan
        AND status = 'Terverifikasi';

        IF jumlah_peserta >= batas_kuota THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Kuota kegiatan sudah penuh';
        END IF;

    END IF;
END
/*!*/;
# at 5653
#261107 14:04:34 server id 1  end_log_pos 5732 CRC32 0xf7f7afef 	Anonymous_GTID	last_committed=11	sequence_number=12	rbr_only=no	original_committed_timestamp=1794035074189839	immediate_commit_timestamp=1794035074189839	transaction_length=628
# original_commit_timestamp=1794035074189839 (2026-11-07 14:04:34.189839 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074189839 (2026-11-07 14:04:34.189839 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074189839*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5732
#261107 14:04:34 server id 1  end_log_pos 6281 CRC32 0x2caa53de 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 25
SET TIMESTAMP=1794035074.187607/*!*/;
CREATE DEFINER=`root`@`localhost` TRIGGER `cek_tanggal_pendaftaran` BEFORE INSERT ON `pendaftaran` FOR EACH ROW BEGIN
    DECLARE tanggal_mulai DATE;

    SELECT tgl_mulai INTO tanggal_mulai
    FROM kegiatan
    WHERE id_kegiatan = NEW.id_kegiatan;

    IF NEW.tgl_daftar > tanggal_mulai THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tanggal pendaftaran tidak boleh melewati tanggal mulai kegiatan';
    END IF;
END
/*!*/;
# at 6281
#261107 14:04:34 server id 1  end_log_pos 6360 CRC32 0x5144fa25 	Anonymous_GTID	last_committed=12	sequence_number=13	rbr_only=no	original_committed_timestamp=1794035074197736	immediate_commit_timestamp=1794035074197736	transaction_length=635
# original_commit_timestamp=1794035074197736 (2026-11-07 14:04:34.197736 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074197736 (2026-11-07 14:04:34.197736 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074197736*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6360
#261107 14:04:34 server id 1  end_log_pos 6916 CRC32 0x21350d6b 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 26
SET TIMESTAMP=1794035074.191049/*!*/;
CREATE DEFINER=`root`@`localhost` TRIGGER `cek_tanggal_pendaftaran_update` BEFORE UPDATE ON `pendaftaran` FOR EACH ROW BEGIN
    DECLARE tanggal_mulai DATE;

    SELECT tgl_mulai INTO tanggal_mulai
    FROM kegiatan
    WHERE id_kegiatan = NEW.id_kegiatan;

    IF NEW.tgl_daftar > tanggal_mulai THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tanggal pendaftaran tidak boleh melewati tanggal mulai kegiatan';
    END IF;
END
/*!*/;
# at 6916
#261107 14:04:34 server id 1  end_log_pos 6995 CRC32 0x9b0d0d8d 	Anonymous_GTID	last_committed=13	sequence_number=14	rbr_only=no	original_committed_timestamp=1794035074206145	immediate_commit_timestamp=1794035074206145	transaction_length=537
# original_commit_timestamp=1794035074206145 (2026-11-07 14:04:34.206145 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074206145 (2026-11-07 14:04:34.206145 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074206145*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6995
#261107 14:04:34 server id 1  end_log_pos 7453 CRC32 0xfc09d927 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 27
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE `peserta` (
  `id_peserta` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `nim` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `prodi` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `no_hp` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
/*!*/;
# at 7453
#261107 14:04:34 server id 1  end_log_pos 7532 CRC32 0xef4582c6 	Anonymous_GTID	last_committed=14	sequence_number=15	rbr_only=yes	original_committed_timestamp=1794035074212243	immediate_commit_timestamp=1794035074212243	transaction_length=349
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794035074212243 (2026-11-07 14:04:34.212243 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074212243 (2026-11-07 14:04:34.212243 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074212243*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7532
#261107 14:04:34 server id 1  end_log_pos 7611 CRC32 0xb7a20762 	Query	thread_id=9	exec_time=0	error_code=0
SET TIMESTAMP=1794035074/*!*/;
BEGIN
/*!*/;
# at 7611
#261107 14:04:34 server id 1  end_log_pos 7683 CRC32 0xbb7e08a5 	Table_map: `db_lomba`.`peserta` mapped to number 93
# at 7683
#261107 14:04:34 server id 1  end_log_pos 7771 CRC32 0x4e46647b 	Write_rows: table id 93 flags: STMT_END_F
### INSERT INTO `db_lomba`.`peserta`
### SET
###   @1=1
###   @2='Andi Saputra'
###   @3='2024001'
###   @4='Informatika'
###   @5='081111111111'
# at 7771
#261107 14:04:34 server id 1  end_log_pos 7802 CRC32 0xf605945e 	Xid = 28
COMMIT/*!*/;
# at 7802
#261107 14:04:34 server id 1  end_log_pos 7879 CRC32 0x5271eac1 	Anonymous_GTID	last_committed=15	sequence_number=16	rbr_only=no	original_committed_timestamp=1794035074303390	immediate_commit_timestamp=1794035074303390	transaction_length=235
# original_commit_timestamp=1794035074303390 (2026-11-07 14:04:34.303390 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074303390 (2026-11-07 14:04:34.303390 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074303390*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7879
#261107 14:04:34 server id 1  end_log_pos 8037 CRC32 0x6fdceaf8 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 29
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `kategori_lomba`
  ADD PRIMARY KEY (`id_kategori`)
/*!*/;
# at 8037
#261107 14:04:34 server id 1  end_log_pos 8116 CRC32 0x6b233e2e 	Anonymous_GTID	last_committed=16	sequence_number=17	rbr_only=no	original_committed_timestamp=1794035074407576	immediate_commit_timestamp=1794035074407576	transaction_length=309
# original_commit_timestamp=1794035074407576 (2026-11-07 14:04:34.407576 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074407576 (2026-11-07 14:04:34.407576 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074407576*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8116
#261107 14:04:34 server id 1  end_log_pos 8346 CRC32 0xa8b79857 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 30
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `kegiatan`
  ADD PRIMARY KEY (`id_kegiatan`),
  ADD KEY `id_ormawa` (`id_ormawa`),
  ADD KEY `id_kategori` (`id_kategori`)
/*!*/;
# at 8346
#261107 14:04:34 server id 1  end_log_pos 8423 CRC32 0xe465412e 	Anonymous_GTID	last_committed=17	sequence_number=18	rbr_only=no	original_committed_timestamp=1794035074471889	immediate_commit_timestamp=1794035074471889	transaction_length=225
# original_commit_timestamp=1794035074471889 (2026-11-07 14:04:34.471889 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074471889 (2026-11-07 14:04:34.471889 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074471889*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8423
#261107 14:04:34 server id 1  end_log_pos 8571 CRC32 0x30fa6c07 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 31
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `ormawa`
  ADD PRIMARY KEY (`id_ormawa`)
/*!*/;
# at 8571
#261107 14:04:34 server id 1  end_log_pos 8650 CRC32 0x93c51626 	Anonymous_GTID	last_committed=18	sequence_number=19	rbr_only=no	original_committed_timestamp=1794035074601779	immediate_commit_timestamp=1794035074601779	transaction_length=344
# original_commit_timestamp=1794035074601779 (2026-11-07 14:04:34.601779 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074601779 (2026-11-07 14:04:34.601779 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074601779*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8650
#261107 14:04:34 server id 1  end_log_pos 8915 CRC32 0x30d82ac3 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 32
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id_pendaftaran`),
  ADD UNIQUE KEY `unik_pendaftaran` (`id_peserta`,`id_kegiatan`),
  ADD KEY `id_kegiatan` (`id_kegiatan`)
/*!*/;
# at 8915
#261107 14:04:34 server id 1  end_log_pos 8994 CRC32 0x7a71c39b 	Anonymous_GTID	last_committed=19	sequence_number=20	rbr_only=no	original_committed_timestamp=1794035074695929	immediate_commit_timestamp=1794035074695929	transaction_length=266
# original_commit_timestamp=1794035074695929 (2026-11-07 14:04:34.695929 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074695929 (2026-11-07 14:04:34.695929 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074695929*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 8994
#261107 14:04:34 server id 1  end_log_pos 9181 CRC32 0xb78ca5cc 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 33
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `peserta`
  ADD PRIMARY KEY (`id_peserta`),
  ADD UNIQUE KEY `unik_nim` (`nim`)
/*!*/;
# at 9181
#261107 14:04:34 server id 1  end_log_pos 9260 CRC32 0xd2172647 	Anonymous_GTID	last_committed=20	sequence_number=21	rbr_only=no	original_committed_timestamp=1794035074722070	immediate_commit_timestamp=1794035074722070	transaction_length=272
# original_commit_timestamp=1794035074722070 (2026-11-07 14:04:34.722070 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074722070 (2026-11-07 14:04:34.722070 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074722070*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9260
#261107 14:04:34 server id 1  end_log_pos 9453 CRC32 0x7962cd17 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 34
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `kategori_lomba`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2
/*!*/;
# at 9453
#261107 14:04:34 server id 1  end_log_pos 9532 CRC32 0xedf8a2cd 	Anonymous_GTID	last_committed=21	sequence_number=22	rbr_only=no	original_committed_timestamp=1794035074797073	immediate_commit_timestamp=1794035074797073	transaction_length=266
# original_commit_timestamp=1794035074797073 (2026-11-07 14:04:34.797073 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074797073 (2026-11-07 14:04:34.797073 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074797073*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9532
#261107 14:04:34 server id 1  end_log_pos 9719 CRC32 0x05cb48a5 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 35
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `kegiatan`
  MODIFY `id_kegiatan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2
/*!*/;
# at 9719
#261107 14:04:34 server id 1  end_log_pos 9798 CRC32 0x4f462b54 	Anonymous_GTID	last_committed=22	sequence_number=23	rbr_only=no	original_committed_timestamp=1794035074823413	immediate_commit_timestamp=1794035074823413	transaction_length=262
# original_commit_timestamp=1794035074823413 (2026-11-07 14:04:34.823413 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074823413 (2026-11-07 14:04:34.823413 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074823413*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9798
#261107 14:04:34 server id 1  end_log_pos 9981 CRC32 0xcd21385c 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 36
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `ormawa`
  MODIFY `id_ormawa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2
/*!*/;
# at 9981
#261107 14:04:34 server id 1  end_log_pos 10060 CRC32 0x468c7073 	Anonymous_GTID	last_committed=23	sequence_number=24	rbr_only=no	original_committed_timestamp=1794035074880734	immediate_commit_timestamp=1794035074880734	transaction_length=272
# original_commit_timestamp=1794035074880734 (2026-11-07 14:04:34.880734 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074880734 (2026-11-07 14:04:34.880734 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074880734*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10060
#261107 14:04:34 server id 1  end_log_pos 10253 CRC32 0x843a0780 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 37
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `pendaftaran`
  MODIFY `id_pendaftaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4
/*!*/;
# at 10253
#261107 14:04:34 server id 1  end_log_pos 10332 CRC32 0x1849e6cf 	Anonymous_GTID	last_committed=24	sequence_number=25	rbr_only=no	original_committed_timestamp=1794035074915751	immediate_commit_timestamp=1794035074915751	transaction_length=264
# original_commit_timestamp=1794035074915751 (2026-11-07 14:04:34.915751 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074915751 (2026-11-07 14:04:34.915751 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074915751*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10332
#261107 14:04:34 server id 1  end_log_pos 10517 CRC32 0x09ae3055 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 38
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `peserta`
  MODIFY `id_peserta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3
/*!*/;
# at 10517
#261107 14:04:34 server id 1  end_log_pos 10596 CRC32 0x52544a2f 	Anonymous_GTID	last_committed=25	sequence_number=26	rbr_only=no	original_committed_timestamp=1794035074972561	immediate_commit_timestamp=1794035074972561	transaction_length=400
# original_commit_timestamp=1794035074972561 (2026-11-07 14:04:34.972561 SE Asia Standard Time)
# immediate_commit_timestamp=1794035074972561 (2026-11-07 14:04:34.972561 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035074972561*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10596
#261107 14:04:34 server id 1  end_log_pos 10917 CRC32 0x9e12b4bb 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 39
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `kegiatan`
  ADD CONSTRAINT `kegiatan_ibfk_1` FOREIGN KEY (`id_ormawa`) REFERENCES `ormawa` (`id_ormawa`),
  ADD CONSTRAINT `kegiatan_ibfk_2` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_lomba` (`id_kategori`)
/*!*/;
# at 10917
#261107 14:04:34 server id 1  end_log_pos 10996 CRC32 0xac827ad4 	Anonymous_GTID	last_committed=26	sequence_number=27	rbr_only=no	original_committed_timestamp=1794035075061104	immediate_commit_timestamp=1794035075061104	transaction_length=406
# original_commit_timestamp=1794035075061104 (2026-11-07 14:04:35.061104 SE Asia Standard Time)
# immediate_commit_timestamp=1794035075061104 (2026-11-07 14:04:35.061104 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794035075061104*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10996
#261107 14:04:34 server id 1  end_log_pos 11323 CRC32 0x9c7a5ba9 	Query	thread_id=9	exec_time=1	error_code=0	Xid = 40
SET TIMESTAMP=1794035074/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `pendaftaran_ibfk_1` FOREIGN KEY (`id_peserta`) REFERENCES `peserta` (`id_peserta`),
  ADD CONSTRAINT `pendaftaran_ibfk_2` FOREIGN KEY (`id_kegiatan`) REFERENCES `kegiatan` (`id_kegiatan`)
/*!*/;
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
