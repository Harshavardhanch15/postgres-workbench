/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping & Orders
Script       : 01_carts_data.sql
Description  : Inserts shopping carts for users.
===============================================================================
*/

INSERT INTO carts (
    user_id
)
SELECT 
    user_id
FROM users
WHERE user_id BETWEEN 1 AND 10;