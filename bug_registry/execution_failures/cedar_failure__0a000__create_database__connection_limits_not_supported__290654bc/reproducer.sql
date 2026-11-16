-- Reproducer for cedar_failure__0a000__create_database__connection_limits_not_supported__290654bc
-- Signature: CEDAR_FAILURE|0A000|CREATE DATABASE|connection limits not supported
-- Reduced from V20260821_120637__.sql: 44 -> 2 statements, 6 oracle runs
-- Postgres runs every statement cleanly

-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Corporate HR & Project Management System
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0a: Drop the archival database first and in complete
-- isolation from any other statement. DROP DATABASE (and
-- CREATE DATABASE) can only run as a standalone, autocommitted
-- statement and can never appear inside a pipeline/transaction
-- block together with other SQL, so it must be the very first
-- statement executed in this script with nothing batched
-- around it.
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_hr_archive;

-- ------------------------------------------------------------
-- STEP 0b: Create the secondary archival database for
-- historical reporting purposes. This, too, must remain a
-- standalone statement, immediately following the DROP above,
-- with no BEGIN/COMMIT wrapping it. NOTE: CREATE DATABASE does
-- not accept CURRENT_USER as an owner token, so the OWNER
-- clause is omitted entirely and the database will simply be
-- owned by whichever role executes this statement.
-- ------------------------------------------------------------
CREATE DATABASE corporate_hr_archive
    ENCODING = 'UTF8'
    CONNECTION LIMIT = -1;
