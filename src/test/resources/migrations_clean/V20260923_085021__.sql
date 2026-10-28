DROP VIEW IF EXISTS product_sales_summary;
DROP TABLE IF EXISTS user_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP SCHEMA IF EXISTS public;
CREATE SCHEMA public;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_read_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    discount NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount >= 0 AND discount <= 100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    metadata JSONB,
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id) UNIQUE,
    quantity_in_stock INT NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    reorder_level INT DEFAULT 10,
    last_stocked TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_logs (
    log_id BIGSERIAL PRIMARY KEY,
    log_level VARCHAR(10) DEFAULT 'INFO',
    message TEXT,
    context JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;
ALTER TABLE products ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and general electronic appliances'),
('Books', 'Physical books, e-books, and audiobooks across various genres'),
('Apparel', 'Clothing, footwear, and accessories for all ages'),
('Home & Garden', 'Furniture, decor, and outdoor gardening tools');

INSERT INTO products (category_id, sku, name, description, price, discount, is_active)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-' || LPAD(CAST(s.i AS VARCHAR), 4, '0') AS sku,
    c.name || ' Product No ' || CAST(s.i AS VARCHAR) AS name,
    'Detailed description for ' || LOWER(c.name) || ' item ' || CAST(s.i AS VARCHAR) || ' featuring advanced specifications and reliable warranty structures.' AS description,
    ROUND(CAST((15.50 * s.i + 4.99) AS NUMERIC), 2) AS price,
    CASE
        WHEN s.i % 3 = 0 THEN ROUND(CAST((s.i * 1.5) AS NUMERIC), 2)
        ELSE 0.00
    END AS discount,
    CASE
        WHEN s.i % 10 = 0 THEN FALSE
        ELSE TRUE
    END AS is_active
FROM categories c
CROSS JOIN (SELECT generate_series(1, 15) AS i) s;

INSERT INTO customers (first_name, last_name, email, phone, metadata, loyalty_points)
SELECT
    'User' || s.i AS first_name,
    'Smith' || s.i AS last_name,
    'user' || s.i || '@example-migration-domain.com' AS email,
    '+1-555-' || LPAD(CAST(s.i AS VARCHAR), 4, '0') AS phone,
    ('{"registration_source": "web_portal", "preferences": {"newsletter": ' || CASE WHEN s.i % 2 = 0 THEN 'true' ELSE 'false' END || ', "theme": "dark"}}')::jsonb AS metadata,
    (s.i * 12) + 50 AS loyalty_points
FROM (SELECT generate_series(1, 30) AS i) s;

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_address)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - (s.i || ' days')::INTERVAL AS order_date,
    CASE
        WHEN s.i % 4 = 0 THEN 'Delivered'
        WHEN s.i % 4 = 1 THEN 'Shipped'
        WHEN s.i % 4 = 2 THEN 'Processing'
        ELSE 'Pending'
    END AS status,
    0.00 AS total_amount,
    s.i || ' Main Street, Suite ' || (s.i * 2) || ', Metropolis, NY 10001' AS shipping_address
FROM customers c
CROSS JOIN (SELECT generate_series(1, 2) AS i) s
WHERE c.customer_id % 3 = 0;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied)
SELECT
    o.order_id,
    p.product_id,
    (o.order_id % 3) + 1 AS quantity,
    p.price AS unit_price,
    ROUND(CAST((p.price * (p.discount / 100.00)) AS NUMERIC), 2) AS discount_applied
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price, discount
    FROM products
    WHERE products.is_active = TRUE
    ORDER BY products.product_id ASC
    LIMIT 3
) p;

UPDATE orders o
SET total_amount = COALESCE((
    SELECT SUM((oi.unit_price - oi.discount_applied) * oi.quantity)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
), 0.00);

INSERT INTO inventory (product_id, quantity_in_stock, reorder_level, last_stocked)
SELECT
    p.product_id,
    100 - (p.product_id % 7) * 10 AS quantity_in_stock,
    15 AS reorder_level,
    CURRENT_TIMESTAMP - INTERVAL '5 days' AS last_stocked
FROM products p;

INSERT INTO user_logs (log_level, message, context)
SELECT
    CASE
        WHEN s.i % 5 = 0 THEN 'ERROR'
        WHEN s.i % 3 = 0 THEN 'WARN'
        ELSE 'INFO'
    END AS log_level,
    'System migration log entry number ' || s.i || ' for action context verification.' AS message,
    ('{"triggered_by": "migration_script", "event_id": ' || (10000 + s.i) || ', "payload": {"status": "success", "duration_ms": ' || (s.i * 45) || '}}')::jsonb AS context
FROM (SELECT generate_series(1, 20) AS i) s;

CREATE VIEW product_sales_summary AS
SELECT
    c.name AS category_name,
    p.name AS product_name,
    p.sku,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM((oi.unit_price - oi.discount_applied) * oi.quantity), 0.00) AS total_revenue,
    AVG(oi.unit_price) AS average_selling_price
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY c.name, p.name, p.sku;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_read_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;