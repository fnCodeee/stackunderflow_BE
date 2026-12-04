# The proper term is pseudo_replica_mode, but we use this compatibility alias
# to make the statement usable on server versions 8.0.24 and older.
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=1*/;
/*!50003 SET @OLD_COMPLETION_TYPE=@@COMPLETION_TYPE,COMPLETION_TYPE=0*/;
DELIMITER /*!*/;
# at 4
#261110 18:46:03 server id 1  end_log_pos 126 CRC32 0x676ee74f 	Start: binlog v 4, server v 8.0.30 created 261110 18:46:03 at startup
ROLLBACK/*!*/;
# at 126
#261110 18:46:03 server id 1  end_log_pos 157 CRC32 0x5016c097 	Previous-GTIDs
# [empty]
# at 157
#261110 18:48:16 server id 1  end_log_pos 234 CRC32 0x5663a297 	Anonymous_GTID	last_committed=0	sequence_number=1	rbr_only=no	original_committed_timestamp=1794311296478800	immediate_commit_timestamp=1794311296478800	transaction_length=241
# original_commit_timestamp=1794311296478800 (2026-11-10 18:48:16.478800 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296478800 (2026-11-10 18:48:16.478800 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296478800*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 234
#261110 18:48:16 server id 1  end_log_pos 398 CRC32 0xcd94bb7c 	Query	thread_id=9	exec_time=0	error_code=0	Xid = 7
SET TIMESTAMP=1794311296/*!*/;
SET @@session.pseudo_thread_id=9/*!*/;
SET @@session.foreign_key_checks=1, @@session.sql_auto_is_null=0, @@session.unique_checks=1, @@session.autocommit=1/*!*/;
SET @@session.sql_mode=1168113696/*!*/;
SET @@session.auto_increment_increment=1, @@session.auto_increment_offset=1/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.lc_time_names=0/*!*/;
SET @@session.collation_database=DEFAULT/*!*/;
/*!80011 SET @@session.default_collation_for_utf8mb4=255*//*!*/;
/*!80016 SET @@session.default_table_encryption=0*//*!*/;
CREATE DATABASE IF NOT EXISTS db_stack_underflow
/*!*/;
# at 398
#261110 18:48:16 server id 1  end_log_pos 475 CRC32 0x7e5d7578 	Anonymous_GTID	last_committed=1	sequence_number=2	rbr_only=no	original_committed_timestamp=1794311296531485	immediate_commit_timestamp=1794311296531485	transaction_length=232
# original_commit_timestamp=1794311296531485 (2026-11-10 18:48:16.531485 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296531485 (2026-11-10 18:48:16.531485 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296531485*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 475
#261110 18:48:16 server id 1  end_log_pos 630 CRC32 0xc6f9506c 	Query	thread_id=10	exec_time=0	error_code=0
SET TIMESTAMP=1794311296/*!*/;
/*!80016 SET @@session.default_table_encryption=0*//*!*/;
CREATE DATABASE IF NOT EXISTS db_stack_underflow
/*!*/;
# at 630
#261110 18:48:16 server id 1  end_log_pos 709 CRC32 0x47dbea11 	Anonymous_GTID	last_committed=2	sequence_number=3	rbr_only=no	original_committed_timestamp=1794311296562406	immediate_commit_timestamp=1794311296562406	transaction_length=705
# original_commit_timestamp=1794311296562406 (2026-11-10 18:48:16.562406 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296562406 (2026-11-10 18:48:16.562406 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296562406*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 709
#261110 18:48:16 server id 1  end_log_pos 1335 CRC32 0x83d15a42 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 13
use `db_stack_underflow`/*!*/;
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS users (
        id VARCHAR(36) NOT NULL DEFAULT (UUID()),
        username VARCHAR(100) NOT NULL,
        password VARCHAR(150) NOT NULL,
        email VARCHAR(100) NOT NULL UNIQUE,
        is_active BOOLEAN NOT NULL DEFAULT TRUE,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

        PRIMARY KEY (id),
        UNIQUE KEY uq_users_username (username),
        UNIQUE KEY uq_users_email (email)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 1335
#261110 18:48:16 server id 1  end_log_pos 1414 CRC32 0xa9d6b9fe 	Anonymous_GTID	last_committed=3	sequence_number=4	rbr_only=no	original_committed_timestamp=1794311296586158	immediate_commit_timestamp=1794311296586158	transaction_length=788
# original_commit_timestamp=1794311296586158 (2026-11-10 18:48:16.586158 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296586158 (2026-11-10 18:48:16.586158 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296586158*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 1414
#261110 18:48:16 server id 1  end_log_pos 2123 CRC32 0x937e649a 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 14
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS profiles (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    bio VARCHAR(150) NULL,
    photo_profile_url VARCHAR(150) NULL,
    photo_profile_public_id VARCHAR(100) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_profiles_user_id (user_id),

    CONSTRAINT fk_profiles_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 2123
#261110 18:48:16 server id 1  end_log_pos 2202 CRC32 0x28720baf 	Anonymous_GTID	last_committed=4	sequence_number=5	rbr_only=no	original_committed_timestamp=1794311296603316	immediate_commit_timestamp=1794311296603316	transaction_length=654
# original_commit_timestamp=1794311296603316 (2026-11-10 18:48:16.603316 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296603316 (2026-11-10 18:48:16.603316 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296603316*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2202
#261110 18:48:16 server id 1  end_log_pos 2777 CRC32 0x5ae5f283 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 15
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS profile_social_medias (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    platform VARCHAR(50) NOT NULL,
    url VARCHAR(100) NOT NULL,

    PRIMARY KEY (id),
    KEY idx_social_media_user (user_id),

    CONSTRAINT fk_social_media_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 2777
#261110 18:48:16 server id 1  end_log_pos 2856 CRC32 0x9918632d 	Anonymous_GTID	last_committed=5	sequence_number=6	rbr_only=no	original_committed_timestamp=1794311296625025	immediate_commit_timestamp=1794311296625025	transaction_length=752
# original_commit_timestamp=1794311296625025 (2026-11-10 18:48:16.625025 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296625025 (2026-11-10 18:48:16.625025 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296625025*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 2856
#261110 18:48:16 server id 1  end_log_pos 3529 CRC32 0x657edf56 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 16
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS skills (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    skill_name VARCHAR(100) NOT NULL,
    scope ENUM('system', 'private') NOT NULL DEFAULT 'system',
    created_by VARCHAR(36) NULL,

    PRIMARY KEY (id),
    KEY idx_skills_name (skill_name),
    KEY idx_skills_scope (scope),
    KEY idx_skills_created_by (created_by),

    CONSTRAINT fk_skills_created_by
        FOREIGN KEY (created_by) REFERENCES users(id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 3529
#261110 18:48:16 server id 1  end_log_pos 3608 CRC32 0xf8b29754 	Anonymous_GTID	last_committed=6	sequence_number=7	rbr_only=no	original_committed_timestamp=1794311296647632	immediate_commit_timestamp=1794311296647632	transaction_length=838
# original_commit_timestamp=1794311296647632 (2026-11-10 18:48:16.647632 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296647632 (2026-11-10 18:48:16.647632 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296647632*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 3608
#261110 18:48:16 server id 1  end_log_pos 4367 CRC32 0xfbd81980 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 17
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS user_skill (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    skill_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,

    PRIMARY KEY (id),
    UNIQUE KEY uq_user_skill (user_id, skill_id),
    KEY idx_user_skill_skill_id (skill_id),
    KEY idx_user_skill_user_id (user_id),

    CONSTRAINT fk_user_skill_skill
        FOREIGN KEY (skill_id) REFERENCES skills(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_user_skill_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 4367
#261110 18:48:16 server id 1  end_log_pos 4446 CRC32 0xabecdd62 	Anonymous_GTID	last_committed=7	sequence_number=8	rbr_only=no	original_committed_timestamp=1794311296672929	immediate_commit_timestamp=1794311296672929	transaction_length=918
# original_commit_timestamp=1794311296672929 (2026-11-10 18:48:16.672929 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296672929 (2026-11-10 18:48:16.672929 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296672929*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 4446
#261110 18:48:16 server id 1  end_log_pos 5285 CRC32 0x39428ee7 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 18
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS public_posts (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    portfolio_type ENUM('link', 'images') NOT NULL DEFAULT 'link',
    external_url VARCHAR(255) NULL,
    view_count INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_public_posts_user_id (user_id),

    CONSTRAINT fk_posts_user 
        FOREIGN KEY (user_id) REFERENCES users (id) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 5285
#261110 18:48:16 server id 1  end_log_pos 5364 CRC32 0x8eaf70b4 	Anonymous_GTID	last_committed=8	sequence_number=9	rbr_only=no	original_committed_timestamp=1794311296707499	immediate_commit_timestamp=1794311296707499	transaction_length=713
# original_commit_timestamp=1794311296707499 (2026-11-10 18:48:16.707499 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296707499 (2026-11-10 18:48:16.707499 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296707499*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 5364
#261110 18:48:16 server id 1  end_log_pos 5998 CRC32 0x35add587 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 19
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS media_posts (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    post_id VARCHAR(36) NOT NULL,
    media_url VARCHAR(255) NOT NULL,
    media_public_id VARCHAR(150) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_media_posts_post_id (post_id),

    CONSTRAINT fk_media_post 
        FOREIGN KEY (post_id) REFERENCES public_posts (id) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 5998
#261110 18:48:16 server id 1  end_log_pos 6077 CRC32 0xe8ec9caf 	Anonymous_GTID	last_committed=9	sequence_number=10	rbr_only=no	original_committed_timestamp=1794311296755790	immediate_commit_timestamp=1794311296755790	transaction_length=892
# original_commit_timestamp=1794311296755790 (2026-11-10 18:48:16.755790 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296755790 (2026-11-10 18:48:16.755790 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296755790*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6077
#261110 18:48:16 server id 1  end_log_pos 6890 CRC32 0xe5da9557 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 20
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS like_posts (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    post_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_user_post_like (user_id, post_id),
    KEY idx_like_posts_post_id (post_id),
    KEY idx_like_posts_user_id (user_id),

    CONSTRAINT fk_likes_post 
        FOREIGN KEY (post_id) REFERENCES public_posts (id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_likes_user 
        FOREIGN KEY (user_id) REFERENCES users (id) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 6890
#261110 18:48:16 server id 1  end_log_pos 6969 CRC32 0xa75733d3 	Anonymous_GTID	last_committed=10	sequence_number=11	rbr_only=no	original_committed_timestamp=1794311296784894	immediate_commit_timestamp=1794311296784894	transaction_length=946
# original_commit_timestamp=1794311296784894 (2026-11-10 18:48:16.784894 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296784894 (2026-11-10 18:48:16.784894 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296784894*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 6969
#261110 18:48:16 server id 1  end_log_pos 7836 CRC32 0xb727ad1a 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 21
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS comments (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    post_id VARCHAR(36) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_comments_post_id (post_id),
    KEY idx_comments_user_id (user_id),

    CONSTRAINT fk_comments_user 
        FOREIGN KEY (user_id) REFERENCES users (id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_comments_post 
        FOREIGN KEY (post_id) REFERENCES public_posts (id) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 7836
#261110 18:48:16 server id 1  end_log_pos 7915 CRC32 0xd734a9be 	Anonymous_GTID	last_committed=11	sequence_number=12	rbr_only=no	original_committed_timestamp=1794311296810069	immediate_commit_timestamp=1794311296810069	transaction_length=1153
# original_commit_timestamp=1794311296810069 (2026-11-10 18:48:16.810069 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296810069 (2026-11-10 18:48:16.810069 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296810069*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 7915
#261110 18:48:16 server id 1  end_log_pos 8989 CRC32 0xf2c5f4a8 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 22
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS collaborations (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    `type` ENUM('coursework', 'portfolio', 'product') NOT NULL DEFAULT 'coursework',
    required_member INT NOT NULL DEFAULT 1,
    due_date DATE NULL,
    communication_url VARCHAR(255) NULL,
    status ENUM('open', 'in-progress', 'completed') NOT NULL DEFAULT 'open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_collaborations_user_id (user_id),
    KEY idx_collaborations_status (status),
    KEY idx_collaborations_created_at (created_at),

    CONSTRAINT fk_collaborations_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 8989
#261110 18:48:16 server id 1  end_log_pos 9068 CRC32 0x8f5f73c7 	Anonymous_GTID	last_committed=12	sequence_number=13	rbr_only=no	original_committed_timestamp=1794311296836972	immediate_commit_timestamp=1794311296836972	transaction_length=811
# original_commit_timestamp=1794311296836972 (2026-11-10 18:48:16.836972 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296836972 (2026-11-10 18:48:16.836972 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296836972*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9068
#261110 18:48:16 server id 1  end_log_pos 9800 CRC32 0x7b86ba70 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 23
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS collab_media (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    collab_id VARCHAR(36) NOT NULL,
    media_url VARCHAR(255) NOT NULL,
    media_public_id VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_collab_media_collab_id (collab_id),

    CONSTRAINT fk_collab_media_collab
        FOREIGN KEY (collab_id) REFERENCES collaborations(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 9800
#261110 18:48:16 server id 1  end_log_pos 9879 CRC32 0x34c12d4c 	Anonymous_GTID	last_committed=13	sequence_number=14	rbr_only=no	original_committed_timestamp=1794311296864538	immediate_commit_timestamp=1794311296864538	transaction_length=931
# original_commit_timestamp=1794311296864538 (2026-11-10 18:48:16.864538 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296864538 (2026-11-10 18:48:16.864538 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296864538*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 9879
#261110 18:48:16 server id 1  end_log_pos 10731 CRC32 0xdc567d7e 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 24
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS collab_skills (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    collab_id VARCHAR(36) NOT NULL,
    skill_id VARCHAR(36) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_collab_skills (collab_id, skill_id),
    KEY idx_collab_skills_collab_id (collab_id),
    KEY idx_collab_skills_skill_id (skill_id),

    CONSTRAINT fk_collab_skills_collab
        FOREIGN KEY (collab_id) REFERENCES collaborations(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_collab_skills_skill
        FOREIGN KEY (skill_id) REFERENCES skills(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 10731
#261110 18:48:16 server id 1  end_log_pos 10810 CRC32 0x1a4594b9 	Anonymous_GTID	last_committed=14	sequence_number=15	rbr_only=no	original_committed_timestamp=1794311296895540	immediate_commit_timestamp=1794311296895540	transaction_length=1152
# original_commit_timestamp=1794311296895540 (2026-11-10 18:48:16.895540 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296895540 (2026-11-10 18:48:16.895540 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296895540*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 10810
#261110 18:48:16 server id 1  end_log_pos 11883 CRC32 0x1aaa39a6 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 25
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS collaboration_applications (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    collab_id VARCHAR(36) NOT NULL,
    message TEXT NULL,
    status ENUM('pending', 'accepted', 'rejected') NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_collab_application (user_id, collab_id),
    KEY idx_collab_app_user_id (user_id),
    KEY idx_collab_app_collab_id (collab_id),
    KEY idx_collab_app_status (status),

    CONSTRAINT fk_collab_app_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_collab_app_collab
        FOREIGN KEY (collab_id) REFERENCES collaborations(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 11883
#261110 18:48:16 server id 1  end_log_pos 11962 CRC32 0x68b9f1ed 	Anonymous_GTID	last_committed=15	sequence_number=16	rbr_only=no	original_committed_timestamp=1794311296927889	immediate_commit_timestamp=1794311296927889	transaction_length=1050
# original_commit_timestamp=1794311296927889 (2026-11-10 18:48:16.927889 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296927889 (2026-11-10 18:48:16.927889 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296927889*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 11962
#261110 18:48:16 server id 1  end_log_pos 12933 CRC32 0x3ae8c2a3 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 26
SET TIMESTAMP=1794311296/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS user_collaboration (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    collaboration_id VARCHAR(36) NOT NULL,
    status ENUM('not-started', 'pending', 'complete', 'revise') NOT NULL DEFAULT 'not-started',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_user_collaboration (user_id, collaboration_id),
    KEY idx_user_collab_user_id (user_id),
    KEY idx_user_collab_collab_id (collaboration_id),

    CONSTRAINT fk_user_collab_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_user_collab_collab
        FOREIGN KEY (collaboration_id) REFERENCES collaborations(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 12933
#261110 18:48:16 server id 1  end_log_pos 13012 CRC32 0x1653db97 	Anonymous_GTID	last_committed=16	sequence_number=17	rbr_only=no	original_committed_timestamp=1794311296954264	immediate_commit_timestamp=1794311296954264	transaction_length=826
# original_commit_timestamp=1794311296954264 (2026-11-10 18:48:16.954264 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296954264 (2026-11-10 18:48:16.954264 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296954264*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 13012
#261110 18:48:16 server id 1  end_log_pos 13759 CRC32 0xbedcfd52 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 27
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS circle (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    collaboration_id VARCHAR(36) NOT NULL,
    title VARCHAR(255) NOT NULL,
    photo_profile_url VARCHAR(255) NULL DEFAULT NULL,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_circle_collaboration_id (collaboration_id),
    KEY idx_circle_collaboration_id (collaboration_id),

    CONSTRAINT fk_circle_collaboration
        FOREIGN KEY (collaboration_id) REFERENCES collaborations(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 13759
#261110 18:48:16 server id 1  end_log_pos 13838 CRC32 0x27098247 	Anonymous_GTID	last_committed=17	sequence_number=18	rbr_only=no	original_committed_timestamp=1794311296979040	immediate_commit_timestamp=1794311296979040	transaction_length=718
# original_commit_timestamp=1794311296979040 (2026-11-10 18:48:16.979040 SE Asia Standard Time)
# immediate_commit_timestamp=1794311296979040 (2026-11-10 18:48:16.979040 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311296979040*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 13838
#261110 18:48:16 server id 1  end_log_pos 14477 CRC32 0x5a526b07 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 28
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS zone (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    circle_id VARCHAR(36) NOT NULL,
    title VARCHAR(150) NOT NULL,
    allow_public_message BOOLEAN NOT NULL DEFAULT FALSE,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_zone_circle_id (circle_id),

    CONSTRAINT fk_zone_circle
        FOREIGN KEY (circle_id) REFERENCES circle(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 14477
#261110 18:48:16 server id 1  end_log_pos 14556 CRC32 0xbdf35abd 	Anonymous_GTID	last_committed=18	sequence_number=19	rbr_only=no	original_committed_timestamp=1794311297008054	immediate_commit_timestamp=1794311297008054	transaction_length=931
# original_commit_timestamp=1794311297008054 (2026-11-10 18:48:17.008054 SE Asia Standard Time)
# immediate_commit_timestamp=1794311297008054 (2026-11-10 18:48:17.008054 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311297008054*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 14556
#261110 18:48:16 server id 1  end_log_pos 15408 CRC32 0x9d18166c 	Query	thread_id=10	exec_time=1	error_code=0	Xid = 29
SET TIMESTAMP=1794311296/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS zone_messages (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    zone_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    message TEXT NOT NULL,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_zone_messages_zone_id (zone_id),
    KEY idx_zone_messages_user_id (user_id),
    KEY idx_zone_messages_timestamp (timestamp),

    CONSTRAINT fk_zone_messages_zone
        FOREIGN KEY (zone_id) REFERENCES zone(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_zone_messages_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 15408
#261110 18:48:17 server id 1  end_log_pos 15487 CRC32 0xb4bcd8a1 	Anonymous_GTID	last_committed=19	sequence_number=20	rbr_only=no	original_committed_timestamp=1794311297036280	immediate_commit_timestamp=1794311297036280	transaction_length=1098
# original_commit_timestamp=1794311297036280 (2026-11-10 18:48:17.036280 SE Asia Standard Time)
# immediate_commit_timestamp=1794311297036280 (2026-11-10 18:48:17.036280 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311297036280*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 15487
#261110 18:48:17 server id 1  end_log_pos 16506 CRC32 0xeb7482c3 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 30
SET TIMESTAMP=1794311297/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS notifications (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    user_id VARCHAR(36) NOT NULL,
    actor_id VARCHAR(36) NULL,
    `type` VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    body TEXT NULL,
    target_type VARCHAR(50) NULL,
    target_id VARCHAR(36) NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_notifications_user_id (user_id),
    KEY idx_notifications_is_read (is_read),
    KEY idx_notifications_created_at (created_at),

    CONSTRAINT fk_notifications_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_notifications_actor
        FOREIGN KEY (actor_id) REFERENCES users(id)
        ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 16506
#261110 18:48:17 server id 1  end_log_pos 16585 CRC32 0x4235c475 	Anonymous_GTID	last_committed=20	sequence_number=21	rbr_only=no	original_committed_timestamp=1794311297045778	immediate_commit_timestamp=1794311297045778	transaction_length=509
# original_commit_timestamp=1794311297045778 (2026-11-10 18:48:17.045778 SE Asia Standard Time)
# immediate_commit_timestamp=1794311297045778 (2026-11-10 18:48:17.045778 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311297045778*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 16585
#261110 18:48:17 server id 1  end_log_pos 17015 CRC32 0x324f381c 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 31
SET TIMESTAMP=1794311297/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS dm_conversations (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 17015
#261110 18:48:17 server id 1  end_log_pos 17094 CRC32 0x27f399f0 	Anonymous_GTID	last_committed=21	sequence_number=22	rbr_only=no	original_committed_timestamp=1794311297068115	immediate_commit_timestamp=1794311297068115	transaction_length=973
# original_commit_timestamp=1794311297068115 (2026-11-10 18:48:17.068115 SE Asia Standard Time)
# immediate_commit_timestamp=1794311297068115 (2026-11-10 18:48:17.068115 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311297068115*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 17094
#261110 18:48:17 server id 1  end_log_pos 17988 CRC32 0x9ba5f615 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 32
SET TIMESTAMP=1794311297/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS dm_participants (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    conversation_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_dm_participant (conversation_id, user_id),
    KEY idx_dm_participants_conversation_id (conversation_id),
    KEY idx_dm_participants_user_id (user_id),

    CONSTRAINT fk_dm_participants_conversation
        FOREIGN KEY (conversation_id) REFERENCES dm_conversations(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_dm_participants_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 17988
#261110 18:48:17 server id 1  end_log_pos 18067 CRC32 0xa724fc5f 	Anonymous_GTID	last_committed=22	sequence_number=23	rbr_only=no	original_committed_timestamp=1794311297102255	immediate_commit_timestamp=1794311297102255	transaction_length=1019
# original_commit_timestamp=1794311297102255 (2026-11-10 18:48:17.102255 SE Asia Standard Time)
# immediate_commit_timestamp=1794311297102255 (2026-11-10 18:48:17.102255 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311297102255*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 18067
#261110 18:48:17 server id 1  end_log_pos 19007 CRC32 0x06ea836d 	Query	thread_id=10	exec_time=0	error_code=0	Xid = 33
SET TIMESTAMP=1794311297/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS dm_messages (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    conversation_id VARCHAR(36) NOT NULL,
    sender_id VARCHAR(36) NOT NULL,
    body TEXT NOT NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    KEY idx_dm_messages_conversation_id (conversation_id),
    KEY idx_dm_messages_sender_id (sender_id),
    KEY idx_dm_messages_created_at (created_at),

    CONSTRAINT fk_dm_messages_conversation
        FOREIGN KEY (conversation_id) REFERENCES dm_conversations(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_dm_messages_sender
        FOREIGN KEY (sender_id) REFERENCES users(id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 19007
#261110 18:55:43 server id 1  end_log_pos 19086 CRC32 0x4fadd82e 	Anonymous_GTID	last_committed=23	sequence_number=24	rbr_only=yes	original_committed_timestamp=1794311743186567	immediate_commit_timestamp=1794311743186567	transaction_length=750
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794311743186567 (2026-11-10 18:55:43.186567 SE Asia Standard Time)
# immediate_commit_timestamp=1794311743186567 (2026-11-10 18:55:43.186567 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311743186567*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19086
#261110 18:55:43 server id 1  end_log_pos 19185 CRC32 0x1556e781 	Query	thread_id=16	exec_time=0	error_code=0
SET TIMESTAMP=1794311743/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
SET @@session.time_zone='SYSTEM'/*!*/;
BEGIN
/*!*/;
# at 19185
#261110 18:55:43 server id 1  end_log_pos 19267 CRC32 0x89dec0f0 	Table_map: `db_stack_underflow`.`users` mapped to number 90
# at 19267
#261110 18:55:43 server id 1  end_log_pos 19436 CRC32 0x84ef880f 	Write_rows: table id 90 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @2='probe'
###   @3='$2y$10$luIKF6Kn6bt4M8bmUJqbQ.MkOCR.tVM0GDW0YudJBjtXkLCHCYnXa'
###   @4='probe@underflow.app'
###   @5=1
###   @6='2026-11-10 18:55:43'
# at 19436
#261110 18:55:43 server id 1  end_log_pos 19523 CRC32 0xe875103d 	Table_map: `db_stack_underflow`.`profiles` mapped to number 97
# at 19523
#261110 18:55:43 server id 1  end_log_pos 19726 CRC32 0x888867eb 	Write_rows: table id 97 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='bf8c16e8-16a5-4b7f-aaa6-b250ffa6678c'
###   @2='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 18:55:43'
# at 19726
#261110 18:55:43 server id 1  end_log_pos 19757 CRC32 0x7b4059d6 	Xid = 72
COMMIT/*!*/;
# at 19757
#261110 18:56:38 server id 1  end_log_pos 19836 CRC32 0x7e8ccc0a 	Anonymous_GTID	last_committed=24	sequence_number=25	rbr_only=yes	original_committed_timestamp=1794311798951146	immediate_commit_timestamp=1794311798951146	transaction_length=396
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794311798951146 (2026-11-10 18:56:38.951146 SE Asia Standard Time)
# immediate_commit_timestamp=1794311798951146 (2026-11-10 18:56:38.951146 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311798951146*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 19836
#261110 18:56:38 server id 1  end_log_pos 19927 CRC32 0xbbee4c1a 	Query	thread_id=24	exec_time=0	error_code=0
SET TIMESTAMP=1794311798/*!*/;
BEGIN
/*!*/;
# at 19927
#261110 18:56:38 server id 1  end_log_pos 20004 CRC32 0x16b94f3a 	Table_map: `db_stack_underflow`.`skills` mapped to number 100
# at 20004
#261110 18:56:38 server id 1  end_log_pos 20122 CRC32 0x66a30475 	Write_rows: table id 100 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='ddbe0a0e-d843-42bb-8749-6b2cc39be223'
###   @2='React'
###   @3=2
###   @4='9da35cf5-cadb-4d88-9318-872df5a77983'
# at 20122
#261110 18:56:38 server id 1  end_log_pos 20153 CRC32 0xd5e95db5 	Xid = 133
COMMIT/*!*/;
# at 20153
#261110 18:56:40 server id 1  end_log_pos 20232 CRC32 0x1e59cc15 	Anonymous_GTID	last_committed=25	sequence_number=26	rbr_only=yes	original_committed_timestamp=1794311800824363	immediate_commit_timestamp=1794311800824363	transaction_length=910
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794311800824363 (2026-11-10 18:56:40.824363 SE Asia Standard Time)
# immediate_commit_timestamp=1794311800824363 (2026-11-10 18:56:40.824363 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311800824363*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 20232
#261110 18:56:40 server id 1  end_log_pos 20323 CRC32 0xa5b8d6d8 	Query	thread_id=25	exec_time=0	error_code=0
SET TIMESTAMP=1794311800/*!*/;
BEGIN
/*!*/;
# at 20323
#261110 18:56:40 server id 1  end_log_pos 20426 CRC32 0x99b038ff 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 94
# at 20426
#261110 18:56:40 server id 1  end_log_pos 20590 CRC32 0xf9bb70dc 	Write_rows: table id 94 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='06467e22-b130-475e-a2e0-078c990af31a'
###   @2='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @3='Probe Collab'
###   @4='Testing the new fields'
###   @5=1
###   @6=3
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794311800
###   @11=1794311800
# at 20590
#261110 18:56:40 server id 1  end_log_pos 20673 CRC32 0xe992432f 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 101
# at 20673
#261110 18:56:40 server id 1  end_log_pos 20824 CRC32 0x19c438e3 	Write_rows: table id 101 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='400675bd-d0b1-4b56-a7c7-6d9770f5d8f7'
###   @2='06467e22-b130-475e-a2e0-078c990af31a'
###   @3='ddbe0a0e-d843-42bb-8749-6b2cc39be223'
###   @4=1794311800
# at 20824
#261110 18:56:40 server id 1  end_log_pos 20903 CRC32 0xbf718a6b 	Table_map: `db_stack_underflow`.`circle` mapped to number 102
# at 20903
#261110 18:56:40 server id 1  end_log_pos 21032 CRC32 0x917fdf95 	Write_rows: table id 102 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='c7c89405-70f0-49b1-b4a5-3ddb095a9c0a'
###   @2='06467e22-b130-475e-a2e0-078c990af31a'
###   @3='Probe Collab'
###   @4=NULL
###   @5='2026-11-10 18:56:40'
# at 21032
#261110 18:56:40 server id 1  end_log_pos 21063 CRC32 0x9719f14b 	Xid = 148
COMMIT/*!*/;
# at 21063
#261110 18:56:43 server id 1  end_log_pos 21142 CRC32 0x5a4b5b48 	Anonymous_GTID	last_committed=26	sequence_number=27	rbr_only=yes	original_committed_timestamp=1794311803182006	immediate_commit_timestamp=1794311803182006	transaction_length=715
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794311803182006 (2026-11-10 18:56:43.182006 SE Asia Standard Time)
# immediate_commit_timestamp=1794311803182006 (2026-11-10 18:56:43.182006 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311803182006*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 21142
#261110 18:56:43 server id 1  end_log_pos 21233 CRC32 0xd773dc42 	Query	thread_id=26	exec_time=0	error_code=0
SET TIMESTAMP=1794311803/*!*/;
BEGIN
/*!*/;
# at 21233
#261110 18:56:43 server id 1  end_log_pos 21330 CRC32 0xbf208021 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 96
# at 21330
#261110 18:56:43 server id 1  end_log_pos 21518 CRC32 0x089aa5e3 	Write_rows: table id 96 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='34ad6c48-478e-409a-ab3e-14f195ed216f'
###   @2='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @3='Probe Post'
###   @4='Hello from the endpoint test'
###   @5=1
###   @6='https://example.com'
###   @7=0
###   @8=1794311803
###   @9=1794311803
# at 21518
#261110 18:56:43 server id 1  end_log_pos 21602 CRC32 0x53842faf 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 104
# at 21602
#261110 18:56:43 server id 1  end_log_pos 21747 CRC32 0x308ee86c 	Write_rows: table id 104 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='b0d6a04f-c6ba-4bd9-936d-10138a650875'
###   @2='34ad6c48-478e-409a-ab3e-14f195ed216f'
###   @3='https://example.com/cover.png'
###   @4=NULL
###   @5=1794311803
# at 21747
#261110 18:56:43 server id 1  end_log_pos 21778 CRC32 0x8daf1a95 	Xid = 183
COMMIT/*!*/;
# at 21778
#261110 18:56:50 server id 1  end_log_pos 21857 CRC32 0xdf7c2c3b 	Anonymous_GTID	last_committed=27	sequence_number=28	rbr_only=yes	original_committed_timestamp=1794311810449158	immediate_commit_timestamp=1794311810449158	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794311810449158 (2026-11-10 18:56:50.449158 SE Asia Standard Time)
# immediate_commit_timestamp=1794311810449158 (2026-11-10 18:56:50.449158 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311810449158*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 21857
#261110 18:56:50 server id 1  end_log_pos 21946 CRC32 0x0a68bc8f 	Query	thread_id=27	exec_time=0	error_code=0
SET TIMESTAMP=1794311810/*!*/;
BEGIN
/*!*/;
# at 21946
#261110 18:56:50 server id 1  end_log_pos 22026 CRC32 0xbc8300aa 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 105
# at 22026
#261110 18:56:50 server id 1  end_log_pos 22177 CRC32 0xe22f969a 	Write_rows: table id 105 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='30cca37a-20be-4a8b-bcfa-0f9126ac3767'
###   @2='34ad6c48-478e-409a-ab3e-14f195ed216f'
###   @3='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @4=1794311810
# at 22177
#261110 18:56:50 server id 1  end_log_pos 22208 CRC32 0x78c0d7e6 	Xid = 207
COMMIT/*!*/;
# at 22208
#261110 18:56:52 server id 1  end_log_pos 22287 CRC32 0x725ef688 	Anonymous_GTID	last_committed=28	sequence_number=29	rbr_only=yes	original_committed_timestamp=1794311812249537	immediate_commit_timestamp=1794311812249537	transaction_length=460
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794311812249537 (2026-11-10 18:56:52.249537 SE Asia Standard Time)
# immediate_commit_timestamp=1794311812249537 (2026-11-10 18:56:52.249537 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311812249537*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22287
#261110 18:56:52 server id 1  end_log_pos 22376 CRC32 0x466dae6d 	Query	thread_id=28	exec_time=0	error_code=0
SET TIMESTAMP=1794311812/*!*/;
BEGIN
/*!*/;
# at 22376
#261110 18:56:52 server id 1  end_log_pos 22458 CRC32 0x6996adbd 	Table_map: `db_stack_underflow`.`comments` mapped to number 106
# at 22458
#261110 18:56:52 server id 1  end_log_pos 22637 CRC32 0xf9e63f95 	Write_rows: table id 106 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='9eab268d-09a6-401e-8a76-d3dcab927887'
###   @2='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @3='34ad6c48-478e-409a-ab3e-14f195ed216f'
###   @4='Komentar probe pertama'
###   @5=1794311812
###   @6=1794311812
# at 22637
#261110 18:56:52 server id 1  end_log_pos 22668 CRC32 0x6168df02 	Xid = 218
COMMIT/*!*/;
# at 22668
#261110 18:56:54 server id 1  end_log_pos 22747 CRC32 0x7b28947a 	Anonymous_GTID	last_committed=29	sequence_number=30	rbr_only=yes	original_committed_timestamp=1794311814032042	immediate_commit_timestamp=1794311814032042	transaction_length=649
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794311814032042 (2026-11-10 18:56:54.032042 SE Asia Standard Time)
# immediate_commit_timestamp=1794311814032042 (2026-11-10 18:56:54.032042 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311814032042*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 22747
#261110 18:56:54 server id 1  end_log_pos 22847 CRC32 0xa7a5b3fa 	Query	thread_id=29	exec_time=0	error_code=0
SET TIMESTAMP=1794311814/*!*/;
BEGIN
/*!*/;
# at 22847
#261110 18:56:54 server id 1  end_log_pos 22944 CRC32 0x396a6037 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 96
# at 22944
#261110 18:56:54 server id 1  end_log_pos 23286 CRC32 0xbf5d2c82 	Update_rows: table id 96 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='34ad6c48-478e-409a-ab3e-14f195ed216f'
###   @2='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @3='Probe Post'
###   @4='Hello from the endpoint test'
###   @5=1
###   @6='https://example.com'
###   @7=0
###   @8=1794311803
###   @9=1794311803
### SET
###   @1='34ad6c48-478e-409a-ab3e-14f195ed216f'
###   @2='9da35cf5-cadb-4d88-9318-872df5a77983'
###   @3='Probe Post'
###   @4='Hello from the endpoint test'
###   @5=1
###   @6='https://example.com'
###   @7=1
###   @8=1794311803
###   @9=1794311814
# at 23286
#261110 18:56:54 server id 1  end_log_pos 23317 CRC32 0x1c05e148 	Xid = 226
COMMIT/*!*/;
# at 23317
#261110 18:57:51 server id 1  end_log_pos 23394 CRC32 0x3eb360f4 	Anonymous_GTID	last_committed=30	sequence_number=31	rbr_only=no	original_committed_timestamp=1794311871082468	immediate_commit_timestamp=1794311871082468	transaction_length=193
# original_commit_timestamp=1794311871082468 (2026-11-10 18:57:51.082468 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871082468 (2026-11-10 18:57:51.082468 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871082468*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23394
#261110 18:57:51 server id 1  end_log_pos 23510 CRC32 0x502b18b8 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 281
SET TIMESTAMP=1794311871/*!*/;
SET @@session.foreign_key_checks=0/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
TRUNCATE TABLE comments
/*!*/;
# at 23510
#261110 18:57:51 server id 1  end_log_pos 23587 CRC32 0x29572a48 	Anonymous_GTID	last_committed=31	sequence_number=32	rbr_only=no	original_committed_timestamp=1794311871107059	immediate_commit_timestamp=1794311871107059	transaction_length=195
# original_commit_timestamp=1794311871107059 (2026-11-10 18:57:51.107059 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871107059 (2026-11-10 18:57:51.107059 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871107059*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23587
#261110 18:57:51 server id 1  end_log_pos 23705 CRC32 0x3daf6688 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 282
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE like_posts
/*!*/;
# at 23705
#261110 18:57:51 server id 1  end_log_pos 23782 CRC32 0xae34237a 	Anonymous_GTID	last_committed=32	sequence_number=33	rbr_only=no	original_committed_timestamp=1794311871130663	immediate_commit_timestamp=1794311871130663	transaction_length=196
# original_commit_timestamp=1794311871130663 (2026-11-10 18:57:51.130663 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871130663 (2026-11-10 18:57:51.130663 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871130663*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23782
#261110 18:57:51 server id 1  end_log_pos 23901 CRC32 0x50f21945 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 283
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE media_posts
/*!*/;
# at 23901
#261110 18:57:51 server id 1  end_log_pos 23978 CRC32 0xe27461c3 	Anonymous_GTID	last_committed=33	sequence_number=34	rbr_only=no	original_committed_timestamp=1794311871169144	immediate_commit_timestamp=1794311871169144	transaction_length=197
# original_commit_timestamp=1794311871169144 (2026-11-10 18:57:51.169144 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871169144 (2026-11-10 18:57:51.169144 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871169144*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 23978
#261110 18:57:51 server id 1  end_log_pos 24098 CRC32 0xebf9fa7f 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 284
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE public_posts
/*!*/;
# at 24098
#261110 18:57:51 server id 1  end_log_pos 24175 CRC32 0x14b777ad 	Anonymous_GTID	last_committed=34	sequence_number=35	rbr_only=no	original_committed_timestamp=1794311871199929	immediate_commit_timestamp=1794311871199929	transaction_length=198
# original_commit_timestamp=1794311871199929 (2026-11-10 18:57:51.199929 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871199929 (2026-11-10 18:57:51.199929 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871199929*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24175
#261110 18:57:51 server id 1  end_log_pos 24296 CRC32 0x02e79408 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 285
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE collab_skills
/*!*/;
# at 24296
#261110 18:57:51 server id 1  end_log_pos 24373 CRC32 0x9a4d4e86 	Anonymous_GTID	last_committed=35	sequence_number=36	rbr_only=no	original_committed_timestamp=1794311871235140	immediate_commit_timestamp=1794311871235140	transaction_length=197
# original_commit_timestamp=1794311871235140 (2026-11-10 18:57:51.235140 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871235140 (2026-11-10 18:57:51.235140 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871235140*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24373
#261110 18:57:51 server id 1  end_log_pos 24493 CRC32 0x18a057d2 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 286
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE collab_media
/*!*/;
# at 24493
#261110 18:57:51 server id 1  end_log_pos 24570 CRC32 0xad78f385 	Anonymous_GTID	last_committed=36	sequence_number=37	rbr_only=no	original_committed_timestamp=1794311871265535	immediate_commit_timestamp=1794311871265535	transaction_length=191
# original_commit_timestamp=1794311871265535 (2026-11-10 18:57:51.265535 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871265535 (2026-11-10 18:57:51.265535 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871265535*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24570
#261110 18:57:51 server id 1  end_log_pos 24684 CRC32 0x7e1a2275 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 287
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE circle
/*!*/;
# at 24684
#261110 18:57:51 server id 1  end_log_pos 24761 CRC32 0x2e264531 	Anonymous_GTID	last_committed=37	sequence_number=38	rbr_only=no	original_committed_timestamp=1794311871294818	immediate_commit_timestamp=1794311871294818	transaction_length=189
# original_commit_timestamp=1794311871294818 (2026-11-10 18:57:51.294818 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871294818 (2026-11-10 18:57:51.294818 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871294818*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24761
#261110 18:57:51 server id 1  end_log_pos 24873 CRC32 0x800e7914 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 288
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE zone
/*!*/;
# at 24873
#261110 18:57:51 server id 1  end_log_pos 24950 CRC32 0x1d437baa 	Anonymous_GTID	last_committed=38	sequence_number=39	rbr_only=no	original_committed_timestamp=1794311871324135	immediate_commit_timestamp=1794311871324135	transaction_length=198
# original_commit_timestamp=1794311871324135 (2026-11-10 18:57:51.324135 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871324135 (2026-11-10 18:57:51.324135 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871324135*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 24950
#261110 18:57:51 server id 1  end_log_pos 25071 CRC32 0xaa11a472 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 289
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE zone_messages
/*!*/;
# at 25071
#261110 18:57:51 server id 1  end_log_pos 25148 CRC32 0xc6bab79a 	Anonymous_GTID	last_committed=39	sequence_number=40	rbr_only=no	original_committed_timestamp=1794311871358338	immediate_commit_timestamp=1794311871358338	transaction_length=199
# original_commit_timestamp=1794311871358338 (2026-11-10 18:57:51.358338 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871358338 (2026-11-10 18:57:51.358338 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871358338*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25148
#261110 18:57:51 server id 1  end_log_pos 25270 CRC32 0xc481c8ca 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 290
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE collaborations
/*!*/;
# at 25270
#261110 18:57:51 server id 1  end_log_pos 25347 CRC32 0x0b68bbed 	Anonymous_GTID	last_committed=40	sequence_number=41	rbr_only=no	original_committed_timestamp=1794311871385981	immediate_commit_timestamp=1794311871385981	transaction_length=203
# original_commit_timestamp=1794311871385981 (2026-11-10 18:57:51.385981 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871385981 (2026-11-10 18:57:51.385981 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871385981*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25347
#261110 18:57:51 server id 1  end_log_pos 25473 CRC32 0xa93bb393 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 291
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE user_collaboration
/*!*/;
# at 25473
#261110 18:57:51 server id 1  end_log_pos 25550 CRC32 0xc728f8da 	Anonymous_GTID	last_committed=41	sequence_number=42	rbr_only=no	original_committed_timestamp=1794311871412876	immediate_commit_timestamp=1794311871412876	transaction_length=211
# original_commit_timestamp=1794311871412876 (2026-11-10 18:57:51.412876 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871412876 (2026-11-10 18:57:51.412876 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871412876*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25550
#261110 18:57:51 server id 1  end_log_pos 25684 CRC32 0x64350a16 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 292
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE collaboration_applications
/*!*/;
# at 25684
#261110 18:57:51 server id 1  end_log_pos 25761 CRC32 0x416a8586 	Anonymous_GTID	last_committed=42	sequence_number=43	rbr_only=no	original_committed_timestamp=1794311871441075	immediate_commit_timestamp=1794311871441075	transaction_length=195
# original_commit_timestamp=1794311871441075 (2026-11-10 18:57:51.441075 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871441075 (2026-11-10 18:57:51.441075 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871441075*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25761
#261110 18:57:51 server id 1  end_log_pos 25879 CRC32 0x946f96d5 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 293
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE user_skill
/*!*/;
# at 25879
#261110 18:57:51 server id 1  end_log_pos 25956 CRC32 0x5cea58ac 	Anonymous_GTID	last_committed=43	sequence_number=44	rbr_only=no	original_committed_timestamp=1794311871470318	immediate_commit_timestamp=1794311871470318	transaction_length=191
# original_commit_timestamp=1794311871470318 (2026-11-10 18:57:51.470318 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871470318 (2026-11-10 18:57:51.470318 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871470318*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 25956
#261110 18:57:51 server id 1  end_log_pos 26070 CRC32 0xbd076582 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 294
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE skills
/*!*/;
# at 26070
#261110 18:57:51 server id 1  end_log_pos 26147 CRC32 0x483a75bb 	Anonymous_GTID	last_committed=44	sequence_number=45	rbr_only=no	original_committed_timestamp=1794311871509485	immediate_commit_timestamp=1794311871509485	transaction_length=193
# original_commit_timestamp=1794311871509485 (2026-11-10 18:57:51.509485 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871509485 (2026-11-10 18:57:51.509485 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871509485*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26147
#261110 18:57:51 server id 1  end_log_pos 26263 CRC32 0xe3481b9a 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 295
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE profiles
/*!*/;
# at 26263
#261110 18:57:51 server id 1  end_log_pos 26340 CRC32 0xebd0022e 	Anonymous_GTID	last_committed=45	sequence_number=46	rbr_only=no	original_committed_timestamp=1794311871541715	immediate_commit_timestamp=1794311871541715	transaction_length=206
# original_commit_timestamp=1794311871541715 (2026-11-10 18:57:51.541715 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871541715 (2026-11-10 18:57:51.541715 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871541715*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26340
#261110 18:57:51 server id 1  end_log_pos 26469 CRC32 0xdd5099dd 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 296
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE profile_social_medias
/*!*/;
# at 26469
#261110 18:57:51 server id 1  end_log_pos 26546 CRC32 0x04c93021 	Anonymous_GTID	last_committed=46	sequence_number=47	rbr_only=no	original_committed_timestamp=1794311871585661	immediate_commit_timestamp=1794311871585661	transaction_length=190
# original_commit_timestamp=1794311871585661 (2026-11-10 18:57:51.585661 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871585661 (2026-11-10 18:57:51.585661 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871585661*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26546
#261110 18:57:51 server id 1  end_log_pos 26659 CRC32 0x53706832 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 297
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE users
/*!*/;
# at 26659
#261110 18:57:51 server id 1  end_log_pos 26736 CRC32 0x3bac4fee 	Anonymous_GTID	last_committed=47	sequence_number=48	rbr_only=no	original_committed_timestamp=1794311871623866	immediate_commit_timestamp=1794311871623866	transaction_length=198
# original_commit_timestamp=1794311871623866 (2026-11-10 18:57:51.623866 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871623866 (2026-11-10 18:57:51.623866 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871623866*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26736
#261110 18:57:51 server id 1  end_log_pos 26857 CRC32 0xb8ce19b9 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 298
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE notifications
/*!*/;
# at 26857
#261110 18:57:51 server id 1  end_log_pos 26934 CRC32 0x7f9499fb 	Anonymous_GTID	last_committed=48	sequence_number=49	rbr_only=no	original_committed_timestamp=1794311871664765	immediate_commit_timestamp=1794311871664765	transaction_length=196
# original_commit_timestamp=1794311871664765 (2026-11-10 18:57:51.664765 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871664765 (2026-11-10 18:57:51.664765 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871664765*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 26934
#261110 18:57:51 server id 1  end_log_pos 27053 CRC32 0x6456edca 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 299
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE dm_messages
/*!*/;
# at 27053
#261110 18:57:51 server id 1  end_log_pos 27130 CRC32 0x85e70ce3 	Anonymous_GTID	last_committed=49	sequence_number=50	rbr_only=no	original_committed_timestamp=1794311871696448	immediate_commit_timestamp=1794311871696448	transaction_length=200
# original_commit_timestamp=1794311871696448 (2026-11-10 18:57:51.696448 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871696448 (2026-11-10 18:57:51.696448 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871696448*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 27130
#261110 18:57:51 server id 1  end_log_pos 27253 CRC32 0xfe8fccad 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 300
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE dm_participants
/*!*/;
# at 27253
#261110 18:57:51 server id 1  end_log_pos 27330 CRC32 0xab2185f1 	Anonymous_GTID	last_committed=50	sequence_number=51	rbr_only=no	original_committed_timestamp=1794311871711248	immediate_commit_timestamp=1794311871711248	transaction_length=201
# original_commit_timestamp=1794311871711248 (2026-11-10 18:57:51.711248 SE Asia Standard Time)
# immediate_commit_timestamp=1794311871711248 (2026-11-10 18:57:51.711248 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794311871711248*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 27330
#261110 18:57:51 server id 1  end_log_pos 27454 CRC32 0x3e21762e 	Query	thread_id=34	exec_time=0	error_code=0	Xid = 301
SET TIMESTAMP=1794311871/*!*/;
TRUNCATE TABLE dm_conversations
/*!*/;
# at 27454
#261110 19:17:53 server id 1  end_log_pos 27533 CRC32 0x4b14bbcb 	Anonymous_GTID	last_committed=51	sequence_number=52	rbr_only=yes	original_committed_timestamp=1794313073808347	immediate_commit_timestamp=1794313073808347	transaction_length=752
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313073808347 (2026-11-10 19:17:53.808347 SE Asia Standard Time)
# immediate_commit_timestamp=1794313073808347 (2026-11-10 19:17:53.808347 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313073808347*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 27533
#261110 19:17:53 server id 1  end_log_pos 27632 CRC32 0x2ab3dc94 	Query	thread_id=35	exec_time=0	error_code=0
SET TIMESTAMP=1794313073/*!*/;
SET @@session.foreign_key_checks=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 27632
#261110 19:17:53 server id 1  end_log_pos 27714 CRC32 0xcb8c202e 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 27714
#261110 19:17:53 server id 1  end_log_pos 27885 CRC32 0x2ee78991 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='bf85feb9-648c-4ff5-9ec6-0090bd72039f'
###   @2='probe2'
###   @3='$2y$10$4sNV/b7MGZdMmb1khwuYGe6.XdoPY6AfXqvdWK.mOO8m/2p0kkapy'
###   @4='probe2@underflow.app'
###   @5=1
###   @6='2026-11-10 19:17:53'
# at 27885
#261110 19:17:53 server id 1  end_log_pos 27972 CRC32 0xe15fb0dc 	Table_map: `db_stack_underflow`.`profiles` mapped to number 111
# at 27972
#261110 19:17:53 server id 1  end_log_pos 28175 CRC32 0xf8dbccd6 	Write_rows: table id 111 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='d8008834-e0e9-450c-a659-60f1a3bd04df'
###   @2='bf85feb9-648c-4ff5-9ec6-0090bd72039f'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:17:53'
# at 28175
#261110 19:17:53 server id 1  end_log_pos 28206 CRC32 0x054ffbc2 	Xid = 314
COMMIT/*!*/;
# at 28206
#261110 19:17:57 server id 1  end_log_pos 28285 CRC32 0x8640f509 	Anonymous_GTID	last_committed=52	sequence_number=53	rbr_only=yes	original_committed_timestamp=1794313077285547	immediate_commit_timestamp=1794313077285547	transaction_length=396
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313077285547 (2026-11-10 19:17:57.285547 SE Asia Standard Time)
# immediate_commit_timestamp=1794313077285547 (2026-11-10 19:17:57.285547 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313077285547*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 28285
#261110 19:17:57 server id 1  end_log_pos 28376 CRC32 0xf1035f18 	Query	thread_id=37	exec_time=0	error_code=0
SET TIMESTAMP=1794313077/*!*/;
BEGIN
/*!*/;
# at 28376
#261110 19:17:57 server id 1  end_log_pos 28453 CRC32 0x259d0365 	Table_map: `db_stack_underflow`.`skills` mapped to number 112
# at 28453
#261110 19:17:57 server id 1  end_log_pos 28571 CRC32 0x850daf31 	Write_rows: table id 112 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='3e06b795-b781-49e3-bb08-61574c3976bc'
###   @2='React'
###   @3=2
###   @4='bf85feb9-648c-4ff5-9ec6-0090bd72039f'
# at 28571
#261110 19:17:57 server id 1  end_log_pos 28602 CRC32 0x04dea9e4 	Xid = 336
COMMIT/*!*/;
# at 28602
#261110 19:17:59 server id 1  end_log_pos 28681 CRC32 0x8b097699 	Anonymous_GTID	last_committed=53	sequence_number=54	rbr_only=yes	original_committed_timestamp=1794313079202041	immediate_commit_timestamp=1794313079202041	transaction_length=928
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313079202041 (2026-11-10 19:17:59.202041 SE Asia Standard Time)
# immediate_commit_timestamp=1794313079202041 (2026-11-10 19:17:59.202041 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313079202041*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 28681
#261110 19:17:59 server id 1  end_log_pos 28772 CRC32 0x01059c51 	Query	thread_id=38	exec_time=0	error_code=0
SET TIMESTAMP=1794313079/*!*/;
BEGIN
/*!*/;
# at 28772
#261110 19:17:59 server id 1  end_log_pos 28875 CRC32 0xea81fe8e 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 109
# at 28875
#261110 19:17:59 server id 1  end_log_pos 29055 CRC32 0xfabe186c 	Write_rows: table id 109 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='54d60d15-b527-4c8d-adfe-b32c0abbb133'
###   @2='bf85feb9-648c-4ff5-9ec6-0090bd72039f'
###   @3='Probe Collab 2'
###   @4='Testing type and due date storage'
###   @5=2
###   @6=3
###   @7='2026:12:25'
###   @8=NULL
###   @9=1
###   @10=1794313079
###   @11=1794313079
# at 29055
#261110 19:17:59 server id 1  end_log_pos 29138 CRC32 0x9097dae3 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 113
# at 29138
#261110 19:17:59 server id 1  end_log_pos 29289 CRC32 0xe25770a0 	Write_rows: table id 113 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='8267f9ba-6a86-49b4-9426-dfc6e234e993'
###   @2='54d60d15-b527-4c8d-adfe-b32c0abbb133'
###   @3='3e06b795-b781-49e3-bb08-61574c3976bc'
###   @4=1794313079
# at 29289
#261110 19:17:59 server id 1  end_log_pos 29368 CRC32 0xc65a2321 	Table_map: `db_stack_underflow`.`circle` mapped to number 114
# at 29368
#261110 19:17:59 server id 1  end_log_pos 29499 CRC32 0x1b8d3744 	Write_rows: table id 114 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='61174b72-d00c-4021-9b38-cfd119564bfa'
###   @2='54d60d15-b527-4c8d-adfe-b32c0abbb133'
###   @3='Probe Collab 2'
###   @4=NULL
###   @5='2026-11-10 19:17:59'
# at 29499
#261110 19:17:59 server id 1  end_log_pos 29530 CRC32 0x21f5f220 	Xid = 351
COMMIT/*!*/;
# at 29530
#261110 19:18:22 server id 1  end_log_pos 29609 CRC32 0xef146a3e 	Anonymous_GTID	last_committed=54	sequence_number=55	rbr_only=yes	original_committed_timestamp=1794313102192887	immediate_commit_timestamp=1794313102192887	transaction_length=703
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313102192887 (2026-11-10 19:18:22.192887 SE Asia Standard Time)
# immediate_commit_timestamp=1794313102192887 (2026-11-10 19:18:22.192887 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313102192887*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 29609
#261110 19:18:22 server id 1  end_log_pos 29700 CRC32 0x5cf58de4 	Query	thread_id=46	exec_time=0	error_code=0
SET TIMESTAMP=1794313102/*!*/;
BEGIN
/*!*/;
# at 29700
#261110 19:18:22 server id 1  end_log_pos 29797 CRC32 0xe72a533a 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 110
# at 29797
#261110 19:18:22 server id 1  end_log_pos 29973 CRC32 0x233b83e5 	Write_rows: table id 110 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='4a666316-1b5e-4bf6-89e5-8bf32853f83f'
###   @2='bf85feb9-648c-4ff5-9ec6-0090bd72039f'
###   @3='Probe Post 2'
###   @4='Feed test post'
###   @5=1
###   @6='https://example.com'
###   @7=0
###   @8=1794313102
###   @9=1794313102
# at 29973
#261110 19:18:22 server id 1  end_log_pos 30057 CRC32 0xbb6d94e6 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 120
# at 30057
#261110 19:18:22 server id 1  end_log_pos 30202 CRC32 0x297dbb86 	Write_rows: table id 120 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='0088258e-2847-459b-a29f-b412af991727'
###   @2='4a666316-1b5e-4bf6-89e5-8bf32853f83f'
###   @3='https://example.com/cover.png'
###   @4=NULL
###   @5=1794313102
# at 30202
#261110 19:18:22 server id 1  end_log_pos 30233 CRC32 0x8f61f717 	Xid = 455
COMMIT/*!*/;
# at 30233
#261110 19:30:08 server id 1  end_log_pos 30312 CRC32 0x628915ca 	Anonymous_GTID	last_committed=55	sequence_number=56	rbr_only=yes	original_committed_timestamp=1794313808117623	immediate_commit_timestamp=1794313808117623	transaction_length=754
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313808117623 (2026-11-10 19:30:08.117623 SE Asia Standard Time)
# immediate_commit_timestamp=1794313808117623 (2026-11-10 19:30:08.117623 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313808117623*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 30312
#261110 19:30:08 server id 1  end_log_pos 30411 CRC32 0x83b1fae1 	Query	thread_id=137	exec_time=0	error_code=0
SET TIMESTAMP=1794313808/*!*/;
BEGIN
/*!*/;
# at 30411
#261110 19:30:08 server id 1  end_log_pos 30493 CRC32 0x8038751b 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 30493
#261110 19:30:08 server id 1  end_log_pos 30666 CRC32 0xa721adeb 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='9e2bf5d7-e398-440e-87df-7527948e1b1d'
###   @2='testuser1'
###   @3='$2y$10$cvxRSq0VNZvRfhFaT0drEeL4cOlj8VhnnKR2r4XV0RjZcGqIbygGy'
###   @4='test1@underflow.app'
###   @5=1
###   @6='2026-11-10 19:30:08'
# at 30666
#261110 19:30:08 server id 1  end_log_pos 30753 CRC32 0x5dc74743 	Table_map: `db_stack_underflow`.`profiles` mapped to number 111
# at 30753
#261110 19:30:08 server id 1  end_log_pos 30956 CRC32 0x0d9aa0e7 	Write_rows: table id 111 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='66ba12d6-c561-4fef-bb4f-eb1d74d0395a'
###   @2='9e2bf5d7-e398-440e-87df-7527948e1b1d'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:30:08'
# at 30956
#261110 19:30:08 server id 1  end_log_pos 30987 CRC32 0xe89cfc37 	Xid = 1378
COMMIT/*!*/;
# at 30987
#261110 19:30:17 server id 1  end_log_pos 31066 CRC32 0xc8119ca3 	Anonymous_GTID	last_committed=56	sequence_number=57	rbr_only=yes	original_committed_timestamp=1794313817214556	immediate_commit_timestamp=1794313817214556	transaction_length=751
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313817214556 (2026-11-10 19:30:17.214556 SE Asia Standard Time)
# immediate_commit_timestamp=1794313817214556 (2026-11-10 19:30:17.214556 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313817214556*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 31066
#261110 19:30:17 server id 1  end_log_pos 31165 CRC32 0x0cace70a 	Query	thread_id=141	exec_time=0	error_code=0
SET TIMESTAMP=1794313817/*!*/;
BEGIN
/*!*/;
# at 31165
#261110 19:30:17 server id 1  end_log_pos 31247 CRC32 0x3887839e 	Table_map: `db_stack_underflow`.`users` mapped to number 108
# at 31247
#261110 19:30:17 server id 1  end_log_pos 31417 CRC32 0xe6c1f46e 	Write_rows: table id 108 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='2be742be-502b-4e66-b620-836cc95491cd'
###   @2='russel'
###   @3='$2y$10$ZnU7L97pUwpXW92uhyQ/wuvTjuZGNwIXlhOtm8F61DlANfYv5Ei.6'
###   @4='other@underflow.app'
###   @5=1
###   @6='2026-11-10 19:30:17'
# at 31417
#261110 19:30:17 server id 1  end_log_pos 31504 CRC32 0xf472373b 	Table_map: `db_stack_underflow`.`profiles` mapped to number 111
# at 31504
#261110 19:30:17 server id 1  end_log_pos 31707 CRC32 0x21f0ef51 	Write_rows: table id 111 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='63be8e65-19c1-46ce-8f29-f1e41e331211'
###   @2='2be742be-502b-4e66-b620-836cc95491cd'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:30:17'
# at 31707
#261110 19:30:17 server id 1  end_log_pos 31738 CRC32 0x72dc317a 	Xid = 1433
COMMIT/*!*/;
# at 31738
#261110 19:31:37 server id 1  end_log_pos 31815 CRC32 0x0c1ec13a 	Anonymous_GTID	last_committed=57	sequence_number=58	rbr_only=no	original_committed_timestamp=1794313897401508	immediate_commit_timestamp=1794313897401508	transaction_length=190
# original_commit_timestamp=1794313897401508 (2026-11-10 19:31:37.401508 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897401508 (2026-11-10 19:31:37.401508 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897401508*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 31815
#261110 19:31:37 server id 1  end_log_pos 31928 CRC32 0x93d3113e 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1562
SET TIMESTAMP=1794313897/*!*/;
SET @@session.foreign_key_checks=0/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
TRUNCATE TABLE users
/*!*/;
# at 31928
#261110 19:31:37 server id 1  end_log_pos 32005 CRC32 0xe5db9d37 	Anonymous_GTID	last_committed=58	sequence_number=59	rbr_only=no	original_committed_timestamp=1794313897430942	immediate_commit_timestamp=1794313897430942	transaction_length=193
# original_commit_timestamp=1794313897430942 (2026-11-10 19:31:37.430942 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897430942 (2026-11-10 19:31:37.430942 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897430942*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32005
#261110 19:31:37 server id 1  end_log_pos 32121 CRC32 0x7bf7d417 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1563
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE profiles
/*!*/;
# at 32121
#261110 19:31:37 server id 1  end_log_pos 32198 CRC32 0x247e9c04 	Anonymous_GTID	last_committed=59	sequence_number=60	rbr_only=no	original_committed_timestamp=1794313897459301	immediate_commit_timestamp=1794313897459301	transaction_length=206
# original_commit_timestamp=1794313897459301 (2026-11-10 19:31:37.459301 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897459301 (2026-11-10 19:31:37.459301 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897459301*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32198
#261110 19:31:37 server id 1  end_log_pos 32327 CRC32 0xc2e304b2 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1564
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE profile_social_medias
/*!*/;
# at 32327
#261110 19:31:37 server id 1  end_log_pos 32404 CRC32 0x8213fa44 	Anonymous_GTID	last_committed=60	sequence_number=61	rbr_only=no	original_committed_timestamp=1794313897490682	immediate_commit_timestamp=1794313897490682	transaction_length=191
# original_commit_timestamp=1794313897490682 (2026-11-10 19:31:37.490682 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897490682 (2026-11-10 19:31:37.490682 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897490682*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32404
#261110 19:31:37 server id 1  end_log_pos 32518 CRC32 0xeddeb57e 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1565
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE skills
/*!*/;
# at 32518
#261110 19:31:37 server id 1  end_log_pos 32595 CRC32 0x0575c58c 	Anonymous_GTID	last_committed=61	sequence_number=62	rbr_only=no	original_committed_timestamp=1794313897513795	immediate_commit_timestamp=1794313897513795	transaction_length=195
# original_commit_timestamp=1794313897513795 (2026-11-10 19:31:37.513795 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897513795 (2026-11-10 19:31:37.513795 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897513795*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32595
#261110 19:31:37 server id 1  end_log_pos 32713 CRC32 0xd3e39d26 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1566
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE user_skill
/*!*/;
# at 32713
#261110 19:31:37 server id 1  end_log_pos 32790 CRC32 0xd4ff6d49 	Anonymous_GTID	last_committed=62	sequence_number=63	rbr_only=no	original_committed_timestamp=1794313897545833	immediate_commit_timestamp=1794313897545833	transaction_length=197
# original_commit_timestamp=1794313897545833 (2026-11-10 19:31:37.545833 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897545833 (2026-11-10 19:31:37.545833 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897545833*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32790
#261110 19:31:37 server id 1  end_log_pos 32910 CRC32 0xd7d4a355 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1567
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE public_posts
/*!*/;
# at 32910
#261110 19:31:37 server id 1  end_log_pos 32987 CRC32 0xd1b37f8b 	Anonymous_GTID	last_committed=63	sequence_number=64	rbr_only=no	original_committed_timestamp=1794313897578418	immediate_commit_timestamp=1794313897578418	transaction_length=196
# original_commit_timestamp=1794313897578418 (2026-11-10 19:31:37.578418 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897578418 (2026-11-10 19:31:37.578418 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897578418*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 32987
#261110 19:31:37 server id 1  end_log_pos 33106 CRC32 0x49264c63 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1568
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE media_posts
/*!*/;
# at 33106
#261110 19:31:37 server id 1  end_log_pos 33183 CRC32 0xe9245ab4 	Anonymous_GTID	last_committed=64	sequence_number=65	rbr_only=no	original_committed_timestamp=1794313897609707	immediate_commit_timestamp=1794313897609707	transaction_length=195
# original_commit_timestamp=1794313897609707 (2026-11-10 19:31:37.609707 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897609707 (2026-11-10 19:31:37.609707 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897609707*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33183
#261110 19:31:37 server id 1  end_log_pos 33301 CRC32 0xf1a84a4a 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1569
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE like_posts
/*!*/;
# at 33301
#261110 19:31:37 server id 1  end_log_pos 33378 CRC32 0x6e8c412f 	Anonymous_GTID	last_committed=65	sequence_number=66	rbr_only=no	original_committed_timestamp=1794313897636221	immediate_commit_timestamp=1794313897636221	transaction_length=193
# original_commit_timestamp=1794313897636221 (2026-11-10 19:31:37.636221 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897636221 (2026-11-10 19:31:37.636221 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897636221*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33378
#261110 19:31:37 server id 1  end_log_pos 33494 CRC32 0x62ca3486 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1570
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE comments
/*!*/;
# at 33494
#261110 19:31:37 server id 1  end_log_pos 33571 CRC32 0x2f9ad9e4 	Anonymous_GTID	last_committed=66	sequence_number=67	rbr_only=no	original_committed_timestamp=1794313897659286	immediate_commit_timestamp=1794313897659286	transaction_length=199
# original_commit_timestamp=1794313897659286 (2026-11-10 19:31:37.659286 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897659286 (2026-11-10 19:31:37.659286 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897659286*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33571
#261110 19:31:37 server id 1  end_log_pos 33693 CRC32 0x313f8329 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1571
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE collaborations
/*!*/;
# at 33693
#261110 19:31:37 server id 1  end_log_pos 33770 CRC32 0xd6acda15 	Anonymous_GTID	last_committed=67	sequence_number=68	rbr_only=no	original_committed_timestamp=1794313897687075	immediate_commit_timestamp=1794313897687075	transaction_length=197
# original_commit_timestamp=1794313897687075 (2026-11-10 19:31:37.687075 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897687075 (2026-11-10 19:31:37.687075 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897687075*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33770
#261110 19:31:37 server id 1  end_log_pos 33890 CRC32 0x89cce37a 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1572
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE collab_media
/*!*/;
# at 33890
#261110 19:31:37 server id 1  end_log_pos 33967 CRC32 0xc2afff9e 	Anonymous_GTID	last_committed=68	sequence_number=69	rbr_only=no	original_committed_timestamp=1794313897717621	immediate_commit_timestamp=1794313897717621	transaction_length=198
# original_commit_timestamp=1794313897717621 (2026-11-10 19:31:37.717621 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897717621 (2026-11-10 19:31:37.717621 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897717621*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 33967
#261110 19:31:37 server id 1  end_log_pos 34088 CRC32 0x0d3b89ab 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1573
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE collab_skills
/*!*/;
# at 34088
#261110 19:31:37 server id 1  end_log_pos 34165 CRC32 0xd3bc899d 	Anonymous_GTID	last_committed=69	sequence_number=70	rbr_only=no	original_committed_timestamp=1794313897744898	immediate_commit_timestamp=1794313897744898	transaction_length=211
# original_commit_timestamp=1794313897744898 (2026-11-10 19:31:37.744898 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897744898 (2026-11-10 19:31:37.744898 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897744898*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34165
#261110 19:31:37 server id 1  end_log_pos 34299 CRC32 0x812eec84 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1574
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE collaboration_applications
/*!*/;
# at 34299
#261110 19:31:37 server id 1  end_log_pos 34376 CRC32 0xd36fbf25 	Anonymous_GTID	last_committed=70	sequence_number=71	rbr_only=no	original_committed_timestamp=1794313897773765	immediate_commit_timestamp=1794313897773765	transaction_length=203
# original_commit_timestamp=1794313897773765 (2026-11-10 19:31:37.773765 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897773765 (2026-11-10 19:31:37.773765 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897773765*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34376
#261110 19:31:37 server id 1  end_log_pos 34502 CRC32 0xd777c6b8 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1575
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE user_collaboration
/*!*/;
# at 34502
#261110 19:31:37 server id 1  end_log_pos 34579 CRC32 0xe4a6bb92 	Anonymous_GTID	last_committed=71	sequence_number=72	rbr_only=no	original_committed_timestamp=1794313897798370	immediate_commit_timestamp=1794313897798370	transaction_length=191
# original_commit_timestamp=1794313897798370 (2026-11-10 19:31:37.798370 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897798370 (2026-11-10 19:31:37.798370 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897798370*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34579
#261110 19:31:37 server id 1  end_log_pos 34693 CRC32 0x6f608ca2 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1576
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE circle
/*!*/;
# at 34693
#261110 19:31:37 server id 1  end_log_pos 34770 CRC32 0x95e66d58 	Anonymous_GTID	last_committed=72	sequence_number=73	rbr_only=no	original_committed_timestamp=1794313897837472	immediate_commit_timestamp=1794313897837472	transaction_length=189
# original_commit_timestamp=1794313897837472 (2026-11-10 19:31:37.837472 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897837472 (2026-11-10 19:31:37.837472 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897837472*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34770
#261110 19:31:37 server id 1  end_log_pos 34882 CRC32 0x38ceb714 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1577
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE zone
/*!*/;
# at 34882
#261110 19:31:37 server id 1  end_log_pos 34959 CRC32 0x2eead1f7 	Anonymous_GTID	last_committed=73	sequence_number=74	rbr_only=no	original_committed_timestamp=1794313897869346	immediate_commit_timestamp=1794313897869346	transaction_length=198
# original_commit_timestamp=1794313897869346 (2026-11-10 19:31:37.869346 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897869346 (2026-11-10 19:31:37.869346 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897869346*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 34959
#261110 19:31:37 server id 1  end_log_pos 35080 CRC32 0xdc345810 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1578
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE zone_messages
/*!*/;
# at 35080
#261110 19:31:37 server id 1  end_log_pos 35157 CRC32 0x03b0f841 	Anonymous_GTID	last_committed=74	sequence_number=75	rbr_only=no	original_committed_timestamp=1794313897897566	immediate_commit_timestamp=1794313897897566	transaction_length=198
# original_commit_timestamp=1794313897897566 (2026-11-10 19:31:37.897566 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897897566 (2026-11-10 19:31:37.897566 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897897566*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35157
#261110 19:31:37 server id 1  end_log_pos 35278 CRC32 0x5e4ca932 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1579
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE notifications
/*!*/;
# at 35278
#261110 19:31:37 server id 1  end_log_pos 35355 CRC32 0xc8435b62 	Anonymous_GTID	last_committed=75	sequence_number=76	rbr_only=no	original_committed_timestamp=1794313897913381	immediate_commit_timestamp=1794313897913381	transaction_length=201
# original_commit_timestamp=1794313897913381 (2026-11-10 19:31:37.913381 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897913381 (2026-11-10 19:31:37.913381 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897913381*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35355
#261110 19:31:37 server id 1  end_log_pos 35479 CRC32 0xf3ac0d24 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1580
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE dm_conversations
/*!*/;
# at 35479
#261110 19:31:37 server id 1  end_log_pos 35556 CRC32 0xed509e25 	Anonymous_GTID	last_committed=76	sequence_number=77	rbr_only=no	original_committed_timestamp=1794313897944187	immediate_commit_timestamp=1794313897944187	transaction_length=200
# original_commit_timestamp=1794313897944187 (2026-11-10 19:31:37.944187 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897944187 (2026-11-10 19:31:37.944187 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897944187*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35556
#261110 19:31:37 server id 1  end_log_pos 35679 CRC32 0xb7cd828b 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1581
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE dm_participants
/*!*/;
# at 35679
#261110 19:31:37 server id 1  end_log_pos 35756 CRC32 0x81c87100 	Anonymous_GTID	last_committed=77	sequence_number=78	rbr_only=no	original_committed_timestamp=1794313897970671	immediate_commit_timestamp=1794313897970671	transaction_length=196
# original_commit_timestamp=1794313897970671 (2026-11-10 19:31:37.970671 SE Asia Standard Time)
# immediate_commit_timestamp=1794313897970671 (2026-11-10 19:31:37.970671 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313897970671*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35756
#261110 19:31:37 server id 1  end_log_pos 35875 CRC32 0xbc584f40 	Query	thread_id=154	exec_time=0	error_code=0	Xid = 1582
SET TIMESTAMP=1794313897/*!*/;
TRUNCATE TABLE dm_messages
/*!*/;
# at 35875
#261110 19:31:57 server id 1  end_log_pos 35954 CRC32 0xa9c07949 	Anonymous_GTID	last_committed=78	sequence_number=79	rbr_only=yes	original_committed_timestamp=1794313917637355	immediate_commit_timestamp=1794313917637355	transaction_length=752
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313917637355 (2026-11-10 19:31:57.637355 SE Asia Standard Time)
# immediate_commit_timestamp=1794313917637355 (2026-11-10 19:31:57.637355 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313917637355*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 35954
#261110 19:31:57 server id 1  end_log_pos 36053 CRC32 0xf948f109 	Query	thread_id=155	exec_time=0	error_code=0
SET TIMESTAMP=1794313917/*!*/;
SET @@session.foreign_key_checks=1/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 36053
#261110 19:31:57 server id 1  end_log_pos 36135 CRC32 0x95002f38 	Table_map: `db_stack_underflow`.`users` mapped to number 136
# at 36135
#261110 19:31:57 server id 1  end_log_pos 36306 CRC32 0x30b99965 	Write_rows: table id 136 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='52251231-7876-4b66-9ac8-758d3bec9732'
###   @2='russel'
###   @3='$2y$10$vBlpR1EKPK8qryfUCWoyVOkKPZNjo6q81CvK8ss9o1Obmn3Qnyz/m'
###   @4='russel@underflow.app'
###   @5=1
###   @6='2026-11-10 19:31:57'
# at 36306
#261110 19:31:57 server id 1  end_log_pos 36393 CRC32 0x563babdd 	Table_map: `db_stack_underflow`.`profiles` mapped to number 140
# at 36393
#261110 19:31:57 server id 1  end_log_pos 36596 CRC32 0x9c9515e3 	Write_rows: table id 140 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='bcee958e-85fb-45f1-934e-e5dbaadff840'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:31:57'
# at 36596
#261110 19:31:57 server id 1  end_log_pos 36627 CRC32 0x31bea109 	Xid = 1595
COMMIT/*!*/;
# at 36627
#261110 19:31:59 server id 1  end_log_pos 36706 CRC32 0x68419406 	Anonymous_GTID	last_committed=79	sequence_number=80	rbr_only=yes	original_committed_timestamp=1794313919470887	immediate_commit_timestamp=1794313919470887	transaction_length=748
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313919470887 (2026-11-10 19:31:59.470887 SE Asia Standard Time)
# immediate_commit_timestamp=1794313919470887 (2026-11-10 19:31:59.470887 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313919470887*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 36706
#261110 19:31:59 server id 1  end_log_pos 36805 CRC32 0xbee48067 	Query	thread_id=156	exec_time=0	error_code=0
SET TIMESTAMP=1794313919/*!*/;
BEGIN
/*!*/;
# at 36805
#261110 19:31:59 server id 1  end_log_pos 36887 CRC32 0xf30d1c75 	Table_map: `db_stack_underflow`.`users` mapped to number 136
# at 36887
#261110 19:31:59 server id 1  end_log_pos 37054 CRC32 0xbcec7c79 	Write_rows: table id 136 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @2='kimi'
###   @3='$2y$10$LYfWwgIo5bSYUmvwvkLY5urKWqs3GjkKsE1v1ndn9o9y0Xb48OLXm'
###   @4='kimi@underflow.app'
###   @5=1
###   @6='2026-11-10 19:31:59'
# at 37054
#261110 19:31:59 server id 1  end_log_pos 37141 CRC32 0x4689efd7 	Table_map: `db_stack_underflow`.`profiles` mapped to number 140
# at 37141
#261110 19:31:59 server id 1  end_log_pos 37344 CRC32 0x6b0ed184 	Write_rows: table id 140 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='36b0e633-a223-40a2-841c-37579b31d600'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:31:59'
# at 37344
#261110 19:31:59 server id 1  end_log_pos 37375 CRC32 0xc6377074 	Xid = 1617
COMMIT/*!*/;
# at 37375
#261110 19:32:32 server id 1  end_log_pos 37454 CRC32 0xa5e3d1ce 	Anonymous_GTID	last_committed=80	sequence_number=81	rbr_only=yes	original_committed_timestamp=1794313952083671	immediate_commit_timestamp=1794313952083671	transaction_length=754
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794313952083671 (2026-11-10 19:32:32.083671 SE Asia Standard Time)
# immediate_commit_timestamp=1794313952083671 (2026-11-10 19:32:32.083671 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794313952083671*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 37454
#261110 19:32:32 server id 1  end_log_pos 37553 CRC32 0xde9efc95 	Query	thread_id=164	exec_time=0	error_code=0
SET TIMESTAMP=1794313952/*!*/;
BEGIN
/*!*/;
# at 37553
#261110 19:32:32 server id 1  end_log_pos 37635 CRC32 0xaeacec16 	Table_map: `db_stack_underflow`.`users` mapped to number 136
# at 37635
#261110 19:32:32 server id 1  end_log_pos 37808 CRC32 0xfbadde60 	Write_rows: table id 136 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='aa29dc59-5df4-4d92-a0e6-5e6af06a8ec5'
###   @2='testuser1'
###   @3='$2y$10$mKUJuZBFrqblduEcO0tnP.lYxYNVWZPusmYt0m.zYEuSw0o6JX3U6'
###   @4='test1@underflow.app'
###   @5=1
###   @6='2026-11-10 19:32:32'
# at 37808
#261110 19:32:32 server id 1  end_log_pos 37895 CRC32 0x567b7453 	Table_map: `db_stack_underflow`.`profiles` mapped to number 140
# at 37895
#261110 19:32:32 server id 1  end_log_pos 38098 CRC32 0xb09d5d38 	Write_rows: table id 140 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='b088de24-f654-4b9c-9c23-8a0435ae90b4'
###   @2='aa29dc59-5df4-4d92-a0e6-5e6af06a8ec5'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:32:32'
# at 38098
#261110 19:32:32 server id 1  end_log_pos 38129 CRC32 0xa7746ce1 	Xid = 1674
COMMIT/*!*/;
# at 38129
#261110 19:50:14 server id 1  end_log_pos 38208 CRC32 0x805007c1 	Anonymous_GTID	last_committed=81	sequence_number=82	rbr_only=yes	original_committed_timestamp=1794315014301477	immediate_commit_timestamp=1794315014301477	transaction_length=756
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794315014301477 (2026-11-10 19:50:14.301477 SE Asia Standard Time)
# immediate_commit_timestamp=1794315014301477 (2026-11-10 19:50:14.301477 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794315014301477*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 38208
#261110 19:50:14 server id 1  end_log_pos 38307 CRC32 0x47c7df83 	Query	thread_id=298	exec_time=0	error_code=0
SET TIMESTAMP=1794315014/*!*/;
BEGIN
/*!*/;
# at 38307
#261110 19:50:14 server id 1  end_log_pos 38389 CRC32 0x07e9db5f 	Table_map: `db_stack_underflow`.`users` mapped to number 136
# at 38389
#261110 19:50:14 server id 1  end_log_pos 38564 CRC32 0xcf0b0d34 	Write_rows: table id 136 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='65689a92-07f4-45e3-83f6-e54de1692f91'
###   @2='tu010431'
###   @3='$2y$10$WnIabc9De1cWqkDWfe.PL.RfwLKxxqClSlmyiAeB/7gXZgNfmV8xO'
###   @4='tu010431@underflow.app'
###   @5=1
###   @6='2026-11-10 19:50:14'
# at 38564
#261110 19:50:14 server id 1  end_log_pos 38651 CRC32 0x916982c7 	Table_map: `db_stack_underflow`.`profiles` mapped to number 140
# at 38651
#261110 19:50:14 server id 1  end_log_pos 38854 CRC32 0x6f5f8f20 	Write_rows: table id 140 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='2430eaf1-9abd-4979-b4eb-a961c9ded17c'
###   @2='65689a92-07f4-45e3-83f6-e54de1692f91'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:50:14'
# at 38854
#261110 19:50:14 server id 1  end_log_pos 38885 CRC32 0x262e6bf9 	Xid = 2930
COMMIT/*!*/;
# at 38885
#261110 19:51:58 server id 1  end_log_pos 38964 CRC32 0xd1618ce5 	Anonymous_GTID	last_committed=82	sequence_number=83	rbr_only=yes	original_committed_timestamp=1794315118952369	immediate_commit_timestamp=1794315118952369	transaction_length=756
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794315118952369 (2026-11-10 19:51:58.952369 SE Asia Standard Time)
# immediate_commit_timestamp=1794315118952369 (2026-11-10 19:51:58.952369 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794315118952369*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 38964
#261110 19:51:58 server id 1  end_log_pos 39063 CRC32 0x5263e641 	Query	thread_id=325	exec_time=0	error_code=0
SET TIMESTAMP=1794315118/*!*/;
BEGIN
/*!*/;
# at 39063
#261110 19:51:58 server id 1  end_log_pos 39145 CRC32 0x993ca50a 	Table_map: `db_stack_underflow`.`users` mapped to number 136
# at 39145
#261110 19:51:58 server id 1  end_log_pos 39320 CRC32 0xcb28d890 	Write_rows: table id 136 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='24292ce2-b60f-415d-ac0e-845b7d89875e'
###   @2='tu115309'
###   @3='$2y$10$6azH44cuPv4guxyg2tGc0Oudty8osPwlCjDfZLPx0e1mtXojcGrZa'
###   @4='tu115309@underflow.app'
###   @5=1
###   @6='2026-11-10 19:51:58'
# at 39320
#261110 19:51:58 server id 1  end_log_pos 39407 CRC32 0x592372be 	Table_map: `db_stack_underflow`.`profiles` mapped to number 140
# at 39407
#261110 19:51:58 server id 1  end_log_pos 39610 CRC32 0x3569929e 	Write_rows: table id 140 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='276581af-5192-43ae-87f2-c9a1f53ff0b3'
###   @2='24292ce2-b60f-415d-ac0e-845b7d89875e'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:51:58'
# at 39610
#261110 19:51:58 server id 1  end_log_pos 39641 CRC32 0xcf9c1263 	Xid = 3131
COMMIT/*!*/;
# at 39641
#261110 19:54:37 server id 1  end_log_pos 39720 CRC32 0x1556f457 	Anonymous_GTID	last_committed=83	sequence_number=84	rbr_only=yes	original_committed_timestamp=1794315277994390	immediate_commit_timestamp=1794315277994390	transaction_length=752
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794315277994390 (2026-11-10 19:54:37.994390 SE Asia Standard Time)
# immediate_commit_timestamp=1794315277994390 (2026-11-10 19:54:37.994390 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794315277994390*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 39720
#261110 19:54:37 server id 1  end_log_pos 39819 CRC32 0xa9c6db74 	Query	thread_id=342	exec_time=0	error_code=0
SET TIMESTAMP=1794315277/*!*/;
BEGIN
/*!*/;
# at 39819
#261110 19:54:37 server id 1  end_log_pos 39901 CRC32 0x5f29c4e6 	Table_map: `db_stack_underflow`.`users` mapped to number 136
# at 39901
#261110 19:54:37 server id 1  end_log_pos 40072 CRC32 0x556ed757 	Write_rows: table id 136 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='8a663f05-f034-4146-8f5d-2bc06f7b7142'
###   @2='probe2'
###   @3='$2y$10$8Aqv7i0j/QF6jfUQm79VfeJMyQNVsAQMEjA.GvJ4yL2eZMD7Ch3LS'
###   @4='probe2@underflow.app'
###   @5=1
###   @6='2026-11-10 19:54:37'
# at 40072
#261110 19:54:37 server id 1  end_log_pos 40159 CRC32 0x9db53d73 	Table_map: `db_stack_underflow`.`profiles` mapped to number 140
# at 40159
#261110 19:54:37 server id 1  end_log_pos 40362 CRC32 0xb46d2573 	Write_rows: table id 140 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='22b9ec4c-3e92-4829-8f1c-3301a7dc7c7d'
###   @2='8a663f05-f034-4146-8f5d-2bc06f7b7142'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 19:54:37'
# at 40362
#261110 19:54:37 server id 1  end_log_pos 40393 CRC32 0x426a3762 	Xid = 3242
COMMIT/*!*/;
# at 40393
#261110 19:54:48 server id 1  end_log_pos 40472 CRC32 0x1ad3541b 	Anonymous_GTID	last_committed=84	sequence_number=85	rbr_only=yes	original_committed_timestamp=1794315288852536	immediate_commit_timestamp=1794315288852536	transaction_length=396
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794315288852536 (2026-11-10 19:54:48.852536 SE Asia Standard Time)
# immediate_commit_timestamp=1794315288852536 (2026-11-10 19:54:48.852536 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794315288852536*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 40472
#261110 19:54:48 server id 1  end_log_pos 40563 CRC32 0x0e219ef8 	Query	thread_id=345	exec_time=0	error_code=0
SET TIMESTAMP=1794315288/*!*/;
BEGIN
/*!*/;
# at 40563
#261110 19:54:48 server id 1  end_log_pos 40640 CRC32 0xd7fd755f 	Table_map: `db_stack_underflow`.`skills` mapped to number 139
# at 40640
#261110 19:54:48 server id 1  end_log_pos 40758 CRC32 0x884330dd 	Write_rows: table id 139 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='bb22efb9-8423-447e-bc03-35f226b0ac93'
###   @2='React'
###   @3=2
###   @4='8a663f05-f034-4146-8f5d-2bc06f7b7142'
# at 40758
#261110 19:54:48 server id 1  end_log_pos 40789 CRC32 0xb570a9cc 	Xid = 3269
COMMIT/*!*/;
# at 40789
#261110 19:55:16 server id 1  end_log_pos 40868 CRC32 0xa869084b 	Anonymous_GTID	last_committed=85	sequence_number=86	rbr_only=yes	original_committed_timestamp=1794315316437635	immediate_commit_timestamp=1794315316437635	transaction_length=932
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794315316437635 (2026-11-10 19:55:16.437635 SE Asia Standard Time)
# immediate_commit_timestamp=1794315316437635 (2026-11-10 19:55:16.437635 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794315316437635*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 40868
#261110 19:55:16 server id 1  end_log_pos 40959 CRC32 0x61b9dca3 	Query	thread_id=349	exec_time=0	error_code=0
SET TIMESTAMP=1794315316/*!*/;
BEGIN
/*!*/;
# at 40959
#261110 19:55:16 server id 1  end_log_pos 41062 CRC32 0xc03ea706 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 137
# at 41062
#261110 19:55:16 server id 1  end_log_pos 41246 CRC32 0x839e8e97 	Write_rows: table id 137 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='9dd007e1-21a8-433d-afeb-b49e6e2656c0'
###   @2='8a663f05-f034-4146-8f5d-2bc06f7b7142'
###   @3='Probe Collab 2'
###   @4='Probe collab for the fullstack check.'
###   @5=2
###   @6=3
###   @7='2026:12:25'
###   @8=NULL
###   @9=1
###   @10=1794315316
###   @11=1794315316
# at 41246
#261110 19:55:16 server id 1  end_log_pos 41329 CRC32 0xe4fdec2d 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 143
# at 41329
#261110 19:55:16 server id 1  end_log_pos 41480 CRC32 0xce02d0a2 	Write_rows: table id 143 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='028a2009-c598-4522-a910-466410538483'
###   @2='9dd007e1-21a8-433d-afeb-b49e6e2656c0'
###   @3='bb22efb9-8423-447e-bc03-35f226b0ac93'
###   @4=1794315316
# at 41480
#261110 19:55:16 server id 1  end_log_pos 41559 CRC32 0x55aebf0f 	Table_map: `db_stack_underflow`.`circle` mapped to number 141
# at 41559
#261110 19:55:16 server id 1  end_log_pos 41690 CRC32 0xf67ae31f 	Write_rows: table id 141 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='9fa12f98-2cba-44c3-b2f7-ca4f86857a61'
###   @2='9dd007e1-21a8-433d-afeb-b49e6e2656c0'
###   @3='Probe Collab 2'
###   @4=NULL
###   @5='2026-11-10 19:55:16'
# at 41690
#261110 19:55:16 server id 1  end_log_pos 41721 CRC32 0xb1f4a23e 	Xid = 3299
COMMIT/*!*/;
# at 41721
#261110 19:55:18 server id 1  end_log_pos 41800 CRC32 0xfa9eda56 	Anonymous_GTID	last_committed=86	sequence_number=87	rbr_only=yes	original_committed_timestamp=1794315318184677	immediate_commit_timestamp=1794315318184677	transaction_length=684
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794315318184677 (2026-11-10 19:55:18.184677 SE Asia Standard Time)
# immediate_commit_timestamp=1794315318184677 (2026-11-10 19:55:18.184677 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794315318184677*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 41800
#261110 19:55:18 server id 1  end_log_pos 41891 CRC32 0x731fbbf0 	Query	thread_id=350	exec_time=0	error_code=0
SET TIMESTAMP=1794315318/*!*/;
BEGIN
/*!*/;
# at 41891
#261110 19:55:18 server id 1  end_log_pos 41988 CRC32 0x1f76140b 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 138
# at 41988
#261110 19:55:18 server id 1  end_log_pos 42145 CRC32 0x7a10f9f3 	Write_rows: table id 138 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='ce9acf46-38be-483c-b2e9-a6b52dcdfc08'
###   @2='8a663f05-f034-4146-8f5d-2bc06f7b7142'
###   @3='Feed test post'
###   @4='Feed test post'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794315318
###   @9=1794315318
# at 42145
#261110 19:55:18 server id 1  end_log_pos 42229 CRC32 0xc80d8abe 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 150
# at 42229
#261110 19:55:18 server id 1  end_log_pos 42374 CRC32 0xc4d60c24 	Write_rows: table id 150 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='4a42c478-650d-45e4-803f-49e0acbc1526'
###   @2='ce9acf46-38be-483c-b2e9-a6b52dcdfc08'
###   @3='https://example.com/cover.png'
###   @4=NULL
###   @5=1794315318
# at 42374
#261110 19:55:18 server id 1  end_log_pos 42405 CRC32 0x7126e8e5 	Xid = 3334
COMMIT/*!*/;
# at 42405
#261110 20:46:36 server id 1  end_log_pos 42484 CRC32 0x29a2b69a 	Anonymous_GTID	last_committed=87	sequence_number=88	rbr_only=no	original_committed_timestamp=1794318396950250	immediate_commit_timestamp=1794318396950250	transaction_length=288
# original_commit_timestamp=1794318396950250 (2026-11-10 20:46:36.950250 SE Asia Standard Time)
# immediate_commit_timestamp=1794318396950250 (2026-11-10 20:46:36.950250 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318396950250*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 42484
#261110 20:46:36 server id 1  end_log_pos 42693 CRC32 0xacdc7fa1 	Query	thread_id=382	exec_time=0	error_code=0	Xid = 3681
SET TIMESTAMP=1794318396/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE public_posts ADD COLUMN deleted_at TIMESTAMP NULL DEFAULT NULL AFTER updated_at
/*!*/;
# at 42693
#261110 20:46:36 server id 1  end_log_pos 42772 CRC32 0xf97c0c74 	Anonymous_GTID	last_committed=88	sequence_number=89	rbr_only=no	original_committed_timestamp=1794318397008671	immediate_commit_timestamp=1794318397008671	transaction_length=290
# original_commit_timestamp=1794318397008671 (2026-11-10 20:46:37.008671 SE Asia Standard Time)
# immediate_commit_timestamp=1794318397008671 (2026-11-10 20:46:37.008671 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318397008671*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 42772
#261110 20:46:36 server id 1  end_log_pos 42983 CRC32 0x2c22be1b 	Query	thread_id=382	exec_time=1	error_code=0	Xid = 3686
SET TIMESTAMP=1794318396/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE collaborations ADD COLUMN deleted_at TIMESTAMP NULL DEFAULT NULL AFTER updated_at
/*!*/;
# at 42983
#261110 20:46:37 server id 1  end_log_pos 43062 CRC32 0xc62f75f2 	Anonymous_GTID	last_committed=89	sequence_number=90	rbr_only=no	original_committed_timestamp=1794318397032223	immediate_commit_timestamp=1794318397032223	transaction_length=284
# original_commit_timestamp=1794318397032223 (2026-11-10 20:46:37.032223 SE Asia Standard Time)
# immediate_commit_timestamp=1794318397032223 (2026-11-10 20:46:37.032223 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318397032223*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 43062
#261110 20:46:37 server id 1  end_log_pos 43267 CRC32 0x9a798de0 	Query	thread_id=382	exec_time=0	error_code=0	Xid = 3691
SET TIMESTAMP=1794318397/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE comments ADD COLUMN deleted_at TIMESTAMP NULL DEFAULT NULL AFTER updated_at
/*!*/;
# at 43267
#261110 20:46:37 server id 1  end_log_pos 43346 CRC32 0x5f205ad3 	Anonymous_GTID	last_committed=90	sequence_number=91	rbr_only=yes	original_committed_timestamp=1794318397376592	immediate_commit_timestamp=1794318397376592	transaction_length=690
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318397376592 (2026-11-10 20:46:37.376592 SE Asia Standard Time)
# immediate_commit_timestamp=1794318397376592 (2026-11-10 20:46:37.376592 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318397376592*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 43346
#261110 20:46:37 server id 1  end_log_pos 43437 CRC32 0x6011d05b 	Query	thread_id=385	exec_time=0	error_code=0
SET TIMESTAMP=1794318397/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 43437
#261110 20:46:37 server id 1  end_log_pos 43536 CRC32 0xe797797d 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 161
# at 43536
#261110 20:46:37 server id 1  end_log_pos 43700 CRC32 0xa5f845b8 	Write_rows: table id 161 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='43990452-9415-45bc-8265-2531eb5da0dc'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 397187'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794318397
###   @9=1794318397
###   @10=NULL
# at 43700
#261110 20:46:37 server id 1  end_log_pos 43784 CRC32 0xea803a5e 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 43784
#261110 20:46:37 server id 1  end_log_pos 43926 CRC32 0xcaaa8506 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='9054cb71-7853-4950-8ae0-1056dac1d0e4'
###   @2='43990452-9415-45bc-8265-2531eb5da0dc'
###   @3='https://example.com/sd.png'
###   @4=NULL
###   @5=1794318397
# at 43926
#261110 20:46:37 server id 1  end_log_pos 43957 CRC32 0xd7efc7c6 	Xid = 3705
COMMIT/*!*/;
# at 43957
#261110 20:46:37 server id 1  end_log_pos 44036 CRC32 0x844a4637 	Anonymous_GTID	last_committed=91	sequence_number=92	rbr_only=yes	original_committed_timestamp=1794318397400519	immediate_commit_timestamp=1794318397400519	transaction_length=457
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318397400519 (2026-11-10 20:46:37.400519 SE Asia Standard Time)
# immediate_commit_timestamp=1794318397400519 (2026-11-10 20:46:37.400519 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318397400519*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44036
#261110 20:46:37 server id 1  end_log_pos 44125 CRC32 0x00d0484d 	Query	thread_id=386	exec_time=0	error_code=0
SET TIMESTAMP=1794318397/*!*/;
BEGIN
/*!*/;
# at 44125
#261110 20:46:37 server id 1  end_log_pos 44209 CRC32 0x61746e82 	Table_map: `db_stack_underflow`.`comments` mapped to number 164
# at 44209
#261110 20:46:37 server id 1  end_log_pos 44383 CRC32 0x3e194bc7 	Write_rows: table id 164 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='3e7c730b-883a-428d-aa02-a26edb8946f2'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='43990452-9415-45bc-8265-2531eb5da0dc'
###   @4='SD comment 397187'
###   @5=1794318397
###   @6=1794318397
###   @7=NULL
# at 44383
#261110 20:46:37 server id 1  end_log_pos 44414 CRC32 0x0f5626b6 	Xid = 3726
COMMIT/*!*/;
# at 44414
#261110 20:46:37 server id 1  end_log_pos 44493 CRC32 0x331af61d 	Anonymous_GTID	last_committed=92	sequence_number=93	rbr_only=yes	original_committed_timestamp=1794318397519614	immediate_commit_timestamp=1794318397519614	transaction_length=615
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318397519614 (2026-11-10 20:46:37.519614 SE Asia Standard Time)
# immediate_commit_timestamp=1794318397519614 (2026-11-10 20:46:37.519614 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318397519614*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 44493
#261110 20:46:37 server id 1  end_log_pos 44601 CRC32 0x3b1b44e4 	Query	thread_id=390	exec_time=0	error_code=0
SET TIMESTAMP=1794318397/*!*/;
BEGIN
/*!*/;
# at 44601
#261110 20:46:37 server id 1  end_log_pos 44700 CRC32 0x3e668c92 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 161
# at 44700
#261110 20:46:37 server id 1  end_log_pos 44998 CRC32 0xd24cf2ce 	Update_rows: table id 161 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='43990452-9415-45bc-8265-2531eb5da0dc'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 397187'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794318397
###   @9=1794318397
###   @10=NULL
### SET
###   @1='43990452-9415-45bc-8265-2531eb5da0dc'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 397187'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794318397
###   @9=1794318397
###   @10=1794318397
# at 44998
#261110 20:46:37 server id 1  end_log_pos 45029 CRC32 0xceb12f00 	Xid = 3773
COMMIT/*!*/;
# at 45029
#261110 20:46:37 server id 1  end_log_pos 45108 CRC32 0xc7c7f286 	Anonymous_GTID	last_committed=93	sequence_number=94	rbr_only=yes	original_committed_timestamp=1794318397535709	immediate_commit_timestamp=1794318397535709	transaction_length=618
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318397535709 (2026-11-10 20:46:37.535709 SE Asia Standard Time)
# immediate_commit_timestamp=1794318397535709 (2026-11-10 20:46:37.535709 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318397535709*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 45108
#261110 20:46:37 server id 1  end_log_pos 45214 CRC32 0x1340c8ea 	Query	thread_id=391	exec_time=0	error_code=0
SET TIMESTAMP=1794318397/*!*/;
BEGIN
/*!*/;
# at 45214
#261110 20:46:37 server id 1  end_log_pos 45298 CRC32 0x3f6cf9ac 	Table_map: `db_stack_underflow`.`comments` mapped to number 164
# at 45298
#261110 20:46:37 server id 1  end_log_pos 45616 CRC32 0x8b28c293 	Update_rows: table id 164 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='3e7c730b-883a-428d-aa02-a26edb8946f2'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='43990452-9415-45bc-8265-2531eb5da0dc'
###   @4='SD comment 397187'
###   @5=1794318397
###   @6=1794318397
###   @7=NULL
### SET
###   @1='3e7c730b-883a-428d-aa02-a26edb8946f2'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='43990452-9415-45bc-8265-2531eb5da0dc'
###   @4='SD comment 397187'
###   @5=1794318397
###   @6=1794318397
###   @7=1794318397
# at 45616
#261110 20:46:37 server id 1  end_log_pos 45647 CRC32 0xde0f2e20 	Xid = 3781
COMMIT/*!*/;
# at 45647
#261110 20:47:03 server id 1  end_log_pos 45726 CRC32 0xd6d34a75 	Anonymous_GTID	last_committed=94	sequence_number=95	rbr_only=yes	original_committed_timestamp=1794318423404990	immediate_commit_timestamp=1794318423404990	transaction_length=690
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423404990 (2026-11-10 20:47:03.404990 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423404990 (2026-11-10 20:47:03.404990 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423404990*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 45726
#261110 20:47:03 server id 1  end_log_pos 45817 CRC32 0xc96d6852 	Query	thread_id=397	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 45817
#261110 20:47:03 server id 1  end_log_pos 45916 CRC32 0x1103be91 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 161
# at 45916
#261110 20:47:03 server id 1  end_log_pos 46080 CRC32 0xb58b2569 	Write_rows: table id 161 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 423240'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794318423
###   @9=1794318423
###   @10=NULL
# at 46080
#261110 20:47:03 server id 1  end_log_pos 46164 CRC32 0xfdcf5634 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 46164
#261110 20:47:03 server id 1  end_log_pos 46306 CRC32 0xebe926f9 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='b552083e-c46c-4e00-85af-10352089d3e5'
###   @2='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @3='https://example.com/sd.png'
###   @4=NULL
###   @5=1794318423
# at 46306
#261110 20:47:03 server id 1  end_log_pos 46337 CRC32 0x6b2ccd44 	Xid = 3827
COMMIT/*!*/;
# at 46337
#261110 20:47:03 server id 1  end_log_pos 46416 CRC32 0x16ab2fc6 	Anonymous_GTID	last_committed=95	sequence_number=96	rbr_only=yes	original_committed_timestamp=1794318423425671	immediate_commit_timestamp=1794318423425671	transaction_length=457
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423425671 (2026-11-10 20:47:03.425671 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423425671 (2026-11-10 20:47:03.425671 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423425671*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 46416
#261110 20:47:03 server id 1  end_log_pos 46505 CRC32 0xb5bf660a 	Query	thread_id=398	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 46505
#261110 20:47:03 server id 1  end_log_pos 46589 CRC32 0xa01c8226 	Table_map: `db_stack_underflow`.`comments` mapped to number 164
# at 46589
#261110 20:47:03 server id 1  end_log_pos 46763 CRC32 0xb2feee0c 	Write_rows: table id 164 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='b878ac6b-c90b-4074-8f18-0e86ec898558'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @4='SD comment 423240'
###   @5=1794318423
###   @6=1794318423
###   @7=NULL
# at 46763
#261110 20:47:03 server id 1  end_log_pos 46794 CRC32 0x5f6281dc 	Xid = 3848
COMMIT/*!*/;
# at 46794
#261110 20:47:03 server id 1  end_log_pos 46873 CRC32 0x4e22f0b9 	Anonymous_GTID	last_committed=96	sequence_number=97	rbr_only=yes	original_committed_timestamp=1794318423444421	immediate_commit_timestamp=1794318423444421	transaction_length=404
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423444421 (2026-11-10 20:47:03.444421 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423444421 (2026-11-10 20:47:03.444421 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423444421*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 46873
#261110 20:47:03 server id 1  end_log_pos 46964 CRC32 0x7dc62dcc 	Query	thread_id=399	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 46964
#261110 20:47:03 server id 1  end_log_pos 47041 CRC32 0xb03a8f79 	Table_map: `db_stack_underflow`.`skills` mapped to number 139
# at 47041
#261110 20:47:03 server id 1  end_log_pos 47167 CRC32 0x8e47494a 	Write_rows: table id 139 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='b244c968-de31-48d9-a962-0e5086a9160d'
###   @2='SDSkill423240'
###   @3=2
###   @4='52251231-7876-4b66-9ac8-758d3bec9732'
# at 47167
#261110 20:47:03 server id 1  end_log_pos 47198 CRC32 0xb492fc1a 	Xid = 3858
COMMIT/*!*/;
# at 47198
#261110 20:47:03 server id 1  end_log_pos 47277 CRC32 0x88286105 	Anonymous_GTID	last_committed=97	sequence_number=98	rbr_only=yes	original_committed_timestamp=1794318423470785	immediate_commit_timestamp=1794318423470785	transaction_length=921
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423470785 (2026-11-10 20:47:03.470785 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423470785 (2026-11-10 20:47:03.470785 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423470785*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 47277
#261110 20:47:03 server id 1  end_log_pos 47368 CRC32 0xef3fe89f 	Query	thread_id=400	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 47368
#261110 20:47:03 server id 1  end_log_pos 47473 CRC32 0xe3700e7d 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 162
# at 47473
#261110 20:47:03 server id 1  end_log_pos 47642 CRC32 0x6fa39cfb 	Write_rows: table id 162 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='a2cac12e-286e-4b4d-80c6-b4742e7ab0d1'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD collab 423240'
###   @4='soft delete test collab'
###   @5=2
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794318423
###   @11=1794318423
###   @12=NULL
# at 47642
#261110 20:47:03 server id 1  end_log_pos 47725 CRC32 0xe41f375c 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 167
# at 47725
#261110 20:47:03 server id 1  end_log_pos 47876 CRC32 0xd682663b 	Write_rows: table id 167 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='fceddc67-36cb-4e48-8cff-7d13e2d32c19'
###   @2='a2cac12e-286e-4b4d-80c6-b4742e7ab0d1'
###   @3='b244c968-de31-48d9-a962-0e5086a9160d'
###   @4=1794318423
# at 47876
#261110 20:47:03 server id 1  end_log_pos 47955 CRC32 0x2b5be197 	Table_map: `db_stack_underflow`.`circle` mapped to number 169
# at 47955
#261110 20:47:03 server id 1  end_log_pos 48088 CRC32 0x1eb2e3c6 	Write_rows: table id 169 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='9d36bf43-494a-4fbd-bf73-a7e9a37010fc'
###   @2='a2cac12e-286e-4b4d-80c6-b4742e7ab0d1'
###   @3='SD collab 423240'
###   @4=NULL
###   @5='2026-11-10 20:47:03'
# at 48088
#261110 20:47:03 server id 1  end_log_pos 48119 CRC32 0xe25bac30 	Xid = 3873
COMMIT/*!*/;
# at 48119
#261110 20:47:03 server id 1  end_log_pos 48198 CRC32 0x9afe55f0 	Anonymous_GTID	last_committed=98	sequence_number=99	rbr_only=yes	original_committed_timestamp=1794318423545046	immediate_commit_timestamp=1794318423545046	transaction_length=615
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423545046 (2026-11-10 20:47:03.545046 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423545046 (2026-11-10 20:47:03.545046 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423545046*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 48198
#261110 20:47:03 server id 1  end_log_pos 48306 CRC32 0x782e53c5 	Query	thread_id=404	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 48306
#261110 20:47:03 server id 1  end_log_pos 48405 CRC32 0xcad562a4 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 161
# at 48405
#261110 20:47:03 server id 1  end_log_pos 48703 CRC32 0x4d88f1d1 	Update_rows: table id 161 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 423240'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794318423
###   @9=1794318423
###   @10=NULL
### SET
###   @1='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 423240'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794318423
###   @9=1794318423
###   @10=1794318423
# at 48703
#261110 20:47:03 server id 1  end_log_pos 48734 CRC32 0x6107a0fb 	Xid = 3949
COMMIT/*!*/;
# at 48734
#261110 20:47:03 server id 1  end_log_pos 48813 CRC32 0xb5458e37 	Anonymous_GTID	last_committed=99	sequence_number=100	rbr_only=yes	original_committed_timestamp=1794318423563724	immediate_commit_timestamp=1794318423563724	transaction_length=618
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423563724 (2026-11-10 20:47:03.563724 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423563724 (2026-11-10 20:47:03.563724 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423563724*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 48813
#261110 20:47:03 server id 1  end_log_pos 48919 CRC32 0xea02c921 	Query	thread_id=405	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 48919
#261110 20:47:03 server id 1  end_log_pos 49003 CRC32 0xf818d213 	Table_map: `db_stack_underflow`.`comments` mapped to number 164
# at 49003
#261110 20:47:03 server id 1  end_log_pos 49321 CRC32 0xad964e13 	Update_rows: table id 164 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='b878ac6b-c90b-4074-8f18-0e86ec898558'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @4='SD comment 423240'
###   @5=1794318423
###   @6=1794318423
###   @7=NULL
### SET
###   @1='b878ac6b-c90b-4074-8f18-0e86ec898558'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @4='SD comment 423240'
###   @5=1794318423
###   @6=1794318423
###   @7=1794318423
# at 49321
#261110 20:47:03 server id 1  end_log_pos 49352 CRC32 0x93486269 	Xid = 3957
COMMIT/*!*/;
# at 49352
#261110 20:47:03 server id 1  end_log_pos 49431 CRC32 0x04e07867 	Anonymous_GTID	last_committed=100	sequence_number=101	rbr_only=yes	original_committed_timestamp=1794318423585411	immediate_commit_timestamp=1794318423585411	transaction_length=631
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423585411 (2026-11-10 20:47:03.585411 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423585411 (2026-11-10 20:47:03.585411 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423585411*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 49431
#261110 20:47:03 server id 1  end_log_pos 49539 CRC32 0xf2e49377 	Query	thread_id=406	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 49539
#261110 20:47:03 server id 1  end_log_pos 49644 CRC32 0xd7c97ee9 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 162
# at 49644
#261110 20:47:03 server id 1  end_log_pos 49952 CRC32 0xe85bd4f1 	Update_rows: table id 162 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='a2cac12e-286e-4b4d-80c6-b4742e7ab0d1'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD collab 423240'
###   @4='soft delete test collab'
###   @5=2
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794318423
###   @11=1794318423
###   @12=NULL
### SET
###   @1='a2cac12e-286e-4b4d-80c6-b4742e7ab0d1'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD collab 423240'
###   @4='soft delete test collab'
###   @5=2
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794318423
###   @11=1794318423
###   @12=1794318423
# at 49952
#261110 20:47:03 server id 1  end_log_pos 49983 CRC32 0x8a97f9c5 	Xid = 3977
COMMIT/*!*/;
# at 49983
#261110 20:47:03 server id 1  end_log_pos 50062 CRC32 0xba78d2e8 	Anonymous_GTID	last_committed=101	sequence_number=102	rbr_only=yes	original_committed_timestamp=1794318423627644	immediate_commit_timestamp=1794318423627644	transaction_length=611
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794318423627644 (2026-11-10 20:47:03.627644 SE Asia Standard Time)
# immediate_commit_timestamp=1794318423627644 (2026-11-10 20:47:03.627644 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794318423627644*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 50062
#261110 20:47:03 server id 1  end_log_pos 50162 CRC32 0xedf53e97 	Query	thread_id=409	exec_time=0	error_code=0
SET TIMESTAMP=1794318423/*!*/;
BEGIN
/*!*/;
# at 50162
#261110 20:47:03 server id 1  end_log_pos 50261 CRC32 0x31c2dbab 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 161
# at 50261
#261110 20:47:03 server id 1  end_log_pos 50563 CRC32 0x00a17779 	Update_rows: table id 161 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 423240'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794318423
###   @9=1794318423
###   @10=1794318423
### SET
###   @1='8b123d24-0e7b-4f99-9fea-d7edf20d3bca'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='SD post 423240'
###   @4='soft delete test post'
###   @5=2
###   @6=NULL
###   @7=1
###   @8=1794318423
###   @9=1794318423
###   @10=1794318423
# at 50563
#261110 20:47:03 server id 1  end_log_pos 50594 CRC32 0x94b5f5a9 	Xid = 4007
COMMIT/*!*/;
# at 50594
#261110 20:57:52 server id 1  end_log_pos 50673 CRC32 0x40f7a3a7 	Anonymous_GTID	last_committed=102	sequence_number=103	rbr_only=no	original_committed_timestamp=1794319072843373	immediate_commit_timestamp=1794319072843373	transaction_length=278
# original_commit_timestamp=1794319072843373 (2026-11-10 20:57:52.843373 SE Asia Standard Time)
# immediate_commit_timestamp=1794319072843373 (2026-11-10 20:57:52.843373 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794319072843373*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 50673
#261110 20:57:52 server id 1  end_log_pos 50872 CRC32 0x615b3430 	Query	thread_id=413	exec_time=0	error_code=0	Xid = 4032
SET TIMESTAMP=1794319072/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
ALTER TABLE users ADD COLUMN google_id VARCHAR(255) NULL UNIQUE AFTER email
/*!*/;
# at 50872
#261110 21:13:56 server id 1  end_log_pos 50951 CRC32 0x6d804be7 	Anonymous_GTID	last_committed=103	sequence_number=104	rbr_only=yes	original_committed_timestamp=1794320036992000	immediate_commit_timestamp=1794320036992000	transaction_length=817
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794320036992000 (2026-11-10 21:13:56.992000 SE Asia Standard Time)
# immediate_commit_timestamp=1794320036992000 (2026-11-10 21:13:56.992000 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794320036992000*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 50951
#261110 21:13:56 server id 1  end_log_pos 51050 CRC32 0xf4d90c20 	Query	thread_id=417	exec_time=0	error_code=0
SET TIMESTAMP=1794320036/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 51050
#261110 21:13:56 server id 1  end_log_pos 51135 CRC32 0x9ffbdf01 	Table_map: `db_stack_underflow`.`users` mapped to number 172
# at 51135
#261110 21:13:56 server id 1  end_log_pos 51339 CRC32 0xcd49081d 	Write_rows: table id 172 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @2='rakaalfarezi1'
###   @3='$2y$10$CTGeOBTq9o34a0YSU.ozNeaJvJPWIeM.yLTI2OOIG1oOnfSp3kT9u'
###   @4='rakaalfarezi1@gmail.com'
###   @5='116785961823560020039'
###   @6=1
###   @7='2026-11-10 21:13:56'
# at 51339
#261110 21:13:56 server id 1  end_log_pos 51426 CRC32 0xeef2ee9c 	Table_map: `db_stack_underflow`.`profiles` mapped to number 174
# at 51426
#261110 21:13:56 server id 1  end_log_pos 51658 CRC32 0xcbab602a 	Write_rows: table id 174 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='a9cb5519-1100-4ca4-a1ba-fc2a7d0995de'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='Raka Alfarezi'
###   @4=''
###   @5='https://lh3.googleusercontent.com/a/ACg8ocLnS7vrO8hJ_WiBTD3fbeAVsEPTF0Czr8VC2tLJ6oWo-vuv-A=s96-c'
###   @6=''
###   @7='2026-11-10 21:13:56'
# at 51658
#261110 21:13:56 server id 1  end_log_pos 51689 CRC32 0x641eaf7b 	Xid = 4078
COMMIT/*!*/;
# at 51689
#261110 22:10:59 server id 1  end_log_pos 51768 CRC32 0x25811112 	Anonymous_GTID	last_committed=104	sequence_number=105	rbr_only=yes	original_committed_timestamp=1794323459367922	immediate_commit_timestamp=1794323459367922	transaction_length=765
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794323459367922 (2026-11-10 22:10:59.367922 SE Asia Standard Time)
# immediate_commit_timestamp=1794323459367922 (2026-11-10 22:10:59.367922 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794323459367922*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 51768
#261110 22:10:59 server id 1  end_log_pos 51867 CRC32 0x05bcfbfa 	Query	thread_id=451	exec_time=0	error_code=0
SET TIMESTAMP=1794323459/*!*/;
BEGIN
/*!*/;
# at 51867
#261110 22:10:59 server id 1  end_log_pos 51952 CRC32 0x6a120b74 	Table_map: `db_stack_underflow`.`users` mapped to number 172
# at 51952
#261110 22:10:59 server id 1  end_log_pos 52133 CRC32 0xdfd172e8 	Write_rows: table id 172 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`users`
### SET
###   @1='a348b21a-de6d-415d-b280-6baafa552080'
###   @2='testaccount'
###   @3='$2y$10$4cVCqHYp57Xy5nVKwGMiu.BK3QZ4zUsULi8zhMN607ZNdW9TWd9Si'
###   @4='testaccount@underflow.com'
###   @5=NULL
###   @6=1
###   @7='2026-11-10 22:10:59'
# at 52133
#261110 22:10:59 server id 1  end_log_pos 52220 CRC32 0x4a058d66 	Table_map: `db_stack_underflow`.`profiles` mapped to number 174
# at 52220
#261110 22:10:59 server id 1  end_log_pos 52423 CRC32 0x5fe0e169 	Write_rows: table id 174 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`profiles`
### SET
###   @1='ff2f2688-19ce-4809-9d75-cad7905c7235'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3=''
###   @4=''
###   @5='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @6=''
###   @7='2026-11-10 22:10:59'
# at 52423
#261110 22:10:59 server id 1  end_log_pos 52454 CRC32 0x0932b805 	Xid = 4493
COMMIT/*!*/;
# at 52454
#261110 22:16:49 server id 1  end_log_pos 52533 CRC32 0xf4494061 	Anonymous_GTID	last_committed=105	sequence_number=106	rbr_only=yes	original_committed_timestamp=1794323809184484	immediate_commit_timestamp=1794323809184484	transaction_length=477
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794323809184484 (2026-11-10 22:16:49.184484 SE Asia Standard Time)
# immediate_commit_timestamp=1794323809184484 (2026-11-10 22:16:49.184484 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794323809184484*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 52533
#261110 22:16:49 server id 1  end_log_pos 52624 CRC32 0xfdb60f0b 	Query	thread_id=487	exec_time=0	error_code=0
SET TIMESTAMP=1794323809/*!*/;
BEGIN
/*!*/;
# at 52624
#261110 22:16:49 server id 1  end_log_pos 52723 CRC32 0xc682a90c 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 52723
#261110 22:16:49 server id 1  end_log_pos 52900 CRC32 0xa57a3204 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='15a2535d-1487-4e3f-a699-d3a8bbe1f9d8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only'
###   @4='Probe post teks saja tanpa gambar'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794323809
###   @9=1794323809
###   @10=NULL
# at 52900
#261110 22:16:49 server id 1  end_log_pos 52931 CRC32 0xd5c8f090 	Xid = 4867
COMMIT/*!*/;
# at 52931
#261110 22:16:50 server id 1  end_log_pos 53010 CRC32 0x4a31259e 	Anonymous_GTID	last_committed=106	sequence_number=107	rbr_only=yes	original_committed_timestamp=1794323810287392	immediate_commit_timestamp=1794323810287392	transaction_length=754
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794323810287392 (2026-11-10 22:16:50.287392 SE Asia Standard Time)
# immediate_commit_timestamp=1794323810287392 (2026-11-10 22:16:50.287392 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794323810287392*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 53010
#261110 22:16:50 server id 1  end_log_pos 53101 CRC32 0x81895f72 	Query	thread_id=488	exec_time=0	error_code=0
SET TIMESTAMP=1794323810/*!*/;
BEGIN
/*!*/;
# at 53101
#261110 22:16:50 server id 1  end_log_pos 53200 CRC32 0x777e51a6 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 53200
#261110 22:16:50 server id 1  end_log_pos 53374 CRC32 0x1beaee91 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='10a58626-473a-4f8a-96f4-c218d1401db3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe with image'
###   @4='Probe post dengan satu gambar'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794323810
###   @9=1794323810
###   @10=NULL
# at 53374
#261110 22:16:50 server id 1  end_log_pos 53458 CRC32 0x8bb5c631 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 53458
#261110 22:16:50 server id 1  end_log_pos 53654 CRC32 0x4f2e7ebc 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='4f09eeb4-d104-4b08-8778-b6f56ea7c447'
###   @2='10a58626-473a-4f8a-96f4-c218d1401db3'
###   @3='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @4=NULL
###   @5=1794323810
# at 53654
#261110 22:16:50 server id 1  end_log_pos 53685 CRC32 0x15b26087 	Xid = 4880
COMMIT/*!*/;
# at 53685
#261110 22:16:57 server id 1  end_log_pos 53764 CRC32 0x2be160af 	Anonymous_GTID	last_committed=107	sequence_number=108	rbr_only=yes	original_committed_timestamp=1794323817818439	immediate_commit_timestamp=1794323817818439	transaction_length=641
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794323817818439 (2026-11-10 22:16:57.818439 SE Asia Standard Time)
# immediate_commit_timestamp=1794323817818439 (2026-11-10 22:16:57.818439 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794323817818439*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 53764
#261110 22:16:57 server id 1  end_log_pos 53872 CRC32 0xc483d1b3 	Query	thread_id=491	exec_time=0	error_code=0
SET TIMESTAMP=1794323817/*!*/;
BEGIN
/*!*/;
# at 53872
#261110 22:16:57 server id 1  end_log_pos 53971 CRC32 0x6b0b80af 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 53971
#261110 22:16:57 server id 1  end_log_pos 54295 CRC32 0x3ac6c5a1 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='15a2535d-1487-4e3f-a699-d3a8bbe1f9d8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only'
###   @4='Probe post teks saja tanpa gambar'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794323809
###   @9=1794323809
###   @10=NULL
### SET
###   @1='15a2535d-1487-4e3f-a699-d3a8bbe1f9d8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only'
###   @4='Probe post teks saja tanpa gambar'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794323809
###   @9=1794323817
###   @10=1794323817
# at 54295
#261110 22:16:57 server id 1  end_log_pos 54326 CRC32 0xac0a9b07 	Xid = 4920
COMMIT/*!*/;
# at 54326
#261110 22:16:58 server id 1  end_log_pos 54405 CRC32 0xa684b10e 	Anonymous_GTID	last_committed=108	sequence_number=109	rbr_only=yes	original_committed_timestamp=1794323818895521	immediate_commit_timestamp=1794323818895521	transaction_length=635
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794323818895521 (2026-11-10 22:16:58.895521 SE Asia Standard Time)
# immediate_commit_timestamp=1794323818895521 (2026-11-10 22:16:58.895521 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794323818895521*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 54405
#261110 22:16:58 server id 1  end_log_pos 54513 CRC32 0x98264dc7 	Query	thread_id=492	exec_time=0	error_code=0
SET TIMESTAMP=1794323818/*!*/;
BEGIN
/*!*/;
# at 54513
#261110 22:16:58 server id 1  end_log_pos 54612 CRC32 0xd37702c2 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 54612
#261110 22:16:58 server id 1  end_log_pos 54930 CRC32 0xefda5916 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='10a58626-473a-4f8a-96f4-c218d1401db3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe with image'
###   @4='Probe post dengan satu gambar'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794323810
###   @9=1794323810
###   @10=NULL
### SET
###   @1='10a58626-473a-4f8a-96f4-c218d1401db3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe with image'
###   @4='Probe post dengan satu gambar'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794323810
###   @9=1794323818
###   @10=1794323818
# at 54930
#261110 22:16:58 server id 1  end_log_pos 54961 CRC32 0x6846cb6b 	Xid = 4931
COMMIT/*!*/;
# at 54961
#261110 22:20:59 server id 1  end_log_pos 55040 CRC32 0xe77d1545 	Anonymous_GTID	last_committed=109	sequence_number=110	rbr_only=yes	original_committed_timestamp=1794324059656605	immediate_commit_timestamp=1794324059656605	transaction_length=482
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794324059656605 (2026-11-10 22:20:59.656605 SE Asia Standard Time)
# immediate_commit_timestamp=1794324059656605 (2026-11-10 22:20:59.656605 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794324059656605*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 55040
#261110 22:20:59 server id 1  end_log_pos 55131 CRC32 0xe3f63251 	Query	thread_id=499	exec_time=0	error_code=0
SET TIMESTAMP=1794324059/*!*/;
BEGIN
/*!*/;
# at 55131
#261110 22:20:59 server id 1  end_log_pos 55230 CRC32 0xc7587e4d 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 55230
#261110 22:20:59 server id 1  end_log_pos 55412 CRC32 0x0183df0a 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='b655aa3a-511a-4599-b87f-0f802cfd753b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe post mwau7i7w'
###   @4='Probe text-only post body mwau7i7w'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794324059
###   @9=1794324059
###   @10=NULL
# at 55412
#261110 22:20:59 server id 1  end_log_pos 55443 CRC32 0x69af2c6a 	Xid = 5003
COMMIT/*!*/;
# at 55443
#261110 22:21:01 server id 1  end_log_pos 55522 CRC32 0x1e1bb274 	Anonymous_GTID	last_committed=110	sequence_number=111	rbr_only=yes	original_committed_timestamp=1794324061958330	immediate_commit_timestamp=1794324061958330	transaction_length=769
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794324061958330 (2026-11-10 22:21:01.958330 SE Asia Standard Time)
# immediate_commit_timestamp=1794324061958330 (2026-11-10 22:21:01.958330 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794324061958330*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 55522
#261110 22:21:01 server id 1  end_log_pos 55613 CRC32 0x13e47aba 	Query	thread_id=503	exec_time=0	error_code=0
SET TIMESTAMP=1794324061/*!*/;
BEGIN
/*!*/;
# at 55613
#261110 22:21:01 server id 1  end_log_pos 55712 CRC32 0x2114933e 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 55712
#261110 22:21:01 server id 1  end_log_pos 55901 CRC32 0x1f1ad749 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='60f00d85-3853-495f-93a4-83673b91a7ec'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe image post mwau7i7w'
###   @4='Probe post with image body mwau7i7w'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794324061
###   @9=1794324061
###   @10=NULL
# at 55901
#261110 22:21:01 server id 1  end_log_pos 55985 CRC32 0x14fab2b2 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 55985
#261110 22:21:01 server id 1  end_log_pos 56181 CRC32 0x3a6848dc 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='1a06ca81-6a47-42ac-a316-aba822373c11'
###   @2='60f00d85-3853-495f-93a4-83673b91a7ec'
###   @3='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @4=NULL
###   @5=1794324061
# at 56181
#261110 22:21:01 server id 1  end_log_pos 56212 CRC32 0x3b236e65 	Xid = 5058
COMMIT/*!*/;
# at 56212
#261110 22:21:05 server id 1  end_log_pos 56291 CRC32 0x0ebbc940 	Anonymous_GTID	last_committed=111	sequence_number=112	rbr_only=yes	original_committed_timestamp=1794324065721208	immediate_commit_timestamp=1794324065721208	transaction_length=665
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794324065721208 (2026-11-10 22:21:05.721208 SE Asia Standard Time)
# immediate_commit_timestamp=1794324065721208 (2026-11-10 22:21:05.721208 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794324065721208*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 56291
#261110 22:21:05 server id 1  end_log_pos 56399 CRC32 0xfcf86ec1 	Query	thread_id=509	exec_time=0	error_code=0
SET TIMESTAMP=1794324065/*!*/;
BEGIN
/*!*/;
# at 56399
#261110 22:21:05 server id 1  end_log_pos 56498 CRC32 0x24d1ba4d 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 56498
#261110 22:21:05 server id 1  end_log_pos 56846 CRC32 0x12cb07a4 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='60f00d85-3853-495f-93a4-83673b91a7ec'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe image post mwau7i7w'
###   @4='Probe post with image body mwau7i7w'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794324061
###   @9=1794324061
###   @10=NULL
### SET
###   @1='60f00d85-3853-495f-93a4-83673b91a7ec'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe image post mwau7i7w'
###   @4='Probe post with image body mwau7i7w'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794324061
###   @9=1794324065
###   @10=1794324065
# at 56846
#261110 22:21:05 server id 1  end_log_pos 56877 CRC32 0xe4748845 	Xid = 5140
COMMIT/*!*/;
# at 56877
#261110 22:21:06 server id 1  end_log_pos 56956 CRC32 0x6146c1fa 	Anonymous_GTID	last_committed=112	sequence_number=113	rbr_only=yes	original_committed_timestamp=1794324066524606	immediate_commit_timestamp=1794324066524606	transaction_length=651
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794324066524606 (2026-11-10 22:21:06.524606 SE Asia Standard Time)
# immediate_commit_timestamp=1794324066524606 (2026-11-10 22:21:06.524606 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794324066524606*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 56956
#261110 22:21:06 server id 1  end_log_pos 57064 CRC32 0xe48a26c7 	Query	thread_id=510	exec_time=0	error_code=0
SET TIMESTAMP=1794324066/*!*/;
BEGIN
/*!*/;
# at 57064
#261110 22:21:06 server id 1  end_log_pos 57163 CRC32 0x37adac5c 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 57163
#261110 22:21:06 server id 1  end_log_pos 57497 CRC32 0xcf123c1a 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='b655aa3a-511a-4599-b87f-0f802cfd753b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe post mwau7i7w'
###   @4='Probe text-only post body mwau7i7w'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794324059
###   @9=1794324059
###   @10=NULL
### SET
###   @1='b655aa3a-511a-4599-b87f-0f802cfd753b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe post mwau7i7w'
###   @4='Probe text-only post body mwau7i7w'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794324059
###   @9=1794324066
###   @10=1794324066
# at 57497
#261110 22:21:06 server id 1  end_log_pos 57528 CRC32 0x9677e5ac 	Xid = 5151
COMMIT/*!*/;
# at 57528
#261110 22:56:49 server id 1  end_log_pos 57607 CRC32 0x3a046cb4 	Anonymous_GTID	last_committed=113	sequence_number=114	rbr_only=yes	original_committed_timestamp=1794326209401021	immediate_commit_timestamp=1794326209401021	transaction_length=402
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326209401021 (2026-11-10 22:56:49.401021 SE Asia Standard Time)
# immediate_commit_timestamp=1794326209401021 (2026-11-10 22:56:49.401021 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326209401021*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 57607
#261110 22:56:49 server id 1  end_log_pos 57698 CRC32 0x21932dfc 	Query	thread_id=529	exec_time=0	error_code=0
SET TIMESTAMP=1794326209/*!*/;
BEGIN
/*!*/;
# at 57698
#261110 22:56:49 server id 1  end_log_pos 57775 CRC32 0x4873d028 	Table_map: `db_stack_underflow`.`skills` mapped to number 178
# at 57775
#261110 22:56:49 server id 1  end_log_pos 57899 CRC32 0xbb851149 	Write_rows: table id 178 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='54a542a5-ecea-4711-91f3-07c7f4ef28a2'
###   @2='ProbeSkillX'
###   @3=2
###   @4='52251231-7876-4b66-9ac8-758d3bec9732'
# at 57899
#261110 22:56:49 server id 1  end_log_pos 57930 CRC32 0xd6192058 	Xid = 5305
COMMIT/*!*/;
# at 57930
#261110 22:56:51 server id 1  end_log_pos 58009 CRC32 0x368796e0 	Anonymous_GTID	last_committed=114	sequence_number=115	rbr_only=yes	original_committed_timestamp=1794326211668447	immediate_commit_timestamp=1794326211668447	transaction_length=402
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326211668447 (2026-11-10 22:56:51.668447 SE Asia Standard Time)
# immediate_commit_timestamp=1794326211668447 (2026-11-10 22:56:51.668447 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326211668447*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 58009
#261110 22:56:51 server id 1  end_log_pos 58100 CRC32 0x42e5c5e4 	Query	thread_id=531	exec_time=0	error_code=0
SET TIMESTAMP=1794326211/*!*/;
BEGIN
/*!*/;
# at 58100
#261110 22:56:51 server id 1  end_log_pos 58177 CRC32 0x1e874209 	Table_map: `db_stack_underflow`.`skills` mapped to number 178
# at 58177
#261110 22:56:51 server id 1  end_log_pos 58301 CRC32 0x31367599 	Delete_rows: table id 178 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`skills`
### WHERE
###   @1='54a542a5-ecea-4711-91f3-07c7f4ef28a2'
###   @2='ProbeSkillX'
###   @3=2
###   @4='52251231-7876-4b66-9ac8-758d3bec9732'
# at 58301
#261110 22:56:51 server id 1  end_log_pos 58332 CRC32 0xe38ec80d 	Xid = 5325
COMMIT/*!*/;
# at 58332
#261110 22:59:36 server id 1  end_log_pos 58411 CRC32 0xd1123662 	Anonymous_GTID	last_committed=115	sequence_number=116	rbr_only=yes	original_committed_timestamp=1794326376387581	immediate_commit_timestamp=1794326376387581	transaction_length=407
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326376387581 (2026-11-10 22:59:36.387581 SE Asia Standard Time)
# immediate_commit_timestamp=1794326376387581 (2026-11-10 22:59:36.387581 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326376387581*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 58411
#261110 22:59:36 server id 1  end_log_pos 58502 CRC32 0x55489ab0 	Query	thread_id=537	exec_time=0	error_code=0
SET TIMESTAMP=1794326376/*!*/;
BEGIN
/*!*/;
# at 58502
#261110 22:59:36 server id 1  end_log_pos 58579 CRC32 0x460d1f08 	Table_map: `db_stack_underflow`.`skills` mapped to number 178
# at 58579
#261110 22:59:36 server id 1  end_log_pos 58708 CRC32 0x34cd41e6 	Write_rows: table id 178 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='e2ea7fd6-8b92-404e-9d8b-ce87ec671882'
###   @2='ProbeCollabSkill'
###   @3=2
###   @4='52251231-7876-4b66-9ac8-758d3bec9732'
# at 58708
#261110 22:59:36 server id 1  end_log_pos 58739 CRC32 0xa22d3f48 	Xid = 5383
COMMIT/*!*/;
# at 58739
#261110 22:59:37 server id 1  end_log_pos 58818 CRC32 0x0fb70ce0 	Anonymous_GTID	last_committed=116	sequence_number=117	rbr_only=yes	original_committed_timestamp=1794326377473332	immediate_commit_timestamp=1794326377473332	transaction_length=900
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326377473332 (2026-11-10 22:59:37.473332 SE Asia Standard Time)
# immediate_commit_timestamp=1794326377473332 (2026-11-10 22:59:37.473332 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326377473332*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 58818
#261110 22:59:37 server id 1  end_log_pos 58909 CRC32 0x12908f30 	Query	thread_id=538	exec_time=0	error_code=0
SET TIMESTAMP=1794326377/*!*/;
BEGIN
/*!*/;
# at 58909
#261110 22:59:37 server id 1  end_log_pos 59014 CRC32 0x938e6ab1 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 177
# at 59014
#261110 22:59:37 server id 1  end_log_pos 59166 CRC32 0x396e5047 	Write_rows: table id 177 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='d912ce1e-6ca1-4c8e-87bd-796cefc22563'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab'
###   @4='probe desc'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326377
###   @11=1794326377
###   @12=NULL
# at 59166
#261110 22:59:37 server id 1  end_log_pos 59249 CRC32 0x408409a4 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 167
# at 59249
#261110 22:59:37 server id 1  end_log_pos 59400 CRC32 0xf6cd4d52 	Write_rows: table id 167 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='3e17fd14-3191-47ac-b925-b600af4ce6bc'
###   @2='d912ce1e-6ca1-4c8e-87bd-796cefc22563'
###   @3='e2ea7fd6-8b92-404e-9d8b-ce87ec671882'
###   @4=1794326377
# at 59400
#261110 22:59:37 server id 1  end_log_pos 59479 CRC32 0x5ea8a09f 	Table_map: `db_stack_underflow`.`circle` mapped to number 169
# at 59479
#261110 22:59:37 server id 1  end_log_pos 59608 CRC32 0x1abbc945 	Write_rows: table id 169 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='503c08dc-2254-452a-b780-2eadc2201ba9'
###   @2='d912ce1e-6ca1-4c8e-87bd-796cefc22563'
###   @3='Probe Collab'
###   @4=NULL
###   @5='2026-11-10 22:59:37'
# at 59608
#261110 22:59:37 server id 1  end_log_pos 59639 CRC32 0xa143153b 	Xid = 5398
COMMIT/*!*/;
# at 59639
#261110 22:59:38 server id 1  end_log_pos 59718 CRC32 0xc352a583 	Anonymous_GTID	last_committed=117	sequence_number=118	rbr_only=yes	original_committed_timestamp=1794326378568556	immediate_commit_timestamp=1794326378568556	transaction_length=597
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326378568556 (2026-11-10 22:59:38.568556 SE Asia Standard Time)
# immediate_commit_timestamp=1794326378568556 (2026-11-10 22:59:38.568556 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326378568556*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 59718
#261110 22:59:38 server id 1  end_log_pos 59826 CRC32 0x3e83a05e 	Query	thread_id=539	exec_time=0	error_code=0
SET TIMESTAMP=1794326378/*!*/;
BEGIN
/*!*/;
# at 59826
#261110 22:59:38 server id 1  end_log_pos 59931 CRC32 0x449edf9f 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 177
# at 59931
#261110 22:59:38 server id 1  end_log_pos 60205 CRC32 0x01ba273f 	Update_rows: table id 177 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='d912ce1e-6ca1-4c8e-87bd-796cefc22563'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab'
###   @4='probe desc'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326377
###   @11=1794326377
###   @12=NULL
### SET
###   @1='d912ce1e-6ca1-4c8e-87bd-796cefc22563'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab'
###   @4='probe desc'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326377
###   @11=1794326378
###   @12=1794326378
# at 60205
#261110 22:59:38 server id 1  end_log_pos 60236 CRC32 0x510c37d5 	Xid = 5447
COMMIT/*!*/;
# at 60236
#261110 23:00:22 server id 1  end_log_pos 60315 CRC32 0x82c62d9e 	Anonymous_GTID	last_committed=118	sequence_number=119	rbr_only=yes	original_committed_timestamp=1794326422537738	immediate_commit_timestamp=1794326422537738	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326422537738 (2026-11-10 23:00:22.537738 SE Asia Standard Time)
# immediate_commit_timestamp=1794326422537738 (2026-11-10 23:00:22.537738 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326422537738*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 60315
#261110 23:00:22 server id 1  end_log_pos 60404 CRC32 0x831fc90a 	Query	thread_id=546	exec_time=0	error_code=0
SET TIMESTAMP=1794326422/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 60404
#261110 23:00:22 server id 1  end_log_pos 60487 CRC32 0x0ab701cc 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 167
# at 60487
#261110 23:00:22 server id 1  end_log_pos 60638 CRC32 0xe983d813 	Delete_rows: table id 167 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_skills`
### WHERE
###   @1='3e17fd14-3191-47ac-b925-b600af4ce6bc'
###   @2='d912ce1e-6ca1-4c8e-87bd-796cefc22563'
###   @3='e2ea7fd6-8b92-404e-9d8b-ce87ec671882'
###   @4=1794326377
# at 60638
#261110 23:00:22 server id 1  end_log_pos 60669 CRC32 0x6b169a87 	Xid = 5488
COMMIT/*!*/;
# at 60669
#261110 23:00:22 server id 1  end_log_pos 60748 CRC32 0xa7aa0ff3 	Anonymous_GTID	last_committed=119	sequence_number=120	rbr_only=yes	original_committed_timestamp=1794326422540401	immediate_commit_timestamp=1794326422540401	transaction_length=462
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326422540401 (2026-11-10 23:00:22.540401 SE Asia Standard Time)
# immediate_commit_timestamp=1794326422540401 (2026-11-10 23:00:22.540401 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326422540401*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 60748
#261110 23:00:22 server id 1  end_log_pos 60839 CRC32 0x252f314f 	Query	thread_id=546	exec_time=0	error_code=0
SET TIMESTAMP=1794326422/*!*/;
BEGIN
/*!*/;
# at 60839
#261110 23:00:22 server id 1  end_log_pos 60944 CRC32 0xabef4d32 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 177
# at 60944
#261110 23:00:22 server id 1  end_log_pos 61100 CRC32 0xd6645895 	Delete_rows: table id 177 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collaborations`
### WHERE
###   @1='d912ce1e-6ca1-4c8e-87bd-796cefc22563'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab'
###   @4='probe desc'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326377
###   @11=1794326378
###   @12=1794326378
# at 61100
#261110 23:00:22 server id 1  end_log_pos 61131 CRC32 0x94f42050 	Xid = 5489
COMMIT/*!*/;
# at 61131
#261110 23:00:37 server id 1  end_log_pos 61210 CRC32 0x82bcd874 	Anonymous_GTID	last_committed=120	sequence_number=121	rbr_only=yes	original_committed_timestamp=1794326437368164	immediate_commit_timestamp=1794326437368164	transaction_length=407
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326437368164 (2026-11-10 23:00:37.368164 SE Asia Standard Time)
# immediate_commit_timestamp=1794326437368164 (2026-11-10 23:00:37.368164 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326437368164*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 61210
#261110 23:00:37 server id 1  end_log_pos 61301 CRC32 0x8c0adbac 	Query	thread_id=549	exec_time=0	error_code=0
SET TIMESTAMP=1794326437/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 61301
#261110 23:00:37 server id 1  end_log_pos 61378 CRC32 0xe195c84a 	Table_map: `db_stack_underflow`.`skills` mapped to number 178
# at 61378
#261110 23:00:37 server id 1  end_log_pos 61507 CRC32 0xce3969d8 	Delete_rows: table id 178 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`skills`
### WHERE
###   @1='e2ea7fd6-8b92-404e-9d8b-ce87ec671882'
###   @2='ProbeCollabSkill'
###   @3=2
###   @4='52251231-7876-4b66-9ac8-758d3bec9732'
# at 61507
#261110 23:00:37 server id 1  end_log_pos 61538 CRC32 0x52592fb1 	Xid = 5511
COMMIT/*!*/;
# at 61538
#261110 23:02:04 server id 1  end_log_pos 61617 CRC32 0xda17b308 	Anonymous_GTID	last_committed=121	sequence_number=122	rbr_only=yes	original_committed_timestamp=1794326524913784	immediate_commit_timestamp=1794326524913784	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326524913784 (2026-11-10 23:02:04.913784 SE Asia Standard Time)
# immediate_commit_timestamp=1794326524913784 (2026-11-10 23:02:04.913784 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326524913784*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 61617
#261110 23:02:04 server id 1  end_log_pos 61708 CRC32 0x7ddb724e 	Query	thread_id=557	exec_time=0	error_code=0
SET TIMESTAMP=1794326524/*!*/;
BEGIN
/*!*/;
# at 61708
#261110 23:02:04 server id 1  end_log_pos 61785 CRC32 0x467e9b4a 	Table_map: `db_stack_underflow`.`skills` mapped to number 178
# at 61785
#261110 23:02:04 server id 1  end_log_pos 61921 CRC32 0x15eef305 	Write_rows: table id 178 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='cd0cb9ed-c004-4eb5-80d2-9e718b12498f'
###   @2='ProbeModalSkillmwavodj0'
###   @3=2
###   @4='52251231-7876-4b66-9ac8-758d3bec9732'
# at 61921
#261110 23:02:04 server id 1  end_log_pos 61952 CRC32 0xf517c5ad 	Xid = 5583
COMMIT/*!*/;
# at 61952
#261110 23:02:07 server id 1  end_log_pos 62031 CRC32 0xc59b5228 	Anonymous_GTID	last_committed=122	sequence_number=123	rbr_only=yes	original_committed_timestamp=1794326527206670	immediate_commit_timestamp=1794326527206670	transaction_length=934
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326527206670 (2026-11-10 23:02:07.206670 SE Asia Standard Time)
# immediate_commit_timestamp=1794326527206670 (2026-11-10 23:02:07.206670 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326527206670*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 62031
#261110 23:02:07 server id 1  end_log_pos 62122 CRC32 0xfc865089 	Query	thread_id=558	exec_time=0	error_code=0
SET TIMESTAMP=1794326527/*!*/;
BEGIN
/*!*/;
# at 62122
#261110 23:02:07 server id 1  end_log_pos 62227 CRC32 0x04914d9a 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 177
# at 62227
#261110 23:02:07 server id 1  end_log_pos 62404 CRC32 0x110d19ea 	Write_rows: table id 177 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='2cb81664-c708-41d8-8816-72285f5fb7f0'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab mwavodj0'
###   @4='Probe collab body mwavodj0'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326527
###   @11=1794326527
###   @12=NULL
# at 62404
#261110 23:02:07 server id 1  end_log_pos 62487 CRC32 0xc412d197 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 167
# at 62487
#261110 23:02:07 server id 1  end_log_pos 62638 CRC32 0x51f5a7f4 	Write_rows: table id 167 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='a46e4c19-7bb1-4c0d-89b7-63929d5c36a3'
###   @2='2cb81664-c708-41d8-8816-72285f5fb7f0'
###   @3='cd0cb9ed-c004-4eb5-80d2-9e718b12498f'
###   @4=1794326527
# at 62638
#261110 23:02:07 server id 1  end_log_pos 62717 CRC32 0xdf0820b3 	Table_map: `db_stack_underflow`.`circle` mapped to number 169
# at 62717
#261110 23:02:07 server id 1  end_log_pos 62855 CRC32 0x20f9ac68 	Write_rows: table id 169 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='0e481665-3c8c-4c9d-9288-300d8b19c41b'
###   @2='2cb81664-c708-41d8-8816-72285f5fb7f0'
###   @3='Probe Collab mwavodj0'
###   @4=NULL
###   @5='2026-11-10 23:02:07'
# at 62855
#261110 23:02:07 server id 1  end_log_pos 62886 CRC32 0x3d34030f 	Xid = 5598
COMMIT/*!*/;
# at 62886
#261110 23:02:12 server id 1  end_log_pos 62965 CRC32 0x7cd2ecf5 	Anonymous_GTID	last_committed=123	sequence_number=124	rbr_only=yes	original_committed_timestamp=1794326532779750	immediate_commit_timestamp=1794326532779750	transaction_length=647
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326532779750 (2026-11-10 23:02:12.779750 SE Asia Standard Time)
# immediate_commit_timestamp=1794326532779750 (2026-11-10 23:02:12.779750 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326532779750*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 62965
#261110 23:02:12 server id 1  end_log_pos 63073 CRC32 0x47cd35e0 	Query	thread_id=564	exec_time=0	error_code=0
SET TIMESTAMP=1794326532/*!*/;
BEGIN
/*!*/;
# at 63073
#261110 23:02:12 server id 1  end_log_pos 63178 CRC32 0xf39c51ea 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 177
# at 63178
#261110 23:02:12 server id 1  end_log_pos 63502 CRC32 0x450421cc 	Update_rows: table id 177 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`collaborations`
### WHERE
###   @1='2cb81664-c708-41d8-8816-72285f5fb7f0'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab mwavodj0'
###   @4='Probe collab body mwavodj0'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326527
###   @11=1794326527
###   @12=NULL
### SET
###   @1='2cb81664-c708-41d8-8816-72285f5fb7f0'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab mwavodj0'
###   @4='Probe collab body mwavodj0'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326527
###   @11=1794326532
###   @12=1794326532
# at 63502
#261110 23:02:12 server id 1  end_log_pos 63533 CRC32 0x29b739d7 	Xid = 5708
COMMIT/*!*/;
# at 63533
#261110 23:02:35 server id 1  end_log_pos 63612 CRC32 0xe0d9046c 	Anonymous_GTID	last_committed=124	sequence_number=125	rbr_only=yes	original_committed_timestamp=1794326555678318	immediate_commit_timestamp=1794326555678318	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326555678318 (2026-11-10 23:02:35.678318 SE Asia Standard Time)
# immediate_commit_timestamp=1794326555678318 (2026-11-10 23:02:35.678318 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326555678318*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 63612
#261110 23:02:35 server id 1  end_log_pos 63701 CRC32 0x7ad14221 	Query	thread_id=566	exec_time=0	error_code=0
SET TIMESTAMP=1794326555/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 63701
#261110 23:02:35 server id 1  end_log_pos 63784 CRC32 0xafa7d5bb 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 167
# at 63784
#261110 23:02:35 server id 1  end_log_pos 63935 CRC32 0x34df4a02 	Delete_rows: table id 167 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collab_skills`
### WHERE
###   @1='a46e4c19-7bb1-4c0d-89b7-63929d5c36a3'
###   @2='2cb81664-c708-41d8-8816-72285f5fb7f0'
###   @3='cd0cb9ed-c004-4eb5-80d2-9e718b12498f'
###   @4=1794326527
# at 63935
#261110 23:02:35 server id 1  end_log_pos 63966 CRC32 0x8eae8f0a 	Xid = 5719
COMMIT/*!*/;
# at 63966
#261110 23:02:35 server id 1  end_log_pos 64045 CRC32 0x187db42b 	Anonymous_GTID	last_committed=125	sequence_number=126	rbr_only=yes	original_committed_timestamp=1794326555680241	immediate_commit_timestamp=1794326555680241	transaction_length=487
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326555680241 (2026-11-10 23:02:35.680241 SE Asia Standard Time)
# immediate_commit_timestamp=1794326555680241 (2026-11-10 23:02:35.680241 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326555680241*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64045
#261110 23:02:35 server id 1  end_log_pos 64136 CRC32 0x296e4d3f 	Query	thread_id=566	exec_time=0	error_code=0
SET TIMESTAMP=1794326555/*!*/;
BEGIN
/*!*/;
# at 64136
#261110 23:02:35 server id 1  end_log_pos 64241 CRC32 0xdbd298bb 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 177
# at 64241
#261110 23:02:35 server id 1  end_log_pos 64422 CRC32 0xc03e41eb 	Delete_rows: table id 177 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`collaborations`
### WHERE
###   @1='2cb81664-c708-41d8-8816-72285f5fb7f0'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe Collab mwavodj0'
###   @4='Probe collab body mwavodj0'
###   @5=1
###   @6=2
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794326527
###   @11=1794326532
###   @12=1794326532
# at 64422
#261110 23:02:35 server id 1  end_log_pos 64453 CRC32 0x1e582f6c 	Xid = 5720
COMMIT/*!*/;
# at 64453
#261110 23:02:35 server id 1  end_log_pos 64532 CRC32 0x0e59a0b5 	Anonymous_GTID	last_committed=126	sequence_number=127	rbr_only=yes	original_committed_timestamp=1794326555896926	immediate_commit_timestamp=1794326555896926	transaction_length=414
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794326555896926 (2026-11-10 23:02:35.896926 SE Asia Standard Time)
# immediate_commit_timestamp=1794326555896926 (2026-11-10 23:02:35.896926 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794326555896926*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64532
#261110 23:02:35 server id 1  end_log_pos 64623 CRC32 0x6253ed24 	Query	thread_id=568	exec_time=0	error_code=0
SET TIMESTAMP=1794326555/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 64623
#261110 23:02:35 server id 1  end_log_pos 64700 CRC32 0x165d1473 	Table_map: `db_stack_underflow`.`skills` mapped to number 178
# at 64700
#261110 23:02:35 server id 1  end_log_pos 64836 CRC32 0x9a6de6ea 	Delete_rows: table id 178 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`skills`
### WHERE
###   @1='cd0cb9ed-c004-4eb5-80d2-9e718b12498f'
###   @2='ProbeModalSkillmwavodj0'
###   @3=2
###   @4='52251231-7876-4b66-9ac8-758d3bec9732'
# at 64836
#261110 23:02:35 server id 1  end_log_pos 64867 CRC32 0x410f7fde 	Xid = 5737
COMMIT/*!*/;
# at 64867
#261111  0:18:47 server id 1  end_log_pos 64946 CRC32 0x9a67aa04 	Anonymous_GTID	last_committed=127	sequence_number=128	rbr_only=yes	original_committed_timestamp=1794331127258432	immediate_commit_timestamp=1794331127258432	transaction_length=467
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331127258432 (2026-11-11 00:18:47.258432 SE Asia Standard Time)
# immediate_commit_timestamp=1794331127258432 (2026-11-11 00:18:47.258432 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331127258432*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 64946
#261111  0:18:47 server id 1  end_log_pos 65037 CRC32 0x6863871a 	Query	thread_id=571	exec_time=0	error_code=0
SET TIMESTAMP=1794331127/*!*/;
BEGIN
/*!*/;
# at 65037
#261111  0:18:47 server id 1  end_log_pos 65136 CRC32 0xe0655fe4 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 65136
#261111  0:18:47 server id 1  end_log_pos 65303 CRC32 0x19fd5084 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='6817c268-416a-4b56-92fb-050c198adea4'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only'
###   @4='Probe post tanpa gambar'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331127
###   @9=1794331127
###   @10=NULL
# at 65303
#261111  0:18:47 server id 1  end_log_pos 65334 CRC32 0x90b0b3ba 	Xid = 5753
COMMIT/*!*/;
# at 65334
#261111  0:18:48 server id 1  end_log_pos 65413 CRC32 0x9dfc0637 	Anonymous_GTID	last_committed=128	sequence_number=129	rbr_only=yes	original_committed_timestamp=1794331128634017	immediate_commit_timestamp=1794331128634017	transaction_length=748
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331128634017 (2026-11-11 00:18:48.634017 SE Asia Standard Time)
# immediate_commit_timestamp=1794331128634017 (2026-11-11 00:18:48.634017 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331128634017*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 65413
#261111  0:18:48 server id 1  end_log_pos 65504 CRC32 0x52d8d46e 	Query	thread_id=572	exec_time=0	error_code=0
SET TIMESTAMP=1794331128/*!*/;
BEGIN
/*!*/;
# at 65504
#261111  0:18:48 server id 1  end_log_pos 65603 CRC32 0x33af9e64 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 65603
#261111  0:18:48 server id 1  end_log_pos 65771 CRC32 0xaf6045ea 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='b0eac04d-e4b4-4699-a4e7-ceae3b38082d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe with image'
###   @4='Probe post pakai gambar'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794331128
###   @9=1794331128
###   @10=NULL
# at 65771
#261111  0:18:48 server id 1  end_log_pos 65855 CRC32 0x7b197141 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 65855
#261111  0:18:48 server id 1  end_log_pos 66051 CRC32 0x616d74a8 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='4256b630-aaf0-4bb5-b1d9-a7d59937c36c'
###   @2='b0eac04d-e4b4-4699-a4e7-ceae3b38082d'
###   @3='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @4=NULL
###   @5=1794331128
# at 66051
#261111  0:18:48 server id 1  end_log_pos 66082 CRC32 0x1fa5e3a5 	Xid = 5766
COMMIT/*!*/;
# at 66082
#261111  0:20:18 server id 1  end_log_pos 66161 CRC32 0x77966c1c 	Anonymous_GTID	last_committed=129	sequence_number=130	rbr_only=yes	original_committed_timestamp=1794331218924851	immediate_commit_timestamp=1794331218924851	transaction_length=482
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331218924851 (2026-11-11 00:20:18.924851 SE Asia Standard Time)
# immediate_commit_timestamp=1794331218924851 (2026-11-11 00:20:18.924851 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331218924851*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 66161
#261111  0:20:18 server id 1  end_log_pos 66252 CRC32 0x04069e97 	Query	thread_id=576	exec_time=0	error_code=0
SET TIMESTAMP=1794331218/*!*/;
BEGIN
/*!*/;
# at 66252
#261111  0:20:18 server id 1  end_log_pos 66351 CRC32 0x86123ba2 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 66351
#261111  0:20:18 server id 1  end_log_pos 66533 CRC32 0xe1652808 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='66472470-60fc-4dac-81e5-dbe741bb1438'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe post mwaygaxp'
###   @4='Probe text-only post body mwaygaxp'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331218
###   @9=1794331218
###   @10=NULL
# at 66533
#261111  0:20:18 server id 1  end_log_pos 66564 CRC32 0x0c9357c4 	Xid = 5815
COMMIT/*!*/;
# at 66564
#261111  0:20:22 server id 1  end_log_pos 66643 CRC32 0xa3c08682 	Anonymous_GTID	last_committed=130	sequence_number=131	rbr_only=yes	original_committed_timestamp=1794331222252825	immediate_commit_timestamp=1794331222252825	transaction_length=769
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331222252825 (2026-11-11 00:20:22.252825 SE Asia Standard Time)
# immediate_commit_timestamp=1794331222252825 (2026-11-11 00:20:22.252825 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331222252825*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 66643
#261111  0:20:22 server id 1  end_log_pos 66734 CRC32 0x6c2516e0 	Query	thread_id=579	exec_time=0	error_code=0
SET TIMESTAMP=1794331222/*!*/;
BEGIN
/*!*/;
# at 66734
#261111  0:20:22 server id 1  end_log_pos 66833 CRC32 0x347c9ba5 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 66833
#261111  0:20:22 server id 1  end_log_pos 67022 CRC32 0xeff04f95 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='aee3c760-5da7-4afc-8184-d8e6bd60b2fa'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe image post mwaygaxp'
###   @4='Probe post with image body mwaygaxp'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794331222
###   @9=1794331222
###   @10=NULL
# at 67022
#261111  0:20:22 server id 1  end_log_pos 67106 CRC32 0x0f982ba2 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 67106
#261111  0:20:22 server id 1  end_log_pos 67302 CRC32 0x2a7aa44e 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='e48e7cce-f190-4d55-afb8-758dffe0f17c'
###   @2='aee3c760-5da7-4afc-8184-d8e6bd60b2fa'
###   @3='https://res.cloudinary.com/df9jelnu7/image/upload/v1782362663/profile_zngu0l.png'
###   @4=NULL
###   @5=1794331222
# at 67302
#261111  0:20:22 server id 1  end_log_pos 67333 CRC32 0x12f44be6 	Xid = 5856
COMMIT/*!*/;
# at 67333
#261111  0:20:27 server id 1  end_log_pos 67412 CRC32 0xb5fb7f14 	Anonymous_GTID	last_committed=131	sequence_number=132	rbr_only=yes	original_committed_timestamp=1794331227183929	immediate_commit_timestamp=1794331227183929	transaction_length=665
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331227183929 (2026-11-11 00:20:27.183929 SE Asia Standard Time)
# immediate_commit_timestamp=1794331227183929 (2026-11-11 00:20:27.183929 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331227183929*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 67412
#261111  0:20:27 server id 1  end_log_pos 67520 CRC32 0x8c53944b 	Query	thread_id=584	exec_time=0	error_code=0
SET TIMESTAMP=1794331227/*!*/;
BEGIN
/*!*/;
# at 67520
#261111  0:20:27 server id 1  end_log_pos 67619 CRC32 0x65f3f598 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 67619
#261111  0:20:27 server id 1  end_log_pos 67967 CRC32 0x0d41ad96 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='aee3c760-5da7-4afc-8184-d8e6bd60b2fa'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe image post mwaygaxp'
###   @4='Probe post with image body mwaygaxp'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794331222
###   @9=1794331222
###   @10=NULL
### SET
###   @1='aee3c760-5da7-4afc-8184-d8e6bd60b2fa'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe image post mwaygaxp'
###   @4='Probe post with image body mwaygaxp'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794331222
###   @9=1794331227
###   @10=1794331227
# at 67967
#261111  0:20:27 server id 1  end_log_pos 67998 CRC32 0xd73f4bc2 	Xid = 5924
COMMIT/*!*/;
# at 67998
#261111  0:20:28 server id 1  end_log_pos 68077 CRC32 0x9cd61194 	Anonymous_GTID	last_committed=132	sequence_number=133	rbr_only=yes	original_committed_timestamp=1794331228505553	immediate_commit_timestamp=1794331228505553	transaction_length=651
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331228505553 (2026-11-11 00:20:28.505553 SE Asia Standard Time)
# immediate_commit_timestamp=1794331228505553 (2026-11-11 00:20:28.505553 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331228505553*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 68077
#261111  0:20:28 server id 1  end_log_pos 68185 CRC32 0x577fff4f 	Query	thread_id=585	exec_time=0	error_code=0
SET TIMESTAMP=1794331228/*!*/;
BEGIN
/*!*/;
# at 68185
#261111  0:20:28 server id 1  end_log_pos 68284 CRC32 0x437e860c 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 68284
#261111  0:20:28 server id 1  end_log_pos 68618 CRC32 0xff672fed 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='66472470-60fc-4dac-81e5-dbe741bb1438'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe post mwaygaxp'
###   @4='Probe text-only post body mwaygaxp'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331218
###   @9=1794331218
###   @10=NULL
### SET
###   @1='66472470-60fc-4dac-81e5-dbe741bb1438'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe post mwaygaxp'
###   @4='Probe text-only post body mwaygaxp'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331218
###   @9=1794331228
###   @10=1794331228
# at 68618
#261111  0:20:28 server id 1  end_log_pos 68649 CRC32 0x08c7a397 	Xid = 5935
COMMIT/*!*/;
# at 68649
#261111  0:20:33 server id 1  end_log_pos 68728 CRC32 0x08d5477a 	Anonymous_GTID	last_committed=133	sequence_number=134	rbr_only=yes	original_committed_timestamp=1794331233618443	immediate_commit_timestamp=1794331233618443	transaction_length=621
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331233618443 (2026-11-11 00:20:33.618443 SE Asia Standard Time)
# immediate_commit_timestamp=1794331233618443 (2026-11-11 00:20:33.618443 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331233618443*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 68728
#261111  0:20:33 server id 1  end_log_pos 68836 CRC32 0xeb77390a 	Query	thread_id=587	exec_time=0	error_code=0
SET TIMESTAMP=1794331233/*!*/;
BEGIN
/*!*/;
# at 68836
#261111  0:20:33 server id 1  end_log_pos 68935 CRC32 0xd4c755de 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 68935
#261111  0:20:33 server id 1  end_log_pos 69239 CRC32 0xfb196894 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='6817c268-416a-4b56-92fb-050c198adea4'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only'
###   @4='Probe post tanpa gambar'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331127
###   @9=1794331127
###   @10=NULL
### SET
###   @1='6817c268-416a-4b56-92fb-050c198adea4'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only'
###   @4='Probe post tanpa gambar'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331127
###   @9=1794331233
###   @10=1794331233
# at 69239
#261111  0:20:33 server id 1  end_log_pos 69270 CRC32 0x45c36326 	Xid = 5951
COMMIT/*!*/;
# at 69270
#261111  0:20:34 server id 1  end_log_pos 69349 CRC32 0x38c49532 	Anonymous_GTID	last_committed=134	sequence_number=135	rbr_only=yes	original_committed_timestamp=1794331234968466	immediate_commit_timestamp=1794331234968466	transaction_length=623
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331234968466 (2026-11-11 00:20:34.968466 SE Asia Standard Time)
# immediate_commit_timestamp=1794331234968466 (2026-11-11 00:20:34.968466 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331234968466*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 69349
#261111  0:20:34 server id 1  end_log_pos 69457 CRC32 0xd64b6469 	Query	thread_id=588	exec_time=0	error_code=0
SET TIMESTAMP=1794331234/*!*/;
BEGIN
/*!*/;
# at 69457
#261111  0:20:34 server id 1  end_log_pos 69556 CRC32 0x1e72511a 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 69556
#261111  0:20:34 server id 1  end_log_pos 69862 CRC32 0xff12a597 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='b0eac04d-e4b4-4699-a4e7-ceae3b38082d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe with image'
###   @4='Probe post pakai gambar'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794331128
###   @9=1794331128
###   @10=NULL
### SET
###   @1='b0eac04d-e4b4-4699-a4e7-ceae3b38082d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe with image'
###   @4='Probe post pakai gambar'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794331128
###   @9=1794331234
###   @10=1794331234
# at 69862
#261111  0:20:34 server id 1  end_log_pos 69893 CRC32 0x183054ab 	Xid = 5962
COMMIT/*!*/;
# at 69893
#261111  0:25:02 server id 1  end_log_pos 69972 CRC32 0x407da364 	Anonymous_GTID	last_committed=135	sequence_number=136	rbr_only=yes	original_committed_timestamp=1794331502890263	immediate_commit_timestamp=1794331502890263	transaction_length=492
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331502890263 (2026-11-11 00:25:02.890263 SE Asia Standard Time)
# immediate_commit_timestamp=1794331502890263 (2026-11-11 00:25:02.890263 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331502890263*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 69972
#261111  0:25:02 server id 1  end_log_pos 70063 CRC32 0x09a36b99 	Query	thread_id=593	exec_time=0	error_code=0
SET TIMESTAMP=1794331502/*!*/;
BEGIN
/*!*/;
# at 70063
#261111  0:25:02 server id 1  end_log_pos 70162 CRC32 0x4f34b7b0 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 70162
#261111  0:25:02 server id 1  end_log_pos 70354 CRC32 0xf7112843 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='2e2a99b6-2f36-41f8-8f97-c7336bf231f9'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaynadw'
###   @4='Probe post for like/comment mwaynadw'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331502
###   @9=1794331502
###   @10=NULL
# at 70354
#261111  0:25:02 server id 1  end_log_pos 70385 CRC32 0x43f6b6b3 	Xid = 6006
COMMIT/*!*/;
# at 70385
#261111  0:25:20 server id 1  end_log_pos 70464 CRC32 0xa80e1b28 	Anonymous_GTID	last_committed=136	sequence_number=137	rbr_only=yes	original_committed_timestamp=1794331520301885	immediate_commit_timestamp=1794331520301885	transaction_length=671
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331520301885 (2026-11-11 00:25:20.301885 SE Asia Standard Time)
# immediate_commit_timestamp=1794331520301885 (2026-11-11 00:25:20.301885 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331520301885*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 70464
#261111  0:25:20 server id 1  end_log_pos 70572 CRC32 0x48f17715 	Query	thread_id=596	exec_time=0	error_code=0
SET TIMESTAMP=1794331520/*!*/;
BEGIN
/*!*/;
# at 70572
#261111  0:25:20 server id 1  end_log_pos 70671 CRC32 0xc8454d05 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 70671
#261111  0:25:20 server id 1  end_log_pos 71025 CRC32 0x827cf921 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='2e2a99b6-2f36-41f8-8f97-c7336bf231f9'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaynadw'
###   @4='Probe post for like/comment mwaynadw'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331502
###   @9=1794331502
###   @10=NULL
### SET
###   @1='2e2a99b6-2f36-41f8-8f97-c7336bf231f9'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaynadw'
###   @4='Probe post for like/comment mwaynadw'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331502
###   @9=1794331520
###   @10=1794331520
# at 71025
#261111  0:25:20 server id 1  end_log_pos 71056 CRC32 0xd66ad3b6 	Xid = 6034
COMMIT/*!*/;
# at 71056
#261111  0:25:34 server id 1  end_log_pos 71135 CRC32 0xd5d27198 	Anonymous_GTID	last_committed=137	sequence_number=138	rbr_only=yes	original_committed_timestamp=1794331534960907	immediate_commit_timestamp=1794331534960907	transaction_length=492
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331534960907 (2026-11-11 00:25:34.960907 SE Asia Standard Time)
# immediate_commit_timestamp=1794331534960907 (2026-11-11 00:25:34.960907 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331534960907*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 71135
#261111  0:25:34 server id 1  end_log_pos 71226 CRC32 0xdd6e93a5 	Query	thread_id=599	exec_time=0	error_code=0
SET TIMESTAMP=1794331534/*!*/;
BEGIN
/*!*/;
# at 71226
#261111  0:25:34 server id 1  end_log_pos 71325 CRC32 0xaae64361 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 71325
#261111  0:25:34 server id 1  end_log_pos 71517 CRC32 0xeadf2f4f 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='c6ba268a-d3d6-4766-8533-89070aec0de8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaynz2d'
###   @4='Probe post for like/comment mwaynz2d'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331534
###   @9=1794331534
###   @10=NULL
# at 71517
#261111  0:25:34 server id 1  end_log_pos 71548 CRC32 0x687b4f2b 	Xid = 6050
COMMIT/*!*/;
# at 71548
#261111  0:25:45 server id 1  end_log_pos 71627 CRC32 0xc4fb1e89 	Anonymous_GTID	last_committed=138	sequence_number=139	rbr_only=yes	original_committed_timestamp=1794331545511906	immediate_commit_timestamp=1794331545511906	transaction_length=671
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331545511906 (2026-11-11 00:25:45.511906 SE Asia Standard Time)
# immediate_commit_timestamp=1794331545511906 (2026-11-11 00:25:45.511906 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331545511906*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 71627
#261111  0:25:45 server id 1  end_log_pos 71735 CRC32 0x0f09d07d 	Query	thread_id=603	exec_time=0	error_code=0
SET TIMESTAMP=1794331545/*!*/;
BEGIN
/*!*/;
# at 71735
#261111  0:25:45 server id 1  end_log_pos 71834 CRC32 0xee837288 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 71834
#261111  0:25:45 server id 1  end_log_pos 72188 CRC32 0x764367c1 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='c6ba268a-d3d6-4766-8533-89070aec0de8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaynz2d'
###   @4='Probe post for like/comment mwaynz2d'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331534
###   @9=1794331534
###   @10=NULL
### SET
###   @1='c6ba268a-d3d6-4766-8533-89070aec0de8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaynz2d'
###   @4='Probe post for like/comment mwaynz2d'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331534
###   @9=1794331545
###   @10=1794331545
# at 72188
#261111  0:25:45 server id 1  end_log_pos 72219 CRC32 0x56a7474a 	Xid = 6083
COMMIT/*!*/;
# at 72219
#261111  0:25:58 server id 1  end_log_pos 72298 CRC32 0xd24a33b5 	Anonymous_GTID	last_committed=139	sequence_number=140	rbr_only=yes	original_committed_timestamp=1794331558597955	immediate_commit_timestamp=1794331558597955	transaction_length=492
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331558597955 (2026-11-11 00:25:58.597955 SE Asia Standard Time)
# immediate_commit_timestamp=1794331558597955 (2026-11-11 00:25:58.597955 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331558597955*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 72298
#261111  0:25:58 server id 1  end_log_pos 72389 CRC32 0x989d1f52 	Query	thread_id=606	exec_time=0	error_code=0
SET TIMESTAMP=1794331558/*!*/;
BEGIN
/*!*/;
# at 72389
#261111  0:25:58 server id 1  end_log_pos 72488 CRC32 0x6d47efcb 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 72488
#261111  0:25:58 server id 1  end_log_pos 72680 CRC32 0xf256a8ee 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='f70c4d55-5a2e-4dde-b051-2d7e7dfe5f43'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwayohdv'
###   @4='Probe post for like/comment mwayohdv'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331558
###   @9=1794331558
###   @10=NULL
# at 72680
#261111  0:25:58 server id 1  end_log_pos 72711 CRC32 0x3474690e 	Xid = 6099
COMMIT/*!*/;
# at 72711
#261111  0:26:12 server id 1  end_log_pos 72790 CRC32 0xe6f2ff63 	Anonymous_GTID	last_committed=140	sequence_number=141	rbr_only=yes	original_committed_timestamp=1794331572605712	immediate_commit_timestamp=1794331572605712	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331572605712 (2026-11-11 00:26:12.605712 SE Asia Standard Time)
# immediate_commit_timestamp=1794331572605712 (2026-11-11 00:26:12.605712 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331572605712*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 72790
#261111  0:26:12 server id 1  end_log_pos 72879 CRC32 0x8c86b432 	Query	thread_id=611	exec_time=0	error_code=0
SET TIMESTAMP=1794331572/*!*/;
BEGIN
/*!*/;
# at 72879
#261111  0:26:12 server id 1  end_log_pos 72959 CRC32 0xc37f2b3e 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 72959
#261111  0:26:12 server id 1  end_log_pos 73110 CRC32 0x83445230 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='9674a2fb-d08c-4370-884f-1a6a3d8a9742'
###   @2='f70c4d55-5a2e-4dde-b051-2d7e7dfe5f43'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794331572
# at 73110
#261111  0:26:12 server id 1  end_log_pos 73141 CRC32 0x6d8e7204 	Xid = 6161
COMMIT/*!*/;
# at 73141
#261111  0:26:17 server id 1  end_log_pos 73220 CRC32 0x7b9ec5a0 	Anonymous_GTID	last_committed=141	sequence_number=142	rbr_only=yes	original_committed_timestamp=1794331577551433	immediate_commit_timestamp=1794331577551433	transaction_length=462
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331577551433 (2026-11-11 00:26:17.551433 SE Asia Standard Time)
# immediate_commit_timestamp=1794331577551433 (2026-11-11 00:26:17.551433 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331577551433*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 73220
#261111  0:26:17 server id 1  end_log_pos 73309 CRC32 0xd69296be 	Query	thread_id=618	exec_time=0	error_code=0
SET TIMESTAMP=1794331577/*!*/;
BEGIN
/*!*/;
# at 73309
#261111  0:26:17 server id 1  end_log_pos 73393 CRC32 0xe11f1f76 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 73393
#261111  0:26:17 server id 1  end_log_pos 73572 CRC32 0x621be9ec 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='69ac6721-60b2-4f1f-bf93-44904f3fcb58'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='f70c4d55-5a2e-4dde-b051-2d7e7dfe5f43'
###   @4='Probe comment mwayohdv'
###   @5=1794331577
###   @6=1794331577
###   @7=NULL
# at 73572
#261111  0:26:17 server id 1  end_log_pos 73603 CRC32 0x8fc8cee6 	Xid = 6256
COMMIT/*!*/;
# at 73603
#261111  0:26:25 server id 1  end_log_pos 73682 CRC32 0x4ef6311c 	Anonymous_GTID	last_committed=142	sequence_number=143	rbr_only=yes	original_committed_timestamp=1794331585665931	immediate_commit_timestamp=1794331585665931	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331585665931 (2026-11-11 00:26:25.665931 SE Asia Standard Time)
# immediate_commit_timestamp=1794331585665931 (2026-11-11 00:26:25.665931 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331585665931*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 73682
#261111  0:26:25 server id 1  end_log_pos 73771 CRC32 0xba350bfd 	Query	thread_id=620	exec_time=0	error_code=0
SET TIMESTAMP=1794331585/*!*/;
BEGIN
/*!*/;
# at 73771
#261111  0:26:25 server id 1  end_log_pos 73851 CRC32 0xc2334aa7 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 73851
#261111  0:26:25 server id 1  end_log_pos 74002 CRC32 0x401eede8 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='9674a2fb-d08c-4370-884f-1a6a3d8a9742'
###   @2='f70c4d55-5a2e-4dde-b051-2d7e7dfe5f43'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794331572
# at 74002
#261111  0:26:25 server id 1  end_log_pos 74033 CRC32 0x48c4d34b 	Xid = 6275
COMMIT/*!*/;
# at 74033
#261111  0:26:28 server id 1  end_log_pos 74112 CRC32 0xe2d0731e 	Anonymous_GTID	last_committed=143	sequence_number=144	rbr_only=yes	original_committed_timestamp=1794331588414517	immediate_commit_timestamp=1794331588414517	transaction_length=671
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331588414517 (2026-11-11 00:26:28.414517 SE Asia Standard Time)
# immediate_commit_timestamp=1794331588414517 (2026-11-11 00:26:28.414517 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331588414517*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 74112
#261111  0:26:28 server id 1  end_log_pos 74220 CRC32 0xe2a4ef81 	Query	thread_id=622	exec_time=0	error_code=0
SET TIMESTAMP=1794331588/*!*/;
BEGIN
/*!*/;
# at 74220
#261111  0:26:28 server id 1  end_log_pos 74319 CRC32 0xf61010fa 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 74319
#261111  0:26:28 server id 1  end_log_pos 74673 CRC32 0xc8d86e15 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='f70c4d55-5a2e-4dde-b051-2d7e7dfe5f43'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwayohdv'
###   @4='Probe post for like/comment mwayohdv'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331558
###   @9=1794331558
###   @10=NULL
### SET
###   @1='f70c4d55-5a2e-4dde-b051-2d7e7dfe5f43'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwayohdv'
###   @4='Probe post for like/comment mwayohdv'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331558
###   @9=1794331588
###   @10=1794331588
# at 74673
#261111  0:26:28 server id 1  end_log_pos 74704 CRC32 0xc94fa692 	Xid = 6291
COMMIT/*!*/;
# at 74704
#261111  0:26:32 server id 1  end_log_pos 74783 CRC32 0x69382bab 	Anonymous_GTID	last_committed=144	sequence_number=145	rbr_only=yes	original_committed_timestamp=1794331592624745	immediate_commit_timestamp=1794331592624745	transaction_length=492
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331592624745 (2026-11-11 00:26:32.624745 SE Asia Standard Time)
# immediate_commit_timestamp=1794331592624745 (2026-11-11 00:26:32.624745 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331592624745*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 74783
#261111  0:26:32 server id 1  end_log_pos 74874 CRC32 0xdd195c04 	Query	thread_id=624	exec_time=0	error_code=0
SET TIMESTAMP=1794331592/*!*/;
BEGIN
/*!*/;
# at 74874
#261111  0:26:32 server id 1  end_log_pos 74973 CRC32 0x3401164b 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 74973
#261111  0:26:32 server id 1  end_log_pos 75165 CRC32 0x304aa4b0 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='13719b32-fd36-44e1-9fda-1a7974329ece'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwayp7q4'
###   @4='Probe post for like/comment mwayp7q4'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331592
###   @9=1794331592
###   @10=NULL
# at 75165
#261111  0:26:32 server id 1  end_log_pos 75196 CRC32 0xf744cf55 	Xid = 6302
COMMIT/*!*/;
# at 75196
#261111  0:26:42 server id 1  end_log_pos 75275 CRC32 0x1d3606de 	Anonymous_GTID	last_committed=145	sequence_number=146	rbr_only=yes	original_committed_timestamp=1794331602911433	immediate_commit_timestamp=1794331602911433	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331602911433 (2026-11-11 00:26:42.911433 SE Asia Standard Time)
# immediate_commit_timestamp=1794331602911433 (2026-11-11 00:26:42.911433 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331602911433*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 75275
#261111  0:26:42 server id 1  end_log_pos 75364 CRC32 0xac975225 	Query	thread_id=632	exec_time=0	error_code=0
SET TIMESTAMP=1794331602/*!*/;
BEGIN
/*!*/;
# at 75364
#261111  0:26:42 server id 1  end_log_pos 75444 CRC32 0xf6c3aaf9 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 75444
#261111  0:26:42 server id 1  end_log_pos 75595 CRC32 0x960e1348 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='03ce007a-12e7-4562-b266-ddcdb2d07912'
###   @2='13719b32-fd36-44e1-9fda-1a7974329ece'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794331602
# at 75595
#261111  0:26:42 server id 1  end_log_pos 75626 CRC32 0xd05efa7a 	Xid = 6406
COMMIT/*!*/;
# at 75626
#261111  0:27:12 server id 1  end_log_pos 75705 CRC32 0x51d67e07 	Anonymous_GTID	last_committed=146	sequence_number=147	rbr_only=yes	original_committed_timestamp=1794331632491846	immediate_commit_timestamp=1794331632491846	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331632491846 (2026-11-11 00:27:12.491846 SE Asia Standard Time)
# immediate_commit_timestamp=1794331632491846 (2026-11-11 00:27:12.491846 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331632491846*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 75705
#261111  0:27:12 server id 1  end_log_pos 75794 CRC32 0xc4924cd5 	Query	thread_id=644	exec_time=0	error_code=0
SET TIMESTAMP=1794331632/*!*/;
BEGIN
/*!*/;
# at 75794
#261111  0:27:12 server id 1  end_log_pos 75874 CRC32 0x0f682690 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 75874
#261111  0:27:12 server id 1  end_log_pos 76025 CRC32 0xbd28a60f 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='03ce007a-12e7-4562-b266-ddcdb2d07912'
###   @2='13719b32-fd36-44e1-9fda-1a7974329ece'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794331602
# at 76025
#261111  0:27:12 server id 1  end_log_pos 76056 CRC32 0xff8f14b4 	Xid = 6568
COMMIT/*!*/;
# at 76056
#261111  0:27:15 server id 1  end_log_pos 76135 CRC32 0xfa4e82fb 	Anonymous_GTID	last_committed=147	sequence_number=148	rbr_only=yes	original_committed_timestamp=1794331635213552	immediate_commit_timestamp=1794331635213552	transaction_length=671
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331635213552 (2026-11-11 00:27:15.213552 SE Asia Standard Time)
# immediate_commit_timestamp=1794331635213552 (2026-11-11 00:27:15.213552 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331635213552*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 76135
#261111  0:27:15 server id 1  end_log_pos 76243 CRC32 0x1ab9cf0e 	Query	thread_id=646	exec_time=0	error_code=0
SET TIMESTAMP=1794331635/*!*/;
BEGIN
/*!*/;
# at 76243
#261111  0:27:15 server id 1  end_log_pos 76342 CRC32 0xb8ad3ec2 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 76342
#261111  0:27:15 server id 1  end_log_pos 76696 CRC32 0x0d1dbcd7 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='13719b32-fd36-44e1-9fda-1a7974329ece'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwayp7q4'
###   @4='Probe post for like/comment mwayp7q4'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331592
###   @9=1794331592
###   @10=NULL
### SET
###   @1='13719b32-fd36-44e1-9fda-1a7974329ece'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwayp7q4'
###   @4='Probe post for like/comment mwayp7q4'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331592
###   @9=1794331635
###   @10=1794331635
# at 76696
#261111  0:27:15 server id 1  end_log_pos 76727 CRC32 0x8e10975c 	Xid = 6590
COMMIT/*!*/;
# at 76727
#261111  0:27:38 server id 1  end_log_pos 76806 CRC32 0x511c1035 	Anonymous_GTID	last_committed=148	sequence_number=149	rbr_only=yes	original_committed_timestamp=1794331658757928	immediate_commit_timestamp=1794331658757928	transaction_length=465
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331658757928 (2026-11-11 00:27:38.757928 SE Asia Standard Time)
# immediate_commit_timestamp=1794331658757928 (2026-11-11 00:27:38.757928 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331658757928*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 76806
#261111  0:27:38 server id 1  end_log_pos 76897 CRC32 0xb5b81808 	Query	thread_id=650	exec_time=0	error_code=0
SET TIMESTAMP=1794331658/*!*/;
BEGIN
/*!*/;
# at 76897
#261111  0:27:38 server id 1  end_log_pos 76996 CRC32 0x158ac506 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 76996
#261111  0:27:38 server id 1  end_log_pos 77161 CRC32 0xb98493f6 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='0fdaa111-552c-40d1-9b8a-ac543a66461d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='API check post'
###   @4='checking comment_count'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331658
###   @9=1794331658
###   @10=NULL
# at 77161
#261111  0:27:38 server id 1  end_log_pos 77192 CRC32 0x329cbdc5 	Xid = 6611
COMMIT/*!*/;
# at 77192
#261111  0:27:40 server id 1  end_log_pos 77271 CRC32 0x3f039a4f 	Anonymous_GTID	last_committed=149	sequence_number=150	rbr_only=yes	original_committed_timestamp=1794331660169243	immediate_commit_timestamp=1794331660169243	transaction_length=457
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331660169243 (2026-11-11 00:27:40.169243 SE Asia Standard Time)
# immediate_commit_timestamp=1794331660169243 (2026-11-11 00:27:40.169243 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331660169243*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 77271
#261111  0:27:40 server id 1  end_log_pos 77360 CRC32 0x9cfee860 	Query	thread_id=651	exec_time=0	error_code=0
SET TIMESTAMP=1794331660/*!*/;
BEGIN
/*!*/;
# at 77360
#261111  0:27:40 server id 1  end_log_pos 77444 CRC32 0x4d60980d 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 77444
#261111  0:27:40 server id 1  end_log_pos 77618 CRC32 0x942d0f23 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='c1046fb3-889a-431e-b09b-2b08388b653a'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='0fdaa111-552c-40d1-9b8a-ac543a66461d'
###   @4='api check comment'
###   @5=1794331660
###   @6=1794331660
###   @7=NULL
# at 77618
#261111  0:27:40 server id 1  end_log_pos 77649 CRC32 0xa715d48c 	Xid = 6629
COMMIT/*!*/;
# at 77649
#261111  0:27:44 server id 1  end_log_pos 77728 CRC32 0x8b9590a0 	Anonymous_GTID	last_committed=150	sequence_number=151	rbr_only=yes	original_committed_timestamp=1794331664308683	immediate_commit_timestamp=1794331664308683	transaction_length=617
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331664308683 (2026-11-11 00:27:44.308683 SE Asia Standard Time)
# immediate_commit_timestamp=1794331664308683 (2026-11-11 00:27:44.308683 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331664308683*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 77728
#261111  0:27:44 server id 1  end_log_pos 77836 CRC32 0x3c281bd6 	Query	thread_id=654	exec_time=0	error_code=0
SET TIMESTAMP=1794331664/*!*/;
BEGIN
/*!*/;
# at 77836
#261111  0:27:44 server id 1  end_log_pos 77935 CRC32 0xb421fd97 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 77935
#261111  0:27:44 server id 1  end_log_pos 78235 CRC32 0x54dc57dc 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='0fdaa111-552c-40d1-9b8a-ac543a66461d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='API check post'
###   @4='checking comment_count'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331658
###   @9=1794331658
###   @10=NULL
### SET
###   @1='0fdaa111-552c-40d1-9b8a-ac543a66461d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='API check post'
###   @4='checking comment_count'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331658
###   @9=1794331664
###   @10=1794331664
# at 78235
#261111  0:27:44 server id 1  end_log_pos 78266 CRC32 0x772d106e 	Xid = 6671
COMMIT/*!*/;
# at 78266
#261111  0:30:02 server id 1  end_log_pos 78345 CRC32 0x63b38e13 	Anonymous_GTID	last_committed=151	sequence_number=152	rbr_only=yes	original_committed_timestamp=1794331802332391	immediate_commit_timestamp=1794331802332391	transaction_length=492
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331802332391 (2026-11-11 00:30:02.332391 SE Asia Standard Time)
# immediate_commit_timestamp=1794331802332391 (2026-11-11 00:30:02.332391 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331802332391*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 78345
#261111  0:30:02 server id 1  end_log_pos 78436 CRC32 0xa9b426cf 	Query	thread_id=656	exec_time=0	error_code=0
SET TIMESTAMP=1794331802/*!*/;
BEGIN
/*!*/;
# at 78436
#261111  0:30:02 server id 1  end_log_pos 78535 CRC32 0x72616464 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 78535
#261111  0:30:02 server id 1  end_log_pos 78727 CRC32 0xd2bf448b 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaytpev'
###   @4='Probe post for like/comment mwaytpev'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331802
###   @9=1794331802
###   @10=NULL
# at 78727
#261111  0:30:02 server id 1  end_log_pos 78758 CRC32 0xeec18748 	Xid = 6682
COMMIT/*!*/;
# at 78758
#261111  0:30:13 server id 1  end_log_pos 78837 CRC32 0xcda1f073 	Anonymous_GTID	last_committed=152	sequence_number=153	rbr_only=yes	original_committed_timestamp=1794331813413483	immediate_commit_timestamp=1794331813413483	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331813413483 (2026-11-11 00:30:13.413483 SE Asia Standard Time)
# immediate_commit_timestamp=1794331813413483 (2026-11-11 00:30:13.413483 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331813413483*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 78837
#261111  0:30:13 server id 1  end_log_pos 78926 CRC32 0x168c9d32 	Query	thread_id=664	exec_time=0	error_code=0
SET TIMESTAMP=1794331813/*!*/;
BEGIN
/*!*/;
# at 78926
#261111  0:30:13 server id 1  end_log_pos 79006 CRC32 0x28ed4deb 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 79006
#261111  0:30:13 server id 1  end_log_pos 79157 CRC32 0xf031a398 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='d775b8e6-e908-469a-8218-c6dbde49060b'
###   @2='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794331813
# at 79157
#261111  0:30:13 server id 1  end_log_pos 79188 CRC32 0xc8f90228 	Xid = 6786
COMMIT/*!*/;
# at 79188
#261111  0:30:18 server id 1  end_log_pos 79267 CRC32 0x6fa4e2b0 	Anonymous_GTID	last_committed=153	sequence_number=154	rbr_only=yes	original_committed_timestamp=1794331818468699	immediate_commit_timestamp=1794331818468699	transaction_length=462
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331818468699 (2026-11-11 00:30:18.468699 SE Asia Standard Time)
# immediate_commit_timestamp=1794331818468699 (2026-11-11 00:30:18.468699 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331818468699*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 79267
#261111  0:30:18 server id 1  end_log_pos 79356 CRC32 0xdc1d3358 	Query	thread_id=670	exec_time=0	error_code=0
SET TIMESTAMP=1794331818/*!*/;
BEGIN
/*!*/;
# at 79356
#261111  0:30:18 server id 1  end_log_pos 79440 CRC32 0x396357a2 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 79440
#261111  0:30:18 server id 1  end_log_pos 79619 CRC32 0xa22e2cec 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='ba377e0b-7136-4bc5-8e81-c58a823b7544'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @4='Probe comment mwaytpev'
###   @5=1794331818
###   @6=1794331818
###   @7=NULL
# at 79619
#261111  0:30:18 server id 1  end_log_pos 79650 CRC32 0xbd5c2b27 	Xid = 6864
COMMIT/*!*/;
# at 79650
#261111  0:30:27 server id 1  end_log_pos 79729 CRC32 0x442653ae 	Anonymous_GTID	last_committed=154	sequence_number=155	rbr_only=yes	original_committed_timestamp=1794331827983298	immediate_commit_timestamp=1794331827983298	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331827983298 (2026-11-11 00:30:27.983298 SE Asia Standard Time)
# immediate_commit_timestamp=1794331827983298 (2026-11-11 00:30:27.983298 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331827983298*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 79729
#261111  0:30:27 server id 1  end_log_pos 79818 CRC32 0x54c91c20 	Query	thread_id=680	exec_time=0	error_code=0
SET TIMESTAMP=1794331827/*!*/;
BEGIN
/*!*/;
# at 79818
#261111  0:30:27 server id 1  end_log_pos 79898 CRC32 0xf5531f0d 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 79898
#261111  0:30:27 server id 1  end_log_pos 80049 CRC32 0x0d7739ca 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='d775b8e6-e908-469a-8218-c6dbde49060b'
###   @2='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794331813
# at 80049
#261111  0:30:27 server id 1  end_log_pos 80080 CRC32 0xd307876f 	Xid = 6998
COMMIT/*!*/;
# at 80080
#261111  0:30:30 server id 1  end_log_pos 80159 CRC32 0x798279dd 	Anonymous_GTID	last_committed=155	sequence_number=156	rbr_only=yes	original_committed_timestamp=1794331830503903	immediate_commit_timestamp=1794331830503903	transaction_length=628
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331830503903 (2026-11-11 00:30:30.503903 SE Asia Standard Time)
# immediate_commit_timestamp=1794331830503903 (2026-11-11 00:30:30.503903 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331830503903*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 80159
#261111  0:30:30 server id 1  end_log_pos 80265 CRC32 0x64b00aba 	Query	thread_id=682	exec_time=0	error_code=0
SET TIMESTAMP=1794331830/*!*/;
BEGIN
/*!*/;
# at 80265
#261111  0:30:30 server id 1  end_log_pos 80349 CRC32 0x184a4a7a 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 80349
#261111  0:30:30 server id 1  end_log_pos 80677 CRC32 0x52e529a8 	Update_rows: table id 176 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='ba377e0b-7136-4bc5-8e81-c58a823b7544'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @4='Probe comment mwaytpev'
###   @5=1794331818
###   @6=1794331818
###   @7=NULL
### SET
###   @1='ba377e0b-7136-4bc5-8e81-c58a823b7544'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @4='Probe comment mwaytpev'
###   @5=1794331818
###   @6=1794331830
###   @7=1794331830
# at 80677
#261111  0:30:30 server id 1  end_log_pos 80708 CRC32 0xc18086e1 	Xid = 7017
COMMIT/*!*/;
# at 80708
#261111  0:30:32 server id 1  end_log_pos 80787 CRC32 0xb5493192 	Anonymous_GTID	last_committed=156	sequence_number=157	rbr_only=yes	original_committed_timestamp=1794331832284295	immediate_commit_timestamp=1794331832284295	transaction_length=671
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794331832284295 (2026-11-11 00:30:32.284295 SE Asia Standard Time)
# immediate_commit_timestamp=1794331832284295 (2026-11-11 00:30:32.284295 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794331832284295*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 80787
#261111  0:30:32 server id 1  end_log_pos 80895 CRC32 0x520883a1 	Query	thread_id=683	exec_time=0	error_code=0
SET TIMESTAMP=1794331832/*!*/;
BEGIN
/*!*/;
# at 80895
#261111  0:30:32 server id 1  end_log_pos 80994 CRC32 0x6ab1a37a 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 80994
#261111  0:30:32 server id 1  end_log_pos 81348 CRC32 0x7ee01f9b 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaytpev'
###   @4='Probe post for like/comment mwaytpev'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331802
###   @9=1794331802
###   @10=NULL
### SET
###   @1='bc228285-38e3-41f0-a59e-3123f1967b66'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe like-comment mwaytpev'
###   @4='Probe post for like/comment mwaytpev'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794331802
###   @9=1794331832
###   @10=1794331832
# at 81348
#261111  0:30:32 server id 1  end_log_pos 81379 CRC32 0xd3dacb71 	Xid = 7028
COMMIT/*!*/;
# at 81379
#261111  5:23:35 server id 1  end_log_pos 81458 CRC32 0xd6a8cee4 	Anonymous_GTID	last_committed=157	sequence_number=158	rbr_only=yes	original_committed_timestamp=1794349415188461	immediate_commit_timestamp=1794349415188461	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349415188461 (2026-11-11 05:23:35.188461 SE Asia Standard Time)
# immediate_commit_timestamp=1794349415188461 (2026-11-11 05:23:35.188461 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349415188461*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 81458
#261111  5:23:35 server id 1  end_log_pos 81547 CRC32 0x3f287308 	Query	thread_id=689	exec_time=0	error_code=0
SET TIMESTAMP=1794349415/*!*/;
BEGIN
/*!*/;
# at 81547
#261111  5:23:35 server id 1  end_log_pos 81627 CRC32 0xde5f69b4 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 81627
#261111  5:23:35 server id 1  end_log_pos 81778 CRC32 0xb83ac84e 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='6b9244d3-0ea3-4d53-902a-9c931eefb8c4'
###   @2='ce9acf46-38be-483c-b2e9-a6b52dcdfc08'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794349415
# at 81778
#261111  5:23:35 server id 1  end_log_pos 81809 CRC32 0xfc0d3b6e 	Xid = 7094
COMMIT/*!*/;
# at 81809
#261111  5:23:49 server id 1  end_log_pos 81888 CRC32 0x331735f5 	Anonymous_GTID	last_committed=158	sequence_number=159	rbr_only=yes	original_committed_timestamp=1794349429064054	immediate_commit_timestamp=1794349429064054	transaction_length=444
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349429064054 (2026-11-11 05:23:49.064054 SE Asia Standard Time)
# immediate_commit_timestamp=1794349429064054 (2026-11-11 05:23:49.064054 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349429064054*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 81888
#261111  5:23:49 server id 1  end_log_pos 81977 CRC32 0x74d4324b 	Query	thread_id=694	exec_time=0	error_code=0
SET TIMESTAMP=1794349429/*!*/;
BEGIN
/*!*/;
# at 81977
#261111  5:23:49 server id 1  end_log_pos 82061 CRC32 0x9fe103a0 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 82061
#261111  5:23:49 server id 1  end_log_pos 82222 CRC32 0x6e357fbf 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='cfd37c15-7f4c-468f-b003-f4cf15d3fbbd'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='ce9acf46-38be-483c-b2e9-a6b52dcdfc08'
###   @4='yapp'
###   @5=1794349429
###   @6=1794349429
###   @7=NULL
# at 82222
#261111  5:23:49 server id 1  end_log_pos 82253 CRC32 0xd083af56 	Xid = 7155
COMMIT/*!*/;
# at 82253
#261111  5:24:19 server id 1  end_log_pos 82332 CRC32 0x3af150f5 	Anonymous_GTID	last_committed=159	sequence_number=160	rbr_only=yes	original_committed_timestamp=1794349459474334	immediate_commit_timestamp=1794349459474334	transaction_length=440
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349459474334 (2026-11-11 05:24:19.474334 SE Asia Standard Time)
# immediate_commit_timestamp=1794349459474334 (2026-11-11 05:24:19.474334 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349459474334*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 82332
#261111  5:24:19 server id 1  end_log_pos 82423 CRC32 0x0ff098fa 	Query	thread_id=699	exec_time=0	error_code=0
SET TIMESTAMP=1794349459/*!*/;
BEGIN
/*!*/;
# at 82423
#261111  5:24:19 server id 1  end_log_pos 82522 CRC32 0x1c5f0007 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 82522
#261111  5:24:19 server id 1  end_log_pos 82662 CRC32 0x22df6060 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='dwdwd'
###   @4='dwdwdw'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794349459
###   @9=1794349459
###   @10=NULL
# at 82662
#261111  5:24:19 server id 1  end_log_pos 82693 CRC32 0xa6a55e8a 	Xid = 7214
COMMIT/*!*/;
# at 82693
#261111  5:24:33 server id 1  end_log_pos 82772 CRC32 0xcba43d09 	Anonymous_GTID	last_committed=160	sequence_number=161	rbr_only=yes	original_committed_timestamp=1794349473058554	immediate_commit_timestamp=1794349473058554	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349473058554 (2026-11-11 05:24:33.058554 SE Asia Standard Time)
# immediate_commit_timestamp=1794349473058554 (2026-11-11 05:24:33.058554 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349473058554*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 82772
#261111  5:24:33 server id 1  end_log_pos 82861 CRC32 0x60cf43f0 	Query	thread_id=702	exec_time=0	error_code=0
SET TIMESTAMP=1794349473/*!*/;
BEGIN
/*!*/;
# at 82861
#261111  5:24:33 server id 1  end_log_pos 82941 CRC32 0x9bdd5077 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 82941
#261111  5:24:33 server id 1  end_log_pos 83092 CRC32 0xfbb58498 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='33c21dfc-8fe3-4ffb-b906-da8b3a51d0ac'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794349473
# at 83092
#261111  5:24:33 server id 1  end_log_pos 83123 CRC32 0x54cee241 	Xid = 7263
COMMIT/*!*/;
# at 83123
#261111  5:24:33 server id 1  end_log_pos 83202 CRC32 0x93f20deb 	Anonymous_GTID	last_committed=161	sequence_number=162	rbr_only=yes	original_committed_timestamp=1794349473640680	immediate_commit_timestamp=1794349473640680	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349473640680 (2026-11-11 05:24:33.640680 SE Asia Standard Time)
# immediate_commit_timestamp=1794349473640680 (2026-11-11 05:24:33.640680 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349473640680*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 83202
#261111  5:24:33 server id 1  end_log_pos 83291 CRC32 0x6a367a7b 	Query	thread_id=703	exec_time=0	error_code=0
SET TIMESTAMP=1794349473/*!*/;
BEGIN
/*!*/;
# at 83291
#261111  5:24:33 server id 1  end_log_pos 83371 CRC32 0x875a2347 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 83371
#261111  5:24:33 server id 1  end_log_pos 83522 CRC32 0x735dc6fe 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='33c21dfc-8fe3-4ffb-b906-da8b3a51d0ac'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794349473
# at 83522
#261111  5:24:33 server id 1  end_log_pos 83553 CRC32 0xbca9eac1 	Xid = 7274
COMMIT/*!*/;
# at 83553
#261111  5:26:31 server id 1  end_log_pos 83632 CRC32 0x313c9207 	Anonymous_GTID	last_committed=162	sequence_number=163	rbr_only=yes	original_committed_timestamp=1794349591867198	immediate_commit_timestamp=1794349591867198	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349591867198 (2026-11-11 05:26:31.867198 SE Asia Standard Time)
# immediate_commit_timestamp=1794349591867198 (2026-11-11 05:26:31.867198 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349591867198*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 83632
#261111  5:26:31 server id 1  end_log_pos 83721 CRC32 0x575c52b2 	Query	thread_id=704	exec_time=0	error_code=0
SET TIMESTAMP=1794349591/*!*/;
BEGIN
/*!*/;
# at 83721
#261111  5:26:31 server id 1  end_log_pos 83801 CRC32 0x6570bbcb 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 83801
#261111  5:26:31 server id 1  end_log_pos 83952 CRC32 0xeb5f0ff4 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='efd0061a-361b-4c3c-a02c-222f16b8f0bb'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794349591
# at 83952
#261111  5:26:31 server id 1  end_log_pos 83983 CRC32 0x0d321725 	Xid = 7288
COMMIT/*!*/;
# at 83983
#261111  5:28:11 server id 1  end_log_pos 84062 CRC32 0x09198aaa 	Anonymous_GTID	last_committed=163	sequence_number=164	rbr_only=yes	original_committed_timestamp=1794349691945904	immediate_commit_timestamp=1794349691945904	transaction_length=398
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349691945904 (2026-11-11 05:28:11.945904 SE Asia Standard Time)
# immediate_commit_timestamp=1794349691945904 (2026-11-11 05:28:11.945904 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349691945904*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 84062
#261111  5:28:11 server id 1  end_log_pos 84153 CRC32 0x125d7632 	Query	thread_id=712	exec_time=0	error_code=0
SET TIMESTAMP=1794349691/*!*/;
BEGIN
/*!*/;
# at 84153
#261111  5:28:11 server id 1  end_log_pos 84230 CRC32 0x204edfcc 	Table_map: `db_stack_underflow`.`skills` mapped to number 178
# at 84230
#261111  5:28:11 server id 1  end_log_pos 84350 CRC32 0xa8fad407 	Write_rows: table id 178 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`skills`
### SET
###   @1='a80d1ba1-3b66-493d-9950-bb35d3e3f68e'
###   @2='cscscsc'
###   @3=2
###   @4='a348b21a-de6d-415d-b280-6baafa552080'
# at 84350
#261111  5:28:11 server id 1  end_log_pos 84381 CRC32 0xd6456c4d 	Xid = 7382
COMMIT/*!*/;
# at 84381
#261111  5:28:25 server id 1  end_log_pos 84460 CRC32 0x0930ffc7 	Anonymous_GTID	last_committed=164	sequence_number=165	rbr_only=yes	original_committed_timestamp=1794349705952398	immediate_commit_timestamp=1794349705952398	transaction_length=879
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349705952398 (2026-11-11 05:28:25.952398 SE Asia Standard Time)
# immediate_commit_timestamp=1794349705952398 (2026-11-11 05:28:25.952398 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349705952398*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 84460
#261111  5:28:25 server id 1  end_log_pos 84551 CRC32 0x17741510 	Query	thread_id=713	exec_time=0	error_code=0
SET TIMESTAMP=1794349705/*!*/;
BEGIN
/*!*/;
# at 84551
#261111  5:28:25 server id 1  end_log_pos 84656 CRC32 0x3523bd2a 	Table_map: `db_stack_underflow`.`collaborations` mapped to number 177
# at 84656
#261111  5:28:25 server id 1  end_log_pos 84795 CRC32 0xf315e420 	Write_rows: table id 177 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collaborations`
### SET
###   @1='f2182d21-23cc-434f-ab7b-7296ce50d9d2'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='cdcd'
###   @4='cdcdc'
###   @5=1
###   @6=3
###   @7=NULL
###   @8=NULL
###   @9=1
###   @10=1794349705
###   @11=1794349705
###   @12=NULL
# at 84795
#261111  5:28:25 server id 1  end_log_pos 84878 CRC32 0xf788abf1 	Table_map: `db_stack_underflow`.`collab_skills` mapped to number 167
# at 84878
#261111  5:28:25 server id 1  end_log_pos 85029 CRC32 0x8e495c75 	Write_rows: table id 167 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`collab_skills`
### SET
###   @1='2bc970a3-5efd-44c5-932d-ca12bc931231'
###   @2='f2182d21-23cc-434f-ab7b-7296ce50d9d2'
###   @3='a80d1ba1-3b66-493d-9950-bb35d3e3f68e'
###   @4=1794349705
# at 85029
#261111  5:28:25 server id 1  end_log_pos 85108 CRC32 0x784a7df6 	Table_map: `db_stack_underflow`.`circle` mapped to number 169
# at 85108
#261111  5:28:25 server id 1  end_log_pos 85229 CRC32 0x5eac67f3 	Write_rows: table id 169 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`circle`
### SET
###   @1='61b55e44-1aa8-4811-9b8d-aaed2fdc68f4'
###   @2='f2182d21-23cc-434f-ab7b-7296ce50d9d2'
###   @3='cdcd'
###   @4=NULL
###   @5='2026-11-11 05:28:25'
# at 85229
#261111  5:28:25 server id 1  end_log_pos 85260 CRC32 0x666050be 	Xid = 7397
COMMIT/*!*/;
# at 85260
#261111  5:29:54 server id 1  end_log_pos 85339 CRC32 0xcf3ba476 	Anonymous_GTID	last_committed=165	sequence_number=166	rbr_only=yes	original_committed_timestamp=1794349794902278	immediate_commit_timestamp=1794349794902278	transaction_length=457
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349794902278 (2026-11-11 05:29:54.902278 SE Asia Standard Time)
# immediate_commit_timestamp=1794349794902278 (2026-11-11 05:29:54.902278 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349794902278*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 85339
#261111  5:29:54 server id 1  end_log_pos 85430 CRC32 0x87c52461 	Query	thread_id=723	exec_time=0	error_code=0
SET TIMESTAMP=1794349794/*!*/;
BEGIN
/*!*/;
# at 85430
#261111  5:29:54 server id 1  end_log_pos 85529 CRC32 0x3c5633e8 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 85529
#261111  5:29:54 server id 1  end_log_pos 85686 CRC32 0xe129067e 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='1cfdc3d5-f795-4d97-a7c5-d53e564fcbf3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='View probe'
###   @4='testing view count'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794349794
###   @9=1794349794
###   @10=NULL
# at 85686
#261111  5:29:54 server id 1  end_log_pos 85717 CRC32 0xe4ca4549 	Xid = 7549
COMMIT/*!*/;
# at 85717
#261111  5:29:57 server id 1  end_log_pos 85796 CRC32 0x3cb6a243 	Anonymous_GTID	last_committed=166	sequence_number=167	rbr_only=yes	original_committed_timestamp=1794349797187452	immediate_commit_timestamp=1794349797187452	transaction_length=589
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349797187452 (2026-11-11 05:29:57.187452 SE Asia Standard Time)
# immediate_commit_timestamp=1794349797187452 (2026-11-11 05:29:57.187452 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349797187452*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 85796
#261111  5:29:57 server id 1  end_log_pos 85896 CRC32 0x5b9e44a8 	Query	thread_id=728	exec_time=0	error_code=0
SET TIMESTAMP=1794349797/*!*/;
BEGIN
/*!*/;
# at 85896
#261111  5:29:57 server id 1  end_log_pos 85995 CRC32 0xcb39930d 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 85995
#261111  5:29:57 server id 1  end_log_pos 86275 CRC32 0xf1d75e3a 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='1cfdc3d5-f795-4d97-a7c5-d53e564fcbf3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='View probe'
###   @4='testing view count'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794349794
###   @9=1794349794
###   @10=NULL
### SET
###   @1='1cfdc3d5-f795-4d97-a7c5-d53e564fcbf3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='View probe'
###   @4='testing view count'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794349794
###   @9=1794349797
###   @10=NULL
# at 86275
#261111  5:29:57 server id 1  end_log_pos 86306 CRC32 0x1570c8f7 	Xid = 7611
COMMIT/*!*/;
# at 86306
#261111  5:29:58 server id 1  end_log_pos 86385 CRC32 0x03a6043e 	Anonymous_GTID	last_committed=167	sequence_number=168	rbr_only=yes	original_committed_timestamp=1794349798187357	immediate_commit_timestamp=1794349798187357	transaction_length=443
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349798187357 (2026-11-11 05:29:58.187357 SE Asia Standard Time)
# immediate_commit_timestamp=1794349798187357 (2026-11-11 05:29:58.187357 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349798187357*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 86385
#261111  5:29:58 server id 1  end_log_pos 86474 CRC32 0x2152d45e 	Query	thread_id=729	exec_time=0	error_code=0
SET TIMESTAMP=1794349798/*!*/;
BEGIN
/*!*/;
# at 86474
#261111  5:29:58 server id 1  end_log_pos 86558 CRC32 0x5c7d0476 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 86558
#261111  5:29:58 server id 1  end_log_pos 86718 CRC32 0x008771dc 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='2bab0123-f4ed-4241-9cae-c37763a502d1'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @4='tes'
###   @5=1794349798
###   @6=1794349798
###   @7=NULL
# at 86718
#261111  5:29:58 server id 1  end_log_pos 86749 CRC32 0xcad3f746 	Xid = 7625
COMMIT/*!*/;
# at 86749
#261111  5:29:58 server id 1  end_log_pos 86828 CRC32 0x98b07434 	Anonymous_GTID	last_committed=168	sequence_number=169	rbr_only=yes	original_committed_timestamp=1794349798323012	immediate_commit_timestamp=1794349798323012	transaction_length=589
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349798323012 (2026-11-11 05:29:58.323012 SE Asia Standard Time)
# immediate_commit_timestamp=1794349798323012 (2026-11-11 05:29:58.323012 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349798323012*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 86828
#261111  5:29:58 server id 1  end_log_pos 86928 CRC32 0xa39234aa 	Query	thread_id=730	exec_time=0	error_code=0
SET TIMESTAMP=1794349798/*!*/;
BEGIN
/*!*/;
# at 86928
#261111  5:29:58 server id 1  end_log_pos 87027 CRC32 0x62139ced 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 87027
#261111  5:29:58 server id 1  end_log_pos 87307 CRC32 0x6bbc8a67 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='1cfdc3d5-f795-4d97-a7c5-d53e564fcbf3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='View probe'
###   @4='testing view count'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794349794
###   @9=1794349797
###   @10=NULL
### SET
###   @1='1cfdc3d5-f795-4d97-a7c5-d53e564fcbf3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='View probe'
###   @4='testing view count'
###   @5=1
###   @6=NULL
###   @7=2
###   @8=1794349794
###   @9=1794349798
###   @10=NULL
# at 87307
#261111  5:29:58 server id 1  end_log_pos 87338 CRC32 0x142f2de7 	Xid = 7633
COMMIT/*!*/;
# at 87338
#261111  5:30:02 server id 1  end_log_pos 87417 CRC32 0xbdc6b72a 	Anonymous_GTID	last_committed=169	sequence_number=170	rbr_only=yes	original_committed_timestamp=1794349802808327	immediate_commit_timestamp=1794349802808327	transaction_length=601
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794349802808327 (2026-11-11 05:30:02.808327 SE Asia Standard Time)
# immediate_commit_timestamp=1794349802808327 (2026-11-11 05:30:02.808327 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794349802808327*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 87417
#261111  5:30:02 server id 1  end_log_pos 87525 CRC32 0x3c14c01f 	Query	thread_id=733	exec_time=0	error_code=0
SET TIMESTAMP=1794349802/*!*/;
BEGIN
/*!*/;
# at 87525
#261111  5:30:02 server id 1  end_log_pos 87624 CRC32 0x629172d7 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 87624
#261111  5:30:02 server id 1  end_log_pos 87908 CRC32 0x34ce410f 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='1cfdc3d5-f795-4d97-a7c5-d53e564fcbf3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='View probe'
###   @4='testing view count'
###   @5=1
###   @6=NULL
###   @7=2
###   @8=1794349794
###   @9=1794349798
###   @10=NULL
### SET
###   @1='1cfdc3d5-f795-4d97-a7c5-d53e564fcbf3'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='View probe'
###   @4='testing view count'
###   @5=1
###   @6=NULL
###   @7=2
###   @8=1794349794
###   @9=1794349802
###   @10=1794349802
# at 87908
#261111  5:30:02 server id 1  end_log_pos 87939 CRC32 0x400828ac 	Xid = 7666
COMMIT/*!*/;
# at 87939
#261111  5:36:06 server id 1  end_log_pos 88018 CRC32 0x41daf3e6 	Anonymous_GTID	last_committed=170	sequence_number=171	rbr_only=yes	original_committed_timestamp=1794350166561271	immediate_commit_timestamp=1794350166561271	transaction_length=487
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350166561271 (2026-11-11 05:36:06.561271 SE Asia Standard Time)
# immediate_commit_timestamp=1794350166561271 (2026-11-11 05:36:06.561271 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350166561271*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 88018
#261111  5:36:06 server id 1  end_log_pos 88109 CRC32 0x14706f62 	Query	thread_id=744	exec_time=0	error_code=0
SET TIMESTAMP=1794350166/*!*/;
BEGIN
/*!*/;
# at 88109
#261111  5:36:06 server id 1  end_log_pos 88208 CRC32 0x574f6b88 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 88208
#261111  5:36:06 server id 1  end_log_pos 88395 CRC32 0xb1f77bda 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='181e33de-c8e6-4b96-8b3d-785fe8559b46'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only mwb9qw0i'
###   @4='Probe text-only post body mwb9qw0i'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794350166
###   @9=1794350166
###   @10=NULL
# at 88395
#261111  5:36:06 server id 1  end_log_pos 88426 CRC32 0xa7eddf6c 	Xid = 7776
COMMIT/*!*/;
# at 88426
#261111  5:36:09 server id 1  end_log_pos 88505 CRC32 0x294df110 	Anonymous_GTID	last_committed=171	sequence_number=172	rbr_only=yes	original_committed_timestamp=1794350169137606	immediate_commit_timestamp=1794350169137606	transaction_length=661
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350169137606 (2026-11-11 05:36:09.137606 SE Asia Standard Time)
# immediate_commit_timestamp=1794350169137606 (2026-11-11 05:36:09.137606 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350169137606*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 88505
#261111  5:36:09 server id 1  end_log_pos 88613 CRC32 0xf4af0126 	Query	thread_id=750	exec_time=0	error_code=0
SET TIMESTAMP=1794350169/*!*/;
BEGIN
/*!*/;
# at 88613
#261111  5:36:09 server id 1  end_log_pos 88712 CRC32 0x3cded77f 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 88712
#261111  5:36:09 server id 1  end_log_pos 89056 CRC32 0xaffe5853 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='181e33de-c8e6-4b96-8b3d-785fe8559b46'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only mwb9qw0i'
###   @4='Probe text-only post body mwb9qw0i'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794350166
###   @9=1794350166
###   @10=NULL
### SET
###   @1='181e33de-c8e6-4b96-8b3d-785fe8559b46'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe text-only mwb9qw0i'
###   @4='Probe text-only post body mwb9qw0i'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794350166
###   @9=1794350169
###   @10=1794350169
# at 89056
#261111  5:36:09 server id 1  end_log_pos 89087 CRC32 0x637c2a61 	Xid = 7864
COMMIT/*!*/;
# at 89087
#261111  5:40:25 server id 1  end_log_pos 89166 CRC32 0xd042d64a 	Anonymous_GTID	last_committed=172	sequence_number=173	rbr_only=yes	original_committed_timestamp=1794350425602043	immediate_commit_timestamp=1794350425602043	transaction_length=482
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350425602043 (2026-11-11 05:40:25.602043 SE Asia Standard Time)
# immediate_commit_timestamp=1794350425602043 (2026-11-11 05:40:25.602043 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350425602043*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 89166
#261111  5:40:25 server id 1  end_log_pos 89257 CRC32 0x9f9aaf41 	Query	thread_id=754	exec_time=0	error_code=0
SET TIMESTAMP=1794350425/*!*/;
BEGIN
/*!*/;
# at 89257
#261111  5:40:25 server id 1  end_log_pos 89356 CRC32 0xcaed14b2 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 89356
#261111  5:40:25 server id 1  end_log_pos 89538 CRC32 0x4f9a7e23 	Write_rows: table id 173 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='9b3b7610-0fde-4523-8836-f8244f9997a5'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe view mwb9wvwh'
###   @4='Probe post for view count mwb9wvwh'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794350425
###   @9=1794350425
###   @10=NULL
# at 89538
#261111  5:40:25 server id 1  end_log_pos 89569 CRC32 0x4ccc884e 	Xid = 7894
COMMIT/*!*/;
# at 89569
#261111  5:40:37 server id 1  end_log_pos 89648 CRC32 0xbec74322 	Anonymous_GTID	last_committed=173	sequence_number=174	rbr_only=yes	original_committed_timestamp=1794350437692149	immediate_commit_timestamp=1794350437692149	transaction_length=639
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350437692149 (2026-11-11 05:40:37.692149 SE Asia Standard Time)
# immediate_commit_timestamp=1794350437692149 (2026-11-11 05:40:37.692149 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350437692149*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 89648
#261111  5:40:37 server id 1  end_log_pos 89748 CRC32 0xaec4a4da 	Query	thread_id=760	exec_time=0	error_code=0
SET TIMESTAMP=1794350437/*!*/;
BEGIN
/*!*/;
# at 89748
#261111  5:40:37 server id 1  end_log_pos 89847 CRC32 0x5740cd41 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 89847
#261111  5:40:37 server id 1  end_log_pos 90177 CRC32 0x472c1e78 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='9b3b7610-0fde-4523-8836-f8244f9997a5'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe view mwb9wvwh'
###   @4='Probe post for view count mwb9wvwh'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794350425
###   @9=1794350425
###   @10=NULL
### SET
###   @1='9b3b7610-0fde-4523-8836-f8244f9997a5'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe view mwb9wvwh'
###   @4='Probe post for view count mwb9wvwh'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794350425
###   @9=1794350437
###   @10=NULL
# at 90177
#261111  5:40:37 server id 1  end_log_pos 90208 CRC32 0x1eaa1bf0 	Xid = 7964
COMMIT/*!*/;
# at 90208
#261111  5:40:43 server id 1  end_log_pos 90287 CRC32 0xd99dd80a 	Anonymous_GTID	last_committed=174	sequence_number=175	rbr_only=yes	original_committed_timestamp=1794350443362443	immediate_commit_timestamp=1794350443362443	transaction_length=651
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350443362443 (2026-11-11 05:40:43.362443 SE Asia Standard Time)
# immediate_commit_timestamp=1794350443362443 (2026-11-11 05:40:43.362443 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350443362443*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 90287
#261111  5:40:43 server id 1  end_log_pos 90395 CRC32 0xe1750895 	Query	thread_id=766	exec_time=0	error_code=0
SET TIMESTAMP=1794350443/*!*/;
BEGIN
/*!*/;
# at 90395
#261111  5:40:43 server id 1  end_log_pos 90494 CRC32 0x0e2f7826 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 90494
#261111  5:40:43 server id 1  end_log_pos 90828 CRC32 0x5805820c 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='9b3b7610-0fde-4523-8836-f8244f9997a5'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe view mwb9wvwh'
###   @4='Probe post for view count mwb9wvwh'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794350425
###   @9=1794350437
###   @10=NULL
### SET
###   @1='9b3b7610-0fde-4523-8836-f8244f9997a5'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe view mwb9wvwh'
###   @4='Probe post for view count mwb9wvwh'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794350425
###   @9=1794350443
###   @10=1794350443
# at 90828
#261111  5:40:43 server id 1  end_log_pos 90859 CRC32 0x4b22440d 	Xid = 8048
COMMIT/*!*/;
# at 90859
#261111  5:44:56 server id 1  end_log_pos 90938 CRC32 0x96571f8a 	Anonymous_GTID	last_committed=175	sequence_number=176	rbr_only=yes	original_committed_timestamp=1794350696869880	immediate_commit_timestamp=1794350696869880	transaction_length=555
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350696869880 (2026-11-11 05:44:56.869880 SE Asia Standard Time)
# immediate_commit_timestamp=1794350696869880 (2026-11-11 05:44:56.869880 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350696869880*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 90938
#261111  5:44:56 server id 1  end_log_pos 91038 CRC32 0x3b6b1b8b 	Query	thread_id=768	exec_time=0	error_code=0
SET TIMESTAMP=1794350696/*!*/;
BEGIN
/*!*/;
# at 91038
#261111  5:44:56 server id 1  end_log_pos 91137 CRC32 0x076767f6 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 91137
#261111  5:44:56 server id 1  end_log_pos 91383 CRC32 0x57d9ac2f 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='dwdwd'
###   @4='dwdwdw'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794349459
###   @9=1794349459
###   @10=NULL
### SET
###   @1='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='dwdwd'
###   @4='dwdwdw'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794349459
###   @9=1794350696
###   @10=NULL
# at 91383
#261111  5:44:56 server id 1  end_log_pos 91414 CRC32 0xd890bd3b 	Xid = 8067
COMMIT/*!*/;
# at 91414
#261111  5:44:59 server id 1  end_log_pos 91493 CRC32 0xcd49d5b1 	Anonymous_GTID	last_committed=176	sequence_number=177	rbr_only=yes	original_committed_timestamp=1794350699795540	immediate_commit_timestamp=1794350699795540	transaction_length=555
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350699795540 (2026-11-11 05:44:59.795540 SE Asia Standard Time)
# immediate_commit_timestamp=1794350699795540 (2026-11-11 05:44:59.795540 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350699795540*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 91493
#261111  5:44:59 server id 1  end_log_pos 91593 CRC32 0x1b70b1fa 	Query	thread_id=773	exec_time=0	error_code=0
SET TIMESTAMP=1794350699/*!*/;
BEGIN
/*!*/;
# at 91593
#261111  5:44:59 server id 1  end_log_pos 91692 CRC32 0x91f6c76c 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 173
# at 91692
#261111  5:44:59 server id 1  end_log_pos 91938 CRC32 0x04b1d504 	Update_rows: table id 173 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='dwdwd'
###   @4='dwdwdw'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794349459
###   @9=1794350696
###   @10=NULL
### SET
###   @1='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='dwdwd'
###   @4='dwdwdw'
###   @5=1
###   @6=NULL
###   @7=2
###   @8=1794349459
###   @9=1794350699
###   @10=NULL
# at 91938
#261111  5:44:59 server id 1  end_log_pos 91969 CRC32 0xd9d905a1 	Xid = 8125
COMMIT/*!*/;
# at 91969
#261111  5:49:17 server id 1  end_log_pos 92048 CRC32 0x52b61b95 	Anonymous_GTID	last_committed=177	sequence_number=178	rbr_only=no	original_committed_timestamp=1794350957207741	immediate_commit_timestamp=1794350957207741	transaction_length=887
# original_commit_timestamp=1794350957207741 (2026-11-11 05:49:17.207741 SE Asia Standard Time)
# immediate_commit_timestamp=1794350957207741 (2026-11-11 05:49:17.207741 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350957207741*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 92048
#261111  5:49:17 server id 1  end_log_pos 92856 CRC32 0xecd13782 	Query	thread_id=778	exec_time=0	error_code=0	Xid = 8173
SET TIMESTAMP=1794350957/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS post_views (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    post_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    viewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_user_post_view (user_id, post_id),
    KEY idx_post_views_post_id (post_id),
    KEY idx_post_views_user_id (user_id),

    CONSTRAINT fk_views_post
        FOREIGN KEY (post_id) REFERENCES public_posts (id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_views_user
        FOREIGN KEY (user_id) REFERENCES users (id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 92856
#261111  5:49:51 server id 1  end_log_pos 92935 CRC32 0x7ce8e5e3 	Anonymous_GTID	last_committed=178	sequence_number=179	rbr_only=yes	original_committed_timestamp=1794350991939553	immediate_commit_timestamp=1794350991939553	transaction_length=467
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350991939553 (2026-11-11 05:49:51.939553 SE Asia Standard Time)
# immediate_commit_timestamp=1794350991939553 (2026-11-11 05:49:51.939553 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350991939553*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 92935
#261111  5:49:51 server id 1  end_log_pos 93026 CRC32 0xfb98cc9c 	Query	thread_id=783	exec_time=0	error_code=0
SET TIMESTAMP=1794350991/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 93026
#261111  5:49:51 server id 1  end_log_pos 93125 CRC32 0x693a026d 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 93125
#261111  5:49:51 server id 1  end_log_pos 93292 CRC32 0x328d5d8f 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Dedupe probe'
###   @4='testing 1 view per account'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794350991
###   @9=1794350991
###   @10=NULL
# at 93292
#261111  5:49:51 server id 1  end_log_pos 93323 CRC32 0x31d00758 	Xid = 8199
COMMIT/*!*/;
# at 93323
#261111  5:49:54 server id 1  end_log_pos 93402 CRC32 0x8ab95b43 	Anonymous_GTID	last_committed=179	sequence_number=180	rbr_only=yes	original_committed_timestamp=1794350994239810	immediate_commit_timestamp=1794350994239810	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350994239810 (2026-11-11 05:49:54.239810 SE Asia Standard Time)
# immediate_commit_timestamp=1794350994239810 (2026-11-11 05:49:54.239810 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350994239810*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 93402
#261111  5:49:54 server id 1  end_log_pos 93491 CRC32 0x1886717b 	Query	thread_id=785	exec_time=0	error_code=0
SET TIMESTAMP=1794350994/*!*/;
BEGIN
/*!*/;
# at 93491
#261111  5:49:54 server id 1  end_log_pos 93571 CRC32 0x32586fc2 	Table_map: `db_stack_underflow`.`post_views` mapped to number 184
# at 93571
#261111  5:49:54 server id 1  end_log_pos 93722 CRC32 0x513aec4f 	Write_rows: table id 184 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='0ba50113-dd59-11f1-a971-00155d5ec5f8'
###   @2='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794350994
# at 93722
#261111  5:49:54 server id 1  end_log_pos 93753 CRC32 0x7c85b586 	Xid = 8228
COMMIT/*!*/;
# at 93753
#261111  5:49:54 server id 1  end_log_pos 93832 CRC32 0x2fe36fef 	Anonymous_GTID	last_committed=180	sequence_number=181	rbr_only=yes	original_committed_timestamp=1794350994244965	immediate_commit_timestamp=1794350994244965	transaction_length=609
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350994244965 (2026-11-11 05:49:54.244965 SE Asia Standard Time)
# immediate_commit_timestamp=1794350994244965 (2026-11-11 05:49:54.244965 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350994244965*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 93832
#261111  5:49:54 server id 1  end_log_pos 93932 CRC32 0x0ee87c67 	Query	thread_id=785	exec_time=0	error_code=0
SET TIMESTAMP=1794350994/*!*/;
BEGIN
/*!*/;
# at 93932
#261111  5:49:54 server id 1  end_log_pos 94031 CRC32 0x1be0bfe5 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 94031
#261111  5:49:54 server id 1  end_log_pos 94331 CRC32 0x3fa0418e 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Dedupe probe'
###   @4='testing 1 view per account'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794350991
###   @9=1794350991
###   @10=NULL
### SET
###   @1='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Dedupe probe'
###   @4='testing 1 view per account'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794350991
###   @9=1794350994
###   @10=NULL
# at 94331
#261111  5:49:54 server id 1  end_log_pos 94362 CRC32 0x8e9daaee 	Xid = 8231
COMMIT/*!*/;
# at 94362
#261111  5:49:57 server id 1  end_log_pos 94441 CRC32 0x19c3d237 	Anonymous_GTID	last_committed=181	sequence_number=182	rbr_only=yes	original_committed_timestamp=1794350997662828	immediate_commit_timestamp=1794350997662828	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350997662828 (2026-11-11 05:49:57.662828 SE Asia Standard Time)
# immediate_commit_timestamp=1794350997662828 (2026-11-11 05:49:57.662828 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350997662828*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 94441
#261111  5:49:57 server id 1  end_log_pos 94530 CRC32 0x8b6d37ce 	Query	thread_id=788	exec_time=0	error_code=0
SET TIMESTAMP=1794350997/*!*/;
BEGIN
/*!*/;
# at 94530
#261111  5:49:57 server id 1  end_log_pos 94610 CRC32 0xcbb01daa 	Table_map: `db_stack_underflow`.`post_views` mapped to number 184
# at 94610
#261111  5:49:57 server id 1  end_log_pos 94761 CRC32 0xba2729b5 	Write_rows: table id 184 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='0daf6d1d-dd59-11f1-a971-00155d5ec5f8'
###   @2='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @3='8a663f05-f034-4146-8f5d-2bc06f7b7142'
###   @4=1794350997
# at 94761
#261111  5:49:57 server id 1  end_log_pos 94792 CRC32 0x70c90be6 	Xid = 8264
COMMIT/*!*/;
# at 94792
#261111  5:49:57 server id 1  end_log_pos 94871 CRC32 0x10c856c7 	Anonymous_GTID	last_committed=182	sequence_number=183	rbr_only=yes	original_committed_timestamp=1794350997667853	immediate_commit_timestamp=1794350997667853	transaction_length=609
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794350997667853 (2026-11-11 05:49:57.667853 SE Asia Standard Time)
# immediate_commit_timestamp=1794350997667853 (2026-11-11 05:49:57.667853 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794350997667853*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 94871
#261111  5:49:57 server id 1  end_log_pos 94971 CRC32 0x34822960 	Query	thread_id=788	exec_time=0	error_code=0
SET TIMESTAMP=1794350997/*!*/;
BEGIN
/*!*/;
# at 94971
#261111  5:49:57 server id 1  end_log_pos 95070 CRC32 0xc4e844dc 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 95070
#261111  5:49:57 server id 1  end_log_pos 95370 CRC32 0x2ab0f3d1 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Dedupe probe'
###   @4='testing 1 view per account'
###   @5=1
###   @6=NULL
###   @7=1
###   @8=1794350991
###   @9=1794350994
###   @10=NULL
### SET
###   @1='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Dedupe probe'
###   @4='testing 1 view per account'
###   @5=1
###   @6=NULL
###   @7=2
###   @8=1794350991
###   @9=1794350997
###   @10=NULL
# at 95370
#261111  5:49:57 server id 1  end_log_pos 95401 CRC32 0xcc025265 	Xid = 8267
COMMIT/*!*/;
# at 95401
#261111  5:50:02 server id 1  end_log_pos 95480 CRC32 0x3f559369 	Anonymous_GTID	last_committed=183	sequence_number=184	rbr_only=yes	original_committed_timestamp=1794351002263757	immediate_commit_timestamp=1794351002263757	transaction_length=621
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794351002263757 (2026-11-11 05:50:02.263757 SE Asia Standard Time)
# immediate_commit_timestamp=1794351002263757 (2026-11-11 05:50:02.263757 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794351002263757*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 95480
#261111  5:50:02 server id 1  end_log_pos 95588 CRC32 0x6b8ae931 	Query	thread_id=792	exec_time=0	error_code=0
SET TIMESTAMP=1794351002/*!*/;
BEGIN
/*!*/;
# at 95588
#261111  5:50:02 server id 1  end_log_pos 95687 CRC32 0xd136707a 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 95687
#261111  5:50:02 server id 1  end_log_pos 95991 CRC32 0x8fe43d9b 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Dedupe probe'
###   @4='testing 1 view per account'
###   @5=1
###   @6=NULL
###   @7=2
###   @8=1794350991
###   @9=1794350997
###   @10=NULL
### SET
###   @1='bfb1ea25-294e-445e-9d85-a00d33942a84'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Dedupe probe'
###   @4='testing 1 view per account'
###   @5=1
###   @6=NULL
###   @7=2
###   @8=1794350991
###   @9=1794351002
###   @10=1794351002
# at 95991
#261111  5:50:02 server id 1  end_log_pos 96022 CRC32 0x0dbe88ae 	Xid = 8353
COMMIT/*!*/;
# at 96022
#261111  6:19:27 server id 1  end_log_pos 96101 CRC32 0xd4742eb5 	Anonymous_GTID	last_committed=184	sequence_number=185	rbr_only=yes	original_committed_timestamp=1794352767857851	immediate_commit_timestamp=1794352767857851	transaction_length=781
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794352767857851 (2026-11-11 06:19:27.857851 SE Asia Standard Time)
# immediate_commit_timestamp=1794352767857851 (2026-11-11 06:19:27.857851 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794352767857851*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 96101
#261111  6:19:27 server id 1  end_log_pos 96192 CRC32 0xf335f642 	Query	thread_id=795	exec_time=0	error_code=0
SET TIMESTAMP=1794352767/*!*/;
BEGIN
/*!*/;
# at 96192
#261111  6:19:27 server id 1  end_log_pos 96291 CRC32 0x2f6a47c0 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 96291
#261111  6:19:27 server id 1  end_log_pos 96476 CRC32 0xb1e97eae 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='41a0d4c3-a28f-4881-ac3f-fbad56d8a8cb'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Upload test (Cloudinary sendiri)'
###   @4='foto dari CLOUDINARY_URL'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794352767
###   @9=1794352767
###   @10=NULL
# at 96476
#261111  6:19:27 server id 1  end_log_pos 96560 CRC32 0x3cad51b1 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 96560
#261111  6:19:27 server id 1  end_log_pos 96772 CRC32 0x32d91fd4 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='8d41054a-3e4d-4932-a9e3-796095f8b7bf'
###   @2='41a0d4c3-a28f-4881-ac3f-fbad56d8a8cb'
###   @3='https://res.cloudinary.com/dodiujfrn/image/upload/v1794352766/underflow/dnvhmbazivzaz2bzohjw.png'
###   @4=NULL
###   @5=1794352767
# at 96772
#261111  6:19:27 server id 1  end_log_pos 96803 CRC32 0x015e4e10 	Xid = 8369
COMMIT/*!*/;
# at 96803
#261111  6:25:21 server id 1  end_log_pos 96882 CRC32 0xa1e96a3e 	Anonymous_GTID	last_committed=185	sequence_number=186	rbr_only=yes	original_committed_timestamp=1794353121142187	immediate_commit_timestamp=1794353121142187	transaction_length=657
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794353121142187 (2026-11-11 06:25:21.142187 SE Asia Standard Time)
# immediate_commit_timestamp=1794353121142187 (2026-11-11 06:25:21.142187 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794353121142187*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 96882
#261111  6:25:21 server id 1  end_log_pos 96990 CRC32 0xa1ac398f 	Query	thread_id=833	exec_time=0	error_code=0
SET TIMESTAMP=1794353121/*!*/;
BEGIN
/*!*/;
# at 96990
#261111  6:25:21 server id 1  end_log_pos 97089 CRC32 0x9df97fbd 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 97089
#261111  6:25:21 server id 1  end_log_pos 97429 CRC32 0xcd29848f 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='41a0d4c3-a28f-4881-ac3f-fbad56d8a8cb'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Upload test (Cloudinary sendiri)'
###   @4='foto dari CLOUDINARY_URL'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794352767
###   @9=1794352767
###   @10=NULL
### SET
###   @1='41a0d4c3-a28f-4881-ac3f-fbad56d8a8cb'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Upload test (Cloudinary sendiri)'
###   @4='foto dari CLOUDINARY_URL'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794352767
###   @9=1794353121
###   @10=1794353121
# at 97429
#261111  6:25:21 server id 1  end_log_pos 97460 CRC32 0xfc3b4b60 	Xid = 8815
COMMIT/*!*/;
# at 97460
#261111  6:34:35 server id 1  end_log_pos 97539 CRC32 0x6ceea631 	Anonymous_GTID	last_committed=186	sequence_number=187	rbr_only=yes	original_committed_timestamp=1794353675488359	immediate_commit_timestamp=1794353675488359	transaction_length=480
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794353675488359 (2026-11-11 06:34:35.488359 SE Asia Standard Time)
# immediate_commit_timestamp=1794353675488359 (2026-11-11 06:34:35.488359 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794353675488359*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 97539
#261111  6:34:35 server id 1  end_log_pos 97630 CRC32 0x87352166 	Query	thread_id=856	exec_time=0	error_code=0
SET TIMESTAMP=1794353675/*!*/;
BEGIN
/*!*/;
# at 97630
#261111  6:34:35 server id 1  end_log_pos 97729 CRC32 0xbc0177e4 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 97729
#261111  6:34:35 server id 1  end_log_pos 97909 CRC32 0x8440d16f 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='85c862b9-3432-4eae-8608-a8f2ed169150'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe redesign mwbbu5eg'
###   @4='Probe redesign body mwbbu5eg'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794353675
###   @9=1794353675
###   @10=NULL
# at 97909
#261111  6:34:35 server id 1  end_log_pos 97940 CRC32 0x1ad3db16 	Xid = 9105
COMMIT/*!*/;
# at 97940
#261111  6:34:38 server id 1  end_log_pos 98019 CRC32 0x1fd46932 	Anonymous_GTID	last_committed=187	sequence_number=188	rbr_only=yes	original_committed_timestamp=1794353678572821	immediate_commit_timestamp=1794353678572821	transaction_length=647
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794353678572821 (2026-11-11 06:34:38.572821 SE Asia Standard Time)
# immediate_commit_timestamp=1794353678572821 (2026-11-11 06:34:38.572821 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794353678572821*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 98019
#261111  6:34:38 server id 1  end_log_pos 98127 CRC32 0x52a63acd 	Query	thread_id=862	exec_time=0	error_code=0
SET TIMESTAMP=1794353678/*!*/;
BEGIN
/*!*/;
# at 98127
#261111  6:34:38 server id 1  end_log_pos 98226 CRC32 0x23d11210 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 98226
#261111  6:34:38 server id 1  end_log_pos 98556 CRC32 0xe3bf4a91 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='85c862b9-3432-4eae-8608-a8f2ed169150'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe redesign mwbbu5eg'
###   @4='Probe redesign body mwbbu5eg'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794353675
###   @9=1794353675
###   @10=NULL
### SET
###   @1='85c862b9-3432-4eae-8608-a8f2ed169150'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Probe redesign mwbbu5eg'
###   @4='Probe redesign body mwbbu5eg'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794353675
###   @9=1794353678
###   @10=1794353678
# at 98556
#261111  6:34:38 server id 1  end_log_pos 98587 CRC32 0x82a2f685 	Xid = 9193
COMMIT/*!*/;
# at 98587
#261111  6:36:51 server id 1  end_log_pos 98666 CRC32 0x26d80bcc 	Anonymous_GTID	last_committed=188	sequence_number=189	rbr_only=yes	original_committed_timestamp=1794353811724266	immediate_commit_timestamp=1794353811724266	transaction_length=1100
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794353811724266 (2026-11-11 06:36:51.724266 SE Asia Standard Time)
# immediate_commit_timestamp=1794353811724266 (2026-11-11 06:36:51.724266 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794353811724266*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 98666
#261111  6:36:51 server id 1  end_log_pos 98757 CRC32 0x225b9e53 	Query	thread_id=864	exec_time=0	error_code=0
SET TIMESTAMP=1794353811/*!*/;
BEGIN
/*!*/;
# at 98757
#261111  6:36:51 server id 1  end_log_pos 98856 CRC32 0xdbbbf427 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 98856
#261111  6:36:51 server id 1  end_log_pos 99000 CRC32 0xe83e5354 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='testt'
###   @4='testtt img'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794353811
###   @9=1794353811
###   @10=NULL
# at 99000
#261111  6:36:51 server id 1  end_log_pos 99084 CRC32 0xfe22e96b 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 99084
#261111  6:36:51 server id 1  end_log_pos 99328 CRC32 0x5a5ed4eb 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='ab8c75ac-5105-4737-a89e-6c80b9d0aa67'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='https://res.cloudinary.com/dodiujfrn/image/upload/v1794353805/underflow/frnyahgtz8b0o1dcphfk.png'
###   @4='underflow/frnyahgtz8b0o1dcphfk'
###   @5=1794353811
# at 99328
#261111  6:36:51 server id 1  end_log_pos 99412 CRC32 0x59db5a0b 	Table_map: `db_stack_underflow`.`media_posts` mapped to number 165
# at 99412
#261111  6:36:51 server id 1  end_log_pos 99656 CRC32 0x547ae64f 	Write_rows: table id 165 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`media_posts`
### SET
###   @1='f63bd297-b811-4fda-b2c4-c345eecdae89'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='https://res.cloudinary.com/dodiujfrn/image/upload/v1794353811/underflow/n4fgman4mdgqbtelcaxq.png'
###   @4='underflow/n4fgman4mdgqbtelcaxq'
###   @5=1794353811
# at 99656
#261111  6:36:51 server id 1  end_log_pos 99687 CRC32 0x7db8d503 	Xid = 9210
COMMIT/*!*/;
# at 99687
#261111  6:36:58 server id 1  end_log_pos 99766 CRC32 0xed24721e 	Anonymous_GTID	last_committed=189	sequence_number=190	rbr_only=yes	original_committed_timestamp=1794353818814190	immediate_commit_timestamp=1794353818814190	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794353818814190 (2026-11-11 06:36:58.814190 SE Asia Standard Time)
# immediate_commit_timestamp=1794353818814190 (2026-11-11 06:36:58.814190 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794353818814190*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 99766
#261111  6:36:58 server id 1  end_log_pos 99855 CRC32 0xa64cc589 	Query	thread_id=868	exec_time=0	error_code=0
SET TIMESTAMP=1794353818/*!*/;
BEGIN
/*!*/;
# at 99855
#261111  6:36:58 server id 1  end_log_pos 99935 CRC32 0xf193780d 	Table_map: `db_stack_underflow`.`post_views` mapped to number 184
# at 99935
#261111  6:36:58 server id 1  end_log_pos 100086 CRC32 0xba923188 	Write_rows: table id 184 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='9f383c5a-dd5f-11f1-a971-00155d5ec5f8'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794353818
# at 100086
#261111  6:36:58 server id 1  end_log_pos 100117 CRC32 0x9eefb603 	Xid = 9271
COMMIT/*!*/;
# at 100117
#261111  6:36:58 server id 1  end_log_pos 100196 CRC32 0xf9f7bf8b 	Anonymous_GTID	last_committed=190	sequence_number=191	rbr_only=yes	original_committed_timestamp=1794353818818638	immediate_commit_timestamp=1794353818818638	transaction_length=563
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794353818818638 (2026-11-11 06:36:58.818638 SE Asia Standard Time)
# immediate_commit_timestamp=1794353818818638 (2026-11-11 06:36:58.818638 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794353818818638*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 100196
#261111  6:36:58 server id 1  end_log_pos 100296 CRC32 0xab7ee811 	Query	thread_id=868	exec_time=0	error_code=0
SET TIMESTAMP=1794353818/*!*/;
BEGIN
/*!*/;
# at 100296
#261111  6:36:58 server id 1  end_log_pos 100395 CRC32 0xbb97401b 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 100395
#261111  6:36:58 server id 1  end_log_pos 100649 CRC32 0xe05a891f 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='testt'
###   @4='testtt img'
###   @5=2
###   @6=NULL
###   @7=0
###   @8=1794353811
###   @9=1794353811
###   @10=NULL
### SET
###   @1='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='testt'
###   @4='testtt img'
###   @5=2
###   @6=NULL
###   @7=1
###   @8=1794353811
###   @9=1794353818
###   @10=NULL
# at 100649
#261111  6:36:58 server id 1  end_log_pos 100680 CRC32 0x6ffd14a4 	Xid = 9274
COMMIT/*!*/;
# at 100680
#261111  6:37:26 server id 1  end_log_pos 100759 CRC32 0x8d921bce 	Anonymous_GTID	last_committed=191	sequence_number=192	rbr_only=yes	original_committed_timestamp=1794353846254859	immediate_commit_timestamp=1794353846254859	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794353846254859 (2026-11-11 06:37:26.254859 SE Asia Standard Time)
# immediate_commit_timestamp=1794353846254859 (2026-11-11 06:37:26.254859 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794353846254859*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 100759
#261111  6:37:26 server id 1  end_log_pos 100848 CRC32 0x81526b68 	Query	thread_id=872	exec_time=0	error_code=0
SET TIMESTAMP=1794353846/*!*/;
BEGIN
/*!*/;
# at 100848
#261111  6:37:26 server id 1  end_log_pos 100928 CRC32 0x724a0666 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 100928
#261111  6:37:26 server id 1  end_log_pos 101079 CRC32 0x23c66756 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='69490dbe-28a5-4017-98ce-9622154ab0d1'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794353846
# at 101079
#261111  6:37:26 server id 1  end_log_pos 101110 CRC32 0x33e5907b 	Xid = 9327
COMMIT/*!*/;
# at 101110
#261111  6:48:29 server id 1  end_log_pos 101189 CRC32 0x75991258 	Anonymous_GTID	last_committed=192	sequence_number=193	rbr_only=yes	original_committed_timestamp=1794354509906636	immediate_commit_timestamp=1794354509906636	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354509906636 (2026-11-11 06:48:29.906636 SE Asia Standard Time)
# immediate_commit_timestamp=1794354509906636 (2026-11-11 06:48:29.906636 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354509906636*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 101189
#261111  6:48:29 server id 1  end_log_pos 101280 CRC32 0x52bbd346 	Query	thread_id=897	exec_time=0	error_code=0
SET TIMESTAMP=1794354509/*!*/;
BEGIN
/*!*/;
# at 101280
#261111  6:48:29 server id 1  end_log_pos 101379 CRC32 0x73e61ff1 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 101379
#261111  6:48:29 server id 1  end_log_pos 101550 CRC32 0x16cff4d0 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='7b124318-aa95-4929-9312-f12a8d492cad'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Notif probe post'
###   @4='testing live notifications'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794354509
###   @9=1794354509
###   @10=NULL
# at 101550
#261111  6:48:29 server id 1  end_log_pos 101581 CRC32 0x2389eed8 	Xid = 9567
COMMIT/*!*/;
# at 101581
#261111  6:48:31 server id 1  end_log_pos 101660 CRC32 0x55bc5cc5 	Anonymous_GTID	last_committed=193	sequence_number=194	rbr_only=yes	original_committed_timestamp=1794354511973144	immediate_commit_timestamp=1794354511973144	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354511973144 (2026-11-11 06:48:31.973144 SE Asia Standard Time)
# immediate_commit_timestamp=1794354511973144 (2026-11-11 06:48:31.973144 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354511973144*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 101660
#261111  6:48:31 server id 1  end_log_pos 101749 CRC32 0xe36abc35 	Query	thread_id=899	exec_time=0	error_code=0
SET TIMESTAMP=1794354511/*!*/;
BEGIN
/*!*/;
# at 101749
#261111  6:48:31 server id 1  end_log_pos 101829 CRC32 0x7184b816 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 101829
#261111  6:48:31 server id 1  end_log_pos 101980 CRC32 0xdf2257df 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='23b7dd4a-41ee-44a5-ae85-87b439f9b4cc'
###   @2='7b124318-aa95-4929-9312-f12a8d492cad'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794354511
# at 101980
#261111  6:48:31 server id 1  end_log_pos 102011 CRC32 0x71b3e620 	Xid = 9593
COMMIT/*!*/;
# at 102011
#261111  6:48:31 server id 1  end_log_pos 102090 CRC32 0x4051b99e 	Anonymous_GTID	last_committed=194	sequence_number=195	rbr_only=yes	original_committed_timestamp=1794354511981519	immediate_commit_timestamp=1794354511981519	transaction_length=542
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354511981519 (2026-11-11 06:48:31.981519 SE Asia Standard Time)
# immediate_commit_timestamp=1794354511981519 (2026-11-11 06:48:31.981519 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354511981519*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 102090
#261111  6:48:31 server id 1  end_log_pos 102179 CRC32 0x08248b2a 	Query	thread_id=899	exec_time=0	error_code=0
SET TIMESTAMP=1794354511/*!*/;
BEGIN
/*!*/;
# at 102179
#261111  6:48:31 server id 1  end_log_pos 102281 CRC32 0x6c829218 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 102281
#261111  6:48:31 server id 1  end_log_pos 102522 CRC32 0xcfd20e3a 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='3507af6c-cf3d-4649-a41c-73f267e7c394'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Notif probe post'
###   @7='post'
###   @8='7b124318-aa95-4929-9312-f12a8d492cad'
###   @9=0
###   @10=1794354511
# at 102522
#261111  6:48:31 server id 1  end_log_pos 102553 CRC32 0x7956e929 	Xid = 9605
COMMIT/*!*/;
# at 102553
#261111  6:48:34 server id 1  end_log_pos 102632 CRC32 0x41ea50b1 	Anonymous_GTID	last_committed=195	sequence_number=196	rbr_only=yes	original_committed_timestamp=1794354514061631	immediate_commit_timestamp=1794354514061631	transaction_length=456
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354514061631 (2026-11-11 06:48:34.061631 SE Asia Standard Time)
# immediate_commit_timestamp=1794354514061631 (2026-11-11 06:48:34.061631 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354514061631*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 102632
#261111  6:48:34 server id 1  end_log_pos 102723 CRC32 0xb24ad1b7 	Query	thread_id=902	exec_time=0	error_code=0
SET TIMESTAMP=1794354514/*!*/;
BEGIN
/*!*/;
# at 102723
#261111  6:48:34 server id 1  end_log_pos 102822 CRC32 0xbc7abd7e 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 102822
#261111  6:48:34 server id 1  end_log_pos 102978 CRC32 0xc5da8ff1 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='6fda7476-56b5-4870-91cf-a12d0e3d0f75'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='Kimi own post'
###   @4='self like test'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794354514
###   @9=1794354514
###   @10=NULL
# at 102978
#261111  6:48:34 server id 1  end_log_pos 103009 CRC32 0xad487f84 	Xid = 9633
COMMIT/*!*/;
# at 103009
#261111  6:48:35 server id 1  end_log_pos 103088 CRC32 0x74dc8075 	Anonymous_GTID	last_committed=196	sequence_number=197	rbr_only=yes	original_committed_timestamp=1794354515098886	immediate_commit_timestamp=1794354515098886	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354515098886 (2026-11-11 06:48:35.098886 SE Asia Standard Time)
# immediate_commit_timestamp=1794354515098886 (2026-11-11 06:48:35.098886 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354515098886*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 103088
#261111  6:48:35 server id 1  end_log_pos 103177 CRC32 0xa5433df5 	Query	thread_id=903	exec_time=0	error_code=0
SET TIMESTAMP=1794354515/*!*/;
BEGIN
/*!*/;
# at 103177
#261111  6:48:35 server id 1  end_log_pos 103257 CRC32 0x2cb310f1 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 103257
#261111  6:48:35 server id 1  end_log_pos 103408 CRC32 0x68f6255c 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='9bc92dcf-2560-4b7a-a5a6-dcbad618fae1'
###   @2='6fda7476-56b5-4870-91cf-a12d0e3d0f75'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794354515
# at 103408
#261111  6:48:35 server id 1  end_log_pos 103439 CRC32 0x52195983 	Xid = 9654
COMMIT/*!*/;
# at 103439
#261111  6:48:37 server id 1  end_log_pos 103518 CRC32 0x31263928 	Anonymous_GTID	last_committed=197	sequence_number=198	rbr_only=yes	original_committed_timestamp=1794354517198681	immediate_commit_timestamp=1794354517198681	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354517198681 (2026-11-11 06:48:37.198681 SE Asia Standard Time)
# immediate_commit_timestamp=1794354517198681 (2026-11-11 06:48:37.198681 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354517198681*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 103518
#261111  6:48:37 server id 1  end_log_pos 103607 CRC32 0x0e37ce6a 	Query	thread_id=905	exec_time=0	error_code=0
SET TIMESTAMP=1794354517/*!*/;
BEGIN
/*!*/;
# at 103607
#261111  6:48:37 server id 1  end_log_pos 103687 CRC32 0x4b5195e4 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 103687
#261111  6:48:37 server id 1  end_log_pos 103838 CRC32 0x0e7b1057 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='23b7dd4a-41ee-44a5-ae85-87b439f9b4cc'
###   @2='7b124318-aa95-4929-9312-f12a8d492cad'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794354511
# at 103838
#261111  6:48:37 server id 1  end_log_pos 103869 CRC32 0x564d23aa 	Xid = 9670
COMMIT/*!*/;
# at 103869
#261111  6:48:37 server id 1  end_log_pos 103948 CRC32 0x87562015 	Anonymous_GTID	last_committed=198	sequence_number=199	rbr_only=yes	original_committed_timestamp=1794354517202444	immediate_commit_timestamp=1794354517202444	transaction_length=542
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354517202444 (2026-11-11 06:48:37.202444 SE Asia Standard Time)
# immediate_commit_timestamp=1794354517202444 (2026-11-11 06:48:37.202444 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354517202444*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 103948
#261111  6:48:37 server id 1  end_log_pos 104037 CRC32 0x5ddb5292 	Query	thread_id=905	exec_time=0	error_code=0
SET TIMESTAMP=1794354517/*!*/;
BEGIN
/*!*/;
# at 104037
#261111  6:48:37 server id 1  end_log_pos 104139 CRC32 0x9e2c747b 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 104139
#261111  6:48:37 server id 1  end_log_pos 104380 CRC32 0x163bf472 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='3507af6c-cf3d-4649-a41c-73f267e7c394'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Notif probe post'
###   @7='post'
###   @8='7b124318-aa95-4929-9312-f12a8d492cad'
###   @9=0
###   @10=1794354511
# at 104380
#261111  6:48:37 server id 1  end_log_pos 104411 CRC32 0x9b2e40d2 	Xid = 9673
COMMIT/*!*/;
# at 104411
#261111  6:48:39 server id 1  end_log_pos 104490 CRC32 0x1bf59c97 	Anonymous_GTID	last_committed=199	sequence_number=200	rbr_only=yes	original_committed_timestamp=1794354519266991	immediate_commit_timestamp=1794354519266991	transaction_length=464
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354519266991 (2026-11-11 06:48:39.266991 SE Asia Standard Time)
# immediate_commit_timestamp=1794354519266991 (2026-11-11 06:48:39.266991 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354519266991*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 104490
#261111  6:48:39 server id 1  end_log_pos 104579 CRC32 0x1d7bd3f1 	Query	thread_id=907	exec_time=0	error_code=0
SET TIMESTAMP=1794354519/*!*/;
BEGIN
/*!*/;
# at 104579
#261111  6:48:39 server id 1  end_log_pos 104663 CRC32 0x668be73d 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 104663
#261111  6:48:39 server id 1  end_log_pos 104844 CRC32 0xf93a133a 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='fcb2b6bb-49a8-4819-a44b-cf209a0aa82b'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='7b124318-aa95-4929-9312-f12a8d492cad'
###   @4='halo ini komen tes notif'
###   @5=1794354519
###   @6=1794354519
###   @7=NULL
# at 104844
#261111  6:48:39 server id 1  end_log_pos 104875 CRC32 0x2a04f88e 	Xid = 9689
COMMIT/*!*/;
# at 104875
#261111  6:48:39 server id 1  end_log_pos 104954 CRC32 0x16853ae1 	Anonymous_GTID	last_committed=200	sequence_number=201	rbr_only=yes	original_committed_timestamp=1794354519272538	immediate_commit_timestamp=1794354519272538	transaction_length=563
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354519272538 (2026-11-11 06:48:39.272538 SE Asia Standard Time)
# immediate_commit_timestamp=1794354519272538 (2026-11-11 06:48:39.272538 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354519272538*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 104954
#261111  6:48:39 server id 1  end_log_pos 105043 CRC32 0xc9f0ee60 	Query	thread_id=907	exec_time=0	error_code=0
SET TIMESTAMP=1794354519/*!*/;
BEGIN
/*!*/;
# at 105043
#261111  6:48:39 server id 1  end_log_pos 105145 CRC32 0xcce61ae3 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 105145
#261111  6:48:39 server id 1  end_log_pos 105407 CRC32 0xf23d8017 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='8a969c1b-953c-405d-ba69-141c2a857d6b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='halo ini komen tes notif'
###   @7='comment'
###   @8='fcb2b6bb-49a8-4819-a44b-cf209a0aa82b'
###   @9=0
###   @10=1794354519
# at 105407
#261111  6:48:39 server id 1  end_log_pos 105438 CRC32 0xfc33dfc6 	Xid = 9698
COMMIT/*!*/;
# at 105438
#261111  6:48:42 server id 1  end_log_pos 105517 CRC32 0xe5b76d22 	Anonymous_GTID	last_committed=201	sequence_number=202	rbr_only=yes	original_committed_timestamp=1794354522384686	immediate_commit_timestamp=1794354522384686	transaction_length=800
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354522384686 (2026-11-11 06:48:42.384686 SE Asia Standard Time)
# immediate_commit_timestamp=1794354522384686 (2026-11-11 06:48:42.384686 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354522384686*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 105517
#261111  6:48:42 server id 1  end_log_pos 105615 CRC32 0xdd290f0a 	Query	thread_id=910	exec_time=0	error_code=0
SET TIMESTAMP=1794354522/*!*/;
BEGIN
/*!*/;
# at 105615
#261111  6:48:42 server id 1  end_log_pos 105717 CRC32 0xce1f02ff 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 105717
#261111  6:48:42 server id 1  end_log_pos 106207 CRC32 0x06dec987 	Update_rows: table id 187 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`notifications`
### WHERE
###   @1='8a969c1b-953c-405d-ba69-141c2a857d6b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='halo ini komen tes notif'
###   @7='comment'
###   @8='fcb2b6bb-49a8-4819-a44b-cf209a0aa82b'
###   @9=0
###   @10=1794354519
### SET
###   @1='8a969c1b-953c-405d-ba69-141c2a857d6b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='halo ini komen tes notif'
###   @7='comment'
###   @8='fcb2b6bb-49a8-4819-a44b-cf209a0aa82b'
###   @9=1
###   @10=1794354519
# at 106207
#261111  6:48:42 server id 1  end_log_pos 106238 CRC32 0x5be38a2f 	Xid = 9716
COMMIT/*!*/;
# at 106238
#261111  6:48:46 server id 1  end_log_pos 106317 CRC32 0x368f5bcf 	Anonymous_GTID	last_committed=202	sequence_number=203	rbr_only=yes	original_committed_timestamp=1794354526553029	immediate_commit_timestamp=1794354526553029	transaction_length=632
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354526553029 (2026-11-11 06:48:46.553029 SE Asia Standard Time)
# immediate_commit_timestamp=1794354526553029 (2026-11-11 06:48:46.553029 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354526553029*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 106317
#261111  6:48:46 server id 1  end_log_pos 106423 CRC32 0xb17e1cdf 	Query	thread_id=914	exec_time=0	error_code=0
SET TIMESTAMP=1794354526/*!*/;
BEGIN
/*!*/;
# at 106423
#261111  6:48:46 server id 1  end_log_pos 106507 CRC32 0x6747a951 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 106507
#261111  6:48:46 server id 1  end_log_pos 106839 CRC32 0xba8da1b0 	Update_rows: table id 176 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='fcb2b6bb-49a8-4819-a44b-cf209a0aa82b'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='7b124318-aa95-4929-9312-f12a8d492cad'
###   @4='halo ini komen tes notif'
###   @5=1794354519
###   @6=1794354519
###   @7=NULL
### SET
###   @1='fcb2b6bb-49a8-4819-a44b-cf209a0aa82b'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='7b124318-aa95-4929-9312-f12a8d492cad'
###   @4='halo ini komen tes notif'
###   @5=1794354519
###   @6=1794354526
###   @7=1794354526
# at 106839
#261111  6:48:46 server id 1  end_log_pos 106870 CRC32 0xbd2234df 	Xid = 9739
COMMIT/*!*/;
# at 106870
#261111  6:48:46 server id 1  end_log_pos 106949 CRC32 0x8c0fe8d3 	Anonymous_GTID	last_committed=203	sequence_number=204	rbr_only=yes	original_committed_timestamp=1794354526555159	immediate_commit_timestamp=1794354526555159	transaction_length=563
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354526555159 (2026-11-11 06:48:46.555159 SE Asia Standard Time)
# immediate_commit_timestamp=1794354526555159 (2026-11-11 06:48:46.555159 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354526555159*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 106949
#261111  6:48:46 server id 1  end_log_pos 107038 CRC32 0x62d0ac3b 	Query	thread_id=914	exec_time=0	error_code=0
SET TIMESTAMP=1794354526/*!*/;
BEGIN
/*!*/;
# at 107038
#261111  6:48:46 server id 1  end_log_pos 107140 CRC32 0xaa7a16d1 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 107140
#261111  6:48:46 server id 1  end_log_pos 107402 CRC32 0xd9c8625b 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='8a969c1b-953c-405d-ba69-141c2a857d6b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='halo ini komen tes notif'
###   @7='comment'
###   @8='fcb2b6bb-49a8-4819-a44b-cf209a0aa82b'
###   @9=1
###   @10=1794354519
# at 107402
#261111  6:48:46 server id 1  end_log_pos 107433 CRC32 0x67721f79 	Xid = 9742
COMMIT/*!*/;
# at 107433
#261111  6:48:48 server id 1  end_log_pos 107512 CRC32 0xe5f5989d 	Anonymous_GTID	last_committed=204	sequence_number=205	rbr_only=yes	original_committed_timestamp=1794354528620588	immediate_commit_timestamp=1794354528620588	transaction_length=629
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354528620588 (2026-11-11 06:48:48.620588 SE Asia Standard Time)
# immediate_commit_timestamp=1794354528620588 (2026-11-11 06:48:48.620588 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354528620588*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 107512
#261111  6:48:48 server id 1  end_log_pos 107620 CRC32 0x2d9ff6d8 	Query	thread_id=916	exec_time=0	error_code=0
SET TIMESTAMP=1794354528/*!*/;
BEGIN
/*!*/;
# at 107620
#261111  6:48:48 server id 1  end_log_pos 107719 CRC32 0x6d430c96 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 107719
#261111  6:48:48 server id 1  end_log_pos 108031 CRC32 0xa4f3bac4 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='7b124318-aa95-4929-9312-f12a8d492cad'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Notif probe post'
###   @4='testing live notifications'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794354509
###   @9=1794354509
###   @10=NULL
### SET
###   @1='7b124318-aa95-4929-9312-f12a8d492cad'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Notif probe post'
###   @4='testing live notifications'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794354509
###   @9=1794354528
###   @10=1794354528
# at 108031
#261111  6:48:48 server id 1  end_log_pos 108062 CRC32 0xd7c8ea65 	Xid = 9758
COMMIT/*!*/;
# at 108062
#261111  6:48:49 server id 1  end_log_pos 108141 CRC32 0xe79b264e 	Anonymous_GTID	last_committed=205	sequence_number=206	rbr_only=yes	original_committed_timestamp=1794354529668661	immediate_commit_timestamp=1794354529668661	transaction_length=599
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794354529668661 (2026-11-11 06:48:49.668661 SE Asia Standard Time)
# immediate_commit_timestamp=1794354529668661 (2026-11-11 06:48:49.668661 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794354529668661*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 108141
#261111  6:48:49 server id 1  end_log_pos 108249 CRC32 0x67a3958d 	Query	thread_id=917	exec_time=0	error_code=0
SET TIMESTAMP=1794354529/*!*/;
BEGIN
/*!*/;
# at 108249
#261111  6:48:49 server id 1  end_log_pos 108348 CRC32 0xfb49dd14 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 108348
#261111  6:48:49 server id 1  end_log_pos 108630 CRC32 0xa88d8dec 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='6fda7476-56b5-4870-91cf-a12d0e3d0f75'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='Kimi own post'
###   @4='self like test'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794354514
###   @9=1794354514
###   @10=NULL
### SET
###   @1='6fda7476-56b5-4870-91cf-a12d0e3d0f75'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='Kimi own post'
###   @4='self like test'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794354514
###   @9=1794354529
###   @10=1794354529
# at 108630
#261111  6:48:49 server id 1  end_log_pos 108661 CRC32 0x0f4f1334 	Xid = 9769
COMMIT/*!*/;
# at 108661
#261111  7:02:21 server id 1  end_log_pos 108740 CRC32 0xc3f3b09e 	Anonymous_GTID	last_committed=206	sequence_number=207	rbr_only=yes	original_committed_timestamp=1794355341489761	immediate_commit_timestamp=1794355341489761	transaction_length=473
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341489761 (2026-11-11 07:02:21.489761 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341489761 (2026-11-11 07:02:21.489761 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341489761*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 108740
#261111  7:02:21 server id 1  end_log_pos 108831 CRC32 0xedcd985f 	Query	thread_id=940	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 108831
#261111  7:02:21 server id 1  end_log_pos 108930 CRC32 0x3e119e86 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 108930
#261111  7:02:21 server id 1  end_log_pos 109103 CRC32 0x02728095 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Publish probe mwbcuabv'
###   @4='Publish probe mwbcuabv'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355341
###   @9=1794355341
###   @10=NULL
# at 109103
#261111  7:02:21 server id 1  end_log_pos 109134 CRC32 0x5471fa9a 	Xid = 9987
COMMIT/*!*/;
# at 109134
#261111  7:02:21 server id 1  end_log_pos 109213 CRC32 0x683a3ea5 	Anonymous_GTID	last_committed=207	sequence_number=208	rbr_only=yes	original_committed_timestamp=1794355341518476	immediate_commit_timestamp=1794355341518476	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341518476 (2026-11-11 07:02:21.518476 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341518476 (2026-11-11 07:02:21.518476 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341518476*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 109213
#261111  7:02:21 server id 1  end_log_pos 109302 CRC32 0xe2d8e19e 	Query	thread_id=941	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 109302
#261111  7:02:21 server id 1  end_log_pos 109382 CRC32 0x9a1d388d 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 109382
#261111  7:02:21 server id 1  end_log_pos 109533 CRC32 0x9d917077 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='59386ff8-198c-4d07-9feb-8789a5e87131'
###   @2='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355341
# at 109533
#261111  7:02:21 server id 1  end_log_pos 109564 CRC32 0x61fd6199 	Xid = 10008
COMMIT/*!*/;
# at 109564
#261111  7:02:21 server id 1  end_log_pos 109643 CRC32 0x397d4759 	Anonymous_GTID	last_committed=208	sequence_number=209	rbr_only=yes	original_committed_timestamp=1794355341521516	immediate_commit_timestamp=1794355341521516	transaction_length=548
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341521516 (2026-11-11 07:02:21.521516 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341521516 (2026-11-11 07:02:21.521516 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341521516*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 109643
#261111  7:02:21 server id 1  end_log_pos 109732 CRC32 0x022de530 	Query	thread_id=941	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 109732
#261111  7:02:21 server id 1  end_log_pos 109834 CRC32 0xa38ed5b5 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 109834
#261111  7:02:21 server id 1  end_log_pos 110081 CRC32 0x1dc2d31b 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='2de99f7d-b0d1-47ab-8754-acd9e58bbc0d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Publish probe mwbcuabv'
###   @7='post'
###   @8='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @9=0
###   @10=1794355341
# at 110081
#261111  7:02:21 server id 1  end_log_pos 110112 CRC32 0x203d21ea 	Xid = 10020
COMMIT/*!*/;
# at 110112
#261111  7:02:21 server id 1  end_log_pos 110191 CRC32 0x4882e818 	Anonymous_GTID	last_committed=209	sequence_number=210	rbr_only=yes	original_committed_timestamp=1794355341541661	immediate_commit_timestamp=1794355341541661	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341541661 (2026-11-11 07:02:21.541661 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341541661 (2026-11-11 07:02:21.541661 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341541661*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 110191
#261111  7:02:21 server id 1  end_log_pos 110280 CRC32 0x3f6f2e13 	Query	thread_id=942	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 110280
#261111  7:02:21 server id 1  end_log_pos 110360 CRC32 0xd9d4d13f 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 110360
#261111  7:02:21 server id 1  end_log_pos 110511 CRC32 0x91556a13 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='59386ff8-198c-4d07-9feb-8789a5e87131'
###   @2='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355341
# at 110511
#261111  7:02:21 server id 1  end_log_pos 110542 CRC32 0xd4e5e0c7 	Xid = 10046
COMMIT/*!*/;
# at 110542
#261111  7:02:21 server id 1  end_log_pos 110621 CRC32 0x518edd4f 	Anonymous_GTID	last_committed=210	sequence_number=211	rbr_only=yes	original_committed_timestamp=1794355341543364	immediate_commit_timestamp=1794355341543364	transaction_length=548
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341543364 (2026-11-11 07:02:21.543364 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341543364 (2026-11-11 07:02:21.543364 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341543364*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 110621
#261111  7:02:21 server id 1  end_log_pos 110710 CRC32 0x93707a55 	Query	thread_id=942	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 110710
#261111  7:02:21 server id 1  end_log_pos 110812 CRC32 0x9b559959 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 110812
#261111  7:02:21 server id 1  end_log_pos 111059 CRC32 0xaec2c08c 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='2de99f7d-b0d1-47ab-8754-acd9e58bbc0d'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Publish probe mwbcuabv'
###   @7='post'
###   @8='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @9=0
###   @10=1794355341
# at 111059
#261111  7:02:21 server id 1  end_log_pos 111090 CRC32 0x6e571c08 	Xid = 10049
COMMIT/*!*/;
# at 111090
#261111  7:02:21 server id 1  end_log_pos 111169 CRC32 0x196b0ad3 	Anonymous_GTID	last_committed=211	sequence_number=212	rbr_only=yes	original_committed_timestamp=1794355341561851	immediate_commit_timestamp=1794355341561851	transaction_length=470
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341561851 (2026-11-11 07:02:21.561851 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341561851 (2026-11-11 07:02:21.561851 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341561851*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 111169
#261111  7:02:21 server id 1  end_log_pos 111258 CRC32 0x50fd043c 	Query	thread_id=943	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 111258
#261111  7:02:21 server id 1  end_log_pos 111342 CRC32 0xf51a140a 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 111342
#261111  7:02:21 server id 1  end_log_pos 111529 CRC32 0x34fbad52 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='16ce208d-48c0-4858-b68a-e0544a13ebd6'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @4='Publish probe comment mwbcuabv'
###   @5=1794355341
###   @6=1794355341
###   @7=NULL
# at 111529
#261111  7:02:21 server id 1  end_log_pos 111560 CRC32 0x85de01a4 	Xid = 10066
COMMIT/*!*/;
# at 111560
#261111  7:02:21 server id 1  end_log_pos 111639 CRC32 0x2a261624 	Anonymous_GTID	last_committed=212	sequence_number=213	rbr_only=yes	original_committed_timestamp=1794355341564440	immediate_commit_timestamp=1794355341564440	transaction_length=569
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341564440 (2026-11-11 07:02:21.564440 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341564440 (2026-11-11 07:02:21.564440 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341564440*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 111639
#261111  7:02:21 server id 1  end_log_pos 111728 CRC32 0x56454592 	Query	thread_id=943	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 111728
#261111  7:02:21 server id 1  end_log_pos 111830 CRC32 0x6327412e 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 111830
#261111  7:02:21 server id 1  end_log_pos 112098 CRC32 0x05fdabfe 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='59bc3f90-d92a-4038-867b-365294789f2a'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Publish probe comment mwbcuabv'
###   @7='comment'
###   @8='16ce208d-48c0-4858-b68a-e0544a13ebd6'
###   @9=0
###   @10=1794355341
# at 112098
#261111  7:02:21 server id 1  end_log_pos 112129 CRC32 0xeb224ecf 	Xid = 10075
COMMIT/*!*/;
# at 112129
#261111  7:02:21 server id 1  end_log_pos 112208 CRC32 0x2ab7b40a 	Anonymous_GTID	last_committed=213	sequence_number=214	rbr_only=yes	original_committed_timestamp=1794355341585488	immediate_commit_timestamp=1794355341585488	transaction_length=644
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341585488 (2026-11-11 07:02:21.585488 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341585488 (2026-11-11 07:02:21.585488 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341585488*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 112208
#261111  7:02:21 server id 1  end_log_pos 112314 CRC32 0xe52dfdbe 	Query	thread_id=944	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 112314
#261111  7:02:21 server id 1  end_log_pos 112398 CRC32 0xa94120ab 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 112398
#261111  7:02:21 server id 1  end_log_pos 112742 CRC32 0x6f6716ab 	Update_rows: table id 176 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='16ce208d-48c0-4858-b68a-e0544a13ebd6'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @4='Publish probe comment mwbcuabv'
###   @5=1794355341
###   @6=1794355341
###   @7=NULL
### SET
###   @1='16ce208d-48c0-4858-b68a-e0544a13ebd6'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @4='Publish probe comment mwbcuabv'
###   @5=1794355341
###   @6=1794355341
###   @7=1794355341
# at 112742
#261111  7:02:21 server id 1  end_log_pos 112773 CRC32 0x6d225bfb 	Xid = 10098
COMMIT/*!*/;
# at 112773
#261111  7:02:21 server id 1  end_log_pos 112852 CRC32 0x62bd81de 	Anonymous_GTID	last_committed=214	sequence_number=215	rbr_only=yes	original_committed_timestamp=1794355341586557	immediate_commit_timestamp=1794355341586557	transaction_length=569
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341586557 (2026-11-11 07:02:21.586557 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341586557 (2026-11-11 07:02:21.586557 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341586557*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 112852
#261111  7:02:21 server id 1  end_log_pos 112941 CRC32 0xa9a01618 	Query	thread_id=944	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 112941
#261111  7:02:21 server id 1  end_log_pos 113043 CRC32 0x9fb7ec21 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 113043
#261111  7:02:21 server id 1  end_log_pos 113311 CRC32 0x7bed6717 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='59bc3f90-d92a-4038-867b-365294789f2a'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Publish probe comment mwbcuabv'
###   @7='comment'
###   @8='16ce208d-48c0-4858-b68a-e0544a13ebd6'
###   @9=0
###   @10=1794355341
# at 113311
#261111  7:02:21 server id 1  end_log_pos 113342 CRC32 0xe35598f0 	Xid = 10101
COMMIT/*!*/;
# at 113342
#261111  7:02:21 server id 1  end_log_pos 113421 CRC32 0xdf3f659c 	Anonymous_GTID	last_committed=215	sequence_number=216	rbr_only=yes	original_committed_timestamp=1794355341619082	immediate_commit_timestamp=1794355341619082	transaction_length=633
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355341619082 (2026-11-11 07:02:21.619082 SE Asia Standard Time)
# immediate_commit_timestamp=1794355341619082 (2026-11-11 07:02:21.619082 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355341619082*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 113421
#261111  7:02:21 server id 1  end_log_pos 113529 CRC32 0x12363853 	Query	thread_id=946	exec_time=0	error_code=0
SET TIMESTAMP=1794355341/*!*/;
BEGIN
/*!*/;
# at 113529
#261111  7:02:21 server id 1  end_log_pos 113628 CRC32 0x0847f6d2 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 113628
#261111  7:02:21 server id 1  end_log_pos 113944 CRC32 0xed7e77e5 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Publish probe mwbcuabv'
###   @4='Publish probe mwbcuabv'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355341
###   @9=1794355341
###   @10=NULL
### SET
###   @1='d3b40d67-ce0d-49cf-836c-e70a073564a8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Publish probe mwbcuabv'
###   @4='Publish probe mwbcuabv'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355341
###   @9=1794355341
###   @10=1794355341
# at 113944
#261111  7:02:21 server id 1  end_log_pos 113975 CRC32 0x59e28872 	Xid = 10123
COMMIT/*!*/;
# at 113975
#261111  7:06:27 server id 1  end_log_pos 114054 CRC32 0x35701946 	Anonymous_GTID	last_committed=216	sequence_number=217	rbr_only=yes	original_committed_timestamp=1794355587542214	immediate_commit_timestamp=1794355587542214	transaction_length=478
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355587542214 (2026-11-11 07:06:27.542214 SE Asia Standard Time)
# immediate_commit_timestamp=1794355587542214 (2026-11-11 07:06:27.542214 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355587542214*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 114054
#261111  7:06:27 server id 1  end_log_pos 114145 CRC32 0x5d7b3355 	Query	thread_id=960	exec_time=0	error_code=0
SET TIMESTAMP=1794355587/*!*/;
BEGIN
/*!*/;
# at 114145
#261111  7:06:27 server id 1  end_log_pos 114244 CRC32 0x60e201d2 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 114244
#261111  7:06:27 server id 1  end_log_pos 114422 CRC32 0xfecb67fe 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbczi56'
###   @4='Live notif probe post mwbczi56'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355587
###   @9=1794355587
###   @10=NULL
# at 114422
#261111  7:06:27 server id 1  end_log_pos 114453 CRC32 0x8c9a7a22 	Xid = 10260
COMMIT/*!*/;
# at 114453
#261111  7:06:42 server id 1  end_log_pos 114532 CRC32 0xaa2f9f4e 	Anonymous_GTID	last_committed=217	sequence_number=218	rbr_only=yes	original_committed_timestamp=1794355602638434	immediate_commit_timestamp=1794355602638434	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355602638434 (2026-11-11 07:06:42.638434 SE Asia Standard Time)
# immediate_commit_timestamp=1794355602638434 (2026-11-11 07:06:42.638434 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355602638434*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 114532
#261111  7:06:42 server id 1  end_log_pos 114621 CRC32 0x71452466 	Query	thread_id=969	exec_time=0	error_code=0
SET TIMESTAMP=1794355602/*!*/;
BEGIN
/*!*/;
# at 114621
#261111  7:06:42 server id 1  end_log_pos 114701 CRC32 0xf563b11e 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 114701
#261111  7:06:42 server id 1  end_log_pos 114852 CRC32 0x1888d209 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='0eaa201c-42e2-46b9-af1d-fbd3a5c96e73'
###   @2='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355602
# at 114852
#261111  7:06:42 server id 1  end_log_pos 114883 CRC32 0x4d93a394 	Xid = 10381
COMMIT/*!*/;
# at 114883
#261111  7:06:42 server id 1  end_log_pos 114962 CRC32 0x8fc5ea6f 	Anonymous_GTID	last_committed=218	sequence_number=219	rbr_only=yes	original_committed_timestamp=1794355602641863	immediate_commit_timestamp=1794355602641863	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355602641863 (2026-11-11 07:06:42.641863 SE Asia Standard Time)
# immediate_commit_timestamp=1794355602641863 (2026-11-11 07:06:42.641863 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355602641863*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 114962
#261111  7:06:42 server id 1  end_log_pos 115051 CRC32 0x4b3d59df 	Query	thread_id=969	exec_time=0	error_code=0
SET TIMESTAMP=1794355602/*!*/;
BEGIN
/*!*/;
# at 115051
#261111  7:06:42 server id 1  end_log_pos 115153 CRC32 0x2f8187e6 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 115153
#261111  7:06:42 server id 1  end_log_pos 115397 CRC32 0xe3512439 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='984805fe-ada0-4e3b-a408-b2921a60c9d6'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Live probe mwbczi56'
###   @7='post'
###   @8='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @9=0
###   @10=1794355602
# at 115397
#261111  7:06:42 server id 1  end_log_pos 115428 CRC32 0x7d97fb16 	Xid = 10393
COMMIT/*!*/;
# at 115428
#261111  7:06:44 server id 1  end_log_pos 115507 CRC32 0x29816ebd 	Anonymous_GTID	last_committed=219	sequence_number=220	rbr_only=yes	original_committed_timestamp=1794355604057772	immediate_commit_timestamp=1794355604057772	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355604057772 (2026-11-11 07:06:44.057772 SE Asia Standard Time)
# immediate_commit_timestamp=1794355604057772 (2026-11-11 07:06:44.057772 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355604057772*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 115507
#261111  7:06:44 server id 1  end_log_pos 115596 CRC32 0x32ef660b 	Query	thread_id=971	exec_time=0	error_code=0
SET TIMESTAMP=1794355604/*!*/;
BEGIN
/*!*/;
# at 115596
#261111  7:06:44 server id 1  end_log_pos 115676 CRC32 0x4a0ae136 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 115676
#261111  7:06:44 server id 1  end_log_pos 115827 CRC32 0xb556136a 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='0eaa201c-42e2-46b9-af1d-fbd3a5c96e73'
###   @2='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355602
# at 115827
#261111  7:06:44 server id 1  end_log_pos 115858 CRC32 0xf545698c 	Xid = 10433
COMMIT/*!*/;
# at 115858
#261111  7:06:44 server id 1  end_log_pos 115937 CRC32 0x333577e1 	Anonymous_GTID	last_committed=220	sequence_number=221	rbr_only=yes	original_committed_timestamp=1794355604059879	immediate_commit_timestamp=1794355604059879	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355604059879 (2026-11-11 07:06:44.059879 SE Asia Standard Time)
# immediate_commit_timestamp=1794355604059879 (2026-11-11 07:06:44.059879 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355604059879*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 115937
#261111  7:06:44 server id 1  end_log_pos 116026 CRC32 0x47718525 	Query	thread_id=971	exec_time=0	error_code=0
SET TIMESTAMP=1794355604/*!*/;
BEGIN
/*!*/;
# at 116026
#261111  7:06:44 server id 1  end_log_pos 116128 CRC32 0xac20d35b 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 116128
#261111  7:06:44 server id 1  end_log_pos 116372 CRC32 0x1f6fc6c4 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='984805fe-ada0-4e3b-a408-b2921a60c9d6'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Live probe mwbczi56'
###   @7='post'
###   @8='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @9=0
###   @10=1794355602
# at 116372
#261111  7:06:44 server id 1  end_log_pos 116403 CRC32 0x8d924b0d 	Xid = 10436
COMMIT/*!*/;
# at 116403
#261111  7:06:44 server id 1  end_log_pos 116482 CRC32 0x64037069 	Anonymous_GTID	last_committed=221	sequence_number=222	rbr_only=yes	original_committed_timestamp=1794355604854823	immediate_commit_timestamp=1794355604854823	transaction_length=473
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355604854823 (2026-11-11 07:06:44.854823 SE Asia Standard Time)
# immediate_commit_timestamp=1794355604854823 (2026-11-11 07:06:44.854823 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355604854823*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 116482
#261111  7:06:44 server id 1  end_log_pos 116571 CRC32 0x8d5c645b 	Query	thread_id=972	exec_time=0	error_code=0
SET TIMESTAMP=1794355604/*!*/;
BEGIN
/*!*/;
# at 116571
#261111  7:06:44 server id 1  end_log_pos 116655 CRC32 0xe8d6b579 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 116655
#261111  7:06:44 server id 1  end_log_pos 116845 CRC32 0xb07b1f89 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='313c72cd-d58d-4715-a710-cdfd6f28eae2'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @4='Live notif probe comment mwbczi56'
###   @5=1794355604
###   @6=1794355604
###   @7=NULL
# at 116845
#261111  7:06:44 server id 1  end_log_pos 116876 CRC32 0x3a27864a 	Xid = 10453
COMMIT/*!*/;
# at 116876
#261111  7:06:44 server id 1  end_log_pos 116955 CRC32 0x9ae5dcec 	Anonymous_GTID	last_committed=222	sequence_number=223	rbr_only=yes	original_committed_timestamp=1794355604858007	immediate_commit_timestamp=1794355604858007	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355604858007 (2026-11-11 07:06:44.858007 SE Asia Standard Time)
# immediate_commit_timestamp=1794355604858007 (2026-11-11 07:06:44.858007 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355604858007*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 116955
#261111  7:06:44 server id 1  end_log_pos 117044 CRC32 0xfa363583 	Query	thread_id=972	exec_time=0	error_code=0
SET TIMESTAMP=1794355604/*!*/;
BEGIN
/*!*/;
# at 117044
#261111  7:06:44 server id 1  end_log_pos 117146 CRC32 0xfa8b59e6 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 117146
#261111  7:06:44 server id 1  end_log_pos 117417 CRC32 0xcadf8837 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='749bff3a-39db-4fe7-bfb8-44ee0dfed18b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Live notif probe comment mwbczi56'
###   @7='comment'
###   @8='313c72cd-d58d-4715-a710-cdfd6f28eae2'
###   @9=0
###   @10=1794355604
# at 117417
#261111  7:06:44 server id 1  end_log_pos 117448 CRC32 0x5f0457bd 	Xid = 10462
COMMIT/*!*/;
# at 117448
#261111  7:06:45 server id 1  end_log_pos 117527 CRC32 0x84ee7f45 	Anonymous_GTID	last_committed=223	sequence_number=224	rbr_only=yes	original_committed_timestamp=1794355605867560	immediate_commit_timestamp=1794355605867560	transaction_length=650
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355605867560 (2026-11-11 07:06:45.867560 SE Asia Standard Time)
# immediate_commit_timestamp=1794355605867560 (2026-11-11 07:06:45.867560 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355605867560*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 117527
#261111  7:06:45 server id 1  end_log_pos 117633 CRC32 0xf99965a1 	Query	thread_id=973	exec_time=0	error_code=0
SET TIMESTAMP=1794355605/*!*/;
BEGIN
/*!*/;
# at 117633
#261111  7:06:45 server id 1  end_log_pos 117717 CRC32 0xc329123c 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 117717
#261111  7:06:45 server id 1  end_log_pos 118067 CRC32 0x446b6799 	Update_rows: table id 176 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='313c72cd-d58d-4715-a710-cdfd6f28eae2'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @4='Live notif probe comment mwbczi56'
###   @5=1794355604
###   @6=1794355604
###   @7=NULL
### SET
###   @1='313c72cd-d58d-4715-a710-cdfd6f28eae2'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @4='Live notif probe comment mwbczi56'
###   @5=1794355604
###   @6=1794355605
###   @7=1794355605
# at 118067
#261111  7:06:45 server id 1  end_log_pos 118098 CRC32 0xdf113db1 	Xid = 10485
COMMIT/*!*/;
# at 118098
#261111  7:06:45 server id 1  end_log_pos 118177 CRC32 0x55ab33b8 	Anonymous_GTID	last_committed=224	sequence_number=225	rbr_only=yes	original_committed_timestamp=1794355605869233	immediate_commit_timestamp=1794355605869233	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355605869233 (2026-11-11 07:06:45.869233 SE Asia Standard Time)
# immediate_commit_timestamp=1794355605869233 (2026-11-11 07:06:45.869233 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355605869233*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 118177
#261111  7:06:45 server id 1  end_log_pos 118266 CRC32 0x1f1dc16c 	Query	thread_id=973	exec_time=0	error_code=0
SET TIMESTAMP=1794355605/*!*/;
BEGIN
/*!*/;
# at 118266
#261111  7:06:45 server id 1  end_log_pos 118368 CRC32 0xd832d222 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 118368
#261111  7:06:45 server id 1  end_log_pos 118639 CRC32 0x14a3076f 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='749bff3a-39db-4fe7-bfb8-44ee0dfed18b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Live notif probe comment mwbczi56'
###   @7='comment'
###   @8='313c72cd-d58d-4715-a710-cdfd6f28eae2'
###   @9=0
###   @10=1794355604
# at 118639
#261111  7:06:45 server id 1  end_log_pos 118670 CRC32 0xaac52879 	Xid = 10488
COMMIT/*!*/;
# at 118670
#261111  7:06:46 server id 1  end_log_pos 118749 CRC32 0x48a0d6b6 	Anonymous_GTID	last_committed=225	sequence_number=226	rbr_only=yes	original_committed_timestamp=1794355606934690	immediate_commit_timestamp=1794355606934690	transaction_length=643
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355606934690 (2026-11-11 07:06:46.934690 SE Asia Standard Time)
# immediate_commit_timestamp=1794355606934690 (2026-11-11 07:06:46.934690 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355606934690*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 118749
#261111  7:06:46 server id 1  end_log_pos 118857 CRC32 0xdc64a9fa 	Query	thread_id=974	exec_time=0	error_code=0
SET TIMESTAMP=1794355606/*!*/;
BEGIN
/*!*/;
# at 118857
#261111  7:06:46 server id 1  end_log_pos 118956 CRC32 0xb98ef4aa 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 118956
#261111  7:06:46 server id 1  end_log_pos 119282 CRC32 0x3a202a29 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbczi56'
###   @4='Live notif probe post mwbczi56'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355587
###   @9=1794355587
###   @10=NULL
### SET
###   @1='f0ebc7c3-cb91-4161-b2e5-4040095e5f8c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbczi56'
###   @4='Live notif probe post mwbczi56'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355587
###   @9=1794355606
###   @10=1794355606
# at 119282
#261111  7:06:46 server id 1  end_log_pos 119313 CRC32 0xcc99bb06 	Xid = 10505
COMMIT/*!*/;
# at 119313
#261111  7:08:32 server id 1  end_log_pos 119392 CRC32 0xe19f94fd 	Anonymous_GTID	last_committed=226	sequence_number=227	rbr_only=yes	original_committed_timestamp=1794355712627198	immediate_commit_timestamp=1794355712627198	transaction_length=478
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355712627198 (2026-11-11 07:08:32.627198 SE Asia Standard Time)
# immediate_commit_timestamp=1794355712627198 (2026-11-11 07:08:32.627198 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355712627198*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 119392
#261111  7:08:32 server id 1  end_log_pos 119483 CRC32 0xf12eabf9 	Query	thread_id=978	exec_time=0	error_code=0
SET TIMESTAMP=1794355712/*!*/;
BEGIN
/*!*/;
# at 119483
#261111  7:08:32 server id 1  end_log_pos 119582 CRC32 0x3dd2fcef 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 119582
#261111  7:08:32 server id 1  end_log_pos 119760 CRC32 0x960270df 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbd26l6'
###   @4='Live notif probe post mwbd26l6'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355712
###   @9=1794355712
###   @10=NULL
# at 119760
#261111  7:08:32 server id 1  end_log_pos 119791 CRC32 0x4bba1897 	Xid = 10526
COMMIT/*!*/;
# at 119791
#261111  7:08:44 server id 1  end_log_pos 119870 CRC32 0xd7ca5d0c 	Anonymous_GTID	last_committed=227	sequence_number=228	rbr_only=yes	original_committed_timestamp=1794355724596481	immediate_commit_timestamp=1794355724596481	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355724596481 (2026-11-11 07:08:44.596481 SE Asia Standard Time)
# immediate_commit_timestamp=1794355724596481 (2026-11-11 07:08:44.596481 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355724596481*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 119870
#261111  7:08:44 server id 1  end_log_pos 119959 CRC32 0xa14e9d76 	Query	thread_id=987	exec_time=0	error_code=0
SET TIMESTAMP=1794355724/*!*/;
BEGIN
/*!*/;
# at 119959
#261111  7:08:44 server id 1  end_log_pos 120039 CRC32 0x2c9547b6 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 120039
#261111  7:08:44 server id 1  end_log_pos 120190 CRC32 0xdd45b027 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='2f3bd7ea-6436-4304-adf0-7826751d0af5'
###   @2='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355724
# at 120190
#261111  7:08:44 server id 1  end_log_pos 120221 CRC32 0x0fe9939c 	Xid = 10647
COMMIT/*!*/;
# at 120221
#261111  7:08:44 server id 1  end_log_pos 120300 CRC32 0xc9a0364a 	Anonymous_GTID	last_committed=228	sequence_number=229	rbr_only=yes	original_committed_timestamp=1794355724599502	immediate_commit_timestamp=1794355724599502	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355724599502 (2026-11-11 07:08:44.599502 SE Asia Standard Time)
# immediate_commit_timestamp=1794355724599502 (2026-11-11 07:08:44.599502 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355724599502*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 120300
#261111  7:08:44 server id 1  end_log_pos 120389 CRC32 0xf2a2018e 	Query	thread_id=987	exec_time=0	error_code=0
SET TIMESTAMP=1794355724/*!*/;
BEGIN
/*!*/;
# at 120389
#261111  7:08:44 server id 1  end_log_pos 120491 CRC32 0x115bfe22 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 120491
#261111  7:08:44 server id 1  end_log_pos 120735 CRC32 0x712e94ea 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='7aecc1a6-2339-423a-afae-fab18e61da23'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Live probe mwbd26l6'
###   @7='post'
###   @8='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @9=0
###   @10=1794355724
# at 120735
#261111  7:08:44 server id 1  end_log_pos 120766 CRC32 0xdf372653 	Xid = 10659
COMMIT/*!*/;
# at 120766
#261111  7:08:46 server id 1  end_log_pos 120845 CRC32 0x437259be 	Anonymous_GTID	last_committed=229	sequence_number=230	rbr_only=yes	original_committed_timestamp=1794355726083245	immediate_commit_timestamp=1794355726083245	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355726083245 (2026-11-11 07:08:46.083245 SE Asia Standard Time)
# immediate_commit_timestamp=1794355726083245 (2026-11-11 07:08:46.083245 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355726083245*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 120845
#261111  7:08:46 server id 1  end_log_pos 120934 CRC32 0x6ef2bd19 	Query	thread_id=989	exec_time=0	error_code=0
SET TIMESTAMP=1794355726/*!*/;
BEGIN
/*!*/;
# at 120934
#261111  7:08:46 server id 1  end_log_pos 121014 CRC32 0x98419408 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 121014
#261111  7:08:46 server id 1  end_log_pos 121165 CRC32 0x5e7dd20f 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='2f3bd7ea-6436-4304-adf0-7826751d0af5'
###   @2='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355724
# at 121165
#261111  7:08:46 server id 1  end_log_pos 121196 CRC32 0xbed147bd 	Xid = 10699
COMMIT/*!*/;
# at 121196
#261111  7:08:46 server id 1  end_log_pos 121275 CRC32 0x93aeff1d 	Anonymous_GTID	last_committed=230	sequence_number=231	rbr_only=yes	original_committed_timestamp=1794355726085470	immediate_commit_timestamp=1794355726085470	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355726085470 (2026-11-11 07:08:46.085470 SE Asia Standard Time)
# immediate_commit_timestamp=1794355726085470 (2026-11-11 07:08:46.085470 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355726085470*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 121275
#261111  7:08:46 server id 1  end_log_pos 121364 CRC32 0x4b45f548 	Query	thread_id=989	exec_time=0	error_code=0
SET TIMESTAMP=1794355726/*!*/;
BEGIN
/*!*/;
# at 121364
#261111  7:08:46 server id 1  end_log_pos 121466 CRC32 0x34e0301f 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 121466
#261111  7:08:46 server id 1  end_log_pos 121710 CRC32 0x3929cad5 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='7aecc1a6-2339-423a-afae-fab18e61da23'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Live probe mwbd26l6'
###   @7='post'
###   @8='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @9=0
###   @10=1794355724
# at 121710
#261111  7:08:46 server id 1  end_log_pos 121741 CRC32 0x04cc7d2f 	Xid = 10702
COMMIT/*!*/;
# at 121741
#261111  7:08:47 server id 1  end_log_pos 121820 CRC32 0x322a609e 	Anonymous_GTID	last_committed=231	sequence_number=232	rbr_only=yes	original_committed_timestamp=1794355727129067	immediate_commit_timestamp=1794355727129067	transaction_length=473
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355727129067 (2026-11-11 07:08:47.129067 SE Asia Standard Time)
# immediate_commit_timestamp=1794355727129067 (2026-11-11 07:08:47.129067 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355727129067*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 121820
#261111  7:08:47 server id 1  end_log_pos 121909 CRC32 0x9eb57a12 	Query	thread_id=990	exec_time=0	error_code=0
SET TIMESTAMP=1794355727/*!*/;
BEGIN
/*!*/;
# at 121909
#261111  7:08:47 server id 1  end_log_pos 121993 CRC32 0xadcc2861 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 121993
#261111  7:08:47 server id 1  end_log_pos 122183 CRC32 0xc3f1b31d 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='4ba6386d-bfaf-45f4-8b83-5faecdadf635'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @4='Live notif probe comment mwbd26l6'
###   @5=1794355727
###   @6=1794355727
###   @7=NULL
# at 122183
#261111  7:08:47 server id 1  end_log_pos 122214 CRC32 0x3a22d320 	Xid = 10719
COMMIT/*!*/;
# at 122214
#261111  7:08:47 server id 1  end_log_pos 122293 CRC32 0xcd18efab 	Anonymous_GTID	last_committed=232	sequence_number=233	rbr_only=yes	original_committed_timestamp=1794355727131582	immediate_commit_timestamp=1794355727131582	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355727131582 (2026-11-11 07:08:47.131582 SE Asia Standard Time)
# immediate_commit_timestamp=1794355727131582 (2026-11-11 07:08:47.131582 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355727131582*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 122293
#261111  7:08:47 server id 1  end_log_pos 122382 CRC32 0x538a990a 	Query	thread_id=990	exec_time=0	error_code=0
SET TIMESTAMP=1794355727/*!*/;
BEGIN
/*!*/;
# at 122382
#261111  7:08:47 server id 1  end_log_pos 122484 CRC32 0x88500f3b 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 122484
#261111  7:08:47 server id 1  end_log_pos 122755 CRC32 0x4b81f364 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='282606e1-6bfc-4a03-9761-6d1d2ae64611'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Live notif probe comment mwbd26l6'
###   @7='comment'
###   @8='4ba6386d-bfaf-45f4-8b83-5faecdadf635'
###   @9=0
###   @10=1794355727
# at 122755
#261111  7:08:47 server id 1  end_log_pos 122786 CRC32 0x0e10ab07 	Xid = 10728
COMMIT/*!*/;
# at 122786
#261111  7:08:48 server id 1  end_log_pos 122865 CRC32 0x655855af 	Anonymous_GTID	last_committed=233	sequence_number=234	rbr_only=yes	original_committed_timestamp=1794355728181969	immediate_commit_timestamp=1794355728181969	transaction_length=650
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355728181969 (2026-11-11 07:08:48.181969 SE Asia Standard Time)
# immediate_commit_timestamp=1794355728181969 (2026-11-11 07:08:48.181969 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355728181969*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 122865
#261111  7:08:48 server id 1  end_log_pos 122971 CRC32 0xac3ea51b 	Query	thread_id=991	exec_time=0	error_code=0
SET TIMESTAMP=1794355728/*!*/;
BEGIN
/*!*/;
# at 122971
#261111  7:08:48 server id 1  end_log_pos 123055 CRC32 0x2193b9a6 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 123055
#261111  7:08:48 server id 1  end_log_pos 123405 CRC32 0x669cbf3b 	Update_rows: table id 176 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='4ba6386d-bfaf-45f4-8b83-5faecdadf635'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @4='Live notif probe comment mwbd26l6'
###   @5=1794355727
###   @6=1794355727
###   @7=NULL
### SET
###   @1='4ba6386d-bfaf-45f4-8b83-5faecdadf635'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @4='Live notif probe comment mwbd26l6'
###   @5=1794355727
###   @6=1794355728
###   @7=1794355728
# at 123405
#261111  7:08:48 server id 1  end_log_pos 123436 CRC32 0x3ef09f5f 	Xid = 10751
COMMIT/*!*/;
# at 123436
#261111  7:08:48 server id 1  end_log_pos 123515 CRC32 0xe693891c 	Anonymous_GTID	last_committed=234	sequence_number=235	rbr_only=yes	original_committed_timestamp=1794355728184171	immediate_commit_timestamp=1794355728184171	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355728184171 (2026-11-11 07:08:48.184171 SE Asia Standard Time)
# immediate_commit_timestamp=1794355728184171 (2026-11-11 07:08:48.184171 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355728184171*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 123515
#261111  7:08:48 server id 1  end_log_pos 123604 CRC32 0xb1014efc 	Query	thread_id=991	exec_time=0	error_code=0
SET TIMESTAMP=1794355728/*!*/;
BEGIN
/*!*/;
# at 123604
#261111  7:08:48 server id 1  end_log_pos 123706 CRC32 0x3a81044c 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 123706
#261111  7:08:48 server id 1  end_log_pos 123977 CRC32 0x0cff9e55 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='282606e1-6bfc-4a03-9761-6d1d2ae64611'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Live notif probe comment mwbd26l6'
###   @7='comment'
###   @8='4ba6386d-bfaf-45f4-8b83-5faecdadf635'
###   @9=0
###   @10=1794355727
# at 123977
#261111  7:08:48 server id 1  end_log_pos 124008 CRC32 0x9386236e 	Xid = 10754
COMMIT/*!*/;
# at 124008
#261111  7:08:49 server id 1  end_log_pos 124087 CRC32 0x9ef47b70 	Anonymous_GTID	last_committed=235	sequence_number=236	rbr_only=yes	original_committed_timestamp=1794355729207670	immediate_commit_timestamp=1794355729207670	transaction_length=643
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355729207670 (2026-11-11 07:08:49.207670 SE Asia Standard Time)
# immediate_commit_timestamp=1794355729207670 (2026-11-11 07:08:49.207670 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355729207670*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 124087
#261111  7:08:49 server id 1  end_log_pos 124195 CRC32 0x0b52f2de 	Query	thread_id=992	exec_time=0	error_code=0
SET TIMESTAMP=1794355729/*!*/;
BEGIN
/*!*/;
# at 124195
#261111  7:08:49 server id 1  end_log_pos 124294 CRC32 0x85cc565d 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 124294
#261111  7:08:49 server id 1  end_log_pos 124620 CRC32 0xa7693327 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbd26l6'
###   @4='Live notif probe post mwbd26l6'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355712
###   @9=1794355712
###   @10=NULL
### SET
###   @1='46fa8920-28b8-4077-b547-acd5cc6b4009'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbd26l6'
###   @4='Live notif probe post mwbd26l6'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355712
###   @9=1794355729
###   @10=1794355729
# at 124620
#261111  7:08:49 server id 1  end_log_pos 124651 CRC32 0xd25576e8 	Xid = 10771
COMMIT/*!*/;
# at 124651
#261111  7:09:27 server id 1  end_log_pos 124730 CRC32 0x85751258 	Anonymous_GTID	last_committed=236	sequence_number=237	rbr_only=yes	original_committed_timestamp=1794355767243118	immediate_commit_timestamp=1794355767243118	transaction_length=480
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355767243118 (2026-11-11 07:09:27.243118 SE Asia Standard Time)
# immediate_commit_timestamp=1794355767243118 (2026-11-11 07:09:27.243118 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355767243118*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 124730
#261111  7:09:27 server id 1  end_log_pos 124821 CRC32 0x3bbfe8fc 	Query	thread_id=996	exec_time=0	error_code=0
SET TIMESTAMP=1794355767/*!*/;
BEGIN
/*!*/;
# at 124821
#261111  7:09:27 server id 1  end_log_pos 124920 CRC32 0x6d5f41a8 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 124920
#261111  7:09:27 server id 1  end_log_pos 125100 CRC32 0xe09340e6 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='84a2308c-859d-4968-838e-c9f402367b2c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Fallback probe mwbd3a3x'
###   @4='Fallback probe post mwbd3a3x'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355767
###   @9=1794355767
###   @10=NULL
# at 125100
#261111  7:09:27 server id 1  end_log_pos 125131 CRC32 0x3dc046c6 	Xid = 10792
COMMIT/*!*/;
# at 125131
#261111  7:09:37 server id 1  end_log_pos 125210 CRC32 0x7e736d09 	Anonymous_GTID	last_committed=237	sequence_number=238	rbr_only=yes	original_committed_timestamp=1794355777928431	immediate_commit_timestamp=1794355777928431	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355777928431 (2026-11-11 07:09:37.928431 SE Asia Standard Time)
# immediate_commit_timestamp=1794355777928431 (2026-11-11 07:09:37.928431 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355777928431*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 125210
#261111  7:09:37 server id 1  end_log_pos 125299 CRC32 0xe5a261f2 	Query	thread_id=1003	exec_time=0	error_code=0
SET TIMESTAMP=1794355777/*!*/;
BEGIN
/*!*/;
# at 125299
#261111  7:09:37 server id 1  end_log_pos 125379 CRC32 0x3f7493a9 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 125379
#261111  7:09:37 server id 1  end_log_pos 125530 CRC32 0xf49036eb 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='a3e46ef9-bf2a-4e1b-8bbb-e1df7197d2e8'
###   @2='84a2308c-859d-4968-838e-c9f402367b2c'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355777
# at 125530
#261111  7:09:37 server id 1  end_log_pos 125561 CRC32 0x4cf27734 	Xid = 10891
COMMIT/*!*/;
# at 125561
#261111  7:09:37 server id 1  end_log_pos 125640 CRC32 0x9fccb24f 	Anonymous_GTID	last_committed=238	sequence_number=239	rbr_only=yes	original_committed_timestamp=1794355777932417	immediate_commit_timestamp=1794355777932417	transaction_length=549
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355777932417 (2026-11-11 07:09:37.932417 SE Asia Standard Time)
# immediate_commit_timestamp=1794355777932417 (2026-11-11 07:09:37.932417 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355777932417*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 125640
#261111  7:09:37 server id 1  end_log_pos 125729 CRC32 0xdb52127e 	Query	thread_id=1003	exec_time=0	error_code=0
SET TIMESTAMP=1794355777/*!*/;
BEGIN
/*!*/;
# at 125729
#261111  7:09:37 server id 1  end_log_pos 125831 CRC32 0x36f1b8fa 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 125831
#261111  7:09:37 server id 1  end_log_pos 126079 CRC32 0x109aa694 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='ccf9b072-d418-475a-a065-104054239b50'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Fallback probe mwbd3a3x'
###   @7='post'
###   @8='84a2308c-859d-4968-838e-c9f402367b2c'
###   @9=0
###   @10=1794355777
# at 126079
#261111  7:09:37 server id 1  end_log_pos 126110 CRC32 0xad604686 	Xid = 10903
COMMIT/*!*/;
# at 126110
#261111  7:09:40 server id 1  end_log_pos 126189 CRC32 0x4297d00e 	Anonymous_GTID	last_committed=239	sequence_number=240	rbr_only=yes	original_committed_timestamp=1794355780916678	immediate_commit_timestamp=1794355780916678	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355780916678 (2026-11-11 07:09:40.916678 SE Asia Standard Time)
# immediate_commit_timestamp=1794355780916678 (2026-11-11 07:09:40.916678 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355780916678*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 126189
#261111  7:09:40 server id 1  end_log_pos 126278 CRC32 0x621f387c 	Query	thread_id=1007	exec_time=0	error_code=0
SET TIMESTAMP=1794355780/*!*/;
BEGIN
/*!*/;
# at 126278
#261111  7:09:40 server id 1  end_log_pos 126358 CRC32 0xbfbbe659 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 126358
#261111  7:09:40 server id 1  end_log_pos 126509 CRC32 0x6b02671f 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='a3e46ef9-bf2a-4e1b-8bbb-e1df7197d2e8'
###   @2='84a2308c-859d-4968-838e-c9f402367b2c'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794355777
# at 126509
#261111  7:09:40 server id 1  end_log_pos 126540 CRC32 0xec5fa68b 	Xid = 10965
COMMIT/*!*/;
# at 126540
#261111  7:09:40 server id 1  end_log_pos 126619 CRC32 0xe992eec7 	Anonymous_GTID	last_committed=240	sequence_number=241	rbr_only=yes	original_committed_timestamp=1794355780918127	immediate_commit_timestamp=1794355780918127	transaction_length=549
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355780918127 (2026-11-11 07:09:40.918127 SE Asia Standard Time)
# immediate_commit_timestamp=1794355780918127 (2026-11-11 07:09:40.918127 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355780918127*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 126619
#261111  7:09:40 server id 1  end_log_pos 126708 CRC32 0xc603360b 	Query	thread_id=1007	exec_time=0	error_code=0
SET TIMESTAMP=1794355780/*!*/;
BEGIN
/*!*/;
# at 126708
#261111  7:09:40 server id 1  end_log_pos 126810 CRC32 0x13e40094 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 126810
#261111  7:09:40 server id 1  end_log_pos 127058 CRC32 0x28893f9d 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='ccf9b072-d418-475a-a065-104054239b50'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Fallback probe mwbd3a3x'
###   @7='post'
###   @8='84a2308c-859d-4968-838e-c9f402367b2c'
###   @9=0
###   @10=1794355777
# at 127058
#261111  7:09:40 server id 1  end_log_pos 127089 CRC32 0x25972ddf 	Xid = 10968
COMMIT/*!*/;
# at 127089
#261111  7:09:42 server id 1  end_log_pos 127168 CRC32 0xdeee43c8 	Anonymous_GTID	last_committed=241	sequence_number=242	rbr_only=yes	original_committed_timestamp=1794355782092355	immediate_commit_timestamp=1794355782092355	transaction_length=647
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794355782092355 (2026-11-11 07:09:42.092355 SE Asia Standard Time)
# immediate_commit_timestamp=1794355782092355 (2026-11-11 07:09:42.092355 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794355782092355*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 127168
#261111  7:09:42 server id 1  end_log_pos 127276 CRC32 0x8faf8e49 	Query	thread_id=1008	exec_time=0	error_code=0
SET TIMESTAMP=1794355782/*!*/;
BEGIN
/*!*/;
# at 127276
#261111  7:09:42 server id 1  end_log_pos 127375 CRC32 0x7bb49c9b 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 127375
#261111  7:09:42 server id 1  end_log_pos 127705 CRC32 0xcbd7fa46 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='84a2308c-859d-4968-838e-c9f402367b2c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Fallback probe mwbd3a3x'
###   @4='Fallback probe post mwbd3a3x'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355767
###   @9=1794355767
###   @10=NULL
### SET
###   @1='84a2308c-859d-4968-838e-c9f402367b2c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Fallback probe mwbd3a3x'
###   @4='Fallback probe post mwbd3a3x'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794355767
###   @9=1794355782
###   @10=1794355782
# at 127705
#261111  7:09:42 server id 1  end_log_pos 127736 CRC32 0xfc91ed57 	Xid = 10985
COMMIT/*!*/;
# at 127736
#261111  9:16:43 server id 1  end_log_pos 127815 CRC32 0x4ac81796 	Anonymous_GTID	last_committed=242	sequence_number=243	rbr_only=yes	original_committed_timestamp=1794363403773303	immediate_commit_timestamp=1794363403773303	transaction_length=478
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363403773303 (2026-11-11 09:16:43.773303 SE Asia Standard Time)
# immediate_commit_timestamp=1794363403773303 (2026-11-11 09:16:43.773303 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363403773303*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 127815
#261111  9:16:43 server id 1  end_log_pos 127906 CRC32 0x5dc56c1f 	Query	thread_id=1014	exec_time=0	error_code=0
SET TIMESTAMP=1794363403/*!*/;
BEGIN
/*!*/;
# at 127906
#261111  9:16:43 server id 1  end_log_pos 128005 CRC32 0xdb00145a 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 128005
#261111  9:16:43 server id 1  end_log_pos 128183 CRC32 0x226358dc 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbhn15a'
###   @4='Live notif probe post mwbhn15a'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794363403
###   @9=1794363403
###   @10=NULL
# at 128183
#261111  9:16:43 server id 1  end_log_pos 128214 CRC32 0xbcb196a9 	Xid = 11034
COMMIT/*!*/;
# at 128214
#261111  9:17:01 server id 1  end_log_pos 128293 CRC32 0x27d34e22 	Anonymous_GTID	last_committed=243	sequence_number=244	rbr_only=yes	original_committed_timestamp=1794363421356807	immediate_commit_timestamp=1794363421356807	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363421356807 (2026-11-11 09:17:01.356807 SE Asia Standard Time)
# immediate_commit_timestamp=1794363421356807 (2026-11-11 09:17:01.356807 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363421356807*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 128293
#261111  9:17:01 server id 1  end_log_pos 128382 CRC32 0xa483bbc5 	Query	thread_id=1023	exec_time=0	error_code=0
SET TIMESTAMP=1794363421/*!*/;
BEGIN
/*!*/;
# at 128382
#261111  9:17:01 server id 1  end_log_pos 128462 CRC32 0x4c310795 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 128462
#261111  9:17:01 server id 1  end_log_pos 128613 CRC32 0xef2b957e 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='8cf35630-1db7-4f6e-84f9-ea73f2012ce7'
###   @2='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794363421
# at 128613
#261111  9:17:01 server id 1  end_log_pos 128644 CRC32 0xb4d144b1 	Xid = 11155
COMMIT/*!*/;
# at 128644
#261111  9:17:01 server id 1  end_log_pos 128723 CRC32 0x3204788c 	Anonymous_GTID	last_committed=244	sequence_number=245	rbr_only=yes	original_committed_timestamp=1794363421360436	immediate_commit_timestamp=1794363421360436	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363421360436 (2026-11-11 09:17:01.360436 SE Asia Standard Time)
# immediate_commit_timestamp=1794363421360436 (2026-11-11 09:17:01.360436 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363421360436*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 128723
#261111  9:17:01 server id 1  end_log_pos 128812 CRC32 0x9a73c849 	Query	thread_id=1023	exec_time=0	error_code=0
SET TIMESTAMP=1794363421/*!*/;
BEGIN
/*!*/;
# at 128812
#261111  9:17:01 server id 1  end_log_pos 128914 CRC32 0xb82c2502 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 128914
#261111  9:17:01 server id 1  end_log_pos 129158 CRC32 0x43d1f245 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='c21e8793-b077-49ee-a55b-517b90b42961'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Live probe mwbhn15a'
###   @7='post'
###   @8='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @9=0
###   @10=1794363421
# at 129158
#261111  9:17:01 server id 1  end_log_pos 129189 CRC32 0x49f3c4e0 	Xid = 11167
COMMIT/*!*/;
# at 129189
#261111  9:17:02 server id 1  end_log_pos 129268 CRC32 0x8cfb6ad9 	Anonymous_GTID	last_committed=245	sequence_number=246	rbr_only=yes	original_committed_timestamp=1794363422772780	immediate_commit_timestamp=1794363422772780	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363422772780 (2026-11-11 09:17:02.772780 SE Asia Standard Time)
# immediate_commit_timestamp=1794363422772780 (2026-11-11 09:17:02.772780 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363422772780*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 129268
#261111  9:17:02 server id 1  end_log_pos 129357 CRC32 0xe9d2def7 	Query	thread_id=1025	exec_time=0	error_code=0
SET TIMESTAMP=1794363422/*!*/;
BEGIN
/*!*/;
# at 129357
#261111  9:17:02 server id 1  end_log_pos 129437 CRC32 0xd7c1b0ad 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 129437
#261111  9:17:02 server id 1  end_log_pos 129588 CRC32 0xe4539289 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='8cf35630-1db7-4f6e-84f9-ea73f2012ce7'
###   @2='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794363421
# at 129588
#261111  9:17:02 server id 1  end_log_pos 129619 CRC32 0x8d26a30a 	Xid = 11207
COMMIT/*!*/;
# at 129619
#261111  9:17:02 server id 1  end_log_pos 129698 CRC32 0x7343f225 	Anonymous_GTID	last_committed=246	sequence_number=247	rbr_only=yes	original_committed_timestamp=1794363422774949	immediate_commit_timestamp=1794363422774949	transaction_length=545
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363422774949 (2026-11-11 09:17:02.774949 SE Asia Standard Time)
# immediate_commit_timestamp=1794363422774949 (2026-11-11 09:17:02.774949 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363422774949*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 129698
#261111  9:17:02 server id 1  end_log_pos 129787 CRC32 0x98709413 	Query	thread_id=1025	exec_time=0	error_code=0
SET TIMESTAMP=1794363422/*!*/;
BEGIN
/*!*/;
# at 129787
#261111  9:17:02 server id 1  end_log_pos 129889 CRC32 0x4b1b510b 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 129889
#261111  9:17:02 server id 1  end_log_pos 130133 CRC32 0x48b978f6 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='c21e8793-b077-49ee-a55b-517b90b42961'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Live probe mwbhn15a'
###   @7='post'
###   @8='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @9=0
###   @10=1794363421
# at 130133
#261111  9:17:02 server id 1  end_log_pos 130164 CRC32 0x1e6fbb1e 	Xid = 11210
COMMIT/*!*/;
# at 130164
#261111  9:17:03 server id 1  end_log_pos 130243 CRC32 0x3d234279 	Anonymous_GTID	last_committed=247	sequence_number=248	rbr_only=yes	original_committed_timestamp=1794363423901313	immediate_commit_timestamp=1794363423901313	transaction_length=473
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363423901313 (2026-11-11 09:17:03.901313 SE Asia Standard Time)
# immediate_commit_timestamp=1794363423901313 (2026-11-11 09:17:03.901313 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363423901313*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 130243
#261111  9:17:03 server id 1  end_log_pos 130332 CRC32 0x9ef2b895 	Query	thread_id=1026	exec_time=0	error_code=0
SET TIMESTAMP=1794363423/*!*/;
BEGIN
/*!*/;
# at 130332
#261111  9:17:03 server id 1  end_log_pos 130416 CRC32 0x0d5eb144 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 130416
#261111  9:17:03 server id 1  end_log_pos 130606 CRC32 0x80bc083e 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='8d93b577-e764-4521-9485-49a25a41883c'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @4='Live notif probe comment mwbhn15a'
###   @5=1794363423
###   @6=1794363423
###   @7=NULL
# at 130606
#261111  9:17:03 server id 1  end_log_pos 130637 CRC32 0xa52e9f55 	Xid = 11227
COMMIT/*!*/;
# at 130637
#261111  9:17:03 server id 1  end_log_pos 130716 CRC32 0x4249088f 	Anonymous_GTID	last_committed=248	sequence_number=249	rbr_only=yes	original_committed_timestamp=1794363423904267	immediate_commit_timestamp=1794363423904267	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363423904267 (2026-11-11 09:17:03.904267 SE Asia Standard Time)
# immediate_commit_timestamp=1794363423904267 (2026-11-11 09:17:03.904267 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363423904267*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 130716
#261111  9:17:03 server id 1  end_log_pos 130805 CRC32 0xb51aa20c 	Query	thread_id=1026	exec_time=0	error_code=0
SET TIMESTAMP=1794363423/*!*/;
BEGIN
/*!*/;
# at 130805
#261111  9:17:03 server id 1  end_log_pos 130907 CRC32 0xcafb425a 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 130907
#261111  9:17:03 server id 1  end_log_pos 131178 CRC32 0x8ea31376 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='a43ef10b-53f1-4064-86c7-160ec86d72da'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Live notif probe comment mwbhn15a'
###   @7='comment'
###   @8='8d93b577-e764-4521-9485-49a25a41883c'
###   @9=0
###   @10=1794363423
# at 131178
#261111  9:17:03 server id 1  end_log_pos 131209 CRC32 0xb543ce5f 	Xid = 11236
COMMIT/*!*/;
# at 131209
#261111  9:17:04 server id 1  end_log_pos 131288 CRC32 0x5a23ea41 	Anonymous_GTID	last_committed=249	sequence_number=250	rbr_only=yes	original_committed_timestamp=1794363424963519	immediate_commit_timestamp=1794363424963519	transaction_length=650
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363424963519 (2026-11-11 09:17:04.963519 SE Asia Standard Time)
# immediate_commit_timestamp=1794363424963519 (2026-11-11 09:17:04.963519 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363424963519*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 131288
#261111  9:17:04 server id 1  end_log_pos 131394 CRC32 0xb7380939 	Query	thread_id=1027	exec_time=0	error_code=0
SET TIMESTAMP=1794363424/*!*/;
BEGIN
/*!*/;
# at 131394
#261111  9:17:04 server id 1  end_log_pos 131478 CRC32 0x24fa1d78 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 131478
#261111  9:17:04 server id 1  end_log_pos 131828 CRC32 0xacd7454b 	Update_rows: table id 176 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='8d93b577-e764-4521-9485-49a25a41883c'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @4='Live notif probe comment mwbhn15a'
###   @5=1794363423
###   @6=1794363423
###   @7=NULL
### SET
###   @1='8d93b577-e764-4521-9485-49a25a41883c'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @4='Live notif probe comment mwbhn15a'
###   @5=1794363423
###   @6=1794363424
###   @7=1794363424
# at 131828
#261111  9:17:04 server id 1  end_log_pos 131859 CRC32 0x682ee5f0 	Xid = 11259
COMMIT/*!*/;
# at 131859
#261111  9:17:04 server id 1  end_log_pos 131938 CRC32 0x320f8737 	Anonymous_GTID	last_committed=250	sequence_number=251	rbr_only=yes	original_committed_timestamp=1794363424966965	immediate_commit_timestamp=1794363424966965	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363424966965 (2026-11-11 09:17:04.966965 SE Asia Standard Time)
# immediate_commit_timestamp=1794363424966965 (2026-11-11 09:17:04.966965 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363424966965*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 131938
#261111  9:17:04 server id 1  end_log_pos 132027 CRC32 0xd9c71358 	Query	thread_id=1027	exec_time=0	error_code=0
SET TIMESTAMP=1794363424/*!*/;
BEGIN
/*!*/;
# at 132027
#261111  9:17:04 server id 1  end_log_pos 132129 CRC32 0x9242d4b3 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 132129
#261111  9:17:04 server id 1  end_log_pos 132400 CRC32 0x8859dd96 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='a43ef10b-53f1-4064-86c7-160ec86d72da'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Live notif probe comment mwbhn15a'
###   @7='comment'
###   @8='8d93b577-e764-4521-9485-49a25a41883c'
###   @9=0
###   @10=1794363423
# at 132400
#261111  9:17:04 server id 1  end_log_pos 132431 CRC32 0x8dd56ef9 	Xid = 11262
COMMIT/*!*/;
# at 132431
#261111  9:17:06 server id 1  end_log_pos 132510 CRC32 0xc056f771 	Anonymous_GTID	last_committed=251	sequence_number=252	rbr_only=yes	original_committed_timestamp=1794363426043575	immediate_commit_timestamp=1794363426043575	transaction_length=643
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363426043575 (2026-11-11 09:17:06.043575 SE Asia Standard Time)
# immediate_commit_timestamp=1794363426043575 (2026-11-11 09:17:06.043575 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363426043575*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 132510
#261111  9:17:06 server id 1  end_log_pos 132618 CRC32 0x3b825636 	Query	thread_id=1028	exec_time=0	error_code=0
SET TIMESTAMP=1794363426/*!*/;
BEGIN
/*!*/;
# at 132618
#261111  9:17:06 server id 1  end_log_pos 132717 CRC32 0xad015991 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 132717
#261111  9:17:06 server id 1  end_log_pos 133043 CRC32 0x54462a73 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbhn15a'
###   @4='Live notif probe post mwbhn15a'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794363403
###   @9=1794363403
###   @10=NULL
### SET
###   @1='45ee97d4-0767-4e9f-90f4-715ea50c1a6c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Live probe mwbhn15a'
###   @4='Live notif probe post mwbhn15a'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794363403
###   @9=1794363426
###   @10=1794363426
# at 133043
#261111  9:17:06 server id 1  end_log_pos 133074 CRC32 0x94cc64bf 	Xid = 11279
COMMIT/*!*/;
# at 133074
#261111  9:17:41 server id 1  end_log_pos 133153 CRC32 0x5bb3e87b 	Anonymous_GTID	last_committed=252	sequence_number=253	rbr_only=yes	original_committed_timestamp=1794363461550470	immediate_commit_timestamp=1794363461550470	transaction_length=480
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363461550470 (2026-11-11 09:17:41.550470 SE Asia Standard Time)
# immediate_commit_timestamp=1794363461550470 (2026-11-11 09:17:41.550470 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363461550470*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 133153
#261111  9:17:41 server id 1  end_log_pos 133244 CRC32 0x901ddcee 	Query	thread_id=1032	exec_time=0	error_code=0
SET TIMESTAMP=1794363461/*!*/;
BEGIN
/*!*/;
# at 133244
#261111  9:17:41 server id 1  end_log_pos 133343 CRC32 0x564f05c7 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 133343
#261111  9:17:41 server id 1  end_log_pos 133523 CRC32 0xaa5dadd1 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='1475f016-f8c4-4a4e-89c7-e06bf6e31fa8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Fallback probe mwbho7o6'
###   @4='Fallback probe post mwbho7o6'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794363461
###   @9=1794363461
###   @10=NULL
# at 133523
#261111  9:17:41 server id 1  end_log_pos 133554 CRC32 0x8a74221f 	Xid = 11300
COMMIT/*!*/;
# at 133554
#261111  9:17:52 server id 1  end_log_pos 133633 CRC32 0xe7a28298 	Anonymous_GTID	last_committed=253	sequence_number=254	rbr_only=yes	original_committed_timestamp=1794363472638735	immediate_commit_timestamp=1794363472638735	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363472638735 (2026-11-11 09:17:52.638735 SE Asia Standard Time)
# immediate_commit_timestamp=1794363472638735 (2026-11-11 09:17:52.638735 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363472638735*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 133633
#261111  9:17:52 server id 1  end_log_pos 133722 CRC32 0xcae171c6 	Query	thread_id=1039	exec_time=0	error_code=0
SET TIMESTAMP=1794363472/*!*/;
BEGIN
/*!*/;
# at 133722
#261111  9:17:52 server id 1  end_log_pos 133802 CRC32 0x140e8e36 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 133802
#261111  9:17:52 server id 1  end_log_pos 133953 CRC32 0xa2cab76a 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='8fe1896e-5fea-49df-b634-d28eb980588f'
###   @2='1475f016-f8c4-4a4e-89c7-e06bf6e31fa8'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794363472
# at 133953
#261111  9:17:52 server id 1  end_log_pos 133984 CRC32 0xda454cb8 	Xid = 11399
COMMIT/*!*/;
# at 133984
#261111  9:17:52 server id 1  end_log_pos 134063 CRC32 0x42c404d7 	Anonymous_GTID	last_committed=254	sequence_number=255	rbr_only=yes	original_committed_timestamp=1794363472641873	immediate_commit_timestamp=1794363472641873	transaction_length=549
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363472641873 (2026-11-11 09:17:52.641873 SE Asia Standard Time)
# immediate_commit_timestamp=1794363472641873 (2026-11-11 09:17:52.641873 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363472641873*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 134063
#261111  9:17:52 server id 1  end_log_pos 134152 CRC32 0x2a147568 	Query	thread_id=1039	exec_time=0	error_code=0
SET TIMESTAMP=1794363472/*!*/;
BEGIN
/*!*/;
# at 134152
#261111  9:17:52 server id 1  end_log_pos 134254 CRC32 0x8826f78f 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 134254
#261111  9:17:52 server id 1  end_log_pos 134502 CRC32 0xd50a17e3 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='5fa38ed0-b36e-44e8-b74e-fa615ff2a022'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Fallback probe mwbho7o6'
###   @7='post'
###   @8='1475f016-f8c4-4a4e-89c7-e06bf6e31fa8'
###   @9=0
###   @10=1794363472
# at 134502
#261111  9:17:52 server id 1  end_log_pos 134533 CRC32 0x095ca212 	Xid = 11411
COMMIT/*!*/;
# at 134533
#261111  9:17:55 server id 1  end_log_pos 134612 CRC32 0x758d09f0 	Anonymous_GTID	last_committed=255	sequence_number=256	rbr_only=yes	original_committed_timestamp=1794363475583921	immediate_commit_timestamp=1794363475583921	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363475583921 (2026-11-11 09:17:55.583921 SE Asia Standard Time)
# immediate_commit_timestamp=1794363475583921 (2026-11-11 09:17:55.583921 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363475583921*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 134612
#261111  9:17:55 server id 1  end_log_pos 134701 CRC32 0xa2d393d0 	Query	thread_id=1043	exec_time=0	error_code=0
SET TIMESTAMP=1794363475/*!*/;
BEGIN
/*!*/;
# at 134701
#261111  9:17:55 server id 1  end_log_pos 134781 CRC32 0xfdc77440 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 134781
#261111  9:17:55 server id 1  end_log_pos 134932 CRC32 0x1948c8b7 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='8fe1896e-5fea-49df-b634-d28eb980588f'
###   @2='1475f016-f8c4-4a4e-89c7-e06bf6e31fa8'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794363472
# at 134932
#261111  9:17:55 server id 1  end_log_pos 134963 CRC32 0x614b1fea 	Xid = 11473
COMMIT/*!*/;
# at 134963
#261111  9:17:55 server id 1  end_log_pos 135042 CRC32 0x06339964 	Anonymous_GTID	last_committed=256	sequence_number=257	rbr_only=yes	original_committed_timestamp=1794363475585317	immediate_commit_timestamp=1794363475585317	transaction_length=549
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363475585317 (2026-11-11 09:17:55.585317 SE Asia Standard Time)
# immediate_commit_timestamp=1794363475585317 (2026-11-11 09:17:55.585317 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363475585317*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 135042
#261111  9:17:55 server id 1  end_log_pos 135131 CRC32 0x8afd151f 	Query	thread_id=1043	exec_time=0	error_code=0
SET TIMESTAMP=1794363475/*!*/;
BEGIN
/*!*/;
# at 135131
#261111  9:17:55 server id 1  end_log_pos 135233 CRC32 0x5c35bb69 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 135233
#261111  9:17:55 server id 1  end_log_pos 135481 CRC32 0x5d217da3 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='5fa38ed0-b36e-44e8-b74e-fa615ff2a022'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='like'
###   @5='kimi liked your post'
###   @6='Fallback probe mwbho7o6'
###   @7='post'
###   @8='1475f016-f8c4-4a4e-89c7-e06bf6e31fa8'
###   @9=0
###   @10=1794363472
# at 135481
#261111  9:17:55 server id 1  end_log_pos 135512 CRC32 0xa4af0f20 	Xid = 11476
COMMIT/*!*/;
# at 135512
#261111  9:17:56 server id 1  end_log_pos 135591 CRC32 0xf6e911cd 	Anonymous_GTID	last_committed=257	sequence_number=258	rbr_only=yes	original_committed_timestamp=1794363476786375	immediate_commit_timestamp=1794363476786375	transaction_length=647
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794363476786375 (2026-11-11 09:17:56.786375 SE Asia Standard Time)
# immediate_commit_timestamp=1794363476786375 (2026-11-11 09:17:56.786375 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794363476786375*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 135591
#261111  9:17:56 server id 1  end_log_pos 135699 CRC32 0xa0a10359 	Query	thread_id=1044	exec_time=0	error_code=0
SET TIMESTAMP=1794363476/*!*/;
BEGIN
/*!*/;
# at 135699
#261111  9:17:56 server id 1  end_log_pos 135798 CRC32 0x26f777e0 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 135798
#261111  9:17:56 server id 1  end_log_pos 136128 CRC32 0x9e5b3f03 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='1475f016-f8c4-4a4e-89c7-e06bf6e31fa8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Fallback probe mwbho7o6'
###   @4='Fallback probe post mwbho7o6'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794363461
###   @9=1794363461
###   @10=NULL
### SET
###   @1='1475f016-f8c4-4a4e-89c7-e06bf6e31fa8'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Fallback probe mwbho7o6'
###   @4='Fallback probe post mwbho7o6'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794363461
###   @9=1794363476
###   @10=1794363476
# at 136128
#261111  9:17:56 server id 1  end_log_pos 136159 CRC32 0xb9ffea2c 	Xid = 11493
COMMIT/*!*/;
# at 136159
#261111 10:05:06 server id 1  end_log_pos 136238 CRC32 0x6c66bd5d 	Anonymous_GTID	last_committed=258	sequence_number=259	rbr_only=yes	original_committed_timestamp=1794366306843675	immediate_commit_timestamp=1794366306843675	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366306843675 (2026-11-11 10:05:06.843675 SE Asia Standard Time)
# immediate_commit_timestamp=1794366306843675 (2026-11-11 10:05:06.843675 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366306843675*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 136238
#261111 10:05:06 server id 1  end_log_pos 136327 CRC32 0x703955f5 	Query	thread_id=1055	exec_time=0	error_code=0
SET TIMESTAMP=1794366306/*!*/;
BEGIN
/*!*/;
# at 136327
#261111 10:05:06 server id 1  end_log_pos 136407 CRC32 0xda611e46 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 136407
#261111 10:05:06 server id 1  end_log_pos 136558 CRC32 0x134bec39 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='c4e3aa6b-5edf-4e1f-a582-3872b3e3fa69'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794366306
# at 136558
#261111 10:05:06 server id 1  end_log_pos 136589 CRC32 0x91acd3ae 	Xid = 11623
COMMIT/*!*/;
# at 136589
#261111 10:05:06 server id 1  end_log_pos 136668 CRC32 0x79416c22 	Anonymous_GTID	last_committed=259	sequence_number=260	rbr_only=yes	original_committed_timestamp=1794366306847539	immediate_commit_timestamp=1794366306847539	transaction_length=538
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366306847539 (2026-11-11 10:05:06.847539 SE Asia Standard Time)
# immediate_commit_timestamp=1794366306847539 (2026-11-11 10:05:06.847539 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366306847539*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 136668
#261111 10:05:06 server id 1  end_log_pos 136757 CRC32 0x0e1c856a 	Query	thread_id=1055	exec_time=0	error_code=0
SET TIMESTAMP=1794366306/*!*/;
BEGIN
/*!*/;
# at 136757
#261111 10:05:06 server id 1  end_log_pos 136859 CRC32 0x25601365 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 136859
#261111 10:05:06 server id 1  end_log_pos 137096 CRC32 0x39382b95 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='640ba237-b643-4463-ba36-d3a3ef06ef5b'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='like'
###   @5='testaccount liked your post'
###   @6='testt'
###   @7='post'
###   @8='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @9=0
###   @10=1794366306
# at 137096
#261111 10:05:06 server id 1  end_log_pos 137127 CRC32 0x1652fb77 	Xid = 11635
COMMIT/*!*/;
# at 137127
#261111 10:05:46 server id 1  end_log_pos 137206 CRC32 0xf4be3bd8 	Anonymous_GTID	last_committed=260	sequence_number=261	rbr_only=yes	original_committed_timestamp=1794366346997398	immediate_commit_timestamp=1794366346997398	transaction_length=445
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366346997398 (2026-11-11 10:05:46.997398 SE Asia Standard Time)
# immediate_commit_timestamp=1794366346997398 (2026-11-11 10:05:46.997398 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366346997398*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 137206
#261111 10:05:46 server id 1  end_log_pos 137295 CRC32 0x0db18e3c 	Query	thread_id=1075	exec_time=0	error_code=0
SET TIMESTAMP=1794366346/*!*/;
BEGIN
/*!*/;
# at 137295
#261111 10:05:46 server id 1  end_log_pos 137379 CRC32 0x02c53957 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 137379
#261111 10:05:46 server id 1  end_log_pos 137541 CRC32 0x700e3ce3 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='69107b4f-9403-4400-a856-4d3dc3d154c7'
###   @2='a348b21a-de6d-415d-b280-6baafa552080'
###   @3='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @4='hallo'
###   @5=1794366346
###   @6=1794366346
###   @7=NULL
# at 137541
#261111 10:05:46 server id 1  end_log_pos 137572 CRC32 0x577793fe 	Xid = 11876
COMMIT/*!*/;
# at 137572
#261111 10:05:46 server id 1  end_log_pos 137651 CRC32 0xa4cadc2d 	Anonymous_GTID	last_committed=261	sequence_number=262	rbr_only=yes	original_committed_timestamp=1794366347000136	immediate_commit_timestamp=1794366347000136	transaction_length=551
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366347000136 (2026-11-11 10:05:47.000136 SE Asia Standard Time)
# immediate_commit_timestamp=1794366347000136 (2026-11-11 10:05:47.000136 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366347000136*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 137651
#261111 10:05:46 server id 1  end_log_pos 137740 CRC32 0x7d51b0ea 	Query	thread_id=1075	exec_time=0	error_code=0
SET TIMESTAMP=1794366346/*!*/;
BEGIN
/*!*/;
# at 137740
#261111 10:05:46 server id 1  end_log_pos 137842 CRC32 0xf3cc06a3 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 137842
#261111 10:05:46 server id 1  end_log_pos 138092 CRC32 0x30969cdb 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='b40f971e-ca21-4ce1-8636-c3541a5f7567'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='comment'
###   @5='testaccount commented on your post'
###   @6='hallo'
###   @7='comment'
###   @8='69107b4f-9403-4400-a856-4d3dc3d154c7'
###   @9=0
###   @10=1794366346
# at 138092
#261111 10:05:46 server id 1  end_log_pos 138123 CRC32 0x715ee9a3 	Xid = 11885
COMMIT/*!*/;
# at 138123
#261111 10:07:01 server id 1  end_log_pos 138202 CRC32 0x44ca760f 	Anonymous_GTID	last_committed=262	sequence_number=263	rbr_only=yes	original_committed_timestamp=1794366421977049	immediate_commit_timestamp=1794366421977049	transaction_length=750
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366421977049 (2026-11-11 10:07:01.977049 SE Asia Standard Time)
# immediate_commit_timestamp=1794366421977049 (2026-11-11 10:07:01.977049 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366421977049*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 138202
#261111 10:07:01 server id 1  end_log_pos 138300 CRC32 0x0ef99d84 	Query	thread_id=1084	exec_time=0	error_code=0
SET TIMESTAMP=1794366421/*!*/;
BEGIN
/*!*/;
# at 138300
#261111 10:07:01 server id 1  end_log_pos 138402 CRC32 0x5f4e5bab 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 138402
#261111 10:07:01 server id 1  end_log_pos 138842 CRC32 0x2fcc37b8 	Update_rows: table id 187 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`notifications`
### WHERE
###   @1='640ba237-b643-4463-ba36-d3a3ef06ef5b'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='like'
###   @5='testaccount liked your post'
###   @6='testt'
###   @7='post'
###   @8='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @9=0
###   @10=1794366306
### SET
###   @1='640ba237-b643-4463-ba36-d3a3ef06ef5b'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='like'
###   @5='testaccount liked your post'
###   @6='testt'
###   @7='post'
###   @8='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @9=1
###   @10=1794366306
# at 138842
#261111 10:07:01 server id 1  end_log_pos 138873 CRC32 0x831f9807 	Xid = 11990
COMMIT/*!*/;
# at 138873
#261111 10:10:24 server id 1  end_log_pos 138952 CRC32 0xf8129ee9 	Anonymous_GTID	last_committed=263	sequence_number=264	rbr_only=yes	original_committed_timestamp=1794366624788737	immediate_commit_timestamp=1794366624788737	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366624788737 (2026-11-11 10:10:24.788737 SE Asia Standard Time)
# immediate_commit_timestamp=1794366624788737 (2026-11-11 10:10:24.788737 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366624788737*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 138952
#261111 10:10:24 server id 1  end_log_pos 139041 CRC32 0xfd5162ac 	Query	thread_id=1109	exec_time=0	error_code=0
SET TIMESTAMP=1794366624/*!*/;
BEGIN
/*!*/;
# at 139041
#261111 10:10:24 server id 1  end_log_pos 139121 CRC32 0x9b03f4db 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 139121
#261111 10:10:24 server id 1  end_log_pos 139272 CRC32 0xb4bdbb91 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='69490dbe-28a5-4017-98ce-9622154ab0d1'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794353846
# at 139272
#261111 10:10:24 server id 1  end_log_pos 139303 CRC32 0x4fabc19d 	Xid = 12280
COMMIT/*!*/;
# at 139303
#261111 10:10:25 server id 1  end_log_pos 139382 CRC32 0x1c994dc6 	Anonymous_GTID	last_committed=264	sequence_number=265	rbr_only=yes	original_committed_timestamp=1794366625179275	immediate_commit_timestamp=1794366625179275	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366625179275 (2026-11-11 10:10:25.179275 SE Asia Standard Time)
# immediate_commit_timestamp=1794366625179275 (2026-11-11 10:10:25.179275 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366625179275*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 139382
#261111 10:10:25 server id 1  end_log_pos 139471 CRC32 0xcac70c83 	Query	thread_id=1110	exec_time=0	error_code=0
SET TIMESTAMP=1794366625/*!*/;
BEGIN
/*!*/;
# at 139471
#261111 10:10:25 server id 1  end_log_pos 139551 CRC32 0x5936d5a8 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 139551
#261111 10:10:25 server id 1  end_log_pos 139702 CRC32 0x3f962461 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='e31d4469-6d95-4ed7-a03c-ee5b596d5ba3'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794366625
# at 139702
#261111 10:10:25 server id 1  end_log_pos 139733 CRC32 0x10fb6a27 	Xid = 12303
COMMIT/*!*/;
# at 139733
#261111 10:10:25 server id 1  end_log_pos 139812 CRC32 0x6e0228a3 	Anonymous_GTID	last_committed=265	sequence_number=266	rbr_only=yes	original_committed_timestamp=1794366625827795	immediate_commit_timestamp=1794366625827795	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366625827795 (2026-11-11 10:10:25.827795 SE Asia Standard Time)
# immediate_commit_timestamp=1794366625827795 (2026-11-11 10:10:25.827795 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366625827795*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 139812
#261111 10:10:25 server id 1  end_log_pos 139901 CRC32 0xfd0b7103 	Query	thread_id=1111	exec_time=0	error_code=0
SET TIMESTAMP=1794366625/*!*/;
BEGIN
/*!*/;
# at 139901
#261111 10:10:25 server id 1  end_log_pos 139981 CRC32 0x84e790e2 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 139981
#261111 10:10:25 server id 1  end_log_pos 140132 CRC32 0xe9d7b6dd 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='e31d4469-6d95-4ed7-a03c-ee5b596d5ba3'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794366625
# at 140132
#261111 10:10:25 server id 1  end_log_pos 140163 CRC32 0x01b7285e 	Xid = 12323
COMMIT/*!*/;
# at 140163
#261111 10:10:27 server id 1  end_log_pos 140242 CRC32 0x270dbc38 	Anonymous_GTID	last_committed=266	sequence_number=267	rbr_only=yes	original_committed_timestamp=1794366627297465	immediate_commit_timestamp=1794366627297465	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366627297465 (2026-11-11 10:10:27.297465 SE Asia Standard Time)
# immediate_commit_timestamp=1794366627297465 (2026-11-11 10:10:27.297465 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366627297465*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 140242
#261111 10:10:27 server id 1  end_log_pos 140331 CRC32 0x92990204 	Query	thread_id=1113	exec_time=0	error_code=0
SET TIMESTAMP=1794366627/*!*/;
BEGIN
/*!*/;
# at 140331
#261111 10:10:27 server id 1  end_log_pos 140411 CRC32 0x3fdcf3c5 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 140411
#261111 10:10:27 server id 1  end_log_pos 140562 CRC32 0xf7983beb 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='efd0061a-361b-4c3c-a02c-222f16b8f0bb'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794349591
# at 140562
#261111 10:10:27 server id 1  end_log_pos 140593 CRC32 0xa30507c6 	Xid = 12357
COMMIT/*!*/;
# at 140593
#261111 10:10:28 server id 1  end_log_pos 140672 CRC32 0x978063ca 	Anonymous_GTID	last_committed=267	sequence_number=268	rbr_only=yes	original_committed_timestamp=1794366628011758	immediate_commit_timestamp=1794366628011758	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366628011758 (2026-11-11 10:10:28.011758 SE Asia Standard Time)
# immediate_commit_timestamp=1794366628011758 (2026-11-11 10:10:28.011758 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366628011758*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 140672
#261111 10:10:28 server id 1  end_log_pos 140761 CRC32 0x87b620fe 	Query	thread_id=1114	exec_time=0	error_code=0
SET TIMESTAMP=1794366628/*!*/;
BEGIN
/*!*/;
# at 140761
#261111 10:10:28 server id 1  end_log_pos 140841 CRC32 0x1234bdff 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 140841
#261111 10:10:28 server id 1  end_log_pos 140992 CRC32 0xea7495cf 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='12ce385c-67ab-4a01-96ff-e3c9ad38e511'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794366628
# at 140992
#261111 10:10:28 server id 1  end_log_pos 141023 CRC32 0x6bdb32c5 	Xid = 12380
COMMIT/*!*/;
# at 141023
#261111 10:10:28 server id 1  end_log_pos 141102 CRC32 0x75817b2f 	Anonymous_GTID	last_committed=268	sequence_number=269	rbr_only=yes	original_committed_timestamp=1794366628434660	immediate_commit_timestamp=1794366628434660	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366628434660 (2026-11-11 10:10:28.434660 SE Asia Standard Time)
# immediate_commit_timestamp=1794366628434660 (2026-11-11 10:10:28.434660 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366628434660*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 141102
#261111 10:10:28 server id 1  end_log_pos 141191 CRC32 0x551c3599 	Query	thread_id=1115	exec_time=0	error_code=0
SET TIMESTAMP=1794366628/*!*/;
BEGIN
/*!*/;
# at 141191
#261111 10:10:28 server id 1  end_log_pos 141271 CRC32 0x1fd4b308 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 141271
#261111 10:10:28 server id 1  end_log_pos 141422 CRC32 0x9574ddc8 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='12ce385c-67ab-4a01-96ff-e3c9ad38e511'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794366628
# at 141422
#261111 10:10:28 server id 1  end_log_pos 141453 CRC32 0xf981465c 	Xid = 12400
COMMIT/*!*/;
# at 141453
#261111 10:10:29 server id 1  end_log_pos 141532 CRC32 0xc6c2f154 	Anonymous_GTID	last_committed=269	sequence_number=270	rbr_only=yes	original_committed_timestamp=1794366629140144	immediate_commit_timestamp=1794366629140144	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366629140144 (2026-11-11 10:10:29.140144 SE Asia Standard Time)
# immediate_commit_timestamp=1794366629140144 (2026-11-11 10:10:29.140144 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366629140144*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 141532
#261111 10:10:29 server id 1  end_log_pos 141621 CRC32 0xbf2be3bc 	Query	thread_id=1116	exec_time=0	error_code=0
SET TIMESTAMP=1794366629/*!*/;
BEGIN
/*!*/;
# at 141621
#261111 10:10:29 server id 1  end_log_pos 141701 CRC32 0xa425cc70 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 141701
#261111 10:10:29 server id 1  end_log_pos 141852 CRC32 0xb78f0b07 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='2db56d9a-0d58-4f37-aaa2-59cbb500db66'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794366629
# at 141852
#261111 10:10:29 server id 1  end_log_pos 141883 CRC32 0xd29815e5 	Xid = 12423
COMMIT/*!*/;
# at 141883
#261111 10:10:29 server id 1  end_log_pos 141962 CRC32 0x9c62ea0d 	Anonymous_GTID	last_committed=270	sequence_number=271	rbr_only=yes	original_committed_timestamp=1794366629545918	immediate_commit_timestamp=1794366629545918	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366629545918 (2026-11-11 10:10:29.545918 SE Asia Standard Time)
# immediate_commit_timestamp=1794366629545918 (2026-11-11 10:10:29.545918 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366629545918*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 141962
#261111 10:10:29 server id 1  end_log_pos 142051 CRC32 0xaaa94820 	Query	thread_id=1117	exec_time=0	error_code=0
SET TIMESTAMP=1794366629/*!*/;
BEGIN
/*!*/;
# at 142051
#261111 10:10:29 server id 1  end_log_pos 142131 CRC32 0x6d164069 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 142131
#261111 10:10:29 server id 1  end_log_pos 142282 CRC32 0x1939d643 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='2db56d9a-0d58-4f37-aaa2-59cbb500db66'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @4=1794366629
# at 142282
#261111 10:10:29 server id 1  end_log_pos 142313 CRC32 0x610c08d6 	Xid = 12443
COMMIT/*!*/;
# at 142313
#261111 10:11:07 server id 1  end_log_pos 142392 CRC32 0x7f37757e 	Anonymous_GTID	last_committed=271	sequence_number=272	rbr_only=yes	original_committed_timestamp=1794366667079732	immediate_commit_timestamp=1794366667079732	transaction_length=444
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366667079732 (2026-11-11 10:11:07.079732 SE Asia Standard Time)
# immediate_commit_timestamp=1794366667079732 (2026-11-11 10:11:07.079732 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366667079732*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 142392
#261111 10:11:07 server id 1  end_log_pos 142481 CRC32 0x06405f04 	Query	thread_id=1134	exec_time=0	error_code=0
SET TIMESTAMP=1794366667/*!*/;
BEGIN
/*!*/;
# at 142481
#261111 10:11:07 server id 1  end_log_pos 142565 CRC32 0x7035fdf2 	Table_map: `db_stack_underflow`.`comments` mapped to number 176
# at 142565
#261111 10:11:07 server id 1  end_log_pos 142726 CRC32 0x510e784a 	Write_rows: table id 176 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='1d1a5701-a1cf-449f-b7c1-6ac4cec916a3'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @4='cdcd'
###   @5=1794366667
###   @6=1794366667
###   @7=NULL
# at 142726
#261111 10:11:07 server id 1  end_log_pos 142757 CRC32 0x1da7df38 	Xid = 12648
COMMIT/*!*/;
# at 142757
#261111 10:11:09 server id 1  end_log_pos 142836 CRC32 0x9dfdb466 	Anonymous_GTID	last_committed=272	sequence_number=273	rbr_only=yes	original_committed_timestamp=1794366669804863	immediate_commit_timestamp=1794366669804863	transaction_length=776
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794366669804863 (2026-11-11 10:11:09.804863 SE Asia Standard Time)
# immediate_commit_timestamp=1794366669804863 (2026-11-11 10:11:09.804863 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794366669804863*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 142836
#261111 10:11:09 server id 1  end_log_pos 142934 CRC32 0x0e4e733e 	Query	thread_id=1135	exec_time=0	error_code=0
SET TIMESTAMP=1794366669/*!*/;
BEGIN
/*!*/;
# at 142934
#261111 10:11:09 server id 1  end_log_pos 143036 CRC32 0x64c34b0a 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 143036
#261111 10:11:09 server id 1  end_log_pos 143502 CRC32 0x47b50a08 	Update_rows: table id 187 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`notifications`
### WHERE
###   @1='b40f971e-ca21-4ce1-8636-c3541a5f7567'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='comment'
###   @5='testaccount commented on your post'
###   @6='hallo'
###   @7='comment'
###   @8='69107b4f-9403-4400-a856-4d3dc3d154c7'
###   @9=0
###   @10=1794366346
### SET
###   @1='b40f971e-ca21-4ce1-8636-c3541a5f7567'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='comment'
###   @5='testaccount commented on your post'
###   @6='hallo'
###   @7='comment'
###   @8='69107b4f-9403-4400-a856-4d3dc3d154c7'
###   @9=1
###   @10=1794366346
# at 143502
#261111 10:11:09 server id 1  end_log_pos 143533 CRC32 0x08bd7974 	Xid = 12662
COMMIT/*!*/;
# at 143533
#261111 10:18:22 server id 1  end_log_pos 143612 CRC32 0xcd6ee177 	Anonymous_GTID	last_committed=273	sequence_number=274	rbr_only=yes	original_committed_timestamp=1794367102674745	immediate_commit_timestamp=1794367102674745	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367102674745 (2026-11-11 10:18:22.674745 SE Asia Standard Time)
# immediate_commit_timestamp=1794367102674745 (2026-11-11 10:18:22.674745 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367102674745*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 143612
#261111 10:18:22 server id 1  end_log_pos 143701 CRC32 0x8d266816 	Query	thread_id=1206	exec_time=0	error_code=0
SET TIMESTAMP=1794367102/*!*/;
BEGIN
/*!*/;
# at 143701
#261111 10:18:22 server id 1  end_log_pos 143781 CRC32 0x280c68cc 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 143781
#261111 10:18:22 server id 1  end_log_pos 143932 CRC32 0x5aefb6c0 	Delete_rows: table id 175 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`like_posts`
### WHERE
###   @1='c4e3aa6b-5edf-4e1f-a582-3872b3e3fa69'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794366306
# at 143932
#261111 10:18:22 server id 1  end_log_pos 143963 CRC32 0x354a4ed0 	Xid = 13476
COMMIT/*!*/;
# at 143963
#261111 10:18:22 server id 1  end_log_pos 144042 CRC32 0x50fce97e 	Anonymous_GTID	last_committed=274	sequence_number=275	rbr_only=yes	original_committed_timestamp=1794367102678975	immediate_commit_timestamp=1794367102678975	transaction_length=538
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367102678975 (2026-11-11 10:18:22.678975 SE Asia Standard Time)
# immediate_commit_timestamp=1794367102678975 (2026-11-11 10:18:22.678975 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367102678975*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 144042
#261111 10:18:22 server id 1  end_log_pos 144131 CRC32 0x66685f09 	Query	thread_id=1206	exec_time=0	error_code=0
SET TIMESTAMP=1794367102/*!*/;
BEGIN
/*!*/;
# at 144131
#261111 10:18:22 server id 1  end_log_pos 144233 CRC32 0xece91849 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 144233
#261111 10:18:22 server id 1  end_log_pos 144470 CRC32 0x950534fb 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='640ba237-b643-4463-ba36-d3a3ef06ef5b'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='like'
###   @5='testaccount liked your post'
###   @6='testt'
###   @7='post'
###   @8='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @9=1
###   @10=1794366306
# at 144470
#261111 10:18:22 server id 1  end_log_pos 144501 CRC32 0x1ddfbbb6 	Xid = 13479
COMMIT/*!*/;
# at 144501
#261111 10:18:24 server id 1  end_log_pos 144580 CRC32 0xde9359fc 	Anonymous_GTID	last_committed=275	sequence_number=276	rbr_only=yes	original_committed_timestamp=1794367104366545	immediate_commit_timestamp=1794367104366545	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367104366545 (2026-11-11 10:18:24.366545 SE Asia Standard Time)
# immediate_commit_timestamp=1794367104366545 (2026-11-11 10:18:24.366545 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367104366545*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 144580
#261111 10:18:24 server id 1  end_log_pos 144669 CRC32 0x6749424d 	Query	thread_id=1207	exec_time=0	error_code=0
SET TIMESTAMP=1794367104/*!*/;
BEGIN
/*!*/;
# at 144669
#261111 10:18:24 server id 1  end_log_pos 144749 CRC32 0xa33ad497 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 144749
#261111 10:18:24 server id 1  end_log_pos 144900 CRC32 0x97799581 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='2a28cd62-764d-4ffc-8805-f91ba79f255c'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794367104
# at 144900
#261111 10:18:24 server id 1  end_log_pos 144931 CRC32 0x298d277e 	Xid = 13499
COMMIT/*!*/;
# at 144931
#261111 10:18:24 server id 1  end_log_pos 145010 CRC32 0xfab3218e 	Anonymous_GTID	last_committed=276	sequence_number=277	rbr_only=yes	original_committed_timestamp=1794367104374192	immediate_commit_timestamp=1794367104374192	transaction_length=538
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367104374192 (2026-11-11 10:18:24.374192 SE Asia Standard Time)
# immediate_commit_timestamp=1794367104374192 (2026-11-11 10:18:24.374192 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367104374192*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 145010
#261111 10:18:24 server id 1  end_log_pos 145099 CRC32 0x3b2244ce 	Query	thread_id=1207	exec_time=0	error_code=0
SET TIMESTAMP=1794367104/*!*/;
BEGIN
/*!*/;
# at 145099
#261111 10:18:24 server id 1  end_log_pos 145201 CRC32 0xe0a4e305 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 145201
#261111 10:18:24 server id 1  end_log_pos 145438 CRC32 0x40fdf86b 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='43856efa-0ea1-4876-aa91-897dbd421be8'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='like'
###   @5='testaccount liked your post'
###   @6='testt'
###   @7='post'
###   @8='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @9=0
###   @10=1794367104
# at 145438
#261111 10:18:24 server id 1  end_log_pos 145469 CRC32 0x85bdc6fd 	Xid = 13511
COMMIT/*!*/;
# at 145469
#261111 10:18:34 server id 1  end_log_pos 145548 CRC32 0xd9af6c23 	Anonymous_GTID	last_committed=277	sequence_number=278	rbr_only=yes	original_committed_timestamp=1794367114402539	immediate_commit_timestamp=1794367114402539	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367114402539 (2026-11-11 10:18:34.402539 SE Asia Standard Time)
# immediate_commit_timestamp=1794367114402539 (2026-11-11 10:18:34.402539 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367114402539*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 145548
#261111 10:18:34 server id 1  end_log_pos 145637 CRC32 0xba6a722d 	Query	thread_id=1216	exec_time=0	error_code=0
SET TIMESTAMP=1794367114/*!*/;
BEGIN
/*!*/;
# at 145637
#261111 10:18:34 server id 1  end_log_pos 145717 CRC32 0x0666ada0 	Table_map: `db_stack_underflow`.`like_posts` mapped to number 175
# at 145717
#261111 10:18:34 server id 1  end_log_pos 145868 CRC32 0x305b3166 	Write_rows: table id 175 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`like_posts`
### SET
###   @1='1acf6f82-c5ce-4678-9894-b59c438bac3d'
###   @2='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794367114
# at 145868
#261111 10:18:34 server id 1  end_log_pos 145899 CRC32 0x579d9d75 	Xid = 13625
COMMIT/*!*/;
# at 145899
#261111 10:18:34 server id 1  end_log_pos 145978 CRC32 0xa9bde56f 	Anonymous_GTID	last_committed=278	sequence_number=279	rbr_only=yes	original_committed_timestamp=1794367114407831	immediate_commit_timestamp=1794367114407831	transaction_length=538
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367114407831 (2026-11-11 10:18:34.407831 SE Asia Standard Time)
# immediate_commit_timestamp=1794367114407831 (2026-11-11 10:18:34.407831 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367114407831*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 145978
#261111 10:18:34 server id 1  end_log_pos 146067 CRC32 0x4a637eef 	Query	thread_id=1216	exec_time=0	error_code=0
SET TIMESTAMP=1794367114/*!*/;
BEGIN
/*!*/;
# at 146067
#261111 10:18:34 server id 1  end_log_pos 146169 CRC32 0x9040db54 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 146169
#261111 10:18:34 server id 1  end_log_pos 146406 CRC32 0xd54d9765 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='6cb5bee0-f733-4dde-a70d-49c31800aa29'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4='like'
###   @5='testaccount liked your post'
###   @6='dwdwd'
###   @7='post'
###   @8='44dfa28b-f0ef-47fa-8ad9-c111d8e8a33a'
###   @9=0
###   @10=1794367114
# at 146406
#261111 10:18:34 server id 1  end_log_pos 146437 CRC32 0x75789ff2 	Xid = 13637
COMMIT/*!*/;
# at 146437
#261111 10:20:21 server id 1  end_log_pos 146516 CRC32 0x16c86614 	Anonymous_GTID	last_committed=279	sequence_number=280	rbr_only=yes	original_committed_timestamp=1794367221181381	immediate_commit_timestamp=1794367221181381	transaction_length=430
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367221181381 (2026-11-11 10:20:21.181381 SE Asia Standard Time)
# immediate_commit_timestamp=1794367221181381 (2026-11-11 10:20:21.181381 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367221181381*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 146516
#261111 10:20:21 server id 1  end_log_pos 146605 CRC32 0xe8a0ca46 	Query	thread_id=1258	exec_time=0	error_code=0
SET TIMESTAMP=1794367221/*!*/;
BEGIN
/*!*/;
# at 146605
#261111 10:20:21 server id 1  end_log_pos 146685 CRC32 0x1fc49c53 	Table_map: `db_stack_underflow`.`post_views` mapped to number 184
# at 146685
#261111 10:20:21 server id 1  end_log_pos 146836 CRC32 0x3b40d8d4 	Write_rows: table id 184 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`post_views`
### SET
###   @1='d3a7c345-dd7e-11f1-a971-00155d5ec5f8'
###   @2='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794367221
# at 146836
#261111 10:20:21 server id 1  end_log_pos 146867 CRC32 0x32fecdb5 	Xid = 14126
COMMIT/*!*/;
# at 146867
#261111 10:20:21 server id 1  end_log_pos 146946 CRC32 0x88579c39 	Anonymous_GTID	last_committed=280	sequence_number=281	rbr_only=yes	original_committed_timestamp=1794367221191552	immediate_commit_timestamp=1794367221191552	transaction_length=563
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367221191552 (2026-11-11 10:20:21.191552 SE Asia Standard Time)
# immediate_commit_timestamp=1794367221191552 (2026-11-11 10:20:21.191552 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367221191552*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 146946
#261111 10:20:21 server id 1  end_log_pos 147046 CRC32 0x22e3188c 	Query	thread_id=1258	exec_time=0	error_code=0
SET TIMESTAMP=1794367221/*!*/;
BEGIN
/*!*/;
# at 147046
#261111 10:20:21 server id 1  end_log_pos 147145 CRC32 0x289dc099 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 147145
#261111 10:20:21 server id 1  end_log_pos 147399 CRC32 0x7cf7e201 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='testt'
###   @4='testtt img'
###   @5=2
###   @6=NULL
###   @7=1
###   @8=1794353811
###   @9=1794353818
###   @10=NULL
### SET
###   @1='ed8d20f0-c811-4930-9c85-9ac48921f00a'
###   @2='8dcc14f6-2668-471a-92cf-cb7d547dfb7a'
###   @3='testt'
###   @4='testtt img'
###   @5=2
###   @6=NULL
###   @7=2
###   @8=1794353811
###   @9=1794367221
###   @10=NULL
# at 147399
#261111 10:20:21 server id 1  end_log_pos 147430 CRC32 0x5491fe89 	Xid = 14129
COMMIT/*!*/;
# at 147430
#261111 10:25:39 server id 1  end_log_pos 147509 CRC32 0x84454eab 	Anonymous_GTID	last_committed=281	sequence_number=282	rbr_only=no	original_committed_timestamp=1794367539354069	immediate_commit_timestamp=1794367539354069	transaction_length=930
# original_commit_timestamp=1794367539354069 (2026-11-11 10:25:39.354069 SE Asia Standard Time)
# immediate_commit_timestamp=1794367539354069 (2026-11-11 10:25:39.354069 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367539354069*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 147509
#261111 10:25:39 server id 1  end_log_pos 148360 CRC32 0xe47bcc61 	Query	thread_id=1275	exec_time=0	error_code=0	Xid = 14333
SET TIMESTAMP=1794367539/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
SET @@session.explicit_defaults_for_timestamp=1/*!*/;
/*!80013 SET @@session.sql_require_primary_key=0*//*!*/;
CREATE TABLE IF NOT EXISTS comment_likes (
    id VARCHAR(36) NOT NULL DEFAULT (UUID()),
    comment_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    UNIQUE KEY uq_user_comment_like (user_id, comment_id),
    KEY idx_comment_likes_comment_id (comment_id),
    KEY idx_comment_likes_user_id (user_id),

    CONSTRAINT fk_comment_likes_comment
        FOREIGN KEY (comment_id) REFERENCES comments (id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_comment_likes_user
        FOREIGN KEY (user_id) REFERENCES users (id)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
/*!*/;
# at 148360
#261111 10:26:26 server id 1  end_log_pos 148439 CRC32 0x386735e8 	Anonymous_GTID	last_committed=282	sequence_number=283	rbr_only=yes	original_committed_timestamp=1794367586013646	immediate_commit_timestamp=1794367586013646	transaction_length=472
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367586013646 (2026-11-11 10:26:26.013646 SE Asia Standard Time)
# immediate_commit_timestamp=1794367586013646 (2026-11-11 10:26:26.013646 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367586013646*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 148439
#261111 10:26:26 server id 1  end_log_pos 148530 CRC32 0x1fec060e 	Query	thread_id=1280	exec_time=0	error_code=0
SET TIMESTAMP=1794367586/*!*/;
/*!\C utf8mb4 *//*!*/;
SET @@session.character_set_client=224,@@session.collation_connection=224,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 148530
#261111 10:26:26 server id 1  end_log_pos 148629 CRC32 0xf15c432f 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 148629
#261111 10:26:26 server id 1  end_log_pos 148801 CRC32 0x34b0b48b 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='7dceae3e-0b74-4a7d-8f20-4e7bb2ee189b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CL mwbk4nzz'
###   @4='comment-like probe post mwbk4nzz'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794367586
###   @9=1794367586
###   @10=NULL
# at 148801
#261111 10:26:26 server id 1  end_log_pos 148832 CRC32 0xf797fda5 	Xid = 14358
COMMIT/*!*/;
# at 148832
#261111 10:26:27 server id 1  end_log_pos 148911 CRC32 0x54004828 	Anonymous_GTID	last_committed=283	sequence_number=284	rbr_only=yes	original_committed_timestamp=1794367587099896	immediate_commit_timestamp=1794367587099896	transaction_length=469
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367587099896 (2026-11-11 10:26:27.099896 SE Asia Standard Time)
# immediate_commit_timestamp=1794367587099896 (2026-11-11 10:26:27.099896 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367587099896*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 148911
#261111 10:26:27 server id 1  end_log_pos 149002 CRC32 0x9e956150 	Query	thread_id=1281	exec_time=0	error_code=0
SET TIMESTAMP=1794367587/*!*/;
BEGIN
/*!*/;
# at 149002
#261111 10:26:27 server id 1  end_log_pos 149086 CRC32 0x18263abb 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 149086
#261111 10:26:27 server id 1  end_log_pos 149270 CRC32 0x215e99ab 	Write_rows: table id 190 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='906a0c64-1f4d-489e-ba2b-9cc1784106ad'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='7dceae3e-0b74-4a7d-8f20-4e7bb2ee189b'
###   @4='comment-like probe mwbk4nzz'
###   @5=1794367587
###   @6=1794367587
###   @7=NULL
# at 149270
#261111 10:26:27 server id 1  end_log_pos 149301 CRC32 0xcaa8b710 	Xid = 14376
COMMIT/*!*/;
# at 149301
#261111 10:26:27 server id 1  end_log_pos 149380 CRC32 0xb0267afd 	Anonymous_GTID	last_committed=284	sequence_number=285	rbr_only=yes	original_committed_timestamp=1794367587103532	immediate_commit_timestamp=1794367587103532	transaction_length=566
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367587103532 (2026-11-11 10:26:27.103532 SE Asia Standard Time)
# immediate_commit_timestamp=1794367587103532 (2026-11-11 10:26:27.103532 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367587103532*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 149380
#261111 10:26:27 server id 1  end_log_pos 149469 CRC32 0x4c76e18d 	Query	thread_id=1281	exec_time=0	error_code=0
SET TIMESTAMP=1794367587/*!*/;
BEGIN
/*!*/;
# at 149469
#261111 10:26:27 server id 1  end_log_pos 149571 CRC32 0xce64619b 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 149571
#261111 10:26:27 server id 1  end_log_pos 149836 CRC32 0xc3e17079 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='c36ae9e6-ea47-46fc-abf8-c1158075d477'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment-like probe mwbk4nzz'
###   @7='comment'
###   @8='906a0c64-1f4d-489e-ba2b-9cc1784106ad'
###   @9=0
###   @10=1794367587
# at 149836
#261111 10:26:27 server id 1  end_log_pos 149867 CRC32 0xbf2a0fbd 	Xid = 14385
COMMIT/*!*/;
# at 149867
#261111 10:26:29 server id 1  end_log_pos 149946 CRC32 0x543cffce 	Anonymous_GTID	last_committed=285	sequence_number=286	rbr_only=yes	original_committed_timestamp=1794367589268268	immediate_commit_timestamp=1794367589268268	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367589268268 (2026-11-11 10:26:29.268268 SE Asia Standard Time)
# immediate_commit_timestamp=1794367589268268 (2026-11-11 10:26:29.268268 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367589268268*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 149946
#261111 10:26:29 server id 1  end_log_pos 150035 CRC32 0xfca0c329 	Query	thread_id=1283	exec_time=0	error_code=0
SET TIMESTAMP=1794367589/*!*/;
BEGIN
/*!*/;
# at 150035
#261111 10:26:29 server id 1  end_log_pos 150118 CRC32 0x0dd84f5f 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 150118
#261111 10:26:29 server id 1  end_log_pos 150269 CRC32 0x24f6266e 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='f357c25d-2a72-40e7-91f4-14ffd9bf0114'
###   @2='906a0c64-1f4d-489e-ba2b-9cc1784106ad'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794367589
# at 150269
#261111 10:26:29 server id 1  end_log_pos 150300 CRC32 0x7e435972 	Xid = 14419
COMMIT/*!*/;
# at 150300
#261111 10:26:33 server id 1  end_log_pos 150379 CRC32 0xf7c34ea2 	Anonymous_GTID	last_committed=286	sequence_number=287	rbr_only=yes	original_committed_timestamp=1794367593660326	immediate_commit_timestamp=1794367593660326	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367593660326 (2026-11-11 10:26:33.660326 SE Asia Standard Time)
# immediate_commit_timestamp=1794367593660326 (2026-11-11 10:26:33.660326 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367593660326*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 150379
#261111 10:26:33 server id 1  end_log_pos 150468 CRC32 0xef1c099e 	Query	thread_id=1287	exec_time=0	error_code=0
SET TIMESTAMP=1794367593/*!*/;
BEGIN
/*!*/;
# at 150468
#261111 10:26:33 server id 1  end_log_pos 150551 CRC32 0x352530db 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 150551
#261111 10:26:33 server id 1  end_log_pos 150702 CRC32 0x8d2a3fdc 	Delete_rows: table id 188 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`comment_likes`
### WHERE
###   @1='f357c25d-2a72-40e7-91f4-14ffd9bf0114'
###   @2='906a0c64-1f4d-489e-ba2b-9cc1784106ad'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794367589
# at 150702
#261111 10:26:33 server id 1  end_log_pos 150733 CRC32 0xf1325972 	Xid = 14457
COMMIT/*!*/;
# at 150733
#261111 10:26:37 server id 1  end_log_pos 150812 CRC32 0x0752536c 	Anonymous_GTID	last_committed=287	sequence_number=288	rbr_only=yes	original_committed_timestamp=1794367597334172	immediate_commit_timestamp=1794367597334172	transaction_length=640
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367597334172 (2026-11-11 10:26:37.334172 SE Asia Standard Time)
# immediate_commit_timestamp=1794367597334172 (2026-11-11 10:26:37.334172 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367597334172*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 150812
#261111 10:26:37 server id 1  end_log_pos 150920 CRC32 0xc7d367fb 	Query	thread_id=1290	exec_time=0	error_code=0
SET TIMESTAMP=1794367597/*!*/;
BEGIN
/*!*/;
# at 150920
#261111 10:26:37 server id 1  end_log_pos 151004 CRC32 0x4191a429 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 151004
#261111 10:26:37 server id 1  end_log_pos 151342 CRC32 0x9cd7b840 	Update_rows: table id 190 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='906a0c64-1f4d-489e-ba2b-9cc1784106ad'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='7dceae3e-0b74-4a7d-8f20-4e7bb2ee189b'
###   @4='comment-like probe mwbk4nzz'
###   @5=1794367587
###   @6=1794367587
###   @7=NULL
### SET
###   @1='906a0c64-1f4d-489e-ba2b-9cc1784106ad'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='7dceae3e-0b74-4a7d-8f20-4e7bb2ee189b'
###   @4='comment-like probe mwbk4nzz'
###   @5=1794367587
###   @6=1794367597
###   @7=1794367597
# at 151342
#261111 10:26:37 server id 1  end_log_pos 151373 CRC32 0xb61f81ab 	Xid = 14484
COMMIT/*!*/;
# at 151373
#261111 10:26:37 server id 1  end_log_pos 151452 CRC32 0x4c8a603c 	Anonymous_GTID	last_committed=288	sequence_number=289	rbr_only=yes	original_committed_timestamp=1794367597337086	immediate_commit_timestamp=1794367597337086	transaction_length=566
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367597337086 (2026-11-11 10:26:37.337086 SE Asia Standard Time)
# immediate_commit_timestamp=1794367597337086 (2026-11-11 10:26:37.337086 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367597337086*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 151452
#261111 10:26:37 server id 1  end_log_pos 151541 CRC32 0xdda90726 	Query	thread_id=1290	exec_time=0	error_code=0
SET TIMESTAMP=1794367597/*!*/;
BEGIN
/*!*/;
# at 151541
#261111 10:26:37 server id 1  end_log_pos 151643 CRC32 0x72b68186 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 151643
#261111 10:26:37 server id 1  end_log_pos 151908 CRC32 0x65a6ff54 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='c36ae9e6-ea47-46fc-abf8-c1158075d477'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment-like probe mwbk4nzz'
###   @7='comment'
###   @8='906a0c64-1f4d-489e-ba2b-9cc1784106ad'
###   @9=0
###   @10=1794367587
# at 151908
#261111 10:26:37 server id 1  end_log_pos 151939 CRC32 0x7f2061b1 	Xid = 14487
COMMIT/*!*/;
# at 151939
#261111 10:26:38 server id 1  end_log_pos 152018 CRC32 0xf0b7e3a3 	Anonymous_GTID	last_committed=289	sequence_number=290	rbr_only=yes	original_committed_timestamp=1794367598144858	immediate_commit_timestamp=1794367598144858	transaction_length=631
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367598144858 (2026-11-11 10:26:38.144858 SE Asia Standard Time)
# immediate_commit_timestamp=1794367598144858 (2026-11-11 10:26:38.144858 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367598144858*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 152018
#261111 10:26:38 server id 1  end_log_pos 152126 CRC32 0xfc897d0b 	Query	thread_id=1291	exec_time=0	error_code=0
SET TIMESTAMP=1794367598/*!*/;
BEGIN
/*!*/;
# at 152126
#261111 10:26:38 server id 1  end_log_pos 152225 CRC32 0x18611b19 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 152225
#261111 10:26:38 server id 1  end_log_pos 152539 CRC32 0x1d724407 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='7dceae3e-0b74-4a7d-8f20-4e7bb2ee189b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CL mwbk4nzz'
###   @4='comment-like probe post mwbk4nzz'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794367586
###   @9=1794367586
###   @10=NULL
### SET
###   @1='7dceae3e-0b74-4a7d-8f20-4e7bb2ee189b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CL mwbk4nzz'
###   @4='comment-like probe post mwbk4nzz'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794367586
###   @9=1794367598
###   @10=1794367598
# at 152539
#261111 10:26:38 server id 1  end_log_pos 152570 CRC32 0xb43cf4ed 	Xid = 14504
COMMIT/*!*/;
# at 152570
#261111 10:29:49 server id 1  end_log_pos 152649 CRC32 0x5bd0bd13 	Anonymous_GTID	last_committed=290	sequence_number=291	rbr_only=yes	original_committed_timestamp=1794367789034384	immediate_commit_timestamp=1794367789034384	transaction_length=471
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367789034384 (2026-11-11 10:29:49.034384 SE Asia Standard Time)
# immediate_commit_timestamp=1794367789034384 (2026-11-11 10:29:49.034384 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367789034384*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 152649
#261111 10:29:49 server id 1  end_log_pos 152740 CRC32 0xfe93d695 	Query	thread_id=1315	exec_time=0	error_code=0
SET TIMESTAMP=1794367789/*!*/;
BEGIN
/*!*/;
# at 152740
#261111 10:29:49 server id 1  end_log_pos 152839 CRC32 0xb9fa5d4b 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 152839
#261111 10:29:49 server id 1  end_log_pos 153010 CRC32 0x56542446 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='006c83df-f81f-49c6-9286-13f1fc96afc0'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='AL mwbk7m0j'
###   @4='Avatar+like probe post mwbk7m0j'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794367789
###   @9=1794367789
###   @10=NULL
# at 153010
#261111 10:29:49 server id 1  end_log_pos 153041 CRC32 0x00b74a77 	Xid = 14766
COMMIT/*!*/;
# at 153041
#261111 10:29:50 server id 1  end_log_pos 153120 CRC32 0x8290e852 	Anonymous_GTID	last_committed=291	sequence_number=292	rbr_only=yes	original_committed_timestamp=1794367790580457	immediate_commit_timestamp=1794367790580457	transaction_length=476
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367790580457 (2026-11-11 10:29:50.580457 SE Asia Standard Time)
# immediate_commit_timestamp=1794367790580457 (2026-11-11 10:29:50.580457 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367790580457*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 153120
#261111 10:29:50 server id 1  end_log_pos 153211 CRC32 0x8dd1c6b8 	Query	thread_id=1316	exec_time=0	error_code=0
SET TIMESTAMP=1794367790/*!*/;
BEGIN
/*!*/;
# at 153211
#261111 10:29:50 server id 1  end_log_pos 153295 CRC32 0x02ea740b 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 153295
#261111 10:29:50 server id 1  end_log_pos 153486 CRC32 0xf22e9363 	Write_rows: table id 190 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='e820ed47-7c19-4ea7-8271-9792144ea1fa'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='006c83df-f81f-49c6-9286-13f1fc96afc0'
###   @4='Avatar+like probe comment mwbk7m0j'
###   @5=1794367790
###   @6=1794367790
###   @7=NULL
# at 153486
#261111 10:29:50 server id 1  end_log_pos 153517 CRC32 0xd684421e 	Xid = 14784
COMMIT/*!*/;
# at 153517
#261111 10:29:50 server id 1  end_log_pos 153596 CRC32 0x46759975 	Anonymous_GTID	last_committed=292	sequence_number=293	rbr_only=yes	original_committed_timestamp=1794367790586159	immediate_commit_timestamp=1794367790586159	transaction_length=573
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367790586159 (2026-11-11 10:29:50.586159 SE Asia Standard Time)
# immediate_commit_timestamp=1794367790586159 (2026-11-11 10:29:50.586159 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367790586159*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 153596
#261111 10:29:50 server id 1  end_log_pos 153685 CRC32 0x03fdfcc5 	Query	thread_id=1316	exec_time=0	error_code=0
SET TIMESTAMP=1794367790/*!*/;
BEGIN
/*!*/;
# at 153685
#261111 10:29:50 server id 1  end_log_pos 153787 CRC32 0x886550a4 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 153787
#261111 10:29:50 server id 1  end_log_pos 154059 CRC32 0x6c4aa456 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='9bebd5d4-11fd-40d6-b76c-baa47960a8dd'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Avatar+like probe comment mwbk7m0j'
###   @7='comment'
###   @8='e820ed47-7c19-4ea7-8271-9792144ea1fa'
###   @9=0
###   @10=1794367790
# at 154059
#261111 10:29:50 server id 1  end_log_pos 154090 CRC32 0x175908b4 	Xid = 14793
COMMIT/*!*/;
# at 154090
#261111 10:29:51 server id 1  end_log_pos 154169 CRC32 0xc75a6c96 	Anonymous_GTID	last_committed=293	sequence_number=294	rbr_only=yes	original_committed_timestamp=1794367791851971	immediate_commit_timestamp=1794367791851971	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367791851971 (2026-11-11 10:29:51.851971 SE Asia Standard Time)
# immediate_commit_timestamp=1794367791851971 (2026-11-11 10:29:51.851971 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367791851971*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 154169
#261111 10:29:51 server id 1  end_log_pos 154258 CRC32 0x89d7186a 	Query	thread_id=1317	exec_time=0	error_code=0
SET TIMESTAMP=1794367791/*!*/;
BEGIN
/*!*/;
# at 154258
#261111 10:29:51 server id 1  end_log_pos 154341 CRC32 0xe5b25ef5 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 154341
#261111 10:29:51 server id 1  end_log_pos 154492 CRC32 0x8220a3b5 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='791c1952-c74c-4f3c-91d7-b4dd8cab6bd0'
###   @2='e820ed47-7c19-4ea7-8271-9792144ea1fa'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794367791
# at 154492
#261111 10:29:51 server id 1  end_log_pos 154523 CRC32 0x88d08df0 	Xid = 14816
COMMIT/*!*/;
# at 154523
#261111 10:29:54 server id 1  end_log_pos 154602 CRC32 0xeafc5727 	Anonymous_GTID	last_committed=294	sequence_number=295	rbr_only=yes	original_committed_timestamp=1794367794023863	immediate_commit_timestamp=1794367794023863	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367794023863 (2026-11-11 10:29:54.023863 SE Asia Standard Time)
# immediate_commit_timestamp=1794367794023863 (2026-11-11 10:29:54.023863 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367794023863*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 154602
#261111 10:29:54 server id 1  end_log_pos 154691 CRC32 0x7b27fec9 	Query	thread_id=1320	exec_time=0	error_code=0
SET TIMESTAMP=1794367794/*!*/;
BEGIN
/*!*/;
# at 154691
#261111 10:29:54 server id 1  end_log_pos 154774 CRC32 0x61d46c88 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 154774
#261111 10:29:54 server id 1  end_log_pos 154925 CRC32 0xecf08f46 	Delete_rows: table id 188 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`comment_likes`
### WHERE
###   @1='791c1952-c74c-4f3c-91d7-b4dd8cab6bd0'
###   @2='e820ed47-7c19-4ea7-8271-9792144ea1fa'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794367791
# at 154925
#261111 10:29:54 server id 1  end_log_pos 154956 CRC32 0x0429ee2b 	Xid = 14849
COMMIT/*!*/;
# at 154956
#261111 10:29:55 server id 1  end_log_pos 155035 CRC32 0x89833a89 	Anonymous_GTID	last_committed=295	sequence_number=296	rbr_only=yes	original_committed_timestamp=1794367795397544	immediate_commit_timestamp=1794367795397544	transaction_length=654
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367795397544 (2026-11-11 10:29:55.397544 SE Asia Standard Time)
# immediate_commit_timestamp=1794367795397544 (2026-11-11 10:29:55.397544 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367795397544*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 155035
#261111 10:29:55 server id 1  end_log_pos 155143 CRC32 0x75d5a4f1 	Query	thread_id=1321	exec_time=0	error_code=0
SET TIMESTAMP=1794367795/*!*/;
BEGIN
/*!*/;
# at 155143
#261111 10:29:55 server id 1  end_log_pos 155227 CRC32 0x9c420f09 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 155227
#261111 10:29:55 server id 1  end_log_pos 155579 CRC32 0x5d1694bd 	Update_rows: table id 190 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='e820ed47-7c19-4ea7-8271-9792144ea1fa'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='006c83df-f81f-49c6-9286-13f1fc96afc0'
###   @4='Avatar+like probe comment mwbk7m0j'
###   @5=1794367790
###   @6=1794367790
###   @7=NULL
### SET
###   @1='e820ed47-7c19-4ea7-8271-9792144ea1fa'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='006c83df-f81f-49c6-9286-13f1fc96afc0'
###   @4='Avatar+like probe comment mwbk7m0j'
###   @5=1794367790
###   @6=1794367795
###   @7=1794367795
# at 155579
#261111 10:29:55 server id 1  end_log_pos 155610 CRC32 0x8cffcdc8 	Xid = 14860
COMMIT/*!*/;
# at 155610
#261111 10:29:55 server id 1  end_log_pos 155689 CRC32 0x624f1ea1 	Anonymous_GTID	last_committed=296	sequence_number=297	rbr_only=yes	original_committed_timestamp=1794367795400391	immediate_commit_timestamp=1794367795400391	transaction_length=573
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367795400391 (2026-11-11 10:29:55.400391 SE Asia Standard Time)
# immediate_commit_timestamp=1794367795400391 (2026-11-11 10:29:55.400391 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367795400391*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 155689
#261111 10:29:55 server id 1  end_log_pos 155778 CRC32 0xfdc1ad75 	Query	thread_id=1321	exec_time=0	error_code=0
SET TIMESTAMP=1794367795/*!*/;
BEGIN
/*!*/;
# at 155778
#261111 10:29:55 server id 1  end_log_pos 155880 CRC32 0xc7d6d652 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 155880
#261111 10:29:55 server id 1  end_log_pos 156152 CRC32 0x067fc8bc 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='9bebd5d4-11fd-40d6-b76c-baa47960a8dd'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Avatar+like probe comment mwbk7m0j'
###   @7='comment'
###   @8='e820ed47-7c19-4ea7-8271-9792144ea1fa'
###   @9=0
###   @10=1794367790
# at 156152
#261111 10:29:55 server id 1  end_log_pos 156183 CRC32 0x37152f32 	Xid = 14863
COMMIT/*!*/;
# at 156183
#261111 10:29:56 server id 1  end_log_pos 156262 CRC32 0x5f723be6 	Anonymous_GTID	last_committed=297	sequence_number=298	rbr_only=yes	original_committed_timestamp=1794367796634889	immediate_commit_timestamp=1794367796634889	transaction_length=629
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794367796634889 (2026-11-11 10:29:56.634889 SE Asia Standard Time)
# immediate_commit_timestamp=1794367796634889 (2026-11-11 10:29:56.634889 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794367796634889*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 156262
#261111 10:29:56 server id 1  end_log_pos 156370 CRC32 0x1ddd67d1 	Query	thread_id=1322	exec_time=0	error_code=0
SET TIMESTAMP=1794367796/*!*/;
BEGIN
/*!*/;
# at 156370
#261111 10:29:56 server id 1  end_log_pos 156469 CRC32 0xab4c1c12 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 156469
#261111 10:29:56 server id 1  end_log_pos 156781 CRC32 0x05ce1bda 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='006c83df-f81f-49c6-9286-13f1fc96afc0'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='AL mwbk7m0j'
###   @4='Avatar+like probe post mwbk7m0j'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794367789
###   @9=1794367789
###   @10=NULL
### SET
###   @1='006c83df-f81f-49c6-9286-13f1fc96afc0'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='AL mwbk7m0j'
###   @4='Avatar+like probe post mwbk7m0j'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794367789
###   @9=1794367796
###   @10=1794367796
# at 156781
#261111 10:29:56 server id 1  end_log_pos 156812 CRC32 0xcf8a2ef0 	Xid = 14880
COMMIT/*!*/;
# at 156812
#261111 10:49:48 server id 1  end_log_pos 156891 CRC32 0x31dfba31 	Anonymous_GTID	last_committed=298	sequence_number=299	rbr_only=yes	original_committed_timestamp=1794368988720223	immediate_commit_timestamp=1794368988720223	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794368988720223 (2026-11-11 10:49:48.720223 SE Asia Standard Time)
# immediate_commit_timestamp=1794368988720223 (2026-11-11 10:49:48.720223 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794368988720223*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 156891
#261111 10:49:48 server id 1  end_log_pos 156980 CRC32 0xd79c5019 	Query	thread_id=1348	exec_time=0	error_code=0
SET TIMESTAMP=1794368988/*!*/;
BEGIN
/*!*/;
# at 156980
#261111 10:49:48 server id 1  end_log_pos 157063 CRC32 0x97584c3b 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 157063
#261111 10:49:48 server id 1  end_log_pos 157214 CRC32 0x90d05a5b 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='c73646a1-698d-4b48-8b3f-67794c8df708'
###   @2='1d1a5701-a1cf-449f-b7c1-6ac4cec916a3'
###   @3='a348b21a-de6d-415d-b280-6baafa552080'
###   @4=1794368988
# at 157214
#261111 10:49:48 server id 1  end_log_pos 157245 CRC32 0xe2b3ee69 	Xid = 15209
COMMIT/*!*/;
# at 157245
#261111 10:53:46 server id 1  end_log_pos 157324 CRC32 0xc92d6dc9 	Anonymous_GTID	last_committed=299	sequence_number=300	rbr_only=yes	original_committed_timestamp=1794369226215917	immediate_commit_timestamp=1794369226215917	transaction_length=468
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369226215917 (2026-11-11 10:53:46.215917 SE Asia Standard Time)
# immediate_commit_timestamp=1794369226215917 (2026-11-11 10:53:46.215917 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369226215917*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 157324
#261111 10:53:46 server id 1  end_log_pos 157415 CRC32 0xcdd35bc7 	Query	thread_id=1395	exec_time=0	error_code=0
SET TIMESTAMP=1794369226/*!*/;
BEGIN
/*!*/;
# at 157415
#261111 10:53:46 server id 1  end_log_pos 157514 CRC32 0x49517c12 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 157514
#261111 10:53:46 server id 1  end_log_pos 157682 CRC32 0x1cb30396 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='5d15ffe1-c49f-48cb-837e-a60c063ff030'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Stats mwbl3ter'
###   @4='Stats probe post mwbl3ter'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369226
###   @9=1794369226
###   @10=NULL
# at 157682
#261111 10:53:46 server id 1  end_log_pos 157713 CRC32 0xa77a0118 	Xid = 15733
COMMIT/*!*/;
# at 157713
#261111 10:53:47 server id 1  end_log_pos 157792 CRC32 0x6fab0126 	Anonymous_GTID	last_committed=300	sequence_number=301	rbr_only=yes	original_committed_timestamp=1794369227305454	immediate_commit_timestamp=1794369227305454	transaction_length=475
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369227305454 (2026-11-11 10:53:47.305454 SE Asia Standard Time)
# immediate_commit_timestamp=1794369227305454 (2026-11-11 10:53:47.305454 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369227305454*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 157792
#261111 10:53:47 server id 1  end_log_pos 157883 CRC32 0x0d28bb26 	Query	thread_id=1396	exec_time=0	error_code=0
SET TIMESTAMP=1794369227/*!*/;
BEGIN
/*!*/;
# at 157883
#261111 10:53:47 server id 1  end_log_pos 157967 CRC32 0x521f73b7 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 157967
#261111 10:53:47 server id 1  end_log_pos 158157 CRC32 0x78114e21 	Write_rows: table id 190 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='5d15ffe1-c49f-48cb-837e-a60c063ff030'
###   @4='Stats probe comment text mwbl3ter'
###   @5=1794369227
###   @6=1794369227
###   @7=NULL
# at 158157
#261111 10:53:47 server id 1  end_log_pos 158188 CRC32 0x77c8fc17 	Xid = 15751
COMMIT/*!*/;
# at 158188
#261111 10:53:47 server id 1  end_log_pos 158267 CRC32 0x83c2bb7b 	Anonymous_GTID	last_committed=301	sequence_number=302	rbr_only=yes	original_committed_timestamp=1794369227309980	immediate_commit_timestamp=1794369227309980	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369227309980 (2026-11-11 10:53:47.309980 SE Asia Standard Time)
# immediate_commit_timestamp=1794369227309980 (2026-11-11 10:53:47.309980 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369227309980*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 158267
#261111 10:53:47 server id 1  end_log_pos 158356 CRC32 0x07db0cb2 	Query	thread_id=1396	exec_time=0	error_code=0
SET TIMESTAMP=1794369227/*!*/;
BEGIN
/*!*/;
# at 158356
#261111 10:53:47 server id 1  end_log_pos 158458 CRC32 0x8111964a 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 158458
#261111 10:53:47 server id 1  end_log_pos 158729 CRC32 0xd8359098 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='b1798772-0808-464d-be35-f19625dadeab'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Stats probe comment text mwbl3ter'
###   @7='comment'
###   @8='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @9=0
###   @10=1794369227
# at 158729
#261111 10:53:47 server id 1  end_log_pos 158760 CRC32 0xc7ffe03e 	Xid = 15760
COMMIT/*!*/;
# at 158760
#261111 10:53:48 server id 1  end_log_pos 158839 CRC32 0x7c785ded 	Anonymous_GTID	last_committed=302	sequence_number=303	rbr_only=yes	original_committed_timestamp=1794369228357805	immediate_commit_timestamp=1794369228357805	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369228357805 (2026-11-11 10:53:48.357805 SE Asia Standard Time)
# immediate_commit_timestamp=1794369228357805 (2026-11-11 10:53:48.357805 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369228357805*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 158839
#261111 10:53:48 server id 1  end_log_pos 158928 CRC32 0x2e8049b0 	Query	thread_id=1397	exec_time=0	error_code=0
SET TIMESTAMP=1794369228/*!*/;
BEGIN
/*!*/;
# at 158928
#261111 10:53:48 server id 1  end_log_pos 159011 CRC32 0xc5d28197 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 159011
#261111 10:53:48 server id 1  end_log_pos 159162 CRC32 0x54f2869c 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='5e795037-591e-4865-9b6d-d34979ae0a86'
###   @2='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794369228
# at 159162
#261111 10:53:48 server id 1  end_log_pos 159193 CRC32 0xb3a79888 	Xid = 15783
COMMIT/*!*/;
# at 159193
#261111 10:53:48 server id 1  end_log_pos 159272 CRC32 0xeb9300ca 	Anonymous_GTID	last_committed=303	sequence_number=304	rbr_only=yes	original_committed_timestamp=1794369228360578	immediate_commit_timestamp=1794369228360578	transaction_length=575
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369228360578 (2026-11-11 10:53:48.360578 SE Asia Standard Time)
# immediate_commit_timestamp=1794369228360578 (2026-11-11 10:53:48.360578 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369228360578*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 159272
#261111 10:53:48 server id 1  end_log_pos 159361 CRC32 0x391cc8c1 	Query	thread_id=1397	exec_time=0	error_code=0
SET TIMESTAMP=1794369228/*!*/;
BEGIN
/*!*/;
# at 159361
#261111 10:53:48 server id 1  end_log_pos 159463 CRC32 0x3cd27d4e 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 159463
#261111 10:53:48 server id 1  end_log_pos 159737 CRC32 0x7e257440 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='67702bb9-ee4d-40e0-87da-be05b9d1b6c9'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4='comment_like'
###   @5='russel liked your comment'
###   @6='Stats probe comment text mwbl3ter'
###   @7='comment'
###   @8='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @9=0
###   @10=1794369228
# at 159737
#261111 10:53:48 server id 1  end_log_pos 159768 CRC32 0x69379f7b 	Xid = 15792
COMMIT/*!*/;
# at 159768
#261111 10:53:57 server id 1  end_log_pos 159847 CRC32 0xb3214e71 	Anonymous_GTID	last_committed=304	sequence_number=305	rbr_only=yes	original_committed_timestamp=1794369237440270	immediate_commit_timestamp=1794369237440270	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369237440270 (2026-11-11 10:53:57.440270 SE Asia Standard Time)
# immediate_commit_timestamp=1794369237440270 (2026-11-11 10:53:57.440270 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369237440270*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 159847
#261111 10:53:57 server id 1  end_log_pos 159936 CRC32 0x52b3cfed 	Query	thread_id=1402	exec_time=0	error_code=0
SET TIMESTAMP=1794369237/*!*/;
BEGIN
/*!*/;
# at 159936
#261111 10:53:57 server id 1  end_log_pos 160019 CRC32 0xc7d1aa41 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 160019
#261111 10:53:57 server id 1  end_log_pos 160170 CRC32 0x1a0525e9 	Delete_rows: table id 188 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`comment_likes`
### WHERE
###   @1='5e795037-591e-4865-9b6d-d34979ae0a86'
###   @2='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794369228
# at 160170
#261111 10:53:57 server id 1  end_log_pos 160201 CRC32 0xe6201631 	Xid = 15841
COMMIT/*!*/;
# at 160201
#261111 10:53:57 server id 1  end_log_pos 160280 CRC32 0xdf3295d9 	Anonymous_GTID	last_committed=305	sequence_number=306	rbr_only=yes	original_committed_timestamp=1794369237443249	immediate_commit_timestamp=1794369237443249	transaction_length=575
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369237443249 (2026-11-11 10:53:57.443249 SE Asia Standard Time)
# immediate_commit_timestamp=1794369237443249 (2026-11-11 10:53:57.443249 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369237443249*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 160280
#261111 10:53:57 server id 1  end_log_pos 160369 CRC32 0x05faed8f 	Query	thread_id=1402	exec_time=0	error_code=0
SET TIMESTAMP=1794369237/*!*/;
BEGIN
/*!*/;
# at 160369
#261111 10:53:57 server id 1  end_log_pos 160471 CRC32 0x11fecc96 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 160471
#261111 10:53:57 server id 1  end_log_pos 160745 CRC32 0xcaab4f37 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='67702bb9-ee4d-40e0-87da-be05b9d1b6c9'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4='comment_like'
###   @5='russel liked your comment'
###   @6='Stats probe comment text mwbl3ter'
###   @7='comment'
###   @8='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @9=0
###   @10=1794369228
# at 160745
#261111 10:53:57 server id 1  end_log_pos 160776 CRC32 0xec2a5223 	Xid = 15844
COMMIT/*!*/;
# at 160776
#261111 10:54:01 server id 1  end_log_pos 160855 CRC32 0x69dc9e48 	Anonymous_GTID	last_committed=306	sequence_number=307	rbr_only=yes	original_committed_timestamp=1794369241022569	immediate_commit_timestamp=1794369241022569	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369241022569 (2026-11-11 10:54:01.022569 SE Asia Standard Time)
# immediate_commit_timestamp=1794369241022569 (2026-11-11 10:54:01.022569 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369241022569*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 160855
#261111 10:54:01 server id 1  end_log_pos 160944 CRC32 0x15803976 	Query	thread_id=1405	exec_time=0	error_code=0
SET TIMESTAMP=1794369241/*!*/;
BEGIN
/*!*/;
# at 160944
#261111 10:54:01 server id 1  end_log_pos 161027 CRC32 0x2a9b4422 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 161027
#261111 10:54:01 server id 1  end_log_pos 161178 CRC32 0xca5b7844 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='7ab2c4c0-b909-498a-a84e-f3f6aa8da36e'
###   @2='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794369241
# at 161178
#261111 10:54:01 server id 1  end_log_pos 161209 CRC32 0x53824a32 	Xid = 15874
COMMIT/*!*/;
# at 161209
#261111 10:54:03 server id 1  end_log_pos 161288 CRC32 0xc5a3a47b 	Anonymous_GTID	last_committed=307	sequence_number=308	rbr_only=yes	original_committed_timestamp=1794369243080368	immediate_commit_timestamp=1794369243080368	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369243080368 (2026-11-11 10:54:03.080368 SE Asia Standard Time)
# immediate_commit_timestamp=1794369243080368 (2026-11-11 10:54:03.080368 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369243080368*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 161288
#261111 10:54:03 server id 1  end_log_pos 161377 CRC32 0xebd0b44f 	Query	thread_id=1407	exec_time=0	error_code=0
SET TIMESTAMP=1794369243/*!*/;
BEGIN
/*!*/;
# at 161377
#261111 10:54:03 server id 1  end_log_pos 161460 CRC32 0x4f7b7b1e 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 161460
#261111 10:54:03 server id 1  end_log_pos 161611 CRC32 0xb82bcc4e 	Delete_rows: table id 188 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`comment_likes`
### WHERE
###   @1='7ab2c4c0-b909-498a-a84e-f3f6aa8da36e'
###   @2='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794369241
# at 161611
#261111 10:54:03 server id 1  end_log_pos 161642 CRC32 0x40a1f06d 	Xid = 15893
COMMIT/*!*/;
# at 161642
#261111 10:54:05 server id 1  end_log_pos 161721 CRC32 0x6b9896a2 	Anonymous_GTID	last_committed=308	sequence_number=309	rbr_only=yes	original_committed_timestamp=1794369245718051	immediate_commit_timestamp=1794369245718051	transaction_length=652
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369245718051 (2026-11-11 10:54:05.718051 SE Asia Standard Time)
# immediate_commit_timestamp=1794369245718051 (2026-11-11 10:54:05.718051 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369245718051*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 161721
#261111 10:54:05 server id 1  end_log_pos 161829 CRC32 0xc6da8ddc 	Query	thread_id=1409	exec_time=0	error_code=0
SET TIMESTAMP=1794369245/*!*/;
BEGIN
/*!*/;
# at 161829
#261111 10:54:05 server id 1  end_log_pos 161913 CRC32 0x0fff8e02 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 161913
#261111 10:54:05 server id 1  end_log_pos 162263 CRC32 0x969560ae 	Update_rows: table id 190 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='5d15ffe1-c49f-48cb-837e-a60c063ff030'
###   @4='Stats probe comment text mwbl3ter'
###   @5=1794369227
###   @6=1794369227
###   @7=NULL
### SET
###   @1='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='5d15ffe1-c49f-48cb-837e-a60c063ff030'
###   @4='Stats probe comment text mwbl3ter'
###   @5=1794369227
###   @6=1794369245
###   @7=1794369245
# at 162263
#261111 10:54:05 server id 1  end_log_pos 162294 CRC32 0x596da2f6 	Xid = 15915
COMMIT/*!*/;
# at 162294
#261111 10:54:05 server id 1  end_log_pos 162373 CRC32 0xf75c6c2c 	Anonymous_GTID	last_committed=309	sequence_number=310	rbr_only=yes	original_committed_timestamp=1794369245722061	immediate_commit_timestamp=1794369245722061	transaction_length=572
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369245722061 (2026-11-11 10:54:05.722061 SE Asia Standard Time)
# immediate_commit_timestamp=1794369245722061 (2026-11-11 10:54:05.722061 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369245722061*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 162373
#261111 10:54:05 server id 1  end_log_pos 162462 CRC32 0x49539cf2 	Query	thread_id=1409	exec_time=0	error_code=0
SET TIMESTAMP=1794369245/*!*/;
BEGIN
/*!*/;
# at 162462
#261111 10:54:05 server id 1  end_log_pos 162564 CRC32 0xff7f128f 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 162564
#261111 10:54:05 server id 1  end_log_pos 162835 CRC32 0x9cd2c211 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='b1798772-0808-464d-be35-f19625dadeab'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='Stats probe comment text mwbl3ter'
###   @7='comment'
###   @8='6cc2c11f-887f-44ce-8a2c-5fc7addc3986'
###   @9=0
###   @10=1794369227
# at 162835
#261111 10:54:05 server id 1  end_log_pos 162866 CRC32 0xd7c48889 	Xid = 15918
COMMIT/*!*/;
# at 162866
#261111 10:54:06 server id 1  end_log_pos 162945 CRC32 0xf1bb2d98 	Anonymous_GTID	last_committed=310	sequence_number=311	rbr_only=yes	original_committed_timestamp=1794369246755412	immediate_commit_timestamp=1794369246755412	transaction_length=623
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369246755412 (2026-11-11 10:54:06.755412 SE Asia Standard Time)
# immediate_commit_timestamp=1794369246755412 (2026-11-11 10:54:06.755412 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369246755412*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 162945
#261111 10:54:06 server id 1  end_log_pos 163053 CRC32 0x7e852c73 	Query	thread_id=1410	exec_time=0	error_code=0
SET TIMESTAMP=1794369246/*!*/;
BEGIN
/*!*/;
# at 163053
#261111 10:54:06 server id 1  end_log_pos 163152 CRC32 0x26f63dd2 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 163152
#261111 10:54:06 server id 1  end_log_pos 163458 CRC32 0x4e493cc5 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='5d15ffe1-c49f-48cb-837e-a60c063ff030'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Stats mwbl3ter'
###   @4='Stats probe post mwbl3ter'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369226
###   @9=1794369226
###   @10=NULL
### SET
###   @1='5d15ffe1-c49f-48cb-837e-a60c063ff030'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='Stats mwbl3ter'
###   @4='Stats probe post mwbl3ter'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369226
###   @9=1794369246
###   @10=1794369246
# at 163458
#261111 10:54:06 server id 1  end_log_pos 163489 CRC32 0x2dbdd7e1 	Xid = 15935
COMMIT/*!*/;
# at 163489
#261111 10:54:34 server id 1  end_log_pos 163568 CRC32 0x60a3f836 	Anonymous_GTID	last_committed=311	sequence_number=312	rbr_only=yes	original_committed_timestamp=1794369274063040	immediate_commit_timestamp=1794369274063040	transaction_length=462
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369274063040 (2026-11-11 10:54:34.063040 SE Asia Standard Time)
# immediate_commit_timestamp=1794369274063040 (2026-11-11 10:54:34.063040 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369274063040*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 163568
#261111 10:54:34 server id 1  end_log_pos 163659 CRC32 0x16e1043c 	Query	thread_id=1414	exec_time=0	error_code=0
SET TIMESTAMP=1794369274/*!*/;
BEGIN
/*!*/;
# at 163659
#261111 10:54:34 server id 1  end_log_pos 163758 CRC32 0xd9f94be6 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 163758
#261111 10:54:34 server id 1  end_log_pos 163920 CRC32 0x2be73632 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='30791fd2-e3a3-4446-b02f-6be15330f37b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='WS mwbl4twi'
###   @4='WS probe post mwbl4twi'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369274
###   @9=1794369274
###   @10=NULL
# at 163920
#261111 10:54:34 server id 1  end_log_pos 163951 CRC32 0x94bd4e53 	Xid = 15956
COMMIT/*!*/;
# at 163951
#261111 10:54:35 server id 1  end_log_pos 164030 CRC32 0x5b3e4e27 	Anonymous_GTID	last_committed=312	sequence_number=313	rbr_only=yes	original_committed_timestamp=1794369275372333	immediate_commit_timestamp=1794369275372333	transaction_length=467
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369275372333 (2026-11-11 10:54:35.372333 SE Asia Standard Time)
# immediate_commit_timestamp=1794369275372333 (2026-11-11 10:54:35.372333 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369275372333*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 164030
#261111 10:54:35 server id 1  end_log_pos 164121 CRC32 0xc2ac8c41 	Query	thread_id=1415	exec_time=0	error_code=0
SET TIMESTAMP=1794369275/*!*/;
BEGIN
/*!*/;
# at 164121
#261111 10:54:35 server id 1  end_log_pos 164205 CRC32 0xbc8d9e64 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 164205
#261111 10:54:35 server id 1  end_log_pos 164387 CRC32 0x0d2c40d3 	Write_rows: table id 190 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='30791fd2-e3a3-4446-b02f-6be15330f37b'
###   @4='WS probe comment mwbl4twi'
###   @5=1794369275
###   @6=1794369275
###   @7=NULL
# at 164387
#261111 10:54:35 server id 1  end_log_pos 164418 CRC32 0x271bbcda 	Xid = 15974
COMMIT/*!*/;
# at 164418
#261111 10:54:35 server id 1  end_log_pos 164497 CRC32 0xc55d548c 	Anonymous_GTID	last_committed=313	sequence_number=314	rbr_only=yes	original_committed_timestamp=1794369275374535	immediate_commit_timestamp=1794369275374535	transaction_length=564
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369275374535 (2026-11-11 10:54:35.374535 SE Asia Standard Time)
# immediate_commit_timestamp=1794369275374535 (2026-11-11 10:54:35.374535 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369275374535*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 164497
#261111 10:54:35 server id 1  end_log_pos 164586 CRC32 0x0f517249 	Query	thread_id=1415	exec_time=0	error_code=0
SET TIMESTAMP=1794369275/*!*/;
BEGIN
/*!*/;
# at 164586
#261111 10:54:35 server id 1  end_log_pos 164688 CRC32 0x1de5d802 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 164688
#261111 10:54:35 server id 1  end_log_pos 164951 CRC32 0x1dd16a16 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='46d6f353-e48c-4359-b0c7-b252f768197e'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='WS probe comment mwbl4twi'
###   @7='comment'
###   @8='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @9=0
###   @10=1794369275
# at 164951
#261111 10:54:35 server id 1  end_log_pos 164982 CRC32 0x2acbb383 	Xid = 15983
COMMIT/*!*/;
# at 164982
#261111 10:54:36 server id 1  end_log_pos 165061 CRC32 0x0b7b5af0 	Anonymous_GTID	last_committed=314	sequence_number=315	rbr_only=yes	original_committed_timestamp=1794369276456209	immediate_commit_timestamp=1794369276456209	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369276456209 (2026-11-11 10:54:36.456209 SE Asia Standard Time)
# immediate_commit_timestamp=1794369276456209 (2026-11-11 10:54:36.456209 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369276456209*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 165061
#261111 10:54:36 server id 1  end_log_pos 165150 CRC32 0x27a9a9fc 	Query	thread_id=1416	exec_time=0	error_code=0
SET TIMESTAMP=1794369276/*!*/;
BEGIN
/*!*/;
# at 165150
#261111 10:54:36 server id 1  end_log_pos 165233 CRC32 0x979b320f 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 165233
#261111 10:54:36 server id 1  end_log_pos 165384 CRC32 0xb7238e73 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='975b4641-1460-4ea3-9e96-216131afed65'
###   @2='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794369276
# at 165384
#261111 10:54:36 server id 1  end_log_pos 165415 CRC32 0xbed954ef 	Xid = 16006
COMMIT/*!*/;
# at 165415
#261111 10:54:36 server id 1  end_log_pos 165494 CRC32 0x6bf5939c 	Anonymous_GTID	last_committed=315	sequence_number=316	rbr_only=yes	original_committed_timestamp=1794369276461456	immediate_commit_timestamp=1794369276461456	transaction_length=567
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369276461456 (2026-11-11 10:54:36.461456 SE Asia Standard Time)
# immediate_commit_timestamp=1794369276461456 (2026-11-11 10:54:36.461456 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369276461456*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 165494
#261111 10:54:36 server id 1  end_log_pos 165583 CRC32 0x87101911 	Query	thread_id=1416	exec_time=0	error_code=0
SET TIMESTAMP=1794369276/*!*/;
BEGIN
/*!*/;
# at 165583
#261111 10:54:36 server id 1  end_log_pos 165685 CRC32 0x629ba3fc 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 165685
#261111 10:54:36 server id 1  end_log_pos 165951 CRC32 0xe06ec4ed 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='360cb3dd-a9d2-4cb5-aee6-354b1510b0bd'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4='comment_like'
###   @5='russel liked your comment'
###   @6='WS probe comment mwbl4twi'
###   @7='comment'
###   @8='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @9=0
###   @10=1794369276
# at 165951
#261111 10:54:36 server id 1  end_log_pos 165982 CRC32 0x1f490f71 	Xid = 16015
COMMIT/*!*/;
# at 165982
#261111 10:54:37 server id 1  end_log_pos 166061 CRC32 0x73e8eb1f 	Anonymous_GTID	last_committed=316	sequence_number=317	rbr_only=yes	original_committed_timestamp=1794369277536225	immediate_commit_timestamp=1794369277536225	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369277536225 (2026-11-11 10:54:37.536225 SE Asia Standard Time)
# immediate_commit_timestamp=1794369277536225 (2026-11-11 10:54:37.536225 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369277536225*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 166061
#261111 10:54:37 server id 1  end_log_pos 166150 CRC32 0x4ca9d6ec 	Query	thread_id=1417	exec_time=0	error_code=0
SET TIMESTAMP=1794369277/*!*/;
BEGIN
/*!*/;
# at 166150
#261111 10:54:37 server id 1  end_log_pos 166233 CRC32 0xc78b6c64 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 166233
#261111 10:54:37 server id 1  end_log_pos 166384 CRC32 0x3a0bcf55 	Delete_rows: table id 188 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`comment_likes`
### WHERE
###   @1='975b4641-1460-4ea3-9e96-216131afed65'
###   @2='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794369276
# at 166384
#261111 10:54:37 server id 1  end_log_pos 166415 CRC32 0x0544fc89 	Xid = 16035
COMMIT/*!*/;
# at 166415
#261111 10:54:37 server id 1  end_log_pos 166494 CRC32 0xe40269b9 	Anonymous_GTID	last_committed=317	sequence_number=318	rbr_only=yes	original_committed_timestamp=1794369277538754	immediate_commit_timestamp=1794369277538754	transaction_length=567
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369277538754 (2026-11-11 10:54:37.538754 SE Asia Standard Time)
# immediate_commit_timestamp=1794369277538754 (2026-11-11 10:54:37.538754 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369277538754*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 166494
#261111 10:54:37 server id 1  end_log_pos 166583 CRC32 0xc1d92a66 	Query	thread_id=1417	exec_time=0	error_code=0
SET TIMESTAMP=1794369277/*!*/;
BEGIN
/*!*/;
# at 166583
#261111 10:54:37 server id 1  end_log_pos 166685 CRC32 0xf1ebcd04 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 166685
#261111 10:54:37 server id 1  end_log_pos 166951 CRC32 0x52a34acd 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='360cb3dd-a9d2-4cb5-aee6-354b1510b0bd'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4='comment_like'
###   @5='russel liked your comment'
###   @6='WS probe comment mwbl4twi'
###   @7='comment'
###   @8='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @9=0
###   @10=1794369276
# at 166951
#261111 10:54:37 server id 1  end_log_pos 166982 CRC32 0x02ae2581 	Xid = 16038
COMMIT/*!*/;
# at 166982
#261111 10:54:39 server id 1  end_log_pos 167061 CRC32 0x4ee83987 	Anonymous_GTID	last_committed=318	sequence_number=319	rbr_only=yes	original_committed_timestamp=1794369279124189	immediate_commit_timestamp=1794369279124189	transaction_length=636
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369279124189 (2026-11-11 10:54:39.124189 SE Asia Standard Time)
# immediate_commit_timestamp=1794369279124189 (2026-11-11 10:54:39.124189 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369279124189*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 167061
#261111 10:54:39 server id 1  end_log_pos 167169 CRC32 0xcdfb33ff 	Query	thread_id=1418	exec_time=0	error_code=0
SET TIMESTAMP=1794369279/*!*/;
BEGIN
/*!*/;
# at 167169
#261111 10:54:39 server id 1  end_log_pos 167253 CRC32 0xb327a666 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 167253
#261111 10:54:39 server id 1  end_log_pos 167587 CRC32 0x01d127ec 	Update_rows: table id 190 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='30791fd2-e3a3-4446-b02f-6be15330f37b'
###   @4='WS probe comment mwbl4twi'
###   @5=1794369275
###   @6=1794369275
###   @7=NULL
### SET
###   @1='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='30791fd2-e3a3-4446-b02f-6be15330f37b'
###   @4='WS probe comment mwbl4twi'
###   @5=1794369275
###   @6=1794369279
###   @7=1794369279
# at 167587
#261111 10:54:39 server id 1  end_log_pos 167618 CRC32 0x1babf0e7 	Xid = 16052
COMMIT/*!*/;
# at 167618
#261111 10:54:39 server id 1  end_log_pos 167697 CRC32 0xfa45b2b8 	Anonymous_GTID	last_committed=319	sequence_number=320	rbr_only=yes	original_committed_timestamp=1794369279126552	immediate_commit_timestamp=1794369279126552	transaction_length=564
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369279126552 (2026-11-11 10:54:39.126552 SE Asia Standard Time)
# immediate_commit_timestamp=1794369279126552 (2026-11-11 10:54:39.126552 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369279126552*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 167697
#261111 10:54:39 server id 1  end_log_pos 167786 CRC32 0xb8edd3ef 	Query	thread_id=1418	exec_time=0	error_code=0
SET TIMESTAMP=1794369279/*!*/;
BEGIN
/*!*/;
# at 167786
#261111 10:54:39 server id 1  end_log_pos 167888 CRC32 0xa3ca519e 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 167888
#261111 10:54:39 server id 1  end_log_pos 168151 CRC32 0x25fe2241 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='46d6f353-e48c-4359-b0c7-b252f768197e'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='WS probe comment mwbl4twi'
###   @7='comment'
###   @8='a0050a2f-c79a-45eb-844d-18d44df5ad20'
###   @9=0
###   @10=1794369275
# at 168151
#261111 10:54:39 server id 1  end_log_pos 168182 CRC32 0x69bf96c1 	Xid = 16055
COMMIT/*!*/;
# at 168182
#261111 10:54:40 server id 1  end_log_pos 168261 CRC32 0x3cad89e5 	Anonymous_GTID	last_committed=320	sequence_number=321	rbr_only=yes	original_committed_timestamp=1794369280200563	immediate_commit_timestamp=1794369280200563	transaction_length=611
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369280200563 (2026-11-11 10:54:40.200563 SE Asia Standard Time)
# immediate_commit_timestamp=1794369280200563 (2026-11-11 10:54:40.200563 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369280200563*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 168261
#261111 10:54:40 server id 1  end_log_pos 168369 CRC32 0x4c899f71 	Query	thread_id=1419	exec_time=0	error_code=0
SET TIMESTAMP=1794369280/*!*/;
BEGIN
/*!*/;
# at 168369
#261111 10:54:40 server id 1  end_log_pos 168468 CRC32 0x09b8af90 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 168468
#261111 10:54:40 server id 1  end_log_pos 168762 CRC32 0x8409f44e 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='30791fd2-e3a3-4446-b02f-6be15330f37b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='WS mwbl4twi'
###   @4='WS probe post mwbl4twi'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369274
###   @9=1794369274
###   @10=NULL
### SET
###   @1='30791fd2-e3a3-4446-b02f-6be15330f37b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='WS mwbl4twi'
###   @4='WS probe post mwbl4twi'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369274
###   @9=1794369280
###   @10=1794369280
# at 168762
#261111 10:54:40 server id 1  end_log_pos 168793 CRC32 0x90c46ae5 	Xid = 16072
COMMIT/*!*/;
# at 168793
#261111 10:55:01 server id 1  end_log_pos 168872 CRC32 0x31a6059f 	Anonymous_GTID	last_committed=321	sequence_number=322	rbr_only=yes	original_committed_timestamp=1794369301144883	immediate_commit_timestamp=1794369301144883	transaction_length=470
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369301144883 (2026-11-11 10:55:01.144883 SE Asia Standard Time)
# immediate_commit_timestamp=1794369301144883 (2026-11-11 10:55:01.144883 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369301144883*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 168872
#261111 10:55:01 server id 1  end_log_pos 168963 CRC32 0x1e8173b8 	Query	thread_id=1423	exec_time=0	error_code=0
SET TIMESTAMP=1794369301/*!*/;
BEGIN
/*!*/;
# at 168963
#261111 10:55:01 server id 1  end_log_pos 169062 CRC32 0xe3ea2529 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 169062
#261111 10:55:01 server id 1  end_log_pos 169232 CRC32 0xdb57c157 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='da402701-af4c-42fd-9289-1601c4280c7b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CDP stats mwbl5fix'
###   @4='CDP stats post mwbl5fix'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369301
###   @9=1794369301
###   @10=NULL
# at 169232
#261111 10:55:01 server id 1  end_log_pos 169263 CRC32 0x9fc9e6fe 	Xid = 16102
COMMIT/*!*/;
# at 169263
#261111 10:55:02 server id 1  end_log_pos 169342 CRC32 0x7611bd95 	Anonymous_GTID	last_committed=322	sequence_number=323	rbr_only=yes	original_committed_timestamp=1794369302212637	immediate_commit_timestamp=1794369302212637	transaction_length=468
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369302212637 (2026-11-11 10:55:02.212637 SE Asia Standard Time)
# immediate_commit_timestamp=1794369302212637 (2026-11-11 10:55:02.212637 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369302212637*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 169342
#261111 10:55:02 server id 1  end_log_pos 169433 CRC32 0x1816b984 	Query	thread_id=1424	exec_time=0	error_code=0
SET TIMESTAMP=1794369302/*!*/;
BEGIN
/*!*/;
# at 169433
#261111 10:55:02 server id 1  end_log_pos 169517 CRC32 0x0ec9d3af 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 169517
#261111 10:55:02 server id 1  end_log_pos 169700 CRC32 0x7fe30b21 	Write_rows: table id 190 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='f3b12047-e623-47d3-854e-6f1b2bc5edd7'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='da402701-af4c-42fd-9289-1601c4280c7b'
###   @4='CDP stats comment mwbl5fix'
###   @5=1794369302
###   @6=1794369302
###   @7=NULL
# at 169700
#261111 10:55:02 server id 1  end_log_pos 169731 CRC32 0xc2a1b49a 	Xid = 16120
COMMIT/*!*/;
# at 169731
#261111 10:55:02 server id 1  end_log_pos 169810 CRC32 0x7f53c524 	Anonymous_GTID	last_committed=323	sequence_number=324	rbr_only=yes	original_committed_timestamp=1794369302217655	immediate_commit_timestamp=1794369302217655	transaction_length=565
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369302217655 (2026-11-11 10:55:02.217655 SE Asia Standard Time)
# immediate_commit_timestamp=1794369302217655 (2026-11-11 10:55:02.217655 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369302217655*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 169810
#261111 10:55:02 server id 1  end_log_pos 169899 CRC32 0xfbd2ab2a 	Query	thread_id=1424	exec_time=0	error_code=0
SET TIMESTAMP=1794369302/*!*/;
BEGIN
/*!*/;
# at 169899
#261111 10:55:02 server id 1  end_log_pos 170001 CRC32 0x6eb5f4aa 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 170001
#261111 10:55:02 server id 1  end_log_pos 170265 CRC32 0x281d1fee 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='facaf3e0-cff0-4870-9404-c7af76b0d7d7'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='CDP stats comment mwbl5fix'
###   @7='comment'
###   @8='f3b12047-e623-47d3-854e-6f1b2bc5edd7'
###   @9=0
###   @10=1794369302
# at 170265
#261111 10:55:02 server id 1  end_log_pos 170296 CRC32 0x9afac3a6 	Xid = 16129
COMMIT/*!*/;
# at 170296
#261111 10:55:39 server id 1  end_log_pos 170375 CRC32 0x27f507d9 	Anonymous_GTID	last_committed=324	sequence_number=325	rbr_only=yes	original_committed_timestamp=1794369339672912	immediate_commit_timestamp=1794369339672912	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369339672912 (2026-11-11 10:55:39.672912 SE Asia Standard Time)
# immediate_commit_timestamp=1794369339672912 (2026-11-11 10:55:39.672912 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369339672912*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 170375
#261111 10:55:39 server id 1  end_log_pos 170464 CRC32 0x4ab9ae71 	Query	thread_id=1427	exec_time=0	error_code=0
SET TIMESTAMP=1794369339/*!*/;
BEGIN
/*!*/;
# at 170464
#261111 10:55:39 server id 1  end_log_pos 170547 CRC32 0x4db296fb 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 170547
#261111 10:55:39 server id 1  end_log_pos 170698 CRC32 0x431f5439 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='56d2ba68-358d-4230-8651-e68aa950f89d'
###   @2='f3b12047-e623-47d3-854e-6f1b2bc5edd7'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4=1794369339
# at 170698
#261111 10:55:39 server id 1  end_log_pos 170729 CRC32 0xa2ccc75c 	Xid = 16180
COMMIT/*!*/;
# at 170729
#261111 10:55:44 server id 1  end_log_pos 170808 CRC32 0x4f9c790c 	Anonymous_GTID	last_committed=325	sequence_number=326	rbr_only=yes	original_committed_timestamp=1794369344430836	immediate_commit_timestamp=1794369344430836	transaction_length=638
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369344430836 (2026-11-11 10:55:44.430836 SE Asia Standard Time)
# immediate_commit_timestamp=1794369344430836 (2026-11-11 10:55:44.430836 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369344430836*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 170808
#261111 10:55:44 server id 1  end_log_pos 170916 CRC32 0xaf9c1174 	Query	thread_id=1428	exec_time=0	error_code=0
SET TIMESTAMP=1794369344/*!*/;
BEGIN
/*!*/;
# at 170916
#261111 10:55:44 server id 1  end_log_pos 171000 CRC32 0x80768ef3 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 171000
#261111 10:55:44 server id 1  end_log_pos 171336 CRC32 0xb3bf9acf 	Update_rows: table id 190 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='f3b12047-e623-47d3-854e-6f1b2bc5edd7'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='da402701-af4c-42fd-9289-1601c4280c7b'
###   @4='CDP stats comment mwbl5fix'
###   @5=1794369302
###   @6=1794369302
###   @7=NULL
### SET
###   @1='f3b12047-e623-47d3-854e-6f1b2bc5edd7'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='da402701-af4c-42fd-9289-1601c4280c7b'
###   @4='CDP stats comment mwbl5fix'
###   @5=1794369302
###   @6=1794369344
###   @7=1794369344
# at 171336
#261111 10:55:44 server id 1  end_log_pos 171367 CRC32 0xcc404ed2 	Xid = 16194
COMMIT/*!*/;
# at 171367
#261111 10:55:44 server id 1  end_log_pos 171446 CRC32 0x56ec99ca 	Anonymous_GTID	last_committed=326	sequence_number=327	rbr_only=yes	original_committed_timestamp=1794369344433373	immediate_commit_timestamp=1794369344433373	transaction_length=565
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369344433373 (2026-11-11 10:55:44.433373 SE Asia Standard Time)
# immediate_commit_timestamp=1794369344433373 (2026-11-11 10:55:44.433373 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369344433373*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 171446
#261111 10:55:44 server id 1  end_log_pos 171535 CRC32 0x155f9655 	Query	thread_id=1428	exec_time=0	error_code=0
SET TIMESTAMP=1794369344/*!*/;
BEGIN
/*!*/;
# at 171535
#261111 10:55:44 server id 1  end_log_pos 171637 CRC32 0xb5d5e5fd 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 171637
#261111 10:55:44 server id 1  end_log_pos 171901 CRC32 0xc41afbb2 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='facaf3e0-cff0-4870-9404-c7af76b0d7d7'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='CDP stats comment mwbl5fix'
###   @7='comment'
###   @8='f3b12047-e623-47d3-854e-6f1b2bc5edd7'
###   @9=0
###   @10=1794369302
# at 171901
#261111 10:55:44 server id 1  end_log_pos 171932 CRC32 0x80fd95ca 	Xid = 16197
COMMIT/*!*/;
# at 171932
#261111 10:55:45 server id 1  end_log_pos 172011 CRC32 0x50d76ac9 	Anonymous_GTID	last_committed=327	sequence_number=328	rbr_only=yes	original_committed_timestamp=1794369345506604	immediate_commit_timestamp=1794369345506604	transaction_length=627
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369345506604 (2026-11-11 10:55:45.506604 SE Asia Standard Time)
# immediate_commit_timestamp=1794369345506604 (2026-11-11 10:55:45.506604 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369345506604*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 172011
#261111 10:55:45 server id 1  end_log_pos 172119 CRC32 0x6fb9108e 	Query	thread_id=1429	exec_time=0	error_code=0
SET TIMESTAMP=1794369345/*!*/;
BEGIN
/*!*/;
# at 172119
#261111 10:55:45 server id 1  end_log_pos 172218 CRC32 0x432b294c 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 172218
#261111 10:55:45 server id 1  end_log_pos 172528 CRC32 0x99a56271 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='da402701-af4c-42fd-9289-1601c4280c7b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CDP stats mwbl5fix'
###   @4='CDP stats post mwbl5fix'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369301
###   @9=1794369301
###   @10=NULL
### SET
###   @1='da402701-af4c-42fd-9289-1601c4280c7b'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CDP stats mwbl5fix'
###   @4='CDP stats post mwbl5fix'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369301
###   @9=1794369345
###   @10=1794369345
# at 172528
#261111 10:55:45 server id 1  end_log_pos 172559 CRC32 0xc5b0c347 	Xid = 16214
COMMIT/*!*/;
# at 172559
#261111 11:01:06 server id 1  end_log_pos 172638 CRC32 0xb92be1dc 	Anonymous_GTID	last_committed=328	sequence_number=329	rbr_only=yes	original_committed_timestamp=1794369666800628	immediate_commit_timestamp=1794369666800628	transaction_length=469
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369666800628 (2026-11-11 11:01:06.800628 SE Asia Standard Time)
# immediate_commit_timestamp=1794369666800628 (2026-11-11 11:01:06.800628 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369666800628*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 172638
#261111 11:01:06 server id 1  end_log_pos 172729 CRC32 0x032f0df8 	Query	thread_id=1434	exec_time=0	error_code=0
SET TIMESTAMP=1794369666/*!*/;
BEGIN
/*!*/;
# at 172729
#261111 11:01:06 server id 1  end_log_pos 172828 CRC32 0xa8063d31 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 172828
#261111 11:01:06 server id 1  end_log_pos 172997 CRC32 0x930a4a1f 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='14a257b5-9353-4d97-9c98-03bab8a81260'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='ws-stats-verify'
###   @4='verify comment-stats live'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369666
###   @9=1794369666
###   @10=NULL
# at 172997
#261111 11:01:06 server id 1  end_log_pos 173028 CRC32 0xd80cb925 	Xid = 16258
COMMIT/*!*/;
# at 173028
#261111 11:01:07 server id 1  end_log_pos 173107 CRC32 0xf2a20936 	Anonymous_GTID	last_committed=329	sequence_number=330	rbr_only=yes	original_committed_timestamp=1794369667951757	immediate_commit_timestamp=1794369667951757	transaction_length=465
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369667951757 (2026-11-11 11:01:07.951757 SE Asia Standard Time)
# immediate_commit_timestamp=1794369667951757 (2026-11-11 11:01:07.951757 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369667951757*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 173107
#261111 11:01:07 server id 1  end_log_pos 173198 CRC32 0x6542a982 	Query	thread_id=1435	exec_time=0	error_code=0
SET TIMESTAMP=1794369667/*!*/;
BEGIN
/*!*/;
# at 173198
#261111 11:01:07 server id 1  end_log_pos 173282 CRC32 0x11b10a7a 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 173282
#261111 11:01:07 server id 1  end_log_pos 173462 CRC32 0xa79d3623 	Write_rows: table id 190 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='f5ee2a0f-0bf5-4798-a463-b2095599d949'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='14a257b5-9353-4d97-9c98-03bab8a81260'
###   @4='comment for stats check'
###   @5=1794369667
###   @6=1794369667
###   @7=NULL
# at 173462
#261111 11:01:07 server id 1  end_log_pos 173493 CRC32 0x16b56ffe 	Xid = 16276
COMMIT/*!*/;
# at 173493
#261111 11:01:07 server id 1  end_log_pos 173572 CRC32 0x16108b00 	Anonymous_GTID	last_committed=330	sequence_number=331	rbr_only=yes	original_committed_timestamp=1794369667956934	immediate_commit_timestamp=1794369667956934	transaction_length=562
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369667956934 (2026-11-11 11:01:07.956934 SE Asia Standard Time)
# immediate_commit_timestamp=1794369667956934 (2026-11-11 11:01:07.956934 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369667956934*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 173572
#261111 11:01:07 server id 1  end_log_pos 173661 CRC32 0x1ea693e5 	Query	thread_id=1435	exec_time=0	error_code=0
SET TIMESTAMP=1794369667/*!*/;
BEGIN
/*!*/;
# at 173661
#261111 11:01:07 server id 1  end_log_pos 173763 CRC32 0x52dc97d7 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 173763
#261111 11:01:07 server id 1  end_log_pos 174024 CRC32 0x8f936874 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='ee8eb16a-f005-44bd-bb4f-42f7c4c33d3c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment for stats check'
###   @7='comment'
###   @8='f5ee2a0f-0bf5-4798-a463-b2095599d949'
###   @9=0
###   @10=1794369667
# at 174024
#261111 11:01:07 server id 1  end_log_pos 174055 CRC32 0xafc3ceae 	Xid = 16285
COMMIT/*!*/;
# at 174055
#261111 11:01:09 server id 1  end_log_pos 174134 CRC32 0x06c869b3 	Anonymous_GTID	last_committed=331	sequence_number=332	rbr_only=yes	original_committed_timestamp=1794369669930208	immediate_commit_timestamp=1794369669930208	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369669930208 (2026-11-11 11:01:09.930208 SE Asia Standard Time)
# immediate_commit_timestamp=1794369669930208 (2026-11-11 11:01:09.930208 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369669930208*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 174134
#261111 11:01:09 server id 1  end_log_pos 174223 CRC32 0xebdd1e20 	Query	thread_id=1436	exec_time=0	error_code=0
SET TIMESTAMP=1794369669/*!*/;
BEGIN
/*!*/;
# at 174223
#261111 11:01:09 server id 1  end_log_pos 174306 CRC32 0xc0bf8bf2 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 174306
#261111 11:01:09 server id 1  end_log_pos 174457 CRC32 0xa56018f6 	Write_rows: table id 188 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comment_likes`
### SET
###   @1='3b8e0bf6-fddd-4b89-85c8-dce0d19d09d7'
###   @2='f5ee2a0f-0bf5-4798-a463-b2095599d949'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794369669
# at 174457
#261111 11:01:09 server id 1  end_log_pos 174488 CRC32 0xb3bee117 	Xid = 16308
COMMIT/*!*/;
# at 174488
#261111 11:01:09 server id 1  end_log_pos 174567 CRC32 0x42760dcf 	Anonymous_GTID	last_committed=332	sequence_number=333	rbr_only=yes	original_committed_timestamp=1794369669933723	immediate_commit_timestamp=1794369669933723	transaction_length=565
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369669933723 (2026-11-11 11:01:09.933723 SE Asia Standard Time)
# immediate_commit_timestamp=1794369669933723 (2026-11-11 11:01:09.933723 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369669933723*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 174567
#261111 11:01:09 server id 1  end_log_pos 174656 CRC32 0x53920476 	Query	thread_id=1436	exec_time=0	error_code=0
SET TIMESTAMP=1794369669/*!*/;
BEGIN
/*!*/;
# at 174656
#261111 11:01:09 server id 1  end_log_pos 174758 CRC32 0xfae975c5 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 174758
#261111 11:01:09 server id 1  end_log_pos 175022 CRC32 0x7f3f304a 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='baa84b83-85e6-4bca-b086-5fa0e1c4c58e'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4='comment_like'
###   @5='russel liked your comment'
###   @6='comment for stats check'
###   @7='comment'
###   @8='f5ee2a0f-0bf5-4798-a463-b2095599d949'
###   @9=0
###   @10=1794369669
# at 175022
#261111 11:01:09 server id 1  end_log_pos 175053 CRC32 0x6f05ea87 	Xid = 16317
COMMIT/*!*/;
# at 175053
#261111 11:01:11 server id 1  end_log_pos 175132 CRC32 0x25cf9d31 	Anonymous_GTID	last_committed=333	sequence_number=334	rbr_only=yes	original_committed_timestamp=1794369671080462	immediate_commit_timestamp=1794369671080462	transaction_length=433
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369671080462 (2026-11-11 11:01:11.080462 SE Asia Standard Time)
# immediate_commit_timestamp=1794369671080462 (2026-11-11 11:01:11.080462 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369671080462*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 175132
#261111 11:01:11 server id 1  end_log_pos 175221 CRC32 0x3c96eecc 	Query	thread_id=1437	exec_time=0	error_code=0
SET TIMESTAMP=1794369671/*!*/;
BEGIN
/*!*/;
# at 175221
#261111 11:01:11 server id 1  end_log_pos 175304 CRC32 0x030394e2 	Table_map: `db_stack_underflow`.`comment_likes` mapped to number 188
# at 175304
#261111 11:01:11 server id 1  end_log_pos 175455 CRC32 0xcd66b0cb 	Delete_rows: table id 188 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`comment_likes`
### WHERE
###   @1='3b8e0bf6-fddd-4b89-85c8-dce0d19d09d7'
###   @2='f5ee2a0f-0bf5-4798-a463-b2095599d949'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4=1794369669
# at 175455
#261111 11:01:11 server id 1  end_log_pos 175486 CRC32 0xc17838a1 	Xid = 16337
COMMIT/*!*/;
# at 175486
#261111 11:01:11 server id 1  end_log_pos 175565 CRC32 0x19b9e269 	Anonymous_GTID	last_committed=334	sequence_number=335	rbr_only=yes	original_committed_timestamp=1794369671084827	immediate_commit_timestamp=1794369671084827	transaction_length=565
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369671084827 (2026-11-11 11:01:11.084827 SE Asia Standard Time)
# immediate_commit_timestamp=1794369671084827 (2026-11-11 11:01:11.084827 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369671084827*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 175565
#261111 11:01:11 server id 1  end_log_pos 175654 CRC32 0xac6dced4 	Query	thread_id=1437	exec_time=0	error_code=0
SET TIMESTAMP=1794369671/*!*/;
BEGIN
/*!*/;
# at 175654
#261111 11:01:11 server id 1  end_log_pos 175756 CRC32 0x7c5a117d 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 175756
#261111 11:01:11 server id 1  end_log_pos 176020 CRC32 0xf1d835ae 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='baa84b83-85e6-4bca-b086-5fa0e1c4c58e'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='52251231-7876-4b66-9ac8-758d3bec9732'
###   @4='comment_like'
###   @5='russel liked your comment'
###   @6='comment for stats check'
###   @7='comment'
###   @8='f5ee2a0f-0bf5-4798-a463-b2095599d949'
###   @9=0
###   @10=1794369669
# at 176020
#261111 11:01:11 server id 1  end_log_pos 176051 CRC32 0x9cf4ebc6 	Xid = 16340
COMMIT/*!*/;
# at 176051
#261111 11:01:21 server id 1  end_log_pos 176130 CRC32 0x2fd5e55c 	Anonymous_GTID	last_committed=335	sequence_number=336	rbr_only=yes	original_committed_timestamp=1794369681719762	immediate_commit_timestamp=1794369681719762	transaction_length=625
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369681719762 (2026-11-11 11:01:21.719762 SE Asia Standard Time)
# immediate_commit_timestamp=1794369681719762 (2026-11-11 11:01:21.719762 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369681719762*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 176130
#261111 11:01:21 server id 1  end_log_pos 176238 CRC32 0x73397271 	Query	thread_id=1439	exec_time=0	error_code=0
SET TIMESTAMP=1794369681/*!*/;
BEGIN
/*!*/;
# at 176238
#261111 11:01:21 server id 1  end_log_pos 176337 CRC32 0xf22cfaeb 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 176337
#261111 11:01:21 server id 1  end_log_pos 176645 CRC32 0x0c340e11 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='14a257b5-9353-4d97-9c98-03bab8a81260'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='ws-stats-verify'
###   @4='verify comment-stats live'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369666
###   @9=1794369666
###   @10=NULL
### SET
###   @1='14a257b5-9353-4d97-9c98-03bab8a81260'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='ws-stats-verify'
###   @4='verify comment-stats live'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369666
###   @9=1794369681
###   @10=1794369681
# at 176645
#261111 11:01:21 server id 1  end_log_pos 176676 CRC32 0x06bcf620 	Xid = 16359
COMMIT/*!*/;
# at 176676
#261111 11:02:01 server id 1  end_log_pos 176755 CRC32 0xe4b47c3a 	Anonymous_GTID	last_committed=336	sequence_number=337	rbr_only=yes	original_committed_timestamp=1794369721929860	immediate_commit_timestamp=1794369721929860	transaction_length=468
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369721929860 (2026-11-11 11:02:01.929860 SE Asia Standard Time)
# immediate_commit_timestamp=1794369721929860 (2026-11-11 11:02:01.929860 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369721929860*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 176755
#261111 11:02:01 server id 1  end_log_pos 176846 CRC32 0xaa07ce4e 	Query	thread_id=1443	exec_time=0	error_code=0
SET TIMESTAMP=1794369721/*!*/;
BEGIN
/*!*/;
# at 176846
#261111 11:02:01 server id 1  end_log_pos 176945 CRC32 0xa0813a14 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 176945
#261111 11:02:01 server id 1  end_log_pos 177113 CRC32 0x9d38c85a 	Write_rows: table id 186 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`public_posts`
### SET
###   @1='c3227fa4-903b-45ed-8064-94ec7ac503c7'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CDP tick mwbleg8u'
###   @4='CDP tick post mwbleg8u'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369721
###   @9=1794369721
###   @10=NULL
# at 177113
#261111 11:02:01 server id 1  end_log_pos 177144 CRC32 0x0a1d37aa 	Xid = 16380
COMMIT/*!*/;
# at 177144
#261111 11:02:03 server id 1  end_log_pos 177223 CRC32 0x227b54d3 	Anonymous_GTID	last_committed=337	sequence_number=338	rbr_only=yes	original_committed_timestamp=1794369723081534	immediate_commit_timestamp=1794369723081534	transaction_length=467
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369723081534 (2026-11-11 11:02:03.081534 SE Asia Standard Time)
# immediate_commit_timestamp=1794369723081534 (2026-11-11 11:02:03.081534 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369723081534*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 177223
#261111 11:02:03 server id 1  end_log_pos 177314 CRC32 0xbec7fb8f 	Query	thread_id=1444	exec_time=0	error_code=0
SET TIMESTAMP=1794369723/*!*/;
BEGIN
/*!*/;
# at 177314
#261111 11:02:03 server id 1  end_log_pos 177398 CRC32 0x7f9f74f9 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 177398
#261111 11:02:03 server id 1  end_log_pos 177580 CRC32 0x336edae7 	Write_rows: table id 190 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`comments`
### SET
###   @1='e2e65817-ca1d-424a-8546-75dd5e7f80a7'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='c3227fa4-903b-45ed-8064-94ec7ac503c7'
###   @4='CDP tick comment mwbleg8u'
###   @5=1794369723
###   @6=1794369723
###   @7=NULL
# at 177580
#261111 11:02:03 server id 1  end_log_pos 177611 CRC32 0x07390c6f 	Xid = 16398
COMMIT/*!*/;
# at 177611
#261111 11:02:03 server id 1  end_log_pos 177690 CRC32 0xca69d179 	Anonymous_GTID	last_committed=338	sequence_number=339	rbr_only=yes	original_committed_timestamp=1794369723086900	immediate_commit_timestamp=1794369723086900	transaction_length=564
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369723086900 (2026-11-11 11:02:03.086900 SE Asia Standard Time)
# immediate_commit_timestamp=1794369723086900 (2026-11-11 11:02:03.086900 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369723086900*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 177690
#261111 11:02:03 server id 1  end_log_pos 177779 CRC32 0x6c6dc36b 	Query	thread_id=1444	exec_time=0	error_code=0
SET TIMESTAMP=1794369723/*!*/;
BEGIN
/*!*/;
# at 177779
#261111 11:02:03 server id 1  end_log_pos 177881 CRC32 0xce5b659f 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 177881
#261111 11:02:03 server id 1  end_log_pos 178144 CRC32 0x2436366b 	Write_rows: table id 187 flags: STMT_END_F
### INSERT INTO `db_stack_underflow`.`notifications`
### SET
###   @1='db541e03-d390-4dda-95e3-5587824b64c1'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='CDP tick comment mwbleg8u'
###   @7='comment'
###   @8='e2e65817-ca1d-424a-8546-75dd5e7f80a7'
###   @9=0
###   @10=1794369723
# at 178144
#261111 11:02:03 server id 1  end_log_pos 178175 CRC32 0xb6eb588b 	Xid = 16407
COMMIT/*!*/;
# at 178175
#261111 11:02:40 server id 1  end_log_pos 178254 CRC32 0x5a7e7b46 	Anonymous_GTID	last_committed=339	sequence_number=340	rbr_only=yes	original_committed_timestamp=1794369760374538	immediate_commit_timestamp=1794369760374538	transaction_length=636
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369760374538 (2026-11-11 11:02:40.374538 SE Asia Standard Time)
# immediate_commit_timestamp=1794369760374538 (2026-11-11 11:02:40.374538 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369760374538*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 178254
#261111 11:02:40 server id 1  end_log_pos 178362 CRC32 0x60a0bc9b 	Query	thread_id=1447	exec_time=0	error_code=0
SET TIMESTAMP=1794369760/*!*/;
BEGIN
/*!*/;
# at 178362
#261111 11:02:40 server id 1  end_log_pos 178446 CRC32 0xb16e8e2a 	Table_map: `db_stack_underflow`.`comments` mapped to number 190
# at 178446
#261111 11:02:40 server id 1  end_log_pos 178780 CRC32 0xb0ff7872 	Update_rows: table id 190 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`comments`
### WHERE
###   @1='e2e65817-ca1d-424a-8546-75dd5e7f80a7'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='c3227fa4-903b-45ed-8064-94ec7ac503c7'
###   @4='CDP tick comment mwbleg8u'
###   @5=1794369723
###   @6=1794369723
###   @7=NULL
### SET
###   @1='e2e65817-ca1d-424a-8546-75dd5e7f80a7'
###   @2='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @3='c3227fa4-903b-45ed-8064-94ec7ac503c7'
###   @4='CDP tick comment mwbleg8u'
###   @5=1794369723
###   @6=1794369760
###   @7=1794369760
# at 178780
#261111 11:02:40 server id 1  end_log_pos 178811 CRC32 0x28fa4512 	Xid = 16458
COMMIT/*!*/;
# at 178811
#261111 11:02:40 server id 1  end_log_pos 178890 CRC32 0x6b6bdce5 	Anonymous_GTID	last_committed=340	sequence_number=341	rbr_only=yes	original_committed_timestamp=1794369760378331	immediate_commit_timestamp=1794369760378331	transaction_length=564
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369760378331 (2026-11-11 11:02:40.378331 SE Asia Standard Time)
# immediate_commit_timestamp=1794369760378331 (2026-11-11 11:02:40.378331 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369760378331*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 178890
#261111 11:02:40 server id 1  end_log_pos 178979 CRC32 0x76f07fe9 	Query	thread_id=1447	exec_time=0	error_code=0
SET TIMESTAMP=1794369760/*!*/;
BEGIN
/*!*/;
# at 178979
#261111 11:02:40 server id 1  end_log_pos 179081 CRC32 0x818dd527 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 179081
#261111 11:02:40 server id 1  end_log_pos 179344 CRC32 0xba1d7242 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='db541e03-d390-4dda-95e3-5587824b64c1'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='CDP tick comment mwbleg8u'
###   @7='comment'
###   @8='e2e65817-ca1d-424a-8546-75dd5e7f80a7'
###   @9=0
###   @10=1794369723
# at 179344
#261111 11:02:40 server id 1  end_log_pos 179375 CRC32 0x3f0e38b2 	Xid = 16461
COMMIT/*!*/;
# at 179375
#261111 11:02:41 server id 1  end_log_pos 179454 CRC32 0x3debbc4d 	Anonymous_GTID	last_committed=341	sequence_number=342	rbr_only=yes	original_committed_timestamp=1794369761209537	immediate_commit_timestamp=1794369761209537	transaction_length=623
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369761209537 (2026-11-11 11:02:41.209537 SE Asia Standard Time)
# immediate_commit_timestamp=1794369761209537 (2026-11-11 11:02:41.209537 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369761209537*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 179454
#261111 11:02:41 server id 1  end_log_pos 179562 CRC32 0x577fff63 	Query	thread_id=1448	exec_time=0	error_code=0
SET TIMESTAMP=1794369761/*!*/;
BEGIN
/*!*/;
# at 179562
#261111 11:02:41 server id 1  end_log_pos 179661 CRC32 0x3bd58737 	Table_map: `db_stack_underflow`.`public_posts` mapped to number 186
# at 179661
#261111 11:02:41 server id 1  end_log_pos 179967 CRC32 0x351ef37d 	Update_rows: table id 186 flags: STMT_END_F
### UPDATE `db_stack_underflow`.`public_posts`
### WHERE
###   @1='c3227fa4-903b-45ed-8064-94ec7ac503c7'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CDP tick mwbleg8u'
###   @4='CDP tick post mwbleg8u'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369721
###   @9=1794369721
###   @10=NULL
### SET
###   @1='c3227fa4-903b-45ed-8064-94ec7ac503c7'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='CDP tick mwbleg8u'
###   @4='CDP tick post mwbleg8u'
###   @5=1
###   @6=NULL
###   @7=0
###   @8=1794369721
###   @9=1794369761
###   @10=1794369761
# at 179967
#261111 11:02:41 server id 1  end_log_pos 179998 CRC32 0xabd633d5 	Xid = 16478
COMMIT/*!*/;
# at 179998
#261111 11:03:05 server id 1  end_log_pos 180077 CRC32 0x6b775a44 	Anonymous_GTID	last_committed=342	sequence_number=343	rbr_only=yes	original_committed_timestamp=1794369785066571	immediate_commit_timestamp=1794369785066571	transaction_length=562
/*!50718 SET TRANSACTION ISOLATION LEVEL READ COMMITTED*//*!*/;
# original_commit_timestamp=1794369785066571 (2026-11-11 11:03:05.066571 SE Asia Standard Time)
# immediate_commit_timestamp=1794369785066571 (2026-11-11 11:03:05.066571 SE Asia Standard Time)
/*!80001 SET @@session.original_commit_timestamp=1794369785066571*//*!*/;
/*!80014 SET @@session.original_server_version=80030*//*!*/;
/*!80014 SET @@session.immediate_server_version=80030*//*!*/;
SET @@SESSION.GTID_NEXT= 'ANONYMOUS'/*!*/;
# at 180077
#261111 11:03:05 server id 1  end_log_pos 180166 CRC32 0x20053777 	Query	thread_id=1454	exec_time=0	error_code=0
SET TIMESTAMP=1794369785/*!*/;
/*!\C cp850 *//*!*/;
SET @@session.character_set_client=4,@@session.collation_connection=4,@@session.collation_server=255/*!*/;
BEGIN
/*!*/;
# at 180166
#261111 11:03:05 server id 1  end_log_pos 180268 CRC32 0xdb747b31 	Table_map: `db_stack_underflow`.`notifications` mapped to number 187
# at 180268
#261111 11:03:05 server id 1  end_log_pos 180529 CRC32 0xe0cc8d9d 	Delete_rows: table id 187 flags: STMT_END_F
### DELETE FROM `db_stack_underflow`.`notifications`
### WHERE
###   @1='ee8eb16a-f005-44bd-bb4f-42f7c4c33d3c'
###   @2='52251231-7876-4b66-9ac8-758d3bec9732'
###   @3='cd044d0b-723f-4f97-b81a-e58d35eb3797'
###   @4='comment'
###   @5='kimi commented on your post'
###   @6='comment for stats check'
###   @7='comment'
###   @8='f5ee2a0f-0bf5-4798-a463-b2095599d949'
###   @9=0
###   @10=1794369667
# at 180529
#261111 11:03:05 server id 1  end_log_pos 180560 CRC32 0xf1c8e34a 	Xid = 16521
COMMIT/*!*/;
# at 180560
#261111 13:31:15 server id 1  end_log_pos 180583 CRC32 0x69119b85 	Stop
SET @@SESSION.GTID_NEXT= 'AUTOMATIC' /* added by mysqlbinlog */ /*!*/;
DELIMITER ;
# End of log file
/*!50003 SET COMPLETION_TYPE=@OLD_COMPLETION_TYPE*/;
/*!50530 SET @@SESSION.PSEUDO_SLAVE_MODE=0*/;
