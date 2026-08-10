# PostgreSQL Workbench - Database Conventions

# Project

PostgreSQL Workbench

---

# Purpose

This document defines the database standards and conventions used throughout the PostgreSQL Workbench project.

Every database object created in this project must follow these conventions.

The objective is to maintain:

- Consistency
- Readability
- Maintainability
- Scalability
- Production-quality standards

---

# Naming Convention

## Database

Use lowercase.

Example

```text
ecommerce_db
```

---

## Schemas

Use lowercase.

Example

```text
public

auth

catalog

orders

payment

shipping

audit
```

---

## Tables

Rules

- lowercase
- plural
- snake_case

Examples

```text
users

roles

user_roles

addresses

categories

brands

products

product_images

inventory

shopping_cart

cart_items

orders

order_items

payments

refunds

reviews

shipments

shipment_tracking
```

Never use

```text
User

tbl_users

USERS

userTable
```

---

## Columns

Rules

- lowercase
- snake_case
- meaningful names

Examples

```text
user_id

first_name

last_name

email

phone

password_hash

created_at

updated_at
```

---

# Primary Keys

Naming Convention

```text
<table_name_singular>_id
```

Examples

```text
user_id

role_id

address_id

category_id

brand_id

product_id

inventory_id

cart_id

order_id

payment_id

refund_id

review_id

shipment_id

tracking_id
```

Never use

```text
id
```

Reason

Meaningful names improve readability during joins.

---

# Foreign Keys

Foreign keys must always use the exact name of the referenced primary key.

Example

```text
Users

user_id

↓

Orders

user_id
```

Another example

```text
Products

product_id

↓

Order_Items

product_id
```

Never rename foreign keys.

Incorrect

```text
customerId

user

uid
```

---

# ENUM Types

Rules

- lowercase
- prefix with enum_

Examples

```text
enum_user_status

enum_order_status

enum_payment_status

enum_refund_status

enum_shipment_status

enum_address_type
```

---

# Constraints

## Primary Key

```text
pk_<table_name>

Example

pk_users

pk_orders

pk_products
```

---

## Foreign Key

```text
fk_<child_table>_<parent_table>

Example

fk_addresses_users

fk_orders_users

fk_order_items_orders

fk_order_items_products
```

---

## Unique Constraint

```text
uk_<table_name>_<column_name>

Example

uk_users_email

uk_users_phone

uk_roles_role_name
```

---

## Check Constraint

```text
ck_<table_name>_<column_name>

Example

ck_users_status

ck_products_price

ck_inventory_quantity
```

---

## Default Constraint

PostgreSQL does not use separate default constraint names.

Defaults are defined directly inside the column.

Example

```sql
created_at TIMESTAMPTZ
DEFAULT CURRENT_TIMESTAMP
```

---

# Indexes

Naming Convention

```text
idx_<table_name>_<column_name>
```

Examples

```text
idx_users_email

idx_users_phone

idx_products_name

idx_orders_user_id

idx_order_items_order_id
```

Composite Index

```text
idx_order_items_order_product
```

---

# Views

```text
vw_<view_name>

Examples

vw_active_users

vw_order_summary
```

---

# Functions

```text
fn_<function_name>

Examples

fn_calculate_order_total

fn_update_inventory
```

---

# Triggers

```text
trg_<table_name>_<event>

Examples

trg_users_updated_at

trg_orders_inventory
```

---

# Trigger Functions

```text
fn_trg_<purpose>

Examples

fn_trg_update_timestamp
```

---

# Sequences

Normally not required because we use

GENERATED ALWAYS AS IDENTITY

If created manually

```text
seq_users

seq_orders
```

---

# Data Types

## Primary Key

```text
BIGINT GENERATED ALWAYS AS IDENTITY
```

---

## Foreign Key

```text
BIGINT
```

---

## Name

```text
VARCHAR(100)
```

---

## Email

```text
VARCHAR(255)
```

---

## Phone

```text
VARCHAR(20)
```

---

## Password

```text
TEXT
```

Store password hashes only.

---

## Description

```text
TEXT
```

---

## Status

```text
ENUM
```

Example

```text
enum_user_status
```

---

## Money

```text
NUMERIC(12,2)
```

---

## Quantity

```text
INTEGER
```

---

## Boolean

```text
BOOLEAN
```

---

## Timestamp

```text
TIMESTAMPTZ
```

---

## JSON

```text
JSONB
```

---

# Timestamp Columns

Every table should contain

```sql
created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP

updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
```

---

# Audit Columns

Current Standard

```text
created_at

updated_at
```

Future

```text
created_by

updated_by

deleted_at

deleted_by
```

---

# SQL Formatting

Keywords

Uppercase

Example

```sql
CREATE TABLE

SELECT

FROM

WHERE

ORDER BY
```

Database Objects

Lowercase

Example

```sql
users

orders

products
```

Indentation

Use four spaces.

---

# File Naming

DDL

```text
01_users.sql

02_roles.sql

03_user_roles.sql
```

Types

```text
01_enum_user_status.sql

02_enum_order_status.sql
```

Queries

```text
01_select.sql

02_where.sql
```

---

# Project Folder Structure

```text
docs/

sql/

data/

backups/

screenshots/

diagrams/
```

---

# Design Principles

- One table per SQL file.
- One responsibility per script.
- One module at a time.
- Design before implementation.
- Constraints before indexes.
- Indexes based on query patterns.
- Never store plain-text passwords.
- Prefer ENUMs for stable business values.
- Use meaningful constraint names.
- Keep all database objects in lowercase.
- Maintain consistent naming across the project.

---

# Review Checklist

Before creating any table, verify:

- Business requirement documented.
- Business rules defined.
- Relationships identified.
- Data types selected.
- Constraints defined.
- Naming conventions followed.
- Future scalability considered.
- SQL reviewed before execution.