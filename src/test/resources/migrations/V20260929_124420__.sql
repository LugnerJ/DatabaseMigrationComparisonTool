DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS read_only_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12,2) NOT NULL,
    stock_quantity INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL,
    shipping_method VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount NUMERIC(5,2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    old_values TEXT,
    new_values TEXT
);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Devices, gadgets, and components including microcontrollers, sensors, and development boards'),
('Home & Living', 'Smart home accessories, lighting, kitchen appliances, and ergonomic furniture solutions'),
('Books & Education', 'Technical literature, programming manuals, science books, and educational kits'),
('Fitness & Outdoor', 'Sporting goods, health monitors, outdoor gear, and apparel for active lifestyles'),
('Office Supplies', 'Ergonomic chairs, desks, standing converters, premium writing instruments, and organizational tools');

INSERT INTO products (category_id, sku, name, description, price, stock_quantity, is_active)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-' || LPAD(CAST((1000 + (ROW_NUMBER() OVER (ORDER BY c.category_id)) * 17) AS VARCHAR), 5, '0') AS sku,
    'Premium ' || c.name || ' Item ' || chr(65 + CAST((ROW_NUMBER() OVER (PARTITION BY c.category_id ORDER BY c.category_id)) % 26 AS INT)),
    'High-quality ' || LOWER(c.name) || ' specimen featuring state-of-the-art construction, reliable durability, and modern styling designed to exceed all standard consumer expectations under rigorous continuous daily usage.',
    ROUND(CAST((45.50 + (ROW_NUMBER() OVER (ORDER BY c.category_id) * 12.75) - (ROW_NUMBER() OVER (ORDER BY c.category_id) * 0.15)) AS NUMERIC), 2) AS price,
    CAST((50 + (ROW_NUMBER() OVER (ORDER BY c.category_id) * 7) % 150) AS INT) AS stock_quantity,
    TRUE
FROM categories c
CROSS JOIN (SELECT generate_series(1, 10)) gs;

INSERT INTO customers (first_name, last_name, email, phone, billing_address, shipping_address, is_verified)
SELECT
    'CustomerFN' || gs.id AS first_name,
    'CustomerLN' || gs.id AS last_name,
    'customer.email.address.' || gs.id || '@example-database-migration-domain.com' AS email,
    '+1-555-' || LPAD(CAST((1000 + gs.id * 13) AS VARCHAR), 4, '0') AS phone,
    'Street Address Line ' || gs.id || ', Building ' || (gs.id * 3) || ', Suite ' || (gs.id % 10 + 1) || ', Metropolis, NY ' || CAST((10000 + gs.id) AS VARCHAR) AS billing_address,
    'Shipping Delivery Route ' || gs.id || ', Area Section ' || (gs.id % 5 + 1) || ', Gotham City, NJ ' || CAST((20000 + gs.id) AS VARCHAR) AS shipping_address,
    CASE WHEN gs.id % 3 = 0 THEN TRUE ELSE FALSE END AS is_verified
FROM generate_series(1, 30) AS gs(id);

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_method, tracking_number)
SELECT
    cust.customer_id,
    CURRENT_TIMESTAMP - (gs.id || ' days')::INTERVAL - (gs.id * 2 || ' hours')::INTERVAL AS order_date,
    CASE
        WHEN gs.id % 5 = 0 THEN 'Delivered'
        WHEN gs.id % 5 = 1 THEN 'Shipped'
        WHEN gs.id % 5 = 2 THEN 'Processing'
        WHEN gs.id % 5 = 3 THEN 'Pending'
        ELSE 'Cancelled'
    END AS status,
    0.00 AS total_amount,
    CASE
        WHEN gs.id % 3 = 0 THEN 'Express Courier Delivery'
        WHEN gs.id % 3 = 1 THEN 'Standard Ground Transport'
        ELSE 'Overnight Next-Day Air cargo'
    END AS shipping_method,
    'TRK' || UPPER(SUBSTRING(MD5(gs.id::TEXT || cust.customer_id::TEXT) FROM 1 FOR 15)) AS tracking_number
FROM customers cust
JOIN generate_series(1, 3) gs(id) ON TRUE
WHERE cust.customer_id % 2 = 0;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT
    o.order_id,
    p.product_id,
    (1 + (o.order_id * 3 + p.product_id * 7) % 5) AS quantity,
    p.price AS unit_price,
    CASE
        WHEN (o.order_id + p.product_id) % 6 = 0 THEN 0.20
        WHEN (o.order_id + p.product_id) % 6 = 1 THEN 0.15
        WHEN (o.order_id + p.product_id) % 6 = 2 THEN 0.05
        ELSE 0.00
    END AS discount
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price
    FROM products
    ORDER BY MD5(o.order_id::TEXT || product_id::TEXT || 'salt')
    LIMIT 4
) p;

UPDATE orders o
SET total_amount = ROUND(CAST((
    SELECT COALESCE(SUM(CAST(oi.quantity AS NUMERIC) * oi.unit_price * (1.00 - oi.discount)), 0.00)
    FROM order_items oi
    WHERE oi.order_id = o.order_id
) AS NUMERIC), 2);

INSERT INTO audit_logs (table_name, action, performed_by, timestamp, old_values, new_values)
SELECT
    'orders' AS table_name,
    'UPDATE_TOTAL' AS action,
    'migration_agent_batch_process' AS performed_by,
    CURRENT_TIMESTAMP - (o.order_id % 10 || ' minutes')::INTERVAL AS timestamp,
    '{"order_id": ' || o.order_id || ', "total_amount": 0.00, "status": "' || o.status || '"}' AS old_values,
    '{"order_id": ' || o.order_id || ', "total_amount": ' || o.total_amount || ', "status": "' || o.status || '"}' AS new_values
FROM orders o;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO PUBLIC;

GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON categories TO read_only_user;
GRANT SELECT ON products TO read_only_user;
GRANT SELECT ON customers TO read_only_user;
GRANT SELECT ON orders TO read_only_user;
GRANT SELECT ON order_items TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_developer;

GRANT ALL PRIVILEGES ON categories TO migration_admin;
GRANT ALL PRIVILEGES ON products TO migration_admin;
GRANT ALL PRIVILEGES ON customers TO migration_admin;
GRANT ALL PRIVILEGES ON orders TO migration_admin;
GRANT ALL PRIVILEGES ON order_items TO migration_admin;
GRANT ALL PRIVILEGES ON audit_logs TO migration_admin;

GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer, migration_admin;