/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : User Management
Script       : 02_roles_data.sql
Description  : Inserts sample application roles.
===============================================================================
*/

INSERT INTO roles (

    role_name,
    description 
)
VALUES
(
    'CUSTOMER',
    'Standard ecommerce customer.'
),
(
    'ADMIN',
    'Ecommerce platform administrator.'
),
(
    'SUPPORT',
    'Customer support staff.'
),
(
    'MANAGER',
    'Ecommerce business manager.'
);