# Users Table Design

## Module

User Management

---

# Purpose

The Users table stores all registered customers of the ecommerce platform.

Every customer account exists exactly once in this table.

The Users table acts as the parent table for multiple business modules including:

- Addresses
- Orders
- Reviews
- Shopping Cart
- User Roles

---

# Business Rules

1. Every user must have a unique email address.

2. Every user must have a unique phone number.

3. Passwords must never be stored in plain text.

4. Passwords must always be stored as hashes.

5. A user may have multiple addresses.

6. A user may place multiple orders.

7. A user may write multiple reviews.

8. A user account may be active or inactive.

9. Every user must have a creation timestamp.

10. Every user must maintain an updated timestamp.

---

# Relationships

Users

1 ------< Addresses

1 ------< Orders

1 ------< Reviews

1 ------1 Shopping_Cart

>------< Roles
(using User_Roles)

---

# Candidate Columns

user_id

user_reference

first_name

last_name

email

phone

password_hash

status

created_at

updated_at

---

# Primary Key

user_id

Reason

Internal database identifier.

Fast joins.

Auto-generated.

---

# Business Identifier

user_reference

Reason

Safe to expose in APIs.

Safe for URLs.

Safe for logs.

Never expose user_id outside the database.

---

# Candidate Constraints

PRIMARY KEY

NOT NULL

UNIQUE

CHECK

DEFAULT

FOREIGN KEY (future)

---

# Index Candidates

email

phone

user_reference

---

# Future Relationships

Addresses

Orders

Reviews

Shopping Cart

User Roles

---

# Status

Design Approved

Ready for DDL