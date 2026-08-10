/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping Orders
Table        : cart items
Script       : 02_cart_items.sql
Author       : Harsha
Description  : Creates the carts items table and related metadata.
===============================================================================
*/


/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE cart_items (

    cart_item_id BIGINT GENERATED ALWAYS AS IDENTITY,
    cart_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_cart_items PRIMARY KEY (cart_item_id),
    CONSTRAINT fk_cart_items_carts FOREIGN KEY (cart_id) REFERENCES carts (cart_id),
    CONSTRAINT fk_cart_items_products FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT uk_cart_items_cart_product UNIQUE (cart_id,product_id),
    CONSTRAINT ck_cart_items_quantity CHECK (quantity > 0)


);


/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/
COMMENT ON TABLE cart_items IS
'Stores products added to a users shopping cart.';

COMMENT ON COLUMN cart_items.cart_item_id IS
'Primary key of the cart items table.';

COMMENT ON COLUMN cart_items.cart_id IS
'References the shopping cart.';

COMMENT ON COLUMN cart_items.product_id IS
'References the product added to the cart.';

COMMENT ON COLUMN cart_items.quantity IS
'Quantity of the product in the shopping cart.';

COMMENT ON COLUMN cart_items.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN cart_items.updated_at IS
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
-- \d cart_items

-- \d+ cart_items

-- SELECT * FROM cart_items;
