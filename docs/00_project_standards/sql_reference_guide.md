# PostgreSQL SQL Reference Guide

This document contains the syntax, purpose, and examples of commonly used PostgreSQL database objects used throughout this project.

---

# Table of Contents

1. CREATE TABLE
2. Constraints
3. ENUM Types
4. Indexes
5. Views
6. Comments
7. Identity Columns
8. Useful Meta Commands
9. Best Practices
10. Execution Order

---

# 1. CREATE TABLE

## Purpose

Creates a new table in the database.

### Syntax

```sql
CREATE TABLE table_name
(
    column_name DATA_TYPE,
    ...
);
```

### Example

```sql
CREATE TABLE users
(
    user_id BIGINT GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(100)
);
```

---

# 2. Constraints

## Purpose

Constraints enforce business rules and maintain data integrity.

---

## PRIMARY KEY

### Purpose

- Uniquely identifies every row.
- Cannot contain NULL.
- Automatically creates a unique index.

### Syntax

```sql
CONSTRAINT constraint_name
PRIMARY KEY (column_name)
```

### Example

```sql
CONSTRAINT pk_users
PRIMARY KEY (user_id)
```

---

## FOREIGN KEY

### Purpose

Creates a relationship between two tables.
fk_<child_table>_<parent_table>

### Syntax

```sql
CONSTRAINT constraint_name
FOREIGN KEY (column_name)
REFERENCES parent_table(parent_column)
```

### Example

```sql
CONSTRAINT fk_orders_users
FOREIGN KEY (user_id)
REFERENCES users(user_id)
```

---

## UNIQUE

### Purpose

Ensures values are unique.

### Syntax

```sql
CONSTRAINT constraint_name
UNIQUE (column_name)
```

### Example

```sql
CONSTRAINT uk_users_email
UNIQUE (email)
```

---

## CHECK

### Purpose

Allows only valid values.

### Syntax

```sql
CONSTRAINT constraint_name
CHECK (condition)
```

### Example

```sql
CONSTRAINT ck_products_price
CHECK (price > 0)
```

---

## NOT NULL

### Purpose

Column cannot contain NULL.

### Syntax

```sql
column_name VARCHAR(100) NOT NULL
```

---

## DEFAULT

### Purpose

Assigns a default value.

### Syntax

```sql
column_name BOOLEAN DEFAULT TRUE
```

### Example

```sql
status enum_user_status DEFAULT 'ACTIVE'
```

---

# 3. ENUM Types

## Purpose

Defines a custom data type with a fixed list of values.

### Syntax

```sql
CREATE TYPE enum_name AS ENUM
(
    'VALUE1',
    'VALUE2'
);
```

### Example

```sql
CREATE TYPE enum_user_status AS ENUM
(
    'ACTIVE',
    'INACTIVE',
    'BLOCKED'
);
```

---

# 4. Indexes

## What is an Index?

An index is a special database object that helps PostgreSQL locate rows faster without scanning the entire table.

Think of it like the index at the back of a book.

Without an index

```text
Search every page
```

With an index

```text
Jump directly to the page
```

---

## When should we create indexes?

- Frequently searched columns
- Foreign keys
- JOIN columns
- ORDER BY columns
- GROUP BY columns

---

## Types of Indexes

### B-Tree (Default)

Most common.

```sql
CREATE INDEX idx_users_last_name
ON users(last_name);
```

---

### Unique Index

Automatically created for:

- PRIMARY KEY
- UNIQUE

Example

```sql
UNIQUE(email)
```

Creates a unique index automatically.

---

### Composite Index

```sql
CREATE INDEX idx_orders_user_status
ON orders(user_id, status);
```

---

### Partial Index

```sql
CREATE INDEX idx_active_users
ON users(status)
WHERE status = 'ACTIVE';
```

---

### Expression Index

```sql
CREATE INDEX idx_lower_email
ON users(LOWER(email));
```

---

## Index Naming Convention

```text
idx_users_email

idx_products_name

idx_orders_user_id
```

---

# 5. Views

## What is a View?

A view is a stored SQL query.

It behaves like a virtual table.

The data is not stored separately.

Whenever you query the view, PostgreSQL executes the underlying SELECT statement.

---

### Syntax

```sql
CREATE VIEW view_name AS

SELECT ...
```

---

### Example

```sql
CREATE VIEW vw_active_users AS

SELECT
    user_id,
    first_name,
    email
FROM users
WHERE status = 'ACTIVE';
```

### Query

```sql
SELECT *
FROM vw_active_users;
```

---

## Why use Views?

- Hide complex joins
- Improve readability
- Simplify reporting
- Restrict data access

---

# 6. Comments

## Table Comment

```sql
COMMENT ON TABLE users IS
'Stores registered users.';
```

---

## Column Comment

```sql
COMMENT ON COLUMN users.email IS
'Unique email used for login.';
```

---

# 7. Identity Columns

### Syntax

```sql
BIGINT GENERATED ALWAYS AS IDENTITY
```

### Purpose

Automatically generates primary key values.

Preferred over `SERIAL`.

---

# 8. Useful Meta Commands

## List Databases

```text
\l
```

---

## List Tables

```text
\dt
```

---

## Describe Table

```text
\d users
```

---

## List Indexes

```text
\di
```

---

## List Views

```text
\dv
```

---

## List Functions

```text
\df
```

---

## List Schemas

```text
\dn
```

---

## List Roles

```text
\du
```

---

## Show Query Execution Time

```text
\timing
```

---

## Expanded Output

```text
\x
```

---

## Quit psql

```text
\q
```

---

# 9. Best Practices

- Name every constraint.
- Use `BIGINT GENERATED ALWAYS AS IDENTITY` for primary keys.
- Use `TIMESTAMPTZ` for timestamps.
- Use `ENUM` for stable business values.
- Use meaningful index names.
- Do not create duplicate indexes.
- Create indexes only after understanding query patterns.
- Comment important tables and columns.
- Use views to simplify complex queries.
- Keep one database object per SQL file in production.

---

# 10. Execution Order

For every table in this project, follow this sequence:

```text
ENUM
   ↓
TABLE
   ↓
CONSTRAINTS
   ↓
COMMENTS
   ↓
SAMPLE DATA
   ↓
VIEWS
   ↓
QUERIES
   ↓
INDEXES
   ↓
EXPLAIN ANALYZE
```

## Workflow

1. Create the required ENUM types.
2. Create the table.
3. Add constraints.
4. Add comments for tables and columns.
5. Insert sample data.
6. Create views (if required).
7. Practice SQL queries.
8. Create indexes after understanding query patterns.
9. Analyze query performance using `EXPLAIN ANALYZE`.

This workflow will be followed throughout the PostgreSQL Workbench project.