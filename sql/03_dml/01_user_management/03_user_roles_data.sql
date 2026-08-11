/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : User Management
Script       : 03_user_roles_data.sql
Description  : Assigns roles to sample users.
===============================================================================
*/




INSERT INTO user_roles (
    user_id,
    role_id
)
SELECT 
    u.user_id,
    r.role_id
FROM users u 
JOIN roles r 
    ON r.role_name = 
        CASE 
            WHEN u.user_id IN (1,2)
                THEN 'ADMIN'
            WHEN u.user_id IN (3,4,5)
                THEN 'MANAGER'
            WHEN u.user_id BETWEEN 6 AND 10
                THEN 'SUPPORT'
            
            ELSE 'CUSTOMER'
        END
WHERE u.user_id BETWEEN 1 AND 55;





---------------------------------------------------------------------
-- SELECT
--     u.user_id,
--     u.email,
--     r.role_id,
--     r.role_name
-- FROM users u
-- JOIN roles r
--     ON r.role_name =
--        CASE
--            WHEN u.user_id IN (1, 2)
--                THEN 'ADMIN'
--            WHEN u.user_id IN (3, 4, 5)
--                THEN 'MANAGER'
--            WHEN u.user_id BETWEEN 6 AND 10
--                THEN 'SUPPORT'
--            ELSE 'CUSTOMER'
--        END
-- WHERE u.user_id BETWEEN 1 AND 55
-- ORDER BY u.user_id;
            
