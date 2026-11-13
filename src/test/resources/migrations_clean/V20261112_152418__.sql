DROP VIEW IF EXISTS order_summary;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader NOLOGIN NOINHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_writer NOLOGIN INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 20;
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES categories (id) ON DELETE CASCADE,
    name VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT categories_name_not_blank CHECK (length(btrim(name)) > 0),
    CONSTRAINT categories_not_self_parent CHECK (parent_id IS NULL OR parent_id <> id)
);
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT customers_email_format CHECK (email LIKE '%_@_%.__%')
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories (id) ON DELETE CASCADE,
    sku VARCHAR(64) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers (id) ON DELETE CASCADE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'cancelled')),
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products (id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    CONSTRAINT order_items_unique_line UNIQUE (order_id, product_id)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(64) NOT NULL,
    entity_id BIGINT NOT NULL,
    action VARCHAR(16) NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT current_user,
    performed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    payload TEXT
);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS phone VARCHAR(32);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER NOT NULL DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS is_discontinued BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS shipped_at TIMESTAMPTZ;
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_log_entity ON audit_log (entity_name, entity_id, performed_at DESC);
INSERT INTO categories (name, description) VALUES
    ('Electronics', 'Electronic devices and accessories'),
    ('Books', 'Printed and digital books'),
    ('Clothing', 'Apparel and fashion accessories');
INSERT INTO categories (parent_id, name, description) VALUES
    (1, 'Laptops', 'Portable computers'),
    (1, 'Phones', 'Mobile phones and smartphones');
INSERT INTO customers (email, full_name, phone, loyalty_points) VALUES
    ('alice@example.com', 'Alice Meyer', '+4915112345678', 120),
    ('bob@example.com', 'Bob Stone', NULL, 0);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES
    (4, 'LAP-001', 'Ultrabook 14', 1299.00, 15),
    (2, 'BK-001', 'Database Internals', 49.90, 120),
    (5, 'PH-001', 'Smartphone X', 799.50, 40);
INSERT INTO orders (customer_id, status, total_amount, placed_at) VALUES
    (1, 'paid', 1348.90, now() - INTERVAL '2 days'),
    (2, 'pending', 0, now());
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 1299.00),
    (1, 2, 1, 49.90);
CREATE VIEW order_summary AS
SELECT
    o.id AS order_id,
    c.email AS customer_email,
    o.status AS order_status,
    COUNT(oi.id) AS item_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS computed_total,
    o.placed_at
FROM orders o
JOIN customers c ON c.id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.id
GROUP BY o.id, c.email, o.status, o.placed_at;
REVOKE ALL ON categories, customers, products, orders, order_items, audit_log FROM PUBLIC;
GRANT SELECT ON categories, customers, products, orders, order_items, audit_log, order_summary TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, customers, products, orders, order_items TO app_writer;
GRANT INSERT, SELECT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE categories_id_seq, customers_id_seq, products_id_seq, orders_id_seq, order_items_id_seq, audit_log_id_seq TO app_writer;
GRANT app_reader TO app_service;
GRANT app_writer TO app_service;