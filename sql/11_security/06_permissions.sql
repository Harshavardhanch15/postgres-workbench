-- ============================================================
-- Script  : 06_permissions.sql
-- Purpose : Grant database access to application roles
-- Executed By : postgres
-- ============================================================

GRANT CONNECT ON DATABASE ecommerce_db TO ecommerce_admin;

GRANT CONNECT ON DATABASE ecommerce_db TO ecommerce_app;

GRANT CONNECT ON DATABASE ecommerce_db TO ecommerce_reporting;

GRANT CONNECT ON DATABASE ecommerce_db TO ecommerce_readonly;

GRANT CONNECT ON DATABASE ecommerce_db TO ecommerce_migration;