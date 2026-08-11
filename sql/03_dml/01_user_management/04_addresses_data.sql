/*
===============================================================================
Project      : PostgreSQL Workbench
Module       : User Management
Script       : 04_addresses_data.sql
Description  : Inserts sample addresses for users.
===============================================================================
*/

INSERT INTO addresses
(
    user_id,
    address_type,
    address_line_1,
    address_line_2,
    city,
    state,
    country,
    postal_code,
    is_default
)
VALUES

-- User 1
(
    1,
    'HOME',
    '12 MG Road',
    'Near Central Mall',
    'Bengaluru',
    'Karnataka',
    'India',
    '560001',
    TRUE
),
(
    1,
    'OFFICE',
    '45 Residency Road',
    '2nd Floor',
    'Bengaluru',
    'Karnataka',
    'India',
    '560025',
    FALSE
),

-- User 2
(
    2,
    'HOME',
    '22 Banjara Hills',
    'Road No 5',
    'Hyderabad',
    'Telangana',
    'India',
    '500034',
    TRUE
),

-- User 3
(
    3,
    'HOME',
    '18 Anna Nagar',
    'Block A',
    'Chennai',
    'Tamil Nadu',
    'India',
    '600040',
    TRUE
),
(
    3,
    'OFFICE',
    '100 Mount Road',
    'Suite 204',
    'Chennai',
    'Tamil Nadu',
    'India',
    '600002',
    FALSE
),

-- User 4
(
    4,
    'HOME',
    '15 Koregaon Park',
    'Flat 302',
    'Pune',
    'Maharashtra',
    'India',
    '411001',
    TRUE
),

-- User 5
(
    5,
    'HOME',
    '25 Salt Lake',
    'Sector V',
    'Kolkata',
    'West Bengal',
    'India',
    '700091',
    TRUE
),

-- User 6
(
    6,
    'HOME',
    '8 Indiranagar',
    '12th Main',
    'Bengaluru',
    'Karnataka',
    'India',
    '560038',
    TRUE
),

-- User 7
(
    7,
    'HOME',
    '40 Hitech City',
    'Madhapur',
    'Hyderabad',
    'Telangana',
    'India',
    '500081',
    TRUE
),

-- User 8
(
    8,
    'HOME',
    '72 Andheri West',
    'Near Metro Station',
    'Mumbai',
    'Maharashtra',
    'India',
    '400058',
    TRUE
),

-- User 9
(
    9,
    'HOME',
    '31 Whitefield',
    'ITPL Main Road',
    'Bengaluru',
    'Karnataka',
    'India',
    '560066',
    TRUE
),

-- User 10
(
    10,
    'HOME',
    '55 Viman Nagar',
    'Building B',
    'Pune',
    'Maharashtra',
    'India',
    '411014',
    TRUE
),

-- User 11
(
    11,
    'HOME',
    '14 Adyar',
    'LB Road',
    'Chennai',
    'Tamil Nadu',
    'India',
    '600020',
    TRUE
),

-- User 12
(
    12,
    'HOME',
    '9 Koramangala',
    '5th Block',
    'Bengaluru',
    'Karnataka',
    'India',
    '560095',
    TRUE
),

-- User 13
(
    13,
    'HOME',
    '26 Jubilee Hills',
    'Road No 36',
    'Hyderabad',
    'Telangana',
    'India',
    '500033',
    TRUE
),

-- User 14
(
    14,
    'HOME',
    '11 Powai',
    'Hiranandani Gardens',
    'Mumbai',
    'Maharashtra',
    'India',
    '400076',
    TRUE
),

-- User 15
(
    15,
    'HOME',
    '63 Baner Road',
    'Near Balewadi',
    'Pune',
    'Maharashtra',
    'India',
    '411045',
    TRUE
);