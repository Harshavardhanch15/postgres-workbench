-- | Role                | LOGIN   | CREATE DB | CREATE ROLE   | CREATE TABLE   | SELECT  | INSERT   | UPDATE  | DELETE   |
-- | ------------------- | :---:   | :-------: | :---------:   | :----------:   | :----:  | :----:  | :----:  | :----:   |
-- | postgres            |   ✅   |     ✅     |      ✅      |       ✅      |    ✅   |    ✅   |    ✅   |    ✅   |
-- | ecommerce_admin     |   ✅   |     ❌     |      ❌      |       ✅      |    ✅   |    ✅   |    ✅   |    ✅   |
-- | ecommerce_app       |   ✅   |     ❌     |      ❌      |       ❌      |    ✅   |    ✅   |    ✅   |    ✅   |
-- | ecommerce_reporting |   ✅   |     ❌     |      ❌      |       ❌      |    ✅   |    ❌   |    ❌   |    ❌   |
-- | ecommerce_readonly  |   ✅   |     ❌     |      ❌      |       ❌      |    ✅   |    ❌   |    ❌   |    ❌   |
-- | ecommerce_migration |   ✅   |     ❌     |      ❌      |       ✅      |    ✅   |    ✅   |    ✅   |    ✅   |


-- ============================================================
-- Script  : 01_create_group_roles.sql
-- Purpose : Create group roles for the Ecommerce application
-- Author  : Harsha
-- ============================================================

CREATE ROLE ecommerce_app_rw
NOLOGIN
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT;

CREATE ROLE ecommerce_reporting_ro
NOLOGIN
NOSUPERUSER
NOCREATEDB
NOCREATEDB
NOCREATEROLE
NOINHERIT;

CREATE ROLE ecommerce_readonly_ro
NOLOGIN
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT;

CREATE ROLE ecommerce_migration_role
NOLOGIN
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT;