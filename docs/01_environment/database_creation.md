# Database Creation

## Why Create a Separate Database?

A dedicated database allows an application to isolate its business data from other applications.

Instead of storing every project inside the default PostgreSQL database, every production application should have its own database.

Example

```
PostgreSQL Cluster

│

├── learning

├── streamhub

├── ecommerce_db
```

Each database is logically isolated.

---

## Database Created

```
ecommerce_db
```

---

## SQL Script

```
01_create_database.sql
```

Contents

```sql
CREATE DATABASE ecommerce_db;
```

---

## Verify

```sql
SELECT current_database();
```

Expected Output

```
ecommerce_db
```

---

## Notes

Currently we are using

- Default owner
- Default schema
- Default locale

Advanced production configuration will be covered later in the course.