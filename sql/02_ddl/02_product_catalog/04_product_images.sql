/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Product Catalog
Table        : products images
Script       : 04_products_images.sql
Author       : Harsha
Description  : Creates the products images table and related metadata.
===============================================================================
*/

/*
===============================================================================
SECTION 1 : CREATE TABLE
===============================================================================
*/

CREATE TABLE product_images(
    product_image_id BIGINT GENERATED ALWAYS AS IDENTITY,
    product_id BIGINT NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    alt_text VARCHAR(255) ,
    display_order INTEGER NOT NULL DEFAULT 1,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,


    CONSTRAINT pk_product_images PRIMARY KEY (product_image_id),
    CONSTRAINT fk_product_images_products FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT ck_product_images_display_order CHECK (display_order > 0)


);


/*
===============================================================================
SECTION 2 : COMMENTS
===============================================================================
*/

COMMENT ON TABLE product_images IS
'Stores images associated with products.';

COMMENT ON COLUMN product_images.product_image_id IS
'Primary key of the product images table.';

COMMENT ON COLUMN product_images.product_id IS
'References the product associated with the image.';

COMMENT ON COLUMN product_images.image_url IS
'URL of the product image.';

COMMENT ON COLUMN product_images.alt_text IS
'Alternative text for accessibility and SEO.';

COMMENT ON COLUMN product_images.display_order IS
'Display order of the image for the product.';

COMMENT ON COLUMN product_images.is_primary IS
'Indicates whether this is the primary image of the product.';

COMMENT ON COLUMN product_images.created_at IS
'Timestamp when the record was created.';

COMMENT ON COLUMN product_images.updated_at IS
'Timestamp when the record was last updated.';

/*
===============================================================================
SECTION 3 : INDEXES
===============================================================================
*/

CREATE INDEX idx_product_images_product_id 
ON product_images (product_id);

/*
===============================================================================
SECTION 4 : VALIDATION
===============================================================================
*/

-- \d product_iamges

-- \d+ product_images

-- SELECT * FROM product_image;