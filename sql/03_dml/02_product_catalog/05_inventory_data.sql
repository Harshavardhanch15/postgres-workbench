/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Script       : 05_inventory_data.sql
Description  : Inserts inventory records for products.
===============================================================================
*/

INSERT INTO inventory
(
    product_id,
    quantity,
    reserved_quantity,
    reorder_level
)
SELECT
    p.product_id,
    i.quantity,
    i.reserved_quantity,
    i.reorder_level
FROM
(
    VALUES
        ('SAM-GAL-S24',     50,  5, 10),
        ('APP-IPH-15',      40,  4, 10),
        ('APP-IPH-15P',     25,  3,  5),
        ('DEL-XPS-13',      20,  2,  5),
        ('HP-PAV-15',       35,  5, 10),
        ('LEN-THK-E14',     30,  4, 8),
        ('SON-WH-1000',     45,  6, 10),
        ('SAM-BUDS-2',      60,  8, 15),
        ('SON-A7-IV',       15,  2, 5),
        ('NIK-MEN-TSH-001', 100, 10, 20),
        ('ADI-WOM-TSH-001', 90,  8, 20),
        ('NIK-AIR-MAX-001', 70,  7, 15),
        ('ADI-ULT-001',     55,  5, 10),
        ('PUM-RUN-001',     80,  10, 20),
        ('PHI-DESK-LAMP',   65,  5, 15),
        ('LG-MICRO-001',    30,  3, 8),
        ('WHI-MIX-001',     40,  5, 10),
        ('PEA-JAVA-001',    75,  5, 15),
        ('PEN-SQL-001',     90, 10, 20),
        ('PEN-BUS-001',     50,  4, 10),
        ('NIK-YOGA-001',    85,  8, 15),
        ('ADI-DUMB-001',    45,  5, 10),
        ('PUM-FOOT-001',    65,  6, 15)
) AS i
(
    sku,
    quantity,
    reserved_quantity,
    reorder_level
)
JOIN products p
    ON p.sku = i.sku;