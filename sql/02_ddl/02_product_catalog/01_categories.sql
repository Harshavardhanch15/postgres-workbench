/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Table        : Categories
Script       : 01_categories.sql
Author       : Harsha
Description  : Creates the categories table and related metadata.
===============================================================================
*/


/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE categories (
    category_id BIGINT GENERATED ALWAYS AS IDENTITY,
    parent_category_id BIGINT,
    category_name VARCHAR(100) NOT NULL,
    description TEXT ,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT uk_categories_category_name UNIQUE (category_name),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)

);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE categories IS
'Stores product categories in a hierarchical structure.';

COMMENT ON COLUMN categories.category_id IS
'Primary key of the categories table.';

COMMENT ON COLUMN categories.parent_category_id IS
'References the parent category. NULL indicates a root category.';

COMMENT ON COLUMN categories.category_name IS
'Unique name of the category.';

COMMENT ON COLUMN categories.description IS
'Description of the category.';

COMMENT ON COLUMN categories.is_active IS
'Indicates whether the category is active.';

COMMENT ON COLUMN categories.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN categories.updated_at IS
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

-- \d categories
-- \d+ categories
-- SELECT * FROM categories;