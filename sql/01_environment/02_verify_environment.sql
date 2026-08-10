/*
==========================================================
Project      : PostgreSQL Workbench
Module       : Environment
Script       : 02_verify_environment.sql
Description  : Verify current PostgreSQL environment
==========================================================
*/


SELECT version();

SELECT current_database();

SELECT current_user;

SELECT now();

SELECT current_date;

SELECT current_time;