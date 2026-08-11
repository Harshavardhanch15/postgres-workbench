/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping & Orders
Script       : 02_cart_items_data.sql
Description  : Inserts products into shopping carts.
===============================================================================
*/

INSERT INTO cart_items 
(
    cart_id,
    product_id,
    quantity
)
SELECT 
    c.cart_id,
    p.product_id,
    v.quantity

FROM 
(
    VALUES
        (1, 'SAM-GAL-S24', 1),
        (1, 'SAM-BUDS-2',  2),

        (2, 'APP-IPH-15',  1),
        (2, 'SON-WH-1000', 1),

        (3, 'DEL-XPS-13',  1),
        (3, 'SON-WH-1000', 1),

        (4, 'NIK-AIR-MAX-001', 2),

        (5, 'HP-PAV-15', 1),
        (5, 'PEN-SQL-001', 2),

        (6, 'LEN-THK-E14', 1),
        (6, 'NIK-YOGA-001', 1),

        (7, 'ADI-ULT-001', 1),
        (7, 'PUM-FOOT-001', 1),

        (8, 'LG-MICRO-001', 1),
        (8, 'WHI-MIX-001', 1),

        (9, 'PEA-JAVA-001', 1),
        (9, 'PEN-BUS-001', 1),

        (10, 'NIK-MEN-TSH-001', 2),
        (10, 'ADI-WOM-TSH-001', 1)
) AS v(cart_number,sku,quantity)
JOIN carts c
    ON c.cart_id = v.cart_number
JOIN products p
    ON p.sku =v.sku;