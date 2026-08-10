/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping Orders
Table        : Shipments
Script       : 06_shipments.sql
Author       : Harsha
Description  : Creates the Shipments table and related metadata.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE shipments(
    shipment_id BIGINT GENERATED ALWAYS AS IDENTITY,
    order_id BIGINT NOT NULL,
    tracking_number VARCHAR(100) ,
    carrier_name VARCHAR(100) ,
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    shipped_at TIMESTAMPTZ  ,
    delivered_at TIMESTAMPTZ ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_shipments PRIMARY KEY (shipment_id),
    CONSTRAINT fk_shipments_orders FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT uk_shipments_order UNIQUE (order_id),
    CONSTRAINT uk_shipments_tracking_number UNIQUE (tracking_number),
    CONSTRAINT ck_shipments_status CHECK (shipment_status IN (
        'PENDING',
        'PROCESSING',
        'SHIPPED',
        'IN_TRANSIT',
        'OUT_FOR_DELIVERY',
        'DELIVERED',
        'CANCELLED'
    )),

    CONSTRAINT ck_shipments_delivery_time CHECK (
        delivered_at IS NULL
        OR shipped_at IS NULL
        OR delivered_at >= shipped_at
    )
);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/
COMMENT ON TABLE shipments IS
'Stores shipment and delivery information for customer orders.';

COMMENT ON COLUMN shipments.shipment_id IS
'Primary key of the shipments table.';

COMMENT ON COLUMN shipments.order_id IS
'References the order associated with the shipment.';

COMMENT ON COLUMN shipments.tracking_number IS
'Tracking number assigned by the shipping carrier.';

COMMENT ON COLUMN shipments.carrier_name IS
'Name of the shipping carrier handling the shipment.';

COMMENT ON COLUMN shipments.shipment_status IS
'Current status of the shipment.';

COMMENT ON COLUMN shipments.shipped_at IS
'Timestamp when the shipment was handed over for delivery.';

COMMENT ON COLUMN shipments.delivered_at IS
'Timestamp when the shipment was delivered to the customer.';

COMMENT ON COLUMN shipments.created_at IS
'Timestamp when the shipment record was created.';

COMMENT ON COLUMN shipments.updated_at IS
'Timestamp when the shipment record was last updated.';

/*
===============================================================================
SECTION 3 : INDEXES
===============================================================================
*/

-- No manual indexes required.
-- PostgreSQL automatically creates indexes for:
-- PRIMARY KEY
-- UNIQUE (order_id)
-- UNIQUE (tracking_number)


/*
===============================================================================
SECTION 4 : VALIDATION
===============================================================================
*/

-- \d shipments

-- \d+ shipments

-- SELECT * FROM shipments;