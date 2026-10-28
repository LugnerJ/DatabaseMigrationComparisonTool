CREATE DATABASE migration_target_archive_db;

DROP TABLE IF EXISTS analytics.user_activity_logs;
DROP TABLE IF EXISTS analytics.monthly_sales_summary;
DROP TABLE IF EXISTS e_commerce.order_items;
DROP TABLE IF EXISTS e_commerce.orders;
DROP TABLE IF EXISTS e_commerce.inventory;
DROP TABLE IF EXISTS e_commerce.products;
DROP TABLE IF EXISTS e_commerce.customers;
DROP TABLE IF EXISTS e_commerce.warehouses;
DROP TABLE IF EXISTS e_commerce.categories;

DROP SCHEMA IF EXISTS analytics;
DROP SCHEMA IF EXISTS e_commerce;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS app_read_only;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA e_commerce;
CREATE SCHEMA analytics;

CREATE TABLE e_commerce.categories (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(150) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE e_commerce.customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    status VARCHAR(50) DEFAULT 'active',
    loyalty_points INTEGER DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE e_commerce.warehouses (
    warehouse_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(150) NOT NULL,
    location VARCHAR(255) NOT NULL,
    capacity_cubic_meters NUMERIC(10, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE e_commerce.products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id UUID REFERENCES e_commerce.categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_rate NUMERIC(5, 4) DEFAULT 0.0000,
    weight_kg NUMERIC(8, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE e_commerce.inventory (
    inventory_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID REFERENCES e_commerce.products(product_id),
    warehouse_id UUID REFERENCES e_commerce.warehouses(warehouse_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 15,
    last_stock_take TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE e_commerce.orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID REFERENCES e_commerce.customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    grand_total NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE e_commerce.order_items (
    item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES e_commerce.orders(order_id),
    product_id UUID REFERENCES e_commerce.products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    item_total_cost NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE analytics.user_activity_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID REFERENCES e_commerce.customers(customer_id),
    session_id VARCHAR(100) NOT NULL,
    activity_type VARCHAR(50) NOT NULL,
    page_url VARCHAR(500),
    ip_address_repr VARCHAR(45),
    duration_seconds INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE analytics.monthly_sales_summary (
    summary_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    summary_year INTEGER NOT NULL,
    summary_month INTEGER NOT NULL,
    total_orders_count INTEGER DEFAULT 0,
    aggregate_gross_sales NUMERIC(18, 2) DEFAULT 0.00,
    aggregate_discounts NUMERIC(18, 2) DEFAULT 0.00,
    aggregate_tax NUMERIC(18, 2) DEFAULT 0.00,
    aggregate_shipping NUMERIC(18, 2) DEFAULT 0.00,
    aggregate_net_sales NUMERIC(18, 2) DEFAULT 0.00,
    last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

WITH category_seeds AS (
    SELECT
        gen_random_uuid() AS cid,
        'Electronics' AS name,
        'Devices, gadgets, and general hardware items including microprocessors and logic gates' AS descr,
        (SELECT LEVEL FROM (VALUES (1)) AS Val(LEVEL)) * 10 AS prio
    UNION ALL
    SELECT
        gen_random_uuid() AS cid,
        'Home Decor' AS name,
        'Furniture, lighting, paintings, and aesthetic components for modern living spaces' AS descr,
        (SELECT LEVEL FROM (VALUES (2)) AS Val(LEVEL)) * 5 AS prio
    UNION ALL
    SELECT
        gen_random_uuid() AS cid,
        'Apparel & Fashion' AS name,
        'Clothing, footwear, and accessory lines designed for extreme weather conditions and athletic use' AS descr,
        (SELECT LEVEL FROM (VALUES (3)) AS Val(LEVEL)) * 3 AS prio
)
INSERT INTO e_commerce.categories (category_id, name, description, priority)
SELECT cid, name, UPPER(descr) || ' - SYSTEM CLASSIFIED', prio FROM category_seeds;

WITH customer_seeds AS (
    SELECT
        gen_random_uuid() AS cust_id,
        'Alexander' AS fname,
        'Hamilton' AS lname,
        'a.hamilton@federalist-papers.org' AS mail,
        '+1-555-1789-231' AS phone,
        CAST('1755-01-11' AS DATE) AS dob,
        'active' AS stat,
        FLOOR(RANDOM() * 1000 + 500)::INTEGER AS pts
    UNION ALL
    SELECT
        gen_random_uuid() AS cust_id,
        'Thomas' AS fname,
        'Jefferson' AS lname,
        't.jefferson@monticello.org' AS mail,
        '+1-555-1776-908' AS phone,
        CAST('1743-04-13' AS DATE) AS dob,
        'active' AS stat,
        FLOOR(RANDOM() * 1000 + 1200)::INTEGER AS pts
    UNION ALL
    SELECT
        gen_random_uuid() AS cust_id,
        'Benjamin' AS fname,
        'Franklin' AS lname,
        'b.franklin@poor-richards-almanack.com' AS mail,
        '+1-555-1706-444' AS phone,
        CAST('1706-01-17' AS DATE) AS dob,
        'active' AS stat,
        FLOOR(RANDOM() * 1000 + 2500)::INTEGER AS pts
)
INSERT INTO e_commerce.customers (customer_id, first_name, last_name, email, phone_number, date_of_birth, status, loyalty_points)
SELECT cust_id, fname, lname, mail, phone, dob, stat, pts FROM customer_seeds;

WITH warehouse_seeds AS (
    SELECT
        gen_random_uuid() AS wh_id,
        'North-East Logistics Hub' AS name,
        '100 Industrial Pkwy, Newark, NJ' AS loc,
        ROUND((85000.55 * SQRT(2.5) + 12450.45)::numeric, 2) AS cap,
        TRUE AS act
    UNION ALL
    SELECT
        gen_random_uuid() AS wh_id,
        'Pacific Coast Distribution Center' AS name,
        '500 Marine Dr, Seattle, WA' AS loc,
        ROUND((110000.85 * SQRT(1.8) + 7500.15)::numeric, 2) AS cap,
        TRUE AS act
)
INSERT INTO e_commerce.warehouses (warehouse_id, name, location, capacity_cubic_meters, is_active)
SELECT wh_id, name, loc, cap, act FROM warehouse_seeds;

WITH product_specs AS (
    SELECT
        gen_random_uuid() AS prod_id,
        (SELECT category_id FROM e_commerce.categories WHERE name = 'Electronics' LIMIT 1) AS cat_id,
        'SKU-ELEC-VOLT-098' AS sku,
        'Superconducting Quantum Processor 16-Qubit' AS name,
        'A state-of-the-art solid-state quantum processor engineered for sub-Kelvin operation environments' AS descr,
        ROUND((250000.00 * 1.15)::numeric, 2) AS price,
        0.0500::NUMERIC(5,4) AS discount_rate,
        0.45::NUMERIC(8,2) AS weight
    UNION ALL
    SELECT
        gen_random_uuid() AS prod_id,
        (SELECT category_id FROM e_commerce.categories WHERE name = 'Home Decor' LIMIT 1) AS cat_id,
        'SKU-DECO-LUME-442' AS sku,
        'AuraGlow Kinetic Sculptural Chandelier' AS name,
        'Handcrafted brass chandelier featuring automated geometric transformations mapped to environmental acoustic frequencies' AS descr,
        ROUND((3750.00 * 0.95)::numeric, 2) AS price,
        0.1200::NUMERIC(5,4) AS discount_rate,
        14.20::NUMERIC(8,2) AS weight
    UNION ALL
    SELECT
        gen_random_uuid() AS prod_id,
        (SELECT category_id FROM e_commerce.categories WHERE name = 'Apparel & Fashion' LIMIT 1) AS cat_id,
        'SKU-APPA-EXTR-111' AS sku,
        'AeroGraphene Nanotube Survival Parka' AS name,
        'Double-insulated carbon nanotube woven outerwear. Certified thermal stability down to minus eighty degrees Celsius' AS descr,
        ROUND((1450.00 * 1.00)::numeric, 2) AS price,
        0.0000::NUMERIC(5,4) AS discount_rate,
        1.15::NUMERIC(8,2) AS weight
)
INSERT INTO e_commerce.products (product_id, category_id, sku, name, description, price, discount_rate, weight_kg)
SELECT prod_id, cat_id, sku, name, descr, price, discount_rate, weight FROM product_specs;

INSERT INTO e_commerce.inventory (product_id, warehouse_id, quantity_on_hand, reorder_level)
SELECT
    p.product_id,
    w.warehouse_id,
    CASE
        WHEN p.sku LIKE '%ELEC%' THEN 5
        WHEN p.sku LIKE '%DECO%' THEN 25
        ELSE 150
    END AS quantity_on_hand,
    CASE
        WHEN p.sku LIKE '%ELEC%' THEN 2
        WHEN p.sku LIKE '%DECO%' THEN 10
        ELSE 30
    END AS reorder_level
FROM e_commerce.products p
CROSS JOIN e_commerce.warehouses w
WHERE w.name LIKE '%North-East%';

WITH order_creation AS (
    SELECT
        gen_random_uuid() AS ord_id,
        (SELECT customer_id FROM e_commerce.customers WHERE email = 'a.hamilton@federalist-papers.org' LIMIT 1) AS cust_id,
        CURRENT_TIMESTAMP - INTERVAL '15 days' AS o_date,
        'Shipped' AS stat,
        '57 Wall St, New York, NY 10005' AS s_addr,
        '57 Wall St, New York, NY 10005' AS b_addr
)
INSERT INTO e_commerce.orders (order_id, customer_id, order_date, status, shipping_address, billing_address)
SELECT ord_id, cust_id, o_date, stat, s_addr, b_addr FROM order_creation;

INSERT INTO e_commerce.order_items (order_id, product_id, quantity, unit_price, discount_amount, item_total_cost)
SELECT
    o.order_id,
    p.product_id,
    1 AS quantity,
    p.price AS unit_price,
    ROUND((p.price * p.discount_rate)::numeric, 2) AS discount_amount,
    ROUND((p.price * (1.0000 - p.discount_rate))::numeric, 2) AS item_total_cost
FROM e_commerce.orders o
CROSS JOIN e_commerce.products p
WHERE o.shipping_address LIKE '%Wall St%' AND p.sku = 'SKU-ELEC-VOLT-098';

WITH order_creation_2 AS (
    SELECT
        gen_random_uuid() AS ord_id,
        (SELECT customer_id FROM e_commerce.customers WHERE email = 't.jefferson@monticello.org' LIMIT 1) AS cust_id,
        CURRENT_TIMESTAMP - INTERVAL '5 days' AS o_date,
        'Completed' AS stat,
        '931 Thomas Jefferson Pkwy, Charlottesville, VA 22902' AS s_addr,
        '931 Thomas Jefferson Pkwy, Charlottesville, VA 22902' AS b_addr
)
INSERT INTO e_commerce.orders (order_id, customer_id, order_date, status, shipping_address, billing_address)
SELECT ord_id, cust_id, o_date, stat, s_addr, b_addr FROM order_creation_2;

INSERT INTO e_commerce.order_items (order_id, product_id, quantity, unit_price, discount_amount, item_total_cost)
SELECT
    o.order_id,
    p.product_id,
    2 AS quantity,
    p.price AS unit_price,
    ROUND((p.price * p.discount_rate * 2)::numeric, 2) AS discount_amount,
    ROUND((p.price * (1.0000 - p.discount_rate) * 2)::numeric, 2) AS item_total_cost
FROM e_commerce.orders o
CROSS JOIN e_commerce.products p
WHERE o.shipping_address LIKE '%Jefferson%' AND p.sku = 'SKU-DECO-LUME-442';

UPDATE e_commerce.orders o
SET
    total_tax_amount = ROUND(((SELECT SUM(item_total_cost) FROM e_commerce.order_items WHERE order_id = o.order_id) * 0.0825)::numeric, 2),
    total_shipping_cost = CASE
        WHEN (SELECT SUM(item_total_cost) FROM e_commerce.order_items WHERE order_id = o.order_id) > 500.00 THEN 0.00
        ELSE 25.00
    END,
    grand_total = ROUND(((SELECT SUM(item_total_cost) FROM e_commerce.order_items WHERE order_id = o.order_id) * 1.0825 +
        CASE
            WHEN (SELECT SUM(item_total_cost) FROM e_commerce.order_items WHERE order_id = o.order_id) > 500.00 THEN 0.00
            ELSE 25.00
        END)::numeric, 2)
WHERE o.grand_total = 0.00;

INSERT INTO analytics.user_activity_logs (customer_id, session_id, activity_type, page_url, ip_address_repr, duration_seconds)
SELECT
    c.customer_id,
    'sess_' || REPLACE(gen_random_uuid()::text, '-', ''),
    'view_product_details',
    '/products/' || p.sku,
    '192.168.1.' || FLOOR(RANDOM() * 254 + 1)::integer,
    FLOOR(RANDOM() * 300 + 15)::integer
FROM e_commerce.customers c
CROSS JOIN e_commerce.products p
WHERE c.email = 'b.franklin@poor-richards-almanack.com';

INSERT INTO analytics.monthly_sales_summary (
    summary_year,
    summary_month,
    total_orders_count,
    aggregate_gross_sales,
    aggregate_discounts,
    aggregate_tax,
    aggregate_shipping,
    aggregate_net_sales
)
SELECT
    EXTRACT(YEAR FROM o.order_date)::INTEGER AS summary_year,
    EXTRACT(MONTH FROM o.order_date)::INTEGER AS summary_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.unit_price * oi.quantity) AS agg_gross,
    SUM(oi.discount_amount) AS agg_discounts,
    SUM(o.total_tax_amount) AS agg_tax,
    SUM(o.total_shipping_cost) AS agg_shipping,
    SUM(o.grand_total) AS agg_net
FROM e_commerce.orders o
JOIN e_commerce.order_items oi ON o.order_id = oi.order_id
GROUP BY EXTRACT(YEAR FROM o.order_date), EXTRACT(MONTH FROM o.order_date);

UPDATE e_commerce.customers
SET loyalty_points = loyalty_points + ROUND(ABS(SIN(EXTRACT(EPOCH FROM created_at)) * 100))::INTEGER
WHERE status = 'active';

UPDATE e_commerce.products
SET discount_rate = discount_rate + (CASE WHEN price > 10000.00 THEN 0.0200 ELSE 0.0100 END)
WHERE is_discontinued = FALSE;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT ALL PRIVILEGES ON SCHEMA e_commerce TO app_admin;
GRANT ALL PRIVILEGES ON SCHEMA analytics TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA e_commerce TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA e_commerce TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA analytics TO app_admin;

GRANT USAGE ON SCHEMA e_commerce TO app_developer;
GRANT USAGE ON SCHEMA analytics TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA e_commerce TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA analytics TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA e_commerce TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA analytics TO app_developer;

GRANT USAGE ON SCHEMA e_commerce TO app_read_only;
GRANT USAGE ON SCHEMA analytics TO app_read_only;
GRANT SELECT ON e_commerce.categories TO app_read_only;
GRANT SELECT ON e_commerce.products TO app_read_only;
GRANT SELECT ON e_commerce.warehouses TO app_read_only;
GRANT SELECT ON e_commerce.inventory TO app_read_only;
GRANT SELECT ON analytics.monthly_sales_summary TO app_read_only;

REVOKE SELECT ON e_commerce.customers FROM app_read_only;
REVOKE SELECT ON e_commerce.orders FROM app_read_only;
REVOKE SELECT ON e_commerce.order_items FROM app_read_only;
REVOKE SELECT ON analytics.user_activity_logs FROM app_read_only;