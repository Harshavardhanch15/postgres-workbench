-- ============================================================
-- Script  : 02_create_login_roles.sql
-- Purpose : Create login roles
-- ============================================================

CREATE ROLE ecommerce_admin
LOGIN
PASSWORD 'ChangeMe_Admin'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT;

CREATE ROLE ecommerce_app
LOGIN
PASSWORD 'ChangeMe_App'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT;

CREATE ROLE ecommerce_reporting
LOGIN
PASSWORD 'ChangeMe_Reporting'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT;

CREATE ROLE ecommerce_readonly
LOGIN
PASSWORD 'ChangeMe_ReadOnly'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT;

CREATE ROLE ecommerce_migration
LOGIN
PASSWORD 'ChangeMe_Migration'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT;