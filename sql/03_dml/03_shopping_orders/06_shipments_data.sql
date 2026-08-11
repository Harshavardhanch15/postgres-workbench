/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : Shopping & Orders
Script       : 06_shipments_data.sql
Description  : Inserts sample shipment records for customer orders.
===============================================================================
*/

INSERT INTO shipments
(
    order_id,
    tracking_number,
    carrier_name,
    shipment_status,
    shipped_at,
    delivered_at
)
SELECT
    o.order_id,
    v.tracking_number,
    v.carrier_name,
    v.shipment_status,
    v.shipped_at,
    v.delivered_at
FROM 
(
    VALUES
     (
        'ORD-100001',
        'TRK-100001',
        'Delhivery',
        'DELIVERED',
        CURRENT_TIMESTAMP - INTERVAL '7 days',
        CURRENT_TIMESTAMP - INTERVAL '3 days'
    ),
    (
        'ORD-100002',
        'TRK-100002',
        'BlueDart',
        'PROCESSING',
        NULL,
        NULL
    ),
    (
        'ORD-100003',
        'TRK-100003',
        'Delhivery',
        'SHIPPED',
        CURRENT_TIMESTAMP - INTERVAL '2 days',
        NULL
    ),
    (
        'ORD-100004',
        'TRK-100004',
        'BlueDart',
        'DELIVERED',
        CURRENT_TIMESTAMP - INTERVAL '10 days',
        CURRENT_TIMESTAMP - INTERVAL '6 days'
    ),
    (
        'ORD-100005',
        'TRK-100005',
        'DTDC',
        'SHIPPED',
        CURRENT_TIMESTAMP - INTERVAL '1 day',
        NULL
    ),
    (
        'ORD-100006',
        'TRK-100006',
        'Delhivery',
        'PROCESSING',
        NULL,
        NULL
    ),
    (
        'ORD-100007',
        'TRK-100007',
        'Ecom Express',
        'IN_TRANSIT',
        CURRENT_TIMESTAMP - INTERVAL '3 days',
        NULL
    ),
    (
        'ORD-100008',
        NULL,
        NULL,
        'PENDING',
        NULL,
        NULL
    ),
    (
        'ORD-100009',
        'TRK-100009',
        'BlueDart',
        'DELIVERED',
        CURRENT_TIMESTAMP - INTERVAL '8 days',
        CURRENT_TIMESTAMP - INTERVAL '4 days'
    ),
    (
        'ORD-100010',
        NULL,
        NULL,
        'CANCELLED',
        NULL,
        NULL
    )
) AS v 
(
    order_number,
    tracking_number,
    carrier_name,
    shipment_status,
    shipped_at,
    delivered_at
)

JOIN orders o 
    ON o.order_number = v.order_number;