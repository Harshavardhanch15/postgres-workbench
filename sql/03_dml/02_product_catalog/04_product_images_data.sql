/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Script       : 04_product_images_data.sql
Description  : Inserts sample product images.
===============================================================================
*/

INSERT INTO product_images 
(
    product_id,
    image_url,
    alt_text,
    display_order,
    is_primary
)
SELECT
    p.product_id,
    i.image_url,
    i.alt_text,
    i.display_order,
    i.is_primary
FROM
(
    VALUES
   (
        'SAM-GAL-S24',
        'https://example.com/products/samsung-galaxy-s24-1.jpg',
        'Samsung Galaxy S24 front view',
        1,
        TRUE
    ),
    (
        'SAM-GAL-S24',
        'https://example.com/products/samsung-galaxy-s24-2.jpg',
        'Samsung Galaxy S24 rear view',
        2,
        FALSE
    ),

    (
        'APP-IPH-15',
        'https://example.com/products/iphone-15-1.jpg',
        'Apple iPhone 15 front view',
        1,
        TRUE
    ),
    (
        'APP-IPH-15',
        'https://example.com/products/iphone-15-2.jpg',
        'Apple iPhone 15 rear view',
        2,
        FALSE
    ),

    (
        'APP-IPH-15P',
        'https://example.com/products/iphone-15-pro-1.jpg',
        'Apple iPhone 15 Pro front view',
        1,
        TRUE
    ),

    (
        'DEL-XPS-13',
        'https://example.com/products/dell-xps-13-1.jpg',
        'Dell XPS 13 laptop',
        1,
        TRUE
    ),
    (
        'DEL-XPS-13',
        'https://example.com/products/dell-xps-13-2.jpg',
        'Dell XPS 13 side view',
        2,
        FALSE
    ),

    (
        'HP-PAV-15',
        'https://example.com/products/hp-pavilion-15-1.jpg',
        'HP Pavilion 15 laptop',
        1,
        TRUE
    ),

    (
        'LEN-THK-E14',
        'https://example.com/products/lenovo-thinkpad-e14-1.jpg',
        'Lenovo ThinkPad E14',
        1,
        TRUE
    ),

    (
        'SON-WH-1000',
        'https://example.com/products/sony-wh-1000xm5-1.jpg',
        'Sony wireless headphones',
        1,
        TRUE
    ),
    (
        'SON-WH-1000',
        'https://example.com/products/sony-wh-1000xm5-2.jpg',
        'Sony wireless headphones side view',
        2,
        FALSE
    ),

    (
        'SAM-BUDS-2',
        'https://example.com/products/samsung-galaxy-buds-1.jpg',
        'Samsung Galaxy Buds',
        1,
        TRUE
    ),

    (
        'SON-A7-IV',
        'https://example.com/products/sony-a7-iv-1.jpg',
        'Sony Alpha A7 IV camera',
        1,
        TRUE
    ),

    (
        'NIK-MEN-TSH-001',
        'https://example.com/products/nike-mens-tshirt-1.jpg',
        'Nike mens t-shirt',
        1,
        TRUE
    ),

    (
        'ADI-WOM-TSH-001',
        'https://example.com/products/adidas-womens-tshirt-1.jpg',
        'Adidas womens t-shirt',
        1,
        TRUE
    ),

    (
        'NIK-AIR-MAX-001',
        'https://example.com/products/nike-air-max-1.jpg',
        'Nike Air Max shoes',
        1,
        TRUE
    ),
    (
        'ADI-ULT-001',
        'https://example.com/products/adidas-ultraboost-1.jpg',
        'Adidas Ultraboost shoes',
        1,
        TRUE
    ),

    (
        'PUM-RUN-001',
        'https://example.com/products/puma-running-shoes-1.jpg',
        'Puma running shoes',
        1,
        TRUE
    ),

    (
        'PHI-DESK-LAMP',
        'https://example.com/products/philips-desk-lamp-1.jpg',
        'Philips desk lamp',
        1,
        TRUE
    ),

    (
        'LG-MICRO-001',
        'https://example.com/products/lg-microwave-1.jpg',
        'LG microwave oven',
        1,
        TRUE
    ),

    (
        'WHI-MIX-001',
        'https://example.com/products/whirlpool-mixer-1.jpg',
        'Whirlpool mixer grinder',
        1,
        TRUE
    ),

    (
        'PEA-JAVA-001',
        'https://example.com/products/java-programming-guide-1.jpg',
        'Java programming book',
        1,
        TRUE
    ),

    (
        'PEN-SQL-001',
        'https://example.com/products/database-fundamentals-1.jpg',
        'Database fundamentals book',
        1,
        TRUE
    ),

    (
        'PEN-BUS-001',
        'https://example.com/products/business-strategy-1.jpg',
        'Business strategy book',
        1,
        TRUE
    ),

    (
        'NIK-YOGA-001',
        'https://example.com/products/nike-yoga-mat-1.jpg',
        'Nike yoga mat',
        1,
        TRUE
    ),

    (
        'ADI-DUMB-001',
        'https://example.com/products/adidas-dumbbells-1.jpg',
        'Adidas dumbbells',
        1,
        TRUE
    ),

    (
        'PUM-FOOT-001',
        'https://example.com/products/puma-football-1.jpg',
        'Puma football',
        1,
        TRUE
    )
) AS i
(
    sku,
    image_url,
    alt_text,
    display_order,
    is_primary
)
JOIN products p 
        ON p.sku = i.sku;