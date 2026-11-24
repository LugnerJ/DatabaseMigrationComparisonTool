DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    metadata TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    parent_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    order_status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_changed INTEGER NOT NULL,
    reason TEXT NOT NULL,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_state TEXT,
    new_state TEXT
);

INSERT INTO categories (name, parent_id, description, is_active)
VALUES 
('Electronics', NULL, 'Electronic devices and gadgets including components', TRUE);

INSERT INTO categories (name, parent_id, description, is_active)
VALUES 
('Computers', (SELECT category_id FROM categories WHERE name = 'Electronics' LIMIT 1), 'Laptops, Desktops, and computing hardware accessories', TRUE);

INSERT INTO categories (name, parent_id, description, is_active)
VALUES 
('Smartphones', (SELECT category_id FROM categories WHERE name = 'Electronics' LIMIT 1), 'Mobile cellular smartphones and handheld smart devices', TRUE);

INSERT INTO categories (name, parent_id, description, is_active)
VALUES 
('Home & Kitchen', NULL, 'Household items, kitchen appliances, and furniture', TRUE);

INSERT INTO categories (name, parent_id, description, is_active)
VALUES 
('Appliances', (SELECT category_id FROM categories WHERE name = 'Home & Kitchen' LIMIT 1), 'Large and small electrical household appliances', TRUE);

INSERT INTO customers (email, first_name, last_name, status, metadata)
VALUES 
(
    LOWER(CONCAT('john.doe.', CAST(EXTRACT(YEAR FROM CURRENT_DATE) AS VARCHAR), '@example.com')),
    INITCAP('john'),
    INITCAP('doe'),
    CASE WHEN EXTRACT(DOW FROM CURRENT_DATE) IN (0, 6) THEN 'PENDING' ELSE 'ACTIVE' END,
    '{"source": "organic_search", "campaign": "spring_sale_2024", "demographic": "adult"}'
);

INSERT INTO customers (email, first_name, last_name, status, metadata)
VALUES 
(
    LOWER(CONCAT('jane.smith.', CAST(EXTRACT(MONTH FROM CURRENT_DATE) AS VARCHAR), '@example.org')),
    INITCAP('jane'),
    INITCAP('smith'),
    COALESCE(NULLIF('ACTIVE', ''), 'INACTIVE'),
    '{"source": "referral", "campaign": "refer_a_friend_v2", "demographic": "professional"}'
);

INSERT INTO customers (email, first_name, last_name, status, metadata)
VALUES 
(
    LOWER(CONCAT('robert.johnson.', CAST(EXTRACT(DAY FROM CURRENT_DATE) AS VARCHAR), '@example.net')),
    INITCAP('robert'),
    INITCAP('johnson'),
    'ACTIVE',
    '{"source": "paid_ads", "campaign": "black_friday_preview", "demographic": "senior"}'
);

INSERT INTO products (sku, name, description, price, stock_quantity, category_id)
VALUES 
(
    UPPER(CONCAT('ELEC-', SUBSTRING(MD5('laptop_spec_1'), 1, 8))),
    'Developer Pro Laptop 15"',
    'High performance laptop tailored specifically for developers and designers',
    ROUND(CAST((1200.00 * 1.15) + (50.00 / 3.0) AS NUMERIC), 2),
    150,
    (SELECT category_id FROM categories WHERE name = 'Computers' LIMIT 1)
);

INSERT INTO products (sku, name, description, price, stock_quantity, category_id)
VALUES 
(
    UPPER(CONCAT('ELEC-', SUBSTRING(MD5('smartphone_spec_2'), 1, 8))),
    'SmartPhone Nexus X',
    'Latest generation edge-to-edge display smartphone with triple camera layout',
    ROUND(CAST((799.99 * 0.90) - 5.00 AS NUMERIC), 2),
    85,
    (SELECT category_id FROM categories WHERE name = 'Smartphones' LIMIT 1)
);

INSERT INTO products (sku, name, description, price, stock_quantity, category_id)
VALUES 
(
    UPPER(CONCAT('HOME-', SUBSTRING(MD5('blender_spec_3'), 1, 8))),
    'Multi-Speed Power Blender',
    'Heavy duty kitchen blender featuring 1200W professional motor assembly',
    ROUND(CAST((89.95 * 1.05) + 12.50 AS NUMERIC), 2),
    220,
    (SELECT category_id FROM categories WHERE name = 'Appliances' LIMIT 1)
);

INSERT INTO orders (customer_id, total_amount, shipping_address, billing_address, order_status)
VALUES 
(
    (SELECT customer_id FROM customers WHERE email LIKE 'john.doe%' LIMIT 1),
    ROUND(CAST((SELECT price FROM products WHERE sku LIKE 'ELEC%' LIMIT 1) * 2 AS NUMERIC), 2),
    CONCAT('123 Innovation Way, Suite ', CAST(FLOOR(1 + RANDOM() * 999) AS VARCHAR), ', Tech City, TC 94016'),
    CONCAT('123 Innovation Way, Suite ', CAST(FLOOR(1 + RANDOM() * 999) AS VARCHAR), ', Tech City, TC 94016'),
    'PROCESSING'
);

INSERT INTO orders (customer_id, total_amount, shipping_address, billing_address, order_status)
VALUES 
(
    (SELECT customer_id FROM customers WHERE email LIKE 'jane.smith%' LIMIT 1),
    ROUND(CAST((SELECT price FROM products WHERE sku LIKE 'HOME%' LIMIT 1) * 1.08 AS NUMERIC), 2),
    CONCAT('789 Domestic Avenue, Apt ', CAST(FLOOR(1 + RANDOM() * 50) AS VARCHAR), ', Suburbia, SB 30210'),
    CONCAT('789 Domestic Avenue, Apt ', CAST(FLOOR(1 + RANDOM() * 50) AS VARCHAR), ', Suburbia, SB 30210'),
    'PENDING'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
VALUES 
(
    (SELECT order_id FROM orders ORDER BY order_id ASC LIMIT 1),
    (SELECT product_id FROM products WHERE sku LIKE 'ELEC%' LIMIT 1),
    2,
    (SELECT price FROM products WHERE sku LIKE 'ELEC%' LIMIT 1),
    10.00
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
VALUES 
(
    (SELECT order_id FROM orders ORDER BY order_id DESC LIMIT 1),
    (SELECT product_id FROM products WHERE sku LIKE 'HOME%' LIMIT 1),
    1,
    (SELECT price FROM products WHERE sku LIKE 'HOME%' LIMIT 1),
    0.00
);

INSERT INTO inventory_logs (product_id, quantity_changed, reason)
VALUES 
(
    (SELECT product_id FROM products WHERE sku LIKE 'ELEC%' LIMIT 1),
    -2,
    CONCAT('Order transaction adjustment for order ID: ', CAST((SELECT order_id FROM orders ORDER BY order_id ASC LIMIT 1) AS VARCHAR))
);

INSERT INTO inventory_logs (product_id, quantity_changed, reason)
VALUES 
(
    (SELECT product_id FROM products WHERE sku LIKE 'HOME%' LIMIT 1),
    -1,
    CONCAT('Order transaction adjustment for order ID: ', CAST((SELECT order_id FROM orders ORDER BY order_id DESC LIMIT 1) AS VARCHAR))
);

INSERT INTO audit_logs (action_type, table_name, record_id, old_state, new_state)
VALUES 
(
    'INSERT',
    'customers',
    (SELECT customer_id FROM customers WHERE email LIKE 'john.doe%' LIMIT 1),
    NULL,
    CONCAT('{"email": "', (SELECT email FROM customers WHERE email LIKE 'john.doe%' LIMIT 1), '", "status": "ACTIVE"}')
);

INSERT INTO audit_logs (action_type, table_name, record_id, old_state, new_state)
VALUES 
(
    'INSERT',
    'products',
    (SELECT product_id FROM products WHERE sku LIKE 'ELEC%' LIMIT 1),
    NULL,
    CONCAT('{"sku": "', (SELECT sku FROM products WHERE sku LIKE 'ELEC%' LIMIT 1), '", "price": ', (SELECT price FROM products WHERE sku LIKE 'ELEC%' LIMIT 1), '}')
);

ALTER TABLE customers ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE orders ADD COLUMN cancellation_reason TEXT;
ALTER TABLE products ADD COLUMN discount_eligibility BOOLEAN DEFAULT TRUE;

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE inventory_logs FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT SELECT ON TABLE customers TO migration_readonly;
GRANT SELECT ON TABLE categories TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE inventory_logs TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;

GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE inventory_logs TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE categories_category_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_logs_log_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_audit_id_seq TO migration_admin;