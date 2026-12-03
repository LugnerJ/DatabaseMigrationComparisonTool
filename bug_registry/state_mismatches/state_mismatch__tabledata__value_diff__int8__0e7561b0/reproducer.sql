-- Reproducer for state_mismatch__tabledata__value_diff__int8__0e7561b0
-- Signature: STATE_MISMATCH|tableData|VALUE_DIFF|int8
-- Reduced from V20260923_091919__.sql: 64 -> 10 statements, 699 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE users (
    user_id BIGSERIAL,
    username VARCHAR(100),
    email VARCHAR(255),
    password_hash VARCHAR(255),
    is_active BOOLEAN,
    created_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE categories (
    category_id SERIAL,
    name VARCHAR(100),
    description TEXT,
    is_visible BOOLEAN
);

CREATE TABLE products (
    product_id BIGSERIAL,
    category_id INTEGER,
    sku VARCHAR(100),
    name VARCHAR(200),
    description TEXT,
    price NUMERIC(12, 2),
    cost NUMERIC(12, 2),
    stock_quantity INTEGER,
    is_active BOOLEAN,
    created_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE orders (
    order_id BIGSERIAL,
    user_id BIGINT,
    order_status VARCHAR(50),
    total_amount NUMERIC(12, 2),
    tax_amount NUMERIC(12, 2),
    shipping_address TEXT,
    billing_address TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    row_id BIGINT,
    old_values TEXT,
    new_values TEXT,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE
);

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
