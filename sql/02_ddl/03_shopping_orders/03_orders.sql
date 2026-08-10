/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping Orders
Table        : orders
Script       : 03_orders.sql
Author       : Harsha
Description  : Creates the orders table and related metadata.
===============================================================================
*/


/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE orders (
    order_id BIGINT GENERATED ALWAYS AS IDENTITY,
    order_number VARCHAR(50) NOT NULL,
    user_id BIGINT NOT NULL,
    total_amount  NUMERIC(12,2) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_users FOREIGN KEY (user_id) REFERENCES users (user_id),
    CONSTRAINT uk_orders_order_number UNIQUE (order_number),
    CONSTRAINT ck_orders_total_amount CHECK (total_amount >= 0),
    CONSTRAINT ck_orders_status CHECK (
        order_status IN (
            'PENDING',
            'CONFIRMED',
            'PAID',
            'SHIPPED',
            'DELIVERED',
            'CANCELLED'
        )
    )

);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/


COMMENT ON TABLE orders IS
'Stores customer orders placed on the ecommerce platform.';

COMMENT ON COLUMN orders.order_id IS
'Primary key of the orders table.';

COMMENT ON COLUMN orders.order_number IS
'Unique business identifier of the order.';

COMMENT ON COLUMN orders.user_id IS
'References the customer who placed the order.';

COMMENT ON COLUMN orders.total_amount IS
'Total amount of the order at checkout.';

COMMENT ON COLUMN orders.order_status IS
'Current status of the order.';

COMMENT ON COLUMN orders.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN orders.updated_at IS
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
-- \d orders

-- \d+ orders

-- SELECT * FROM orders;
