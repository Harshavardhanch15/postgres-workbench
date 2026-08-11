/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Script       : 03_products_data.sql
Description  : Inserts sample products.
===============================================================================
*/

INSERT INTO products (
    category_id,
    brand_id,
    sku,
    product_name,
    short_description,
    long_description,
    price,
    is_active
)

SELECT 
    c.category_id,
    b.brand_id,
    p.sku,
    p.product_name,
    p.short_description,
    p.long_description,
    p.price,
    p.is_active

FROM
(
    VALUES
    (
        'Mobile Phones',
        'Samsung',
        'SAM-GAL-S24',
        'Samsung Galaxy S24',
        'Samsung flagship smartphone.',
        'A premium smartphone with high performance and advanced camera capabilities.',
        74999.00,
        TRUE
    ),
    (
        'Mobile Phones',
        'Apple',
        'APP-IPH-15',
        'Apple iPhone 15',
        'Apple smartphone with advanced features.',
        'A modern Apple smartphone with powerful performance and high quality camera.',
        69999.00,
        TRUE
    ),
     (
        'Mobile Phones',
        'Apple',
        'APP-IPH-15P',
        'Apple iPhone 15 Pro',
        'Premium Apple smartphone.',
        'Professional-grade smartphone with advanced performance and camera capabilities.',
        129999.00,
        TRUE
    ),
    (
        'Laptops',
        'Dell',
        'DEL-XPS-13',
        'Dell XPS 13',
        'Compact premium laptop.',
        'A lightweight premium laptop designed for productivity and professional workloads.',
        99999.00,
        TRUE
    ),
    (
        'Laptops',
        'HP',
        'HP-PAV-15',
        'HP Pavilion 15',
        'Everyday performance laptop.',
        'A versatile laptop suitable for office work, education, and everyday computing.',
        64999.00,
        TRUE
    ),
    (
        'Laptops',
        'Lenovo',
        'LEN-THK-E14',
        'Lenovo ThinkPad E14',
        'Business-oriented laptop.',
        'A reliable business laptop designed for productivity and professional workloads.',
        72999.00,
        TRUE
    ),
    (
        'Headphones',
        'Sony',
        'SON-WH-1000',
        'Sony WH-1000XM5',
        'Premium wireless headphones.',
        'Noise cancelling wireless headphones designed for high quality audio.',
        29999.00,
        TRUE
    ),
    (
        'Headphones',
        'Samsung',
        'SAM-BUDS-2',
        'Samsung Galaxy Buds',
        'Wireless earbuds.',
        'Compact wireless earbuds designed for everyday listening.',
        8999.00,
        TRUE
    ),
    (
        'Cameras',
        'Sony',
        'SON-A7-IV',
        'Sony Alpha A7 IV',
        'Full-frame mirrorless camera.',
        'A professional mirrorless camera designed for photography and video production.',
        189999.00,
        TRUE
    ),
    (
        'Mens Clothing',
        'Nike',
        'NIK-MEN-TSH-001',
        'Nike Mens T-Shirt',
        'Casual sports t-shirt.',
        'Comfortable sportswear suitable for casual use and light training.',
        1999.00,
        TRUE
    ),
    (
        'Womens Clothing',
        'Adidas',
        'ADI-WOM-TSH-001',
        'Adidas Womens T-Shirt',
        'Comfortable womens t-shirt.',
        'Lightweight sportswear designed for everyday comfort and training.',
        2299.00,
        TRUE
    ),
    (
        'Shoes',
        'Nike',
        'NIK-AIR-MAX-001',
        'Nike Air Max',
        'Sports running shoes.',
        'Comfortable running shoes designed for daily training and outdoor activities.',
        8999.00,
        TRUE
    ),
    (
        'Shoes',
        'Adidas',
        'ADI-ULT-001',
        'Adidas Ultraboost',
        'Premium running shoes.',
        'High-performance running shoes designed for comfort and long-distance running.',
        11999.00,
        TRUE
    ),
    (
        'Shoes',
        'Puma',
        'PUM-RUN-001',
        'Puma Running Shoes',
        'Lightweight running shoes.',
        'Running shoes designed for everyday workouts and outdoor activities.',
        5999.00,
        TRUE
    ),
    (
        'Furniture',
        'Philips',
        'PHI-DESK-LAMP',
        'Philips Desk Lamp',
        'LED desk lamp.',
        'Energy efficient LED lighting suitable for home offices and study spaces.',
        2499.00,
        TRUE
    ),
    (
        'Kitchen Appliances',
        'LG',
        'LG-MICRO-001',
        'LG Microwave Oven',
        'Kitchen microwave oven.',
        'A modern microwave oven designed for convenient everyday cooking.',
        12999.00,
        TRUE
    ),
    (
        'Kitchen Appliances',
        'Whirlpool',
        'WHI-MIX-001',
        'Whirlpool Mixer Grinder',
        'Kitchen mixer grinder.',
        'A practical kitchen appliance for grinding and mixing everyday ingredients.',
        4999.00,
        TRUE
    ),
    (
        'Technology Books',
        'Pearson',
        'PEA-JAVA-001',
        'Java Programming Guide',
        'Java programming book.',
        'A technical reference covering Java programming concepts and development practices.',
        1499.00,
        TRUE
    ),
    (
        'Technology Books',
        'Penguin',
        'PEN-SQL-001',
        'Database Fundamentals',
        'Database learning book.',
        'An introductory book covering relational databases and SQL concepts.',
        999.00,
        TRUE
    ),
    (
        'Business Books',
        'Penguin',
        'PEN-BUS-001',
        'Business Strategy',
        'Business strategy book.',
        'A practical guide to understanding business strategy and decision making.',
        799.00,
        TRUE
    ),
    (
        'Fitness Equipment',
        'Nike',
        'NIK-YOGA-001',
        'Nike Yoga Mat',
        'Exercise and yoga mat.',
        'A durable exercise mat suitable for yoga, stretching, and home workouts.',
        1999.00,
        TRUE
    ),
    (
        'Fitness Equipment',
        'Adidas',
        'ADI-DUMB-001',
        'Adidas Dumbbells',
        'Fitness dumbbells.',
        'Compact dumbbells suitable for strength training and home workouts.',
        2999.00,
        TRUE
    ),
    (
        'Outdoor Sports',
        'Puma',
        'PUM-FOOT-001',
        'Puma Football',
        'Outdoor football.',
        'A durable football designed for recreational outdoor games.',
        1499.00,
        TRUE
    )
) AS p 
(
    category_name,
    brand_name,
    sku,
    product_name,
    short_description,
    long_description,
    price,
    is_active
)
JOIN categories c
    ON c.category_name = p.category_name
JOIN brands b
    ON b.brand_name = p.brand_name;