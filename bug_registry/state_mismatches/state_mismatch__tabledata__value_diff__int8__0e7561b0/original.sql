DROP VIEW IF EXISTS view_order_summaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_prices;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_reporting_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT UNIQUE NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    phone_number VARCHAR(50),
    bio TEXT,
    avatar_url VARCHAR(500),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE product_prices (
    price_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    old_price NUMERIC(12, 2) NOT NULL,
    new_price NUMERIC(12, 2) NOT NULL,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(user_id) ON DELETE CASCADE,
    order_status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL
);

CREATE TABLE user_sessions (
    session_id VARCHAR(255) PRIMARY KEY,
    user_id BIGINT REFERENCES users(user_id) ON DELETE CASCADE,
    ip_address VARCHAR(45),
    user_agent TEXT,
    login_time TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    expiry_time TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    is_valid BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    action_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    row_id BIGINT,
    old_values TEXT,
    new_values TEXT,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);

CREATE VIEW view_order_summaries AS
SELECT
    o.order_id,
    u.username,
    u.email,
    o.order_status,
    o.total_amount,
    o.tax_amount,
    COUNT(oi.order_item_id) AS total_items,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_ordered,
    o.created_at
FROM orders o
JOIN users u ON o.user_id = u.user_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, u.username, u.email, o.order_status, o.total_amount, o.tax_amount, o.created_at;

INSERT INTO categories (name, description, is_visible)
VALUES
('Electronics', 'Electronic gadgets, devices, and accessories including phones, laptops, and tablets.', TRUE),
('Home & Kitchen', 'Home decor, kitchen appliances, furniture, and tools for daily housekeeping.', TRUE),
('Books', 'Physical and electronic books covering a wide range of genres and topics.', TRUE),
('Clothing', 'Apparel, footwear, and fashion accessories for all age groups.', TRUE);

INSERT INTO users (username, email, password_hash, is_active)
VALUES
('alice_smith', 'alice.smith@example.com', 'hashed_pass_1_xyz', TRUE),
('bob_jones', 'bob.jones@example.com', 'hashed_pass_2_abc', TRUE),
('charlie_brown', 'charlie.brown@example.com', 'hashed_pass_3_def', TRUE),
('diana_prince', 'diana.prince@example.com', 'hashed_pass_4_ghi', TRUE),
('eva_green', 'eva.green@example.com', 'hashed_pass_5_jkl', FALSE);

INSERT INTO profiles (user_id, first_name, last_name, birth_date, phone_number, bio, avatar_url)
SELECT
    user_id,
    CASE
        WHEN username = 'alice_smith' THEN 'Alice'
        WHEN username = 'bob_jones' THEN 'Bob'
        WHEN username = 'charlie_brown' THEN 'Charlie'
        WHEN username = 'diana_prince' THEN 'Diana'
        ELSE 'Eva'
    END AS first_name,
    CASE
        WHEN username = 'alice_smith' THEN 'Smith'
        WHEN username = 'bob_jones' THEN 'Jones'
        WHEN username = 'charlie_brown' THEN 'Brown'
        WHEN username = 'diana_prince' THEN 'Prince'
        ELSE 'Green'
    END AS last_name,
    CASE
        WHEN username = 'alice_smith' THEN CAST('1990-05-15' AS DATE)
        WHEN username = 'bob_jones' THEN CAST('1985-11-23' AS DATE)
        WHEN username = 'charlie_brown' THEN CAST('1993-02-10' AS DATE)
        WHEN username = 'diana_prince' THEN CAST('1988-08-30' AS DATE)
        ELSE CAST('1995-12-01' AS DATE)
    END AS birth_date,
    '+1-555-010' || CAST(user_id AS VARCHAR) AS phone_number,
    'Bio for ' || username || '. Registered user with active status: ' || CAST(is_active AS VARCHAR) AS bio,
    'https://example.com/avatars/' || username || '.png' AS avatar_url
FROM users;

INSERT INTO products (category_id, sku, name, description, price, cost, stock_quantity, is_active)
SELECT
    c.category_id,
    'SKU-' || UPPER(SUBSTRING(c.name FROM 1 FOR 3)) || '-00' || CAST(c.category_id AS VARCHAR) AS sku,
    CASE
        WHEN c.name = 'Electronics' THEN 'Smartphone Pro Max'
        WHEN c.name = 'Home & Kitchen' THEN 'Blender 5000'
        WHEN c.name = 'Books' THEN 'SQL Mastery Complete Guide'
        ELSE 'Cotton Summer T-Shirt'
    END AS name,
    'High-quality product from category ' || c.name || '. Designed for exceptional performance.' AS description,
    CASE
        WHEN c.name = 'Electronics' THEN 999.99
        WHEN c.name = 'Home & Kitchen' THEN 89.50
        WHEN c.name = 'Books' THEN 45.00
        ELSE 19.99
    END AS price,
    CASE
        WHEN c.name = 'Electronics' THEN 600.00
        WHEN c.name = 'Home & Kitchen' THEN 40.00
        WHEN c.name = 'Books' THEN 15.00
        ELSE 5.00
    END AS cost,
    100 AS stock_quantity,
    TRUE
FROM categories c;

INSERT INTO orders (user_id, order_status, total_amount, tax_amount, shipping_address, billing_address)
SELECT
    u.user_id,
    'completed' AS order_status,
    0.00 AS total_amount,
    0.00 AS tax_amount,
    'Shipping Address for ' || u.username || ', 123 Street, City, Country' AS shipping_address,
    'Billing Address for ' || u.username || ', 123 Street, City, Country' AS billing_address
FROM users u
WHERE u.is_active = TRUE;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount)
SELECT
    o.order_id,
    p.product_id,
    2 AS quantity,
    p.price AS unit_price,
    5.00 AS discount_amount
FROM orders o
CROSS JOIN (
    SELECT product_id, price FROM products LIMIT 2
) p;

UPDATE orders
SET
    total_amount = calculated.total_sum,
    tax_amount = calculated.total_sum * 0.08
FROM (
    SELECT
        order_id,
        SUM((quantity * unit_price) - discount_amount) AS total_sum
    FROM order_items
    GROUP BY order_id
) AS calculated
WHERE orders.order_id = calculated.order_id;

INSERT INTO audit_logs (user_id, action_type, table_name, row_id, old_values, new_values, action_timestamp)
WITH user_creation_audit AS (
    SELECT
        user_id,
        'INSERT' AS action_type,
        'users' AS table_name,
        user_id AS row_id,
        NULL AS old_values,
        'username=' || username || ', email=' || email || ', is_active=' || CAST(is_active AS VARCHAR) AS new_values,
        created_at AS action_timestamp
    FROM users
),
order_creation_audit AS (
    SELECT
        u.user_id,
        'INSERT' AS action_type,
        'orders' AS table_name,
        o.order_id AS row_id,
        NULL AS old_values,
        'order_status=' || o.order_status || ', total_amount=' || CAST(o.total_amount AS VARCHAR) || ', tax_amount=' || CAST(o.tax_amount AS VARCHAR) AS new_values,
        o.created_at AS action_timestamp
    FROM orders o
    JOIN users u ON o.user_id = u.user_id
),
product_creation_audit AS (
    SELECT
        NULL::BIGINT AS user_id,
        'INSERT' AS action_type,
        'products' AS table_name,
        product_id AS row_id,
        NULL AS old_values,
        'sku=' || sku || ', name=' || name || ', price=' || CAST(price AS VARCHAR) AS new_values,
        created_at AS action_timestamp
    FROM products
)
SELECT user_id, action_type, table_name, row_id, old_values, new_values, action_timestamp FROM user_creation_audit
UNION ALL
SELECT user_id, action_type, table_name, row_id, old_values, new_values, action_timestamp FROM order_creation_audit
UNION ALL
SELECT user_id, action_type, table_name, row_id, old_values, new_values, action_timestamp FROM product_creation_audit;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE profiles TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_prices TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_sessions TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_app_user;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE users_user_id_seq TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE profiles_profile_id_seq TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE product_prices_price_id_seq TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO migration_app_user;

GRANT SELECT ON TABLE users TO migration_reporting_user;
GRANT SELECT ON TABLE profiles TO migration_reporting_user;
GRANT SELECT ON TABLE categories TO migration_reporting_user;
GRANT SELECT ON TABLE products TO migration_reporting_user;
GRANT SELECT ON TABLE orders TO migration_reporting_user;
GRANT SELECT ON TABLE order_items TO migration_reporting_user;
GRANT SELECT ON TABLE view_order_summaries TO migration_reporting_user;