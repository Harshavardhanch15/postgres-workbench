-- ============================================================
-- Script  : 08_validation.sql
-- Purpose : Validate database infrastructure
-- ============================================================

-- Current connected user
SELECT current_user;

-- Current database
SELECT current_database();

-- List all roles
SELECT
    rolname,
    rolcanlogin,
    rolsuper,
    rolcreatedb,
    rolcreaterole,
    rolinherit
FROM pg_roles
ORDER BY rolname;

-- List all databases
SELECT
    datname,
    pg_catalog.pg_get_userbyid(datdba) AS owner
FROM pg_database
ORDER BY datname;