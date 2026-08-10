/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Table        : products
Script       : 03_products.sql
Author       : Harsha
Description  : Creates the products table and related metadata.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE products (

    product_id BIGINT GENERATED ALWAYS AS IDENTITY,
    category_id BIGINT NOT NULL,
    brand_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    short_description TEXT,
    long_description TEXT,
    price NUMERIC(10,2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT fk_products_categories FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT fk_products_brands FOREIGN KEY (brand_id) REFERENCES brands (brand_id),
    CONSTRAINT uk_products_sku UNIQUE (sku),
    CONSTRAINT ck_products_price CHECK(
        price >=0
    )


);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE products IS
'Stores products available in the ecommerce platform.';

COMMENT ON COLUMN products.product_id IS
'Primary key of the products table.';

COMMENT ON COLUMN products.category_id IS
'References the category of the product.';

COMMENT ON COLUMN products.brand_id IS
'References the brand of the product.';

COMMENT ON COLUMN products.sku IS
'Unique stock keeping unit of the product.';

COMMENT ON COLUMN products.product_name IS
'Display name of the product.';

COMMENT ON COLUMN products.short_description IS
'Short description shown in product listings.';

COMMENT ON COLUMN products.long_description IS
'Detailed product description.';

COMMENT ON COLUMN products.price IS
'Selling price of the product.';

COMMENT ON COLUMN products.is_active IS
'Indicates whether the product is active.';

COMMENT ON COLUMN products.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN products.updated_at IS
'Timestamp when the record was last updated.';


/*
===============================================================================
SECTION 3 : INDEXES
===============================================================================
*/

-- No manual indexes required.
-- PostgreSQL automatically creates indexes for:
-- 1. PRIMARY KEY
-- 2. UNIQUE (sku)


/*
===============================================================================
SECTION 4 : VALIDATION
===============================================================================
*/

-- \d products

-- \d+ products

-- SELECT * FROM products;