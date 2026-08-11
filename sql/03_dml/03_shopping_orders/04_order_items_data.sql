/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping & Orders
Script       : 04_order_items_data.sql
Description  : Inserts items belonging to customer orders.
===============================================================================
*/

INSERT INTO order_items 
(
    order_id,
    product_id,
    product_name,
    sku,
    unit_price,
    quantity,
    line_total
)
SELECT 
    o.order_id,
    p.product_id,
    p.product_name,
    p.sku,
    p.price,
    v.quantity,
    p.price * v.quantity
FROM 
(
    VALUES 
        ('ORD-100001', 'SAM-GAL-S24', 1),
        ('ORD-100001', 'SAM-BUDS-2',  2),

        ('ORD-100002', 'APP-IPH-15',  1),
        ('ORD-100002', 'SON-WH-1000', 1),

        ('ORD-100003', 'DEL-XPS-13',  1),
        ('ORD-100003', 'SON-WH-1000', 1),

        ('ORD-100004', 'NIK-AIR-MAX-001', 2),

        ('ORD-100005', 'HP-PAV-15',   1),
        ('ORD-100005', 'PEN-SQL-001', 2),

        ('ORD-100006', 'LEN-THK-E14', 1),
        ('ORD-100006', 'NIK-YOGA-001', 1),

        ('ORD-100007', 'ADI-ULT-001', 1),
        ('ORD-100007', 'PUM-FOOT-001', 1),

        ('ORD-100008', 'LG-MICRO-001', 1),
        ('ORD-100008', 'WHI-MIX-001',  1),

        ('ORD-100009', 'PEA-JAVA-001', 1),
        ('ORD-100009', 'PEN-BUS-001',  1),

        ('ORD-100010', 'NIK-MEN-TSH-001', 2),
        ('ORD-100010', 'ADI-WOM-TSH-001', 1)
) AS v 
(
    order_number,
    sku,
    quantity
)
JOIN orders o 
    ON o.order_number = v.order_number
JOIN products p
    ON p.sku = v.sku;