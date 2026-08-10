-- ============================================================
-- Script  : 03_role_inheritance.sql
-- Purpose : Configure role memberships
-- ============================================================


GRANT ecommerce_app_rw TO ecommerce_app;

GRANT ecommerce_reporting_ro TO ecommerce_reporting;

GRANT ecommerce_readonly_ro TO ecommerce_readonly;

GRANT ecommerce_migration_role TO ecommerce_migration;