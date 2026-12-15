
-- =====================================================
-- Project: Small Business Sales and Profit Tracking System
-- Student: NIYIGENA Bonnette
-- Student ID: 20252SEN266
-- Group: I
-- Task: 04 - Archive Logging
-- =====================================================

-- 1. Check current archive log mode
SELECT name, open_mode, log_mode
FROM v$database;

-- 2. Explanation
-- Archive logging is configured at the CDB level, not PDB level.
-- A PDB shares the redo log infrastructure of its CDB.
-- Therefore, changing archive mode affects the entire CDB.
-- It requires SYSDBA privileges and restarting the whole CDB.

-- 3. Commands executed on the local installation
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;

-- 4. Final verification
SELECT name, open_mode, log_mode
FROM v$database;
