/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Script       : 01_categories_data.sql
Description  : Inserts sample product categories.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : ROOT CATEGORIES
===============================================================================
*/

INSERT INTO categories (
    category_name,
    description
)
VALUES
(
    'Electronics',
    'Electronic devices and accessories.'
),
(
    'Clothing',
    'Clothing and fashion products.'
),
(
    'Home & Kitchen',
    'Products for home and kitchen.'
),
(
    'Books',
    'Books and reading materials.'
),
(
    'Sports',
    'Sports and fitness products.'
);


/*
===============================================================================
SECTION 2 : CHILD CATEGORIES
===============================================================================
*/

INSERT INTO categories (
    parent_category_id,
    category_name,
    description
)

SELECT 
    c.category_id,
    v.category_name,
    v.description
FROM 
(
    VALUES
        (
            'Electronics',
            'Mobile Phones',
            'Smartphones and mobile devices.'
        ),
        (
            'Electronics',
            'Laptops',
            'Laptops and notebook computers.'
        ),
        (
            'Electronics',
            'Headphones',
            'Wired and wireless headphones.'
        ),
        (
            'Electronics',
            'Cameras',
            'Digital cameras and accessories.'
        ),
        (
            'Clothing',
            'Mens Clothing',
            'Clothing products for men.'
        ),
        (
            'Clothing',
            'Womens Clothing',
            'Clothing products for women.'
        ),
        (
            'Clothing',
            'Shoes',
            'Footwear and shoes.'
        ),
        (
            'Home & Kitchen',
            'Furniture',
            'Furniture products for homes.'
        ),
         (
            'Home & Kitchen',
            'Kitchen Appliances',
            'Appliances used in kitchens.'
        ),
        (
            'Home & Kitchen',
            'Home Decor',
            'Decorative products for homes.'
        ),
        (
            'Books',
            'Technology Books',
            'Books related to technology and programming.'
        ),
        (
            'Books',
            'Business Books',
            'Business and management books.'
        ),
        (
            'Sports',
            'Fitness Equipment',
            'Equipment used for fitness and exercise.'
        ),
        (
            'Sports',
            'Outdoor Sports',
            'Products for outdoor sports activities.'
        )
) AS V(parent_category_name, category_name, description)
JOIN categories c 
    ON c.category_name = v.parent_category_name;