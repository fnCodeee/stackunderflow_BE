# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261118 10:34:15 server id 1  end_log_pos 126 CRC32 0xb85039e6 	Start: binlog v 4, server v 8.0.30 created 261118 10:34:15 at startup
ROLLBACK/*!*/;
# at 126
#261118 10:34:15 server id 1  end_log_pos 157 CRC32 0x311e24be 	Previous-GTIDs
# [empty]
# at 157
#261118 14:44:05 server id 1  end_log_pos 180 CRC32 0x15a55f3e 	Stop
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
