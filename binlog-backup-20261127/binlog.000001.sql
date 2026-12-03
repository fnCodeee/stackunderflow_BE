# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#260905 13:44:00 server id 1  end_log_pos 126 CRC32 0xff78190d 	Start: binlog v 4, server v 8.0.30 created 260905 13:44:00 at startup
ROLLBACK/*!*/;
# at 126
#260905 13:44:00 server id 1  end_log_pos 157 CRC32 0xffeb2ed7 	Previous-GTIDs
# [empty]
# at 157
#260905 13:56:02 server id 1  end_log_pos 180 CRC32 0x9d673305 	Stop
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
