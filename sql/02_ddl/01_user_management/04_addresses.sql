/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : User Management
Table        : Users
Script       : 04_addresses.sql
Author       : Harsha
Description  : Creates the addresses table and related metadata.
===============================================================================
*/


/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE addresses(
    address_id BIGINT GENERATED ALWAYS AS IDENTITY,
    user_id BIGINT NOT NULL,
    address_type VARCHAR(50) NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_addresses PRIMARY KEY (address_id),
    CONSTRAINT fk_addresses_users FOREIGN KEY (user_id) REFERENCES users(user_id)


);


/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE addresses IS
'Stores registered addresses of the ecommerce platform.';

COMMENT ON COLUMN addresses.address_id IS 
'Primary key of the addresses table.';

COMMENT ON COLUMN addresses.user_id IS
'References the user who owns the address.';

COMMENT ON COLUMN addresses.address_type IS 
'Type or label of the address (for example: Home, Office, Parents House).';

COMMENT ON COLUMN addresses.address_line_1 IS 
'Primary street address.';

COMMENT ON COLUMN addresses.address_line_2 IS 
'Additional address information such as apartment, suite, or floor.';

COMMENT ON COLUMN addresses.city IS
'City of the address.';

COMMENT ON COLUMN addresses.state IS
'State or province of the address.';

COMMENT ON COLUMN addresses.country IS
'Country of the address.';

COMMENT ON COLUMN addresses.postal_code IS
'Postal or ZIP code of the address.';

COMMENT ON COLUMN addresses.is_default IS
'Indicates whether this is the default address for the user.';

COMMENT ON COLUMN addresses.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN addresses.updated_at IS
'Timestamp when the record was last updated.';

/*
===============================================================================
SECTION 3 : INDEXES
===============================================================================
*/

CREATE UNIQUE INDEX uk_addresses_default_per_user
ON addresses (user_id)
WHERE is_default = TRUE;

/*
===============================================================================
SECTION 4 : VALIDATION
===============================================================================
*/

-- Describe table

-- \d addresses

-- List tables

-- \dt

-- View comments

-- \d+ addresses

-- SELECT * FROM addresses;