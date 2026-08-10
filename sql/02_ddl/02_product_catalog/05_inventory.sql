/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Table        : Inventory
Script       : 05_inventory.sql
Author       : Harsha
Description  : Creates the inventory table and related metadata.
===============================================================================
*/


/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE inventory(

    inventory_id  BIGINT GENERATED ALWAYS AS IDENTITY,
    product_id  BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 0,
    reserved_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_inventory PRIMARY KEY (inventory_id),
    CONSTRAINT fk_inventory_products FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT uk_inventory_product UNIQUE (product_id),
    CONSTRAINT ck_inventory_quantity CHECK (quantity >=0),
    CONSTRAINT ck_inventory_reserved_quantity CHECK (reserved_quantity >=0),
    CONSTRAINT ck_inventory_reorder_level CHECK (reorder_level >=0)

);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE inventory IS
'Stores inventory information for products.';

COMMENT ON COLUMN inventory.inventory_id IS
'Primary key of the inventory table.';

COMMENT ON COLUMN inventory.product_id IS
'References the product associated with the inventory record.';

COMMENT ON COLUMN inventory.quantity IS
'Current available quantity of the product.';

COMMENT ON COLUMN inventory.reserved_quantity IS
'Quantity reserved for pending orders.';

COMMENT ON COLUMN inventory.reorder_level IS
'Minimum stock level before replenishment is required.';

COMMENT ON COLUMN inventory.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN inventory.updated_at IS
'Timestamp when the record was last updated.';

/*
===============================================================================
SECTION 3 : INDEXES
===============================================================================
*/

-- No manual indexes required.
-- PostgreSQL automatically creates indexes for:



/*
===============================================================================
SECTION 4 : VALIDATION
===============================================================================
*/
-- \d inventory

-- \d+ inventory

-- SELECT * FROM inventory;