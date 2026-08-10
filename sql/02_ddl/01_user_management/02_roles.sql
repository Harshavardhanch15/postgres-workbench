/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : User Management
Table        : Roles
Script       : 02_roles.sql
Author       : Harsha
Description  : Creates the roles table and related metadata.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/
CREATE TABLE roles(

role_id BIGINT GENERATED ALWAYS AS IDENTITY ,
role_name VARCHAR(50) NOT NULL,
description TEXT ,
created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


CONSTRAINT pk_roles PRIMARY KEY (role_id),
CONSTRAINT uk_roles_role_name UNIQUE (role_name)

);


/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE roles IS
'Stores roles of the ecommerce platform.';

COMMENT ON COLUMN roles.role_id IS 
'Primary key of the roles table.';

COMMENT ON COLUMN roles.role_name IS 
'Unique name of the role.';

COMMENT ON COLUMN roles.description IS 
'Description of the role.';

COMMENT ON COLUMN roles.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN roles.updated_at IS
'Timestamp when the record was last updated.';

/*
===============================================================================
SECTION 3 : VALIDATION
===============================================================================
*/

-- Describe table

-- \d roles

-- List tables

-- \dt

-- View comments

-- \d+ roles

-- SELECT * FROM roles;