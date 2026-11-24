DROP VIEW IF EXISTS sales_growth_analysis;
DROP VIEW IF EXISTS product_sales_performance;
DROP VIEW IF EXISTS customer_orders_summary;

DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS system_settings;

DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    last_modified TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INT REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    quantity_in_stock INT NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    street_address VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) DEFAULT 'United States',
    loyalty_points INT DEFAULT 0,
    metadata_json TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0825,
    order_status VARCHAR(50) DEFAULT 'Pending',
    shipping_carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    billing_address TEXT,
    shipping_address TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    line_total NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory_transactions (
    transaction_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INT NOT NULL,
    reason TEXT,
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS updated_by VARCHAR(100) DEFAULT 'system_migration';

CREATE VIEW customer_orders_summary AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(oi.line_total), 0.00) AS gross_spending,
    COALESCE(SUM(oi.discount_amount), 0.00) AS total_discounts_received,
    COALESCE(SUM(oi.line_total), 0.00) - COALESCE(SUM(oi.discount_amount), 0.00) + COALESCE(SUM(o.shipping_cost), 0.00) AS net_spending,
    AVG(COALESCE(oi.line_total, 0.00)) AS average_order_item_value,
    MAX(o.order_date) AS last_order_date,
    CASE 
        WHEN COUNT(o.order_id) >= 10 THEN 'Platinum'
        WHEN COUNT(o.order_id) >= 5 THEN 'Gold'
        WHEN COUNT(o.order_id) >= 2 THEN 'Silver'
        ELSE 'Bronze'
    END AS loyalty_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_sales_performance AS
SELECT 
    p.product_id,
    p.sku,
    p.product_name,
    cat.category_name,
    p.price AS current_price,
    p.quantity_in_stock,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.line_total), 0.00) AS total_revenue,
    CASE 
        WHEN p.quantity_in_stock = 0 THEN 'Out of Stock'
        WHEN p.quantity_in_stock < 10 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS inventory_status,
    (
        SELECT COALESCE(SUM(it.quantity_changed), 0)
        FROM inventory_transactions it
        WHERE it.product_id = p.product_id AND it.transaction_type = 'Restock'
    ) AS total_restocked_quantity
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.product_name, cat.category_name, p.price, p.quantity_in_stock;

CREATE VIEW sales_growth_analysis AS
WITH daily_sales AS (
    SELECT 
        DATE_TRUNC('day', o.order_date) AS sales_date,
        SUM(oi.line_total) AS daily_revenue,
        COUNT(DISTINCT o.order_id) AS daily_order_count
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_TRUNC('day', o.order_date)
),
sales_with_lag AS (
    SELECT 
        sales_date,
        daily_revenue,
        daily_order_count,
        LAG(daily_revenue, 1) OVER (ORDER BY sales_date) AS prev_day_revenue,
        AVG(daily_revenue) OVER (ORDER BY sales_date ROWS BETWEEN 3 PRECEDING AND CURRENT ROW) AS moving_avg_4day
    FROM daily_sales
)
SELECT 
    sales_date,
    daily_revenue,
    prev_day_revenue,
    daily_order_count,
    moving_avg_4day,
    COALESCE(
        ((daily_revenue - prev_day_revenue) / NULLIF(prev_day_revenue, 0)) * 100, 
        0.00
    ) AS revenue_growth_percentage
FROM sales_with_lag;

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Gadgets, devices, and electronic accessories'),
('Home & Kitchen', 'Appliances, furniture, and kitchen decor'),
('Apparel & Fashion', 'Clothing, footwear, and activewear'),
('Books', 'Physical books, e-books, and audiobooks'),
('Sports & Outdoors', 'Fitness gear, outdoor equipment, and camping supplies');

INSERT INTO categories (category_name, parent_category_id, description) VALUES
('Smartphones', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), 'Mobile phones and smart communication devices'),
('Laptops', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), 'Notebooks and high-performance portable computers'),
('Coffee Makers', (SELECT category_id FROM categories WHERE category_name = 'Home & Kitchen'), 'Drip machines, espresso makers, and precision grinders'),
('Running Shoes', (SELECT category_id FROM categories WHERE category_name = 'Apparel & Fashion'), 'Athletic footwear engineered for running and training'),
('Fiction', (SELECT category_id FROM categories WHERE category_name = 'Books'), 'Novels, science-fiction, and fantasy literature');

INSERT INTO products (category_id, sku, product_name, description, price, compare_at_price, quantity_in_stock)
SELECT 
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.category_name, 1, 3)) || '-' || LPAD(gs.i::text, 4, '0') AS sku,
    'Product ' || c.category_name || ' Variant ' || gs.i AS product_name,
    'High quality product under the subcategory of ' || c.category_name || ' featuring advanced configuration option ' || gs.i AS description,
    (29.99 + (gs.i * 15.50) - (gs.i * 1.85))::numeric(12,2) AS price,
    (29.99 + (gs.i * 15.50) - (gs.i * 1.85) + 12.00)::numeric(12,2) AS compare_at_price,
    (15 + (gs.i * 8)) AS quantity_in_stock
FROM categories c
CROSS JOIN generate_series(1, 10) AS gs(i)
WHERE c.parent_category_id IS NOT NULL;

INSERT INTO customers (first_name, last_name, email, phone_number, street_address, city, state_province, postal_code, country, loyalty_points, metadata_json)
SELECT 
    'UserFN_' || gs.i AS first_name,
    'UserLN_' || gs.i AS last_name,
    'user_registration_' || gs.i || '@teststore-platform.com' AS email,
    '+1-555-' || LPAD((2000 + gs.i)::text, 4, '0') AS phone_number,
    (200 + gs.i) || ' Innovation Boulevard' AS street_address,
    CASE (gs.i % 4)
        WHEN 0 THEN 'Chicago'
        WHEN 1 THEN 'Los Angeles'
        WHEN 2 THEN 'Miami'
        ELSE 'Denver'
    END AS city,
    CASE (gs.i % 4)
        WHEN 0 THEN 'IL'
        WHEN 1 THEN 'CA'
        WHEN 2 THEN 'FL'
        ELSE 'CO'
    END AS state_province,
    LPAD((60000 + gs.i)::text, 5, '0') AS postal_code,
    'United States' AS country,
    (gs.i * 22) AS loyalty_points,
    '{"preferences": {"newsletter": ' || CASE WHEN (gs.i % 2 = 0) THEN 'true' ELSE 'false' END || ', "theme": "light"}}' AS metadata_json
FROM generate_series(1, 30) AS gs(i);

INSERT INTO system_settings (setting_key, setting_value, description) VALUES
('site_name', 'Enterprise Retail Solution', 'The main branding text of the system application'),
('currency', 'USD', 'Standard ISO currency code used for pricing'),
('tax_rate_default', '0.0825', 'Default system-wide sales tax rate'),
('allow_backorders', 'false', 'Determines order capabilities when item stock reaches zero'),
('loyalty_conversion_rate', '0.01', 'Calculated dollar monetary equivalent per loyalty point');

INSERT INTO orders (customer_id, order_number, order_date, shipping_cost, tax_rate, order_status, shipping_carrier, tracking_number, billing_address, shipping_address)
SELECT 
    c.customer_id,
    'ORD-' || EXTRACT(YEAR FROM NOW()) || '-' || LPAD(c.customer_id::text, 4, '0') || '-' || gs.i AS order_number,
    NOW() - (gs.i || ' days')::INTERVAL AS order_date,
    (4.50 + gs.i * 2.10)::numeric(10,2) AS shipping_cost,
    0.0825 AS tax_rate,
    CASE (gs.i % 3)
        WHEN 0 THEN 'Delivered'
        WHEN 1 THEN 'Shipped'
        ELSE 'Pending'
    END AS order_status,
    CASE (gs.i % 2)
        WHEN 0 THEN 'DHL'
        ELSE 'USPS'
    END AS shipping_carrier,
    'TRACK-' || (123456789 + gs.i * 3333) AS tracking_number,
    c.street_address || ', ' || c.city || ', ' || c.state_province AS billing_address,
    c.street_address || ', ' || c.city || ', ' || c.state_province AS shipping_address
FROM customers c
CROSS JOIN generate_series(1, 2) AS gs(i)
WHERE c.customer_id <= 15;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, line_total)
SELECT 
    o.order_id,
    p.product_id,
    (1 + (o.order_id % 4)) AS quantity,
    p.price AS unit_price,
    CASE WHEN (o.order_id % 3 = 0) THEN (p.price * 0.15)::numeric(12,2) ELSE 0.00 END AS discount_amount,
    (((1 + (o.order_id % 4)) * p.price) - CASE WHEN (o.order_id % 3 = 0) THEN (p.price * 0.15)::numeric(12,2) ELSE 0.00 END)::numeric(12,2) AS line_total
FROM orders o
JOIN products p ON p.product_id = (1 + (o.order_id * 7) % 50);

INSERT INTO inventory_transactions (product_id, transaction_type, quantity_changed, reason, transaction_date)
SELECT 
    p.product_id,
    'Sale' AS transaction_type,
    -oi.quantity AS quantity_changed,
    'Deducted automatically for order ID ' || o.order_number AS reason,
    o.order_date AS transaction_date
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id;

INSERT INTO inventory_transactions (product_id, transaction_type, quantity_changed, reason, transaction_date)
SELECT 
    p.product_id,
    'Restock' AS transaction_type,
    150 AS quantity_changed,
    'Base migration system warehouse load' AS reason,
    NOW() - INTERVAL '30 days' AS transaction_date
FROM products p;

GRANT SELECT, INSERT, UPDATE, DELETE ON system_settings TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_transactions TO app_writer;
GRANT SELECT ON customer_orders_summary TO app_writer;
GRANT SELECT ON product_sales_performance TO app_writer;
GRANT SELECT ON sales_growth_analysis TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_transactions_transaction_id_seq TO app_writer;

GRANT SELECT ON system_settings TO app_reader;
GRANT SELECT ON categories TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON inventory_transactions TO app_reader;
GRANT SELECT ON customer_orders_summary TO app_reader;
GRANT SELECT ON product_sales_performance TO app_reader;
GRANT SELECT ON sales_growth_analysis TO app_reader;