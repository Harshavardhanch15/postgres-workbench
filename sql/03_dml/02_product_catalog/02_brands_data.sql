/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Script       : 02_brands_data.sql
Description  : Inserts sample product brands.
===============================================================================
*/

INSERT INTO brands 
(
    brand_name,
    description,
    website,
    is_active
)
VALUES
(
    'Samsung',
    'Consumer electronics and technology products.',
    'https://www.samsung.com',
    TRUE
),
(
    'Apple',
    'Consumer electronics, computers , and mobile devices.',
    'https://www.apple.com',
    TRUE

),
(
    'Sony',
    'Electronics, entertainment, and audio products.',
    'https://www.sony.com',
    TRUE
),
(
    'Dell',
    'Computers, laptops, and technology products.',
    'https://www.dell.com',
    TRUE
),
(
    'HP',
    'Computers, printers, and technology products.',
    'https://www.hp.com',
    TRUE
),
(
    'Lenovo',
    'Computers, laptops, and smart devices.',
    'https://www.lenovo.com',
    TRUE
),
(
    'Nike',
    'Sportswear, footwear, and athletic products.',
    'https://www.nike.com',
    TRUE
),
(
    'Adidas',
    'Sportswear, footwear, and athletic products.',
    'https://www.adidas.com',
    TRUE
),
(
    'Puma',
    'Sportswear, footwear, and accessories.',
    'https://www.puma.com',
    TRUE
),
(
    'Philips',
    'Consumer electronics and home appliances.',
    'https://www.philips.com',
    TRUE
),
(
    'LG',
    'Consumer electronics and home appliances.',
    'https://www.lg.com',
    TRUE
),
(
    'Whirlpool',
    'Home and kitchen appliances.',
    'https://www.whirlpool.com',
    TRUE
),
(
    'Penguin',
    'Books and publishing.',
    'https://www.penguin.com',
    TRUE
),
(
    'Pearson',
    'Educational and technology books.',
    'https://www.pearson.com',
    TRUE
),
(
    'Nike Training',
    'Fitness and training products.',
    'https://www.nike.com',
    TRUE
);