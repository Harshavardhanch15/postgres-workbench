# Environment Setup

## Objective

The objective of this module is to prepare a PostgreSQL development environment before creating any database objects.

This module ensures that PostgreSQL is installed correctly, the database server is running, and the developer understands how to connect to PostgreSQL using both graphical and command-line tools.

---

## Tools Used

- PostgreSQL Server
- pgAdmin
- psql (PostgreSQL Command Line Interface)
- VS Code
- Git

---

## Project Database

Database Name

```
ecommerce_db
```

---

## Default Schema

Initially, all objects will be created inside the default PostgreSQL schema.

```
public
```

Later in the course we will migrate to multiple schemas.

Example

```
auth

catalog

orders

payment

shipping

audit
```

---

## Learning Goals

After completing this module, you should understand

- PostgreSQL Architecture
- PostgreSQL Server
- PostgreSQL Cluster
- Databases
- Schemas
- psql
- pgAdmin
- Basic PostgreSQL system functions
- Database creation
- Database exploration

---

## SQL Files

This module contains

```
01_create_database.sql

02_verify_environment.sql

03_database_information.sql
```

Each file focuses on one responsibility only.

---

## Next Module

User Management