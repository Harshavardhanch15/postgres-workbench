# Ecommerce Database - ER Diagram

## Overview

The Ecommerce Database consists of six major business modules.

- User Management
- Product Catalog
- Shopping Cart
- Orders
- Payments
- Shipping

The following ER diagram represents the relationships between all entities.

---

## Complete ER Diagram

```
                                    +----------------------+
                                    |        Roles         |
                                    +----------------------+
                                    | role_id (PK)         |
                                    | role_name            |
                                    | description          |
                                    +----------------------+
                                             ▲
                                             │
                                             │
                                    Many     │     Many
                                             │
                                    +----------------------+
                                    |     User_Roles       |
                                    +----------------------+
                                    | user_role_id (PK)    |
                                    | user_id (FK)         |
                                    | role_id (FK)         |
                                    | assigned_at          |
                                    +----------------------+
                                             ▲
                                             │
                                             │
                                            Many
                                             │
                                             │
+----------------------+            +----------------------+
|      Addresses       |            |        Users         |
+----------------------+            +----------------------+
| address_id (PK)      |            | user_id (PK)         |
| user_id (FK)         |            | first_name           |
| address_type         |            | last_name            |
| line1                |            | email                |
| line2                |            | phone                |
| city                 |            | password_hash        |
| state                |            | status               |
| country              |            | created_at           |
| postal_code          |            | updated_at           |
| is_default           |            +----------------------+
+----------------------+                     │
        ▲                                    │
        │                                    │
        │                                    │
        │                                    │
        │                                    ▼
        │                         +----------------------+
        │                         |   Shopping_Cart      |
        │                         +----------------------+
        │                         | cart_id (PK)         |
        │                         | user_id (FK)         |
        │                         | created_at           |
        │                         +----------------------+
        │                                    │
        │                                    │
        │                                    ▼
        │                         +----------------------+
        │                         |     Cart_Items       |
        │                         +----------------------+
        │                         | cart_item_id (PK)    |
        │                         | cart_id (FK)         |
        │                         | product_id (FK)      |
        │                         | quantity             |
        │                         +----------------------+

Users
1 ------< Addresses

Users
>------< Roles
(using User_Roles)

Users
1 ------1 Shopping_Cart

Shopping_Cart
1 ------< Cart_Items

---------------------------------------------------------------------

+----------------------+          +----------------------+
|     Categories       |          |       Brands         |
+----------------------+          +----------------------+
| category_id (PK)     |          | brand_id (PK)        |
| name                 |          | name                 |
| description          |          | description          |
+----------------------+          +----------------------+
          │                                 │
          │                                 │
          └───────────────┬─────────────────┘
                          │
                          ▼
                +----------------------+
                |      Products        |
                +----------------------+
                | product_id (PK)      |
                | category_id (FK)     |
                | brand_id (FK)        |
                | name                 |
                | description          |
                | price                |
                | status               |
                +----------------------+
                          │
            ┌─────────────┴─────────────┐
            │                           │
            ▼                           ▼
+----------------------+      +----------------------+
|   Product_Images     |      |      Inventory      |
+----------------------+      +----------------------+
| image_id (PK)        |      | inventory_id (PK)   |
| product_id (FK)      |      | product_id (FK)     |
| image_url            |      | quantity            |
| display_order        |      | reserved_quantity   |
+----------------------+      | updated_at          |
                              +----------------------+

Categories
1 ------< Products

Brands
1 ------< Products

Products
1 ------< Product_Images

Products
1 ------1 Inventory

---------------------------------------------------------------------

                     +----------------------+
                     |       Orders         |
                     +----------------------+
                     | order_id (PK)        |
                     | user_id (FK)         |
                     | order_date           |
                     | total_amount         |
                     | status               |
                     +----------------------+
                               │
                               │
                     1 --------<
                               │
                               ▼
                     +----------------------+
                     |    Order_Items       |
                     +----------------------+
                     | order_item_id (PK)   |
                     | order_id (FK)        |
                     | product_id (FK)      |
                     | quantity             |
                     | price                |
                     +----------------------+

Users
1 ------< Orders

Orders
1 ------< Order_Items

Products
1 ------< Order_Items

---------------------------------------------------------------------

                     +----------------------+
                     |      Payments        |
                     +----------------------+
                     | payment_id (PK)      |
                     | order_id (FK)        |
                     | amount               |
                     | payment_method       |
                     | payment_status       |
                     +----------------------+
                               │
                               │
                     1 --------<
                               │
                               ▼
                     +----------------------+
                     |      Refunds         |
                     +----------------------+
                     | refund_id (PK)       |
                     | payment_id (FK)      |
                     | amount               |
                     | reason               |
                     | refund_status        |
                     +----------------------+

Orders
1 ------1 Payments

Payments
1 ------< Refunds

---------------------------------------------------------------------

                     +----------------------+
                     |      Reviews         |
                     +----------------------+
                     | review_id (PK)       |
                     | user_id (FK)         |
                     | product_id (FK)      |
                     | rating               |
                     | review_text          |
                     | created_at           |
                     +----------------------+

Users
1 ------< Reviews

Products
1 ------< Reviews

---------------------------------------------------------------------

                     +----------------------+
                     |      Shipments       |
                     +----------------------+
                     | shipment_id (PK)     |
                     | order_id (FK)        |
                     | courier_name         |
                     | tracking_number      |
                     | shipment_status      |
                     +----------------------+
                               │
                               │
                     1 --------<
                               │
                               ▼
                 +-----------------------------+
                 |    Shipment_Tracking        |
                 +-----------------------------+
                 | tracking_id (PK)            |
                 | shipment_id (FK)            |
                 | tracking_status             |
                 | location                    |
                 | tracking_time               |
                 +-----------------------------+

Orders
1 ------1 Shipments

Shipments
1 ------< Shipment_Tracking
```

---

# Relationship Summary

| Parent Table | Relationship | Child Table |
|--------------|--------------|-------------|
| Users       | 1 ------< | Addresses |
| Users | >------< | Roles (via User_Roles) |
| Users | 1 ------1 | Shopping_Cart |
| Shopping_Cart | 1 ------< | Cart_Items |
| Categories | 1 ------< | Products |
| Brands | 1 ------< | Products |
| Products | 1 ------< | Product_Images |
| Products | 1 ------1 | Inventory |
| Users | 1 ------< | Orders |
| Orders | 1 ------< | Order_Items |
| Products | 1 ------< | Order_Items |
| Orders | 1 ------1 | Payments |
| Payments | 1 ------< | Refunds |
| Users | 1 ------< | Reviews |
| Products | 1 ------< | Reviews |
| Orders | 1 ------1 | Shipments |
| Shipments | 1 ------< | Shipment_Tracking |

---

## Notes

- This ER diagram represents the initial database design.
- The design may evolve as additional business requirements are introduced.
- Each table will be designed individually before implementation.
- All DDL scripts will be created only after completing the design review for the corresponding table.