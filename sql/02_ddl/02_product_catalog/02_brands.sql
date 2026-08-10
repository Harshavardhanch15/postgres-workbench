/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Table        : Brands
Script       : 02_brands.sql
Author       : Harsha
Description  : Creates the brands table and related metadata.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE brands(

    brand_id BIGINT GENERATED ALWAYS AS IDENTITY,
    brand_name VARCHAR(100) NOT NULL,
    description TEXT,
    website TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_brands PRIMARY KEY (brand_id),
    CONSTRAINT uk_brands_brand_name UNIQUE (brand_name)



);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE brands IS
'Stores product brands for the ecommerce platform.';

COMMENT ON COLUMN brands.brand_id IS
'Primary key of the brands table.';

COMMENT ON COLUMN brands.brand_name IS
'Unique name of the brand.';

COMMENT ON COLUMN brands.description IS
'Description of the brand.';

COMMENT ON COLUMN brands.website IS
'Official website of the brand.';

COMMENT ON COLUMN brands.is_active IS
'Indicates whether the brand is active.';

COMMENT ON COLUMN brands.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN brands.updated_at IS
'Timestamp when the record was last updated.';

/*
===============================================================================
SECTION 3 : INDEXES
===============================================================================
*/


/*
===============================================================================
SECTION 4 : VALIDATION
===============================================================================
*/

-- \d brands

-- \d+ brands

-- SELECT * FROM brands;