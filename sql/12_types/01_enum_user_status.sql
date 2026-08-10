/*
========================================================

Project     : PostgreSQL Workbench

Module      : User Management

Script      : 01_enum_user_status.sql

Description : User Status Enum

========================================================
*/


CREATE TYPE enum_user_status AS ENUM 
(

    'ACTIVE',
    'INACTIVE',
    'BLOCKED'

);