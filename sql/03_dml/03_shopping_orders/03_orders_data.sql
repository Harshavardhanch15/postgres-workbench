/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping & Orders
Script       : 03_orders_data.sql
Description  : Inserts sample customer orders.
===============================================================================
*/

INSERT INTO orders 
(
    order_number,
    user_id,
    total_amount,
    order_status
)
SELECT 
    v.order_number,
    c.user_id,
    v.total_amount,
    v.order_status
FROM
(
    VALUES
        ('ORD-100001', 1,  92997.00, 'PAID'),
        ('ORD-100002', 2,  99998.00, 'CONFIRMED'),
        ('ORD-100003', 3, 102998.00, 'SHIPPED'),
        ('ORD-100004', 4, 17998.00, 'DELIVERED'),
        ('ORD-100005', 5, 66997.00, 'PAID'),
        ('ORD-100006', 6, 74998.00, 'CONFIRMED'),
        ('ORD-100007', 7, 13498.00, 'SHIPPED'),
        ('ORD-100008', 8, 17998.00, 'PENDING'),
        ('ORD-100009', 9, 2298.00, 'DELIVERED'),
        ('ORD-100010', 10, 6297.00, 'CANCELLED')       

) AS v 
(
    order_number,
    cart_id,
    total_amount,
    order_status
)

JOIN carts c 
    ON c.cart_id =v.cart_id;