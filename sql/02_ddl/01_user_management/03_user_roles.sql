/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : User Management
Table        : User Roles
Script       : 03_user_roles.sql
Author       : Harsha
Description  : Creates the user roles table and related metadata.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/
CREATE TABLE user_roles(
    user_role_id BIGINT GENERATED ALWAYS AS IDENTITY,
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_user_roles PRIMARY KEY (user_role_id),
    CONSTRAINT fk_user_roles_users FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_user_roles_roles FOREIGN KEY (role_id) REFERENCES roles (role_id),
    CONSTRAINT uk_user_roles_user_role UNIQUE (user_id,role_id)

);


/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE user_roles IS
'Stores user roles of the ecommerce platform.';

COMMENT ON COLUMN user_roles.user_role_id IS 
'Primary key of the user roles table.';

COMMENT ON COLUMN user_roles.user_id IS 
'References the user assigned to the role.';

COMMENT ON COLUMN user_roles.role_id IS 
'References the assigned role.';

COMMENT ON COLUMN user_roles.assigned_at IS
'Timestamp when the record was assigned.';



/*
===============================================================================
SECTION 3 : VALIDATION
===============================================================================
*/

-- Describe table

-- \d user_roles

-- List tables

-- \dt

-- View comments

-- \d+ user_roles

-- SELECT * FROM user_roles;