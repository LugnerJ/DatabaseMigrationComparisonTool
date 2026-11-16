DROP TABLE IF EXISTS shipping_log;
DROP TABLE IF EXISTS sales_reports;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

DROP USER IF EXISTS migration_analytics_user;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    signup_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INT DEFAULT 0
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL DEFAULT 0,
    warehouse_location VARCHAR(100),
    last_stocked TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE shipping_log (
    log_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) NOT NULL,
    shipped_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP,
    actual_delivery TIMESTAMP,
    shipping_cost NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    status_update TEXT
);

CREATE TABLE sales_reports (
    report_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    total_products INT,
    total_quantity_sold INT,
    gross_sales NUMERIC(15, 2),
    total_discounts NUMERIC(15, 2),
    net_sales NUMERIC(15, 2),
    avg_order_value NUMERIC(15, 2),
    report_generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and tech utilities, including smart home accessories, personal computers, and portable audio solutions.'),
('Apparel', 'High-quality garments, athletic wear, formal attire, and everyday accessories designed for comfort and durability.'),
('Home & Kitchen', 'Modern appliances, ergonomic furniture, culinary tools, and decor to enhance residential living spaces.'),
('Books', 'A wide selection of literature, academic papers, fiction, and reference guides spanning multiple genres.'),
('Automotive', 'Vehicles parts, accessories, tools, maintenance equipment, and high-performance upgrades.');

INSERT INTO products (category_id, name, sku, price, cost, is_active)
WITH category_data AS (
    SELECT category_id, name FROM categories
),
product_templates AS (
    SELECT 'Premium' AS prefix, 'v2.0' AS suffix, 1.50 AS multiplier UNION ALL
    SELECT 'Standard', 'Basic', 1.00 UNION ALL
    SELECT 'Budget', 'Lite', 0.60 UNION ALL
    SELECT 'Ultra-Luxury', 'Gold Edition', 3.50 UNION ALL
    SELECT 'Eco-Friendly', 'Green', 1.20 UNION ALL
    SELECT 'Professional', 'Pro', 1.80 UNION ALL
    SELECT 'Compact', 'Mini', 0.75 UNION ALL
    SELECT 'Heavy-Duty', 'Max', 2.10 UNION ALL
    SELECT 'Limited', 'Special Edition', 4.00 UNION ALL
    SELECT 'Standard', 'Plus', 1.15
)
SELECT
    c.category_id,
    pt.prefix || ' ' || c.name || ' ' || pt.suffix AS name,
    UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-' || UPPER(SUBSTRING(pt.prefix FROM 1 FOR 3)) || '-' || LPAD(CAST((ROW_NUMBER() OVER (ORDER BY c.category_id, pt.prefix, pt.suffix)) AS VARCHAR), 5, '0') AS sku,
    (100.00 * pt.multiplier) + (c.category_id * 15.50) AS price,
    (50.00 * pt.multiplier) + (c.category_id * 7.25) AS cost,
    CASE WHEN (c.category_id + LENGTH(pt.prefix)) % 2 = 0 THEN TRUE ELSE FALSE END AS is_active
FROM category_data c
CROSS JOIN product_templates pt;

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, notes)
SELECT
    'CustFirst_' || i AS first_name,
    'CustLast_' || i AS last_name,
    'customer_' || i || '@example_' || (CASE WHEN i % 3 = 0 THEN 'corporate' WHEN i % 3 = 1 THEN 'personal' ELSE 'guest' END) || '.com' AS email,
    '+1-555-' || LPAD(CAST((i * 3) % 10000 AS VARCHAR), 4, '0') || '-' || LPAD(CAST((1000 + i) AS VARCHAR), 4, '0') AS phone,
    CAST(FLOOR(RANDOM() * 500) + (i * 2) AS INT) AS loyalty_points,
    'Automated ingestion customer record ' || i || ' initialized at ' || CAST(CURRENT_TIMESTAMP AS VARCHAR) AS notes
FROM generate_series(1, 150) AS s(i);

INSERT INTO inventory (product_id, quantity, warehouse_location, last_stocked)
SELECT
    product_id,
    CAST(FLOOR(RANDOM() * 1000) + 50 AS INT) AS quantity,
    'WH-' || UPPER(SUBSTRING(name FROM 1 FOR 3)) || '-' || CAST(FLOOR(RANDOM() * 10) + 1 AS VARCHAR) || '-' || CHR(65 + CAST(FLOOR(RANDOM() * 6) AS INT)) AS warehouse_location,
    CURRENT_TIMESTAMP - (RANDOM() * 30 * INTERVAL '1 day') AS last_stocked
FROM products;

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_address)
SELECT
    customer_id,
    CURRENT_TIMESTAMP - (RANDOM() * 500 * INTERVAL '1 hour'),
    CASE
        WHEN customer_id % 7 = 0 THEN 'Cancelled'
        WHEN customer_id % 7 = 1 THEN 'Pending'
        WHEN customer_id % 7 = 2 THEN 'Processing'
        ELSE 'Shipped'
    END AS status,
    0.00 AS total_amount,
    'Delivery point ' || (customer_id * 3) || ' Street Road, Postal Area ' || CAST(10000 + customer_id AS VARCHAR) AS shipping_address
FROM customers
WHERE customer_id % 2 = 0;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT
    o.order_id,
    p.product_id,
    CAST(FLOOR(RANDOM() * 5) + 1 AS INT) AS quantity,
    p.price AS unit_price,
    CASE
        WHEN o.order_id % 5 = 0 THEN CAST(p.price * 0.10 AS NUMERIC(12,2))
        WHEN o.order_id % 5 = 1 THEN CAST(p.price * 0.05 AS NUMERIC(12,2))
        ELSE 0.00
    END AS discount
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price
    FROM products
    ORDER BY (random() * o.order_id)
    LIMIT CAST(FLOOR(RANDOM() * 3) + 1 AS INT)
) p;

UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM((oi.unit_price - oi.discount) * oi.quantity), 0.00)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
);

INSERT INTO shipping_log (order_id, carrier_name, tracking_number, shipped_date, estimated_delivery, shipping_cost, status_update)
SELECT
    order_id,
    CASE
        WHEN order_id % 3 = 0 THEN 'FedEx Express'
        WHEN order_id % 3 = 1 THEN 'UPS Ground'
        ELSE 'DHL Worldwide'
    END AS carrier_name,
    'TRK' || UPPER(SUBSTRING(status FROM 1 FOR 2)) || CAST(10000000 + order_id AS VARCHAR) AS tracking_number,
    order_date + (1 * INTERVAL '1 day') AS shipped_date,
    order_date + (5 * INTERVAL '1 day') AS estimated_delivery,
    CAST(15.50 + (order_id % 10) * 2.35 AS NUMERIC(10,2)) AS shipping_cost,
    'Package has been processed and handed over to carrier at terminal ' || CHR(65 + (order_id % 4)) AS status_update
FROM orders
WHERE status = 'Shipped';

INSERT INTO sales_reports (category_name, total_products, total_quantity_sold, gross_sales, total_discounts, net_sales, avg_order_value)
WITH product_sales AS (
    SELECT
        c.name AS category_name,
        p.product_id,
        COALESCE(SUM(oi.quantity), 0) AS qty_sold,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS raw_sales,
        COALESCE(SUM(oi.quantity * oi.discount), 0.00) AS discounts_given
    FROM categories c
    JOIN products p ON c.category_id = p.category_id
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY c.name, p.product_id
),
category_summary AS (
    SELECT
        category_name,
        COUNT(DISTINCT product_id) AS total_products,
        SUM(qty_sold) AS total_quantity_sold,
        SUM(raw_sales) AS gross_sales,
        SUM(discounts_given) AS total_discounts,
        SUM(raw_sales) - SUM(discounts_given) AS net_sales
    FROM product_sales
    GROUP BY category_name
),
order_averages AS (
    SELECT
        c.name AS category_name,
        AVG(o.total_amount) AS avg_order_val
    FROM categories c
    JOIN products p ON c.category_id = p.category_id
    JOIN order_items oi ON p.product_id = oi.product_id
    JOIN orders o ON oi.order_id = o.order_id
    GROUP BY c.name
)
SELECT
    cs.category_name,
    cs.total_products,
    CAST(cs.total_quantity_sold AS INT),
    cs.gross_sales,
    cs.total_discounts,
    cs.net_sales,
    COALESCE(oa.avg_order_val, 0.00) AS avg_order_value
FROM category_summary cs
LEFT JOIN order_averages oa ON cs.category_name = oa.category_name;

REVOKE ALL ON TABLE shipping_log FROM public;
REVOKE ALL ON TABLE sales_reports FROM public;
REVOKE ALL ON TABLE order_items FROM public;
REVOKE ALL ON TABLE orders FROM public;
REVOKE ALL ON TABLE inventory FROM public;
REVOKE ALL ON TABLE products FROM public;
REVOKE ALL ON TABLE customers FROM public;
REVOKE ALL ON TABLE categories FROM public;

GRANT SELECT ON TABLE categories TO migration_analytics_user;
GRANT SELECT ON TABLE products TO migration_analytics_user;
GRANT SELECT ON TABLE customers TO migration_analytics_user;
GRANT SELECT ON TABLE inventory TO migration_analytics_user;
GRANT SELECT ON TABLE orders TO migration_analytics_user;
GRANT SELECT ON TABLE order_items TO migration_analytics_user;
GRANT SELECT ON TABLE sales_reports TO migration_analytics_user;
GRANT SELECT ON TABLE shipping_log TO migration_analytics_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE sales_reports TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_log TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE sales_reports_report_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE shipping_log_log_id_seq TO migration_app_user;