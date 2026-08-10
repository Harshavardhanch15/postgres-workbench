/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping Orders
Table        : carts
Script       : 01_carts.sql
Author       : Harsha
Description  : Creates the carts table and related metadata.
===============================================================================
*/


/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE carts (

    cart_id BIGINT GENERATED ALWAYS AS IDENTITY,
    user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_carts PRIMARY KEY (cart_id),
    CONSTRAINT fk_carts_users FOREIGN KEY (user_id) REFERENCES users (user_id),
    CONSTRAINT uk_carts_user UNIQUE (user_id)

);


/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE carts IS
'Stores the active shopping cart for each user.';

COMMENT ON COLUMN carts.cart_id IS
'Primary key of the carts table.';

COMMENT ON COLUMN carts.user_id IS
'References the user who owns the shopping cart.';

COMMENT ON COLUMN carts.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN carts.updated_at IS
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
-- \d carts

-- \d+ carts

-- SELECT * FROM carts;