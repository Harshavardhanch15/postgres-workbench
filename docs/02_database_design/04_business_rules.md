# Business Rules

## Users

- Email must be unique.
- Phone number must be unique.
- A user may have multiple addresses.
- A user may place multiple orders.

---

## Products

- Every product belongs to one category.
- Every product belongs to one brand.
- Inventory cannot be negative.

---

## Shopping Cart

- One active cart per user.
- A cart may contain multiple products.

---

## Orders

- One order contains multiple order items.
- Order total must be greater than zero.

---

## Payments

- One payment belongs to one order.
- Refund amount cannot exceed payment amount.

---

## Reviews

- One user can review a product only once.

---

## Shipping

- One shipment belongs to one order.
- Shipment tracking contains multiple tracking events.