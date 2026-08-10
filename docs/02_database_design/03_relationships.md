# Entity Relationships

Users
1 ------< Addresses

Users
>------< Roles

Categories
1 ------< Products

Brands
1 ------< Products

Products
1 ------< Product_Images

Products
1 ------1 Inventory

Users
1 ------1 Shopping_Cart

Shopping_Cart
1 ------< Cart_Items

Products
1 ------< Cart_Items

Users
1 ------< Orders

Orders
1 ------< Order_Items

Products
1 ------< Order_Items

Orders
1 ------1 Payments

Payments
1 ------< Refunds

Users
1 ------< Reviews

Products
1 ------< Reviews

Orders
1 ------1 Shipments

Shipments
1 ------< Shipment_Tracking