/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping Orders
Table        : order items
Script       : 03_orders.sql
Author       : Harsha
Description  : Creates the order items table and related metadata.
===============================================================================
*/


/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE order_items (

    order_item_id BIGINT GENERATED ALWAYS AS IDENTITY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    sku  VARCHAR(100) NOT NULL,
    unit_price  NUMERIC(12,2) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    line_total NUMERIC(12,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES  orders (order_id),
    CONSTRAINT ck_order_items_quantity  CHECK (quantity > 0),
    CONSTRAINT ck_order_items_unit_price CHECK (unit_price >= 0),
    CONSTRAINT ck_order_items_line_total CHECK (line_total >= 0),
    CONSTRAINT uk_order_items_order_product UNIQUE (order_id, product_id)

);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE order_items IS
'Stores products associated with customer orders.';

COMMENT ON COLUMN order_items.order_item_id IS
'Primary key of the order items table.';

COMMENT ON COLUMN order_items.order_id IS
'References the order containing this item.';

COMMENT ON COLUMN order_items.product_id IS
'References the original product.';

COMMENT ON COLUMN order_items.product_name IS
'Snapshot of the product name at the time of purchase.';

COMMENT ON COLUMN order_items.sku IS
'Snapshot of the product SKU at the time of purchase.';

COMMENT ON COLUMN order_items.unit_price IS
'Snapshot of the product price per unit at checkout.';

COMMENT ON COLUMN order_items.quantity IS
'Quantity ordered.';

COMMENT ON COLUMN order_items.line_total IS
'Total amount for this order item.';

COMMENT ON COLUMN order_items.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN order_items.updated_at IS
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
-- \d order_items

-- \d+ order_items

-- SELECT * FROM order_items;