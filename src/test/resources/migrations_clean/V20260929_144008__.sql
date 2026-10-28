DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING_VERIFICATION',
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id BIGINT PRIMARY KEY REFERENCES app_users(id) ON DELETE CASCADE,
    first_name VARCHAR(150) NOT NULL,
    last_name VARCHAR(150) NOT NULL,
    phone_number VARCHAR(50),
    birth_date DATE,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(30) NOT NULL,
    country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES categories(id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    slug VARCHAR(150) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT REFERENCES categories(id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(14, 4) NOT NULL,
    discount_price NUMERIC(14, 4),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    weight_kg NUMERIC(10, 4),
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES app_users(id) ON DELETE CASCADE,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(50) NOT NULL DEFAULT 'CART',
    total_amount NUMERIC(14, 4) NOT NULL,
    tax_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0,
    shipping_amount NUMERIC(14, 4) NOT NULL DEFAULT 0.0,
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(30) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 4) NOT NULL,
    discount_applied NUMERIC(14, 4) NOT NULL DEFAULT 0.0,
    subtotal NUMERIC(14, 4) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
    id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(id) ON DELETE CASCADE,
    quantity_delta INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    reference_id VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by_user VARCHAR(150),
    changed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

WITH RECURSIVE category_generator AS (
    SELECT 1 AS idx, 'Electronics' AS name, 'Consumer electronics and gadgets' AS descr, 'electronics' AS slug
    UNION ALL
    SELECT 2, 'Clothing', 'Apparel and accessories', 'clothing'
    UNION ALL
    SELECT 3, 'Home & Kitchen', 'Home appliances and kitchenware', 'home-kitchen'
    UNION ALL
    SELECT 4, 'Books', 'Physical and digital books', 'books'
)
INSERT INTO categories (name, description, slug, is_active)
SELECT name, descr, slug, TRUE FROM category_generator;

INSERT INTO categories (parent_id, name, description, slug, is_active)
SELECT
    c.id,
    sub.name,
    sub.descr,
    c.slug || '-' || sub.slug,
    TRUE
FROM categories c
CROSS JOIN (
    VALUES
    ('Smartphones', 'Mobile phones', 'smartphones'),
    ('Laptops', 'Portable computers', 'laptops'),
    ('Menswear', 'Clothing for men', 'menswear'),
    ('Womenswear', 'Clothing for women', 'womenswear'),
    ('Cookware', 'Pots, pans, and tools', 'cookware')
) AS sub(name, descr, slug)
WHERE (c.slug = 'electronics' AND sub.slug IN ('smartphones', 'laptops'))
   OR (c.slug = 'clothing' AND sub.slug IN ('menswear', 'womenswear'))
   OR (c.slug = 'home-kitchen' AND sub.slug = 'cookware');

WITH RECURSIVE user_series AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM user_series WHERE n < 50
),
generated_users AS (
    SELECT
        'user_' || n || '_' || LOWER(SUBSTRING(MD5(n::text), 1, 6)) AS username,
        'user_' || n || '_' || LOWER(SUBSTRING(MD5(n::text), 1, 6)) || '@enterprise-migration.com' AS email,
        MD5('password_' || n || '_secure_salt_value_1234567890') AS password_hash,
        CASE
            WHEN n % 10 = 0 THEN 'SUSPENDED'
            WHEN n % 7 = 0 THEN 'PENDING_VERIFICATION'
            ELSE 'ACTIVE'
        END AS status,
        (n % 5) * (n % 2) AS failed_login_attempts,
        CURRENT_TIMESTAMP - (n || ' hours')::INTERVAL AS last_login_at,
        CURRENT_TIMESTAMP - (n || ' days')::INTERVAL - (n * 2 || ' hours')::INTERVAL AS created_at
    FROM user_series
)
INSERT INTO app_users (username, email, password_hash, status, failed_login_attempts, last_login_at, created_at)
SELECT username, email, password_hash, status, failed_login_attempts, last_login_at, created_at FROM generated_users;

INSERT INTO user_profiles (user_id, first_name, last_name, phone_number, birth_date, address_line1, address_line2, city, state_province, postal_code, country)
SELECT
    u.id,
    INITCAP(SUBSTRING(MD5(u.username || 'first'), 1, 8)) AS first_name,
    INITCAP(SUBSTRING(MD5(u.username || 'last'), 1, 10)) AS last_name,
    '+1-' || (300 + (u.id % 700))::text || '-' || (100 + (u.id % 900))::text || '-' || (1000 + (u.id % 9000))::text AS phone_number,
    (DATE '1970-01-01' + (u.id * 150 * INTERVAL '1 day'))::date AS birth_date,
    (u.id * 17)::text || ' Main Street' AS address_line1,
    'Suite ' || (u.id % 100)::text AS address_line2,
    CASE (u.id % 5)
        WHEN 0 THEN 'New York'
        WHEN 1 THEN 'San Francisco'
        WHEN 2 THEN 'Chicago'
        WHEN 3 THEN 'Austin'
        ELSE 'Seattle'
    END AS city,
    CASE (u.id % 5)
        WHEN 0 THEN 'NY'
        WHEN 1 THEN 'CA'
        WHEN 2 THEN 'IL'
        WHEN 3 THEN 'TX'
        ELSE 'WA'
    END AS state_province,
    (10000 + (u.id % 90000))::text AS postal_code,
    'United States' AS country
FROM app_users u;

WITH RECURSIVE prod_series AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM prod_series WHERE n < 40
),
generated_products AS (
    SELECT
        c.id AS category_id,
        'SKU-' || UPPER(SUBSTRING(MD5(c.slug || n::text), 1, 8)) || '-' || n AS sku,
        INITCAP(c.name) || ' Pro Version ' || n AS name,
        'This is a high-performance, quality selected product representing standard item number ' || n || ' in the category ' || c.name || '.' AS description,
        (49.99 + (n * 12.34) + (c.id * 7.15))::NUMERIC(14,4) AS price,
        CASE
            WHEN n % 4 = 0 THEN ((49.99 + (n * 12.34) + (c.id * 7.15)) * 0.85)::NUMERIC(14,4)
            ELSE NULL
        END AS discount_price,
        (n * 5 + c.id * 2) AS stock_quantity,
        (0.5 + (n * 0.15))::NUMERIC(10,4) AS weight_kg,
        TRUE AS is_available
    FROM prod_series
    CROSS JOIN categories c
    WHERE c.parent_id IS NOT NULL
)
INSERT INTO products (category_id, sku, name, description, price, discount_price, stock_quantity, weight_kg, is_available)
SELECT category_id, sku, name, description, price, discount_price, stock_quantity, weight_kg, is_available FROM generated_products;

WITH order_base AS (
    SELECT
        u.id AS user_id,
        'ORD-' || UPPER(SUBSTRING(MD5(u.username || t.n::text), 1, 12)) AS order_number,
        CASE (t.n % 4)
            WHEN 0 THEN 'COMPLETED'
            WHEN 1 THEN 'SHIPPED'
            WHEN 2 THEN 'PROCESSING'
            ELSE 'PENDING'
        END AS status,
        (t.n * 2.5) AS multiplier,
        CURRENT_TIMESTAMP - (t.n * 3 || ' hours')::INTERVAL AS order_date
    FROM app_users u
    CROSS JOIN (VALUES (1), (2), (3)) AS t(n)
    WHERE u.status = 'ACTIVE'
),
order_pricing AS (
    SELECT
        ob.user_id,
        ob.order_number,
        ob.status,
        ob.order_date,
        (ob.multiplier * 35.50)::NUMERIC(14,4) AS subtotal,
        (ob.multiplier * 35.50 * 0.08)::NUMERIC(14,4) AS tax_amount,
        (10.00 + ob.multiplier * 1.50)::NUMERIC(14,4) AS shipping_amount
    FROM order_base ob
)
INSERT INTO orders (user_id, order_number, status, total_amount, tax_amount, shipping_amount, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country, tracking_number, created_at, updated_at)
SELECT
    op.user_id,
    op.order_number,
    op.status,
    (op.subtotal + op.tax_amount + op.shipping_amount)::NUMERIC(14,4) AS total_amount,
    op.tax_amount,
    op.shipping_amount,
    up.address_line1,
    up.city,
    up.state_province,
    up.postal_code,
    up.country,
    CASE
        WHEN op.status IN ('COMPLETED', 'SHIPPED') THEN 'TRK-' || UPPER(SUBSTRING(MD5(op.order_number), 1, 10))
        ELSE NULL
    END AS tracking_number,
    op.order_date,
    op.order_date + INTERVAL '1 hour'
FROM order_pricing op
JOIN user_profiles up ON up.user_id = op.user_id;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, subtotal)
SELECT
    o.id AS order_id,
    p.id AS product_id,
    ((o.id % 3) + 1) AS quantity,
    p.price AS unit_price,
    COALESCE(p.price - p.discount_price, 0.0) AS discount_applied,
    (((o.id % 3) + 1) * COALESCE(p.discount_price, p.price))::NUMERIC(14,4) AS subtotal
FROM orders o
JOIN products p ON p.id = ((o.id * 7) % (SELECT COUNT(*) FROM products) + 1)
WHERE p.is_available = TRUE;

WITH calculated_totals AS (
    SELECT
        oi.order_id,
        SUM(oi.subtotal) AS actual_subtotal,
        (SUM(oi.subtotal) * 0.08)::NUMERIC(14,4) AS calculated_tax
    FROM order_items oi
    GROUP BY oi.order_id
)
UPDATE orders o
SET
    tax_amount = ct.calculated_tax,
    total_amount = (ct.actual_subtotal + ct.calculated_tax + o.shipping_amount)::NUMERIC(14,4),
    updated_at = CURRENT_TIMESTAMP
FROM calculated_totals ct
WHERE o.id = ct.order_id;

INSERT INTO inventory_logs (product_id, quantity_delta, reason, reference_id)
SELECT
    p.id,
    -oi.quantity,
    'CUSTOMER_ORDER_DEDUCTION',
    'ORD-' || o.order_number
FROM order_items oi
JOIN orders o ON o.id = oi.order_id
JOIN products p ON p.id = oi.product_id;

INSERT INTO audit_logs (table_name, operation, record_id, old_values, new_values, changed_by_user, changed_at)
SELECT
    'orders' AS table_name,
    'INSERT' AS operation,
    o.id AS record_id,
    NULL AS old_values,
    'ORDER_NO: ' || o.order_number || ' | TOTAL: ' || o.total_amount::text || ' | STATUS: ' || o.status AS new_values,
    'SYSTEM_MIGRATION' AS changed_by_user,
    o.created_at
FROM orders o;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_admin;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_readonly;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_admin;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_readonly;

GRANT SELECT ON TABLE app_users TO migration_readonly;
GRANT SELECT ON TABLE user_profiles TO migration_readonly;
GRANT SELECT ON TABLE categories TO migration_readonly;
GRANT SELECT ON TABLE products TO migration_readonly;
GRANT SELECT ON TABLE orders TO migration_readonly;
GRANT SELECT ON TABLE order_items TO migration_readonly;
GRANT SELECT ON TABLE inventory_logs TO migration_readonly;
GRANT SELECT ON TABLE audit_logs TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE app_users TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE user_profiles TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE categories TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE products TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE orders TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE order_items TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE inventory_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES ON TABLE audit_logs TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;