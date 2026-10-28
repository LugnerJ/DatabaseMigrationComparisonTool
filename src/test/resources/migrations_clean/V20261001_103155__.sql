DROP VIEW IF EXISTS sales_analytics_report;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_readwrite;

CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity_change INT NOT NULL,
    reason VARCHAR(255),
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'Pre-Shipment'
);

INSERT INTO categories (category_name, parent_category_id, description) VALUES
('Electronics', NULL, 'Electronic gadgets and devices'),
('Computers', 1, 'Laptops, Desktops and Accessories'),
('Smartphones', 1, 'Mobile devices and accessories'),
('Home Appliances', NULL, 'Appliances for home and kitchen'),
('Audio', 1, 'Headphones, Speakers and Audio systems');

INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, loyalty_points, is_active, metadata)
SELECT
    'CustomerF_' || i AS first_name,
    'CustomerL_' || i AS last_name,
    'customer_' || i || '@example_domain_migration_test.com' AS email,
    '+1-555-' || LPAD(CAST(i AS VARCHAR), 4, '0') AS phone,
    CAST('1970-01-01' AS DATE) + CAST((i * 137) % 15000 AS INT) AS date_of_birth,
    CAST(FLOOR(ABS(SIN(i) * 1000)) AS INT) AS loyalty_points,
    CASE WHEN i % 10 = 0 THEN FALSE ELSE TRUE END AS is_active,
    'Migration user record #' || i || ' created automatically on ' || CURRENT_TIMESTAMP AS metadata
FROM generate_series(1, 100) AS s(i);

INSERT INTO products (category_id, product_name, sku, price, cost, stock_quantity, is_discontinued)
SELECT
    (i % 5) + 1 AS category_id,
    'Product Model ' || CHR(65 + (i % 26)) || '-' || i AS product_name,
    'SKU-' || (10000 + i) || '-' || CHR(65 + (i % 26)) AS sku,
    ROUND(CAST(50.00 + (i * 12.34) - (FLOOR(i / 10.0) * 5.0) AS NUMERIC), 2) AS price,
    ROUND(CAST(25.00 + (i * 6.17) - (FLOOR(i / 10.0) * 2.5) AS NUMERIC), 2) AS cost,
    CAST(10 + (i * 3) % 150 AS INT) AS stock_quantity,
    CASE WHEN i % 15 = 0 THEN TRUE ELSE FALSE END AS is_discontinued
FROM generate_series(1, 50) AS s(i);

INSERT INTO orders (customer_id, order_date, status, total_amount, discount_amount, tax_amount, shipping_address, billing_address)
SELECT
    (i % 100) + 1 AS customer_id,
    TIMESTAMP '2023-01-01 00:00:00' + CAST(i || ' days ' || (i * 2) % 24 || ' hours' AS INTERVAL) AS order_date,
    CASE
        WHEN i % 5 = 0 THEN 'Cancelled'
        WHEN i % 5 = 1 THEN 'Pending'
        WHEN i % 5 = 2 THEN 'Processing'
        WHEN i % 5 = 3 THEN 'Shipped'
        ELSE 'Delivered'
    END AS status,
    0.00 AS total_amount,
    ROUND(CAST(CASE WHEN i % 7 = 0 THEN 15.50 ELSE 0.00 END AS NUMERIC), 2) AS discount_amount,
    0.00 AS tax_amount,
    'Shipping address line for street ' || (i * 17) || ', City Name, Zip ' || (90210 + i) AS shipping_address,
    'Billing address line for street ' || (i * 17) || ', City Name, Zip ' || (90210 + i) AS billing_address
FROM generate_series(1, 80) AS s(i);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount, total_price)
SELECT
    o.order_id,
    p.product_id,
    CAST(1 + (o.order_id + p.product_id) % 5 AS INT) AS quantity,
    p.price AS unit_price,
    ROUND(CAST(CASE WHEN (o.order_id + p.product_id) % 10 = 0 THEN p.price * 0.1 ELSE 0.0 END AS NUMERIC), 2) AS discount,
    0.00 AS total_price
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price FROM products WHERE is_discontinued = FALSE ORDER BY (product_id * o.order_id) % 13 LIMIT 2
) p;

UPDATE order_items
SET total_price = ROUND(CAST((quantity * unit_price) - (quantity * discount) AS NUMERIC), 2);

WITH order_totals AS (
    SELECT
        order_id,
        SUM(total_price) AS calculated_subtotal,
        ROUND(CAST(SUM(total_price) * 0.0825 AS NUMERIC), 2) AS calculated_tax
    FROM order_items
    GROUP BY order_id
)
UPDATE orders o
SET
    tax_amount = ot.calculated_tax,
    total_amount = ROUND(CAST((ot.calculated_subtotal + ot.calculated_tax) - o.discount_amount AS NUMERIC), 2)
FROM order_totals ot
WHERE o.order_id = ot.order_id;

INSERT INTO shipping_details (order_id, carrier, tracking_number, estimated_delivery, actual_delivery, status)
SELECT
    order_id,
    CASE WHEN order_id % 3 = 0 THEN 'FedEx' WHEN order_id % 3 = 1 THEN 'UPS' ELSE 'USPS' END AS carrier,
    'TRK' || UPPER(SUBSTRING(MD5(CAST(order_id AS VARCHAR)), 1, 12)) AS tracking_number,
    order_date + INTERVAL '3 days' AS estimated_delivery,
    CASE WHEN status = 'Delivered' THEN order_date + INTERVAL '2 days 4 hours' ELSE NULL END AS actual_delivery,
    CASE
        WHEN status = 'Delivered' THEN 'Delivered'
        WHEN status = 'Shipped' THEN 'In Transit'
        WHEN status = 'Cancelled' THEN 'Cancelled'
        ELSE 'Pre-Shipment'
    END AS status
FROM orders;

INSERT INTO inventory_log (product_id, quantity_change, reason, logged_at)
SELECT
    product_id,
    -quantity AS quantity_change,
    'Order execution for order ID: ' || order_id AS reason,
    CURRENT_TIMESTAMP - INTERVAL '1 hour' AS logged_at
FROM order_items;

CREATE VIEW sales_analytics_report AS
WITH customer_order_summary AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_fullname,
        c.email AS customer_email,
        COUNT(o.order_id) AS total_orders,
        COALESCE(SUM(o.total_amount), 0.00) AS lifetime_value,
        AVG(o.total_amount) AS average_order_value,
        MAX(o.order_date) AS last_order_date
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.email
),
product_performance AS (
    SELECT
        p.product_id,
        p.product_name,
        cat.category_name,
        SUM(oi.quantity) AS total_units_sold,
        SUM(oi.total_price) AS total_revenue,
        SUM(oi.quantity * (p.price - p.cost)) AS total_estimated_profit
    FROM products p
    INNER JOIN categories cat ON p.category_id = cat.category_id
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, cat.category_name
)
SELECT
    cos.customer_id,
    cos.customer_fullname,
    cos.customer_email,
    cos.total_orders,
    cos.lifetime_value,
    cos.average_order_value,
    cos.last_order_date,
    (SELECT product_name FROM product_performance ORDER BY total_units_sold DESC NULLS LAST LIMIT 1) AS most_popular_product,
    CASE
        WHEN cos.lifetime_value > 1000 THEN 'Platinum'
        WHEN cos.lifetime_value > 500 THEN 'Gold'
        WHEN cos.lifetime_value > 100 THEN 'Silver'
        ELSE 'Standard'
    END AS loyalty_segment,
    CURRENT_TIMESTAMP AS report_generated_at
FROM customer_order_summary cos;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;