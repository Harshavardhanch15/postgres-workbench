/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping Orders
Table        : Payments
Script       : 05_payments.sql
Author       : Harsha
Description  : Creates the payments table and related metadata.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE payments (
    payment_id BIGINT GENERATED ALWAYS AS IDENTITY,
    payment_reference VARCHAR(50) NOT NULL,
    order_id BIGINT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    currency VARCHAR(3) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'INITIATED',
    payment_method VARCHAR(30) ,
    gateway_name VARCHAR(50) NOT NULL,
    gateway_payment_id VARCHAR(100) ,
    gateway_order_id VARCHAR(100) ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_payments PRIMARY KEY (payment_id),
    CONSTRAINT fk_payments_orders FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT uk_payments_payment_reference UNIQUE (payment_reference),
    CONSTRAINT uk_payments_gateway_payment_id UNIQUE (gateway_payment_id),
    CONSTRAINT ck_payments_amount CHECK (amount >=0),
    CONSTRAINT ck_payments_currency CHECK (currency = UPPER(currency) AND char_length(currency)=3),
    CONSTRAINT ck_payments_status CHECK (payment_status IN (
        'INITIATED',
        'PENDING',
        'AUTHORIZED',
        'CAPTURED',
        'FAILED',
        'CANCELLED',
        'REFUNDED'
    ))

);

/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/
COMMENT ON TABLE payments IS
'Stores payment transactions associated with customer orders.';

COMMENT ON COLUMN payments.payment_id IS
'Primary key of the payments table.';

COMMENT ON COLUMN payments.payment_reference IS
'Unique business reference for the payment.';

COMMENT ON COLUMN payments.order_id IS
'References the order associated with the payment.';

COMMENT ON COLUMN payments.amount IS
'Payment amount.';

COMMENT ON COLUMN payments.currency IS
'Three-letter ISO currency code.';

COMMENT ON COLUMN payments.payment_status IS
'Current status of the payment transaction.';

COMMENT ON COLUMN payments.payment_method IS
'Payment method used by the customer.';

COMMENT ON COLUMN payments.gateway_name IS
'Name of the external payment gateway.';

COMMENT ON COLUMN payments.gateway_payment_id IS
'Payment identifier returned by the external payment gateway.';

COMMENT ON COLUMN payments.gateway_order_id IS
'Gateway order identifier associated with the payment.';

COMMENT ON COLUMN payments.created_at IS
'Timestamp when the payment record was created.';

COMMENT ON COLUMN payments.updated_at IS
'Timestamp when the payment record was last updated.';

/*
===============================================================================
SECTION 3 : INDEXES
===============================================================================
*/

-- No manual indexes required.
-- PostgreSQL automatically creates indexes for:
-- PRIMARY KEY
-- UNIQUE payment_reference
-- UNIQUE gateway_payment_id

/*
===============================================================================
SECTION 4 : VALIDATION
===============================================================================
*/

-- \d payments

-- \d+ payments

-- SELECT * FROM payments;