BEGIN;
DROP VIEW IF EXISTS shop.v_order_summary;
DROP TABLE IF EXISTS shop.audit_log;
DROP TABLE IF EXISTS shop.order_items;
DROP TABLE IF EXISTS shop.orders;
DROP TABLE IF EXISTS shop.products;
DROP TABLE IF EXISTS shop.categories;
DROP TABLE IF EXISTS shop.customers;
DROP TYPE IF EXISTS shop.order_status;
DROP SCHEMA IF EXISTS shop;
DROP ROLE IF EXISTS shop_reporting;
DROP ROLE IF EXISTS shop_writer;
DROP ROLE IF EXISTS shop_reader;
CREATE SCHEMA shop;
CREATE TYPE shop.order_status AS ENUM ('pending', 'paid', 'shipped', 'delivered', 'cancelled');
CREATE TABLE shop.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    phone VARCHAR(32),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT customers_email_format CHECK (email LIKE '%@%.%')
);
CREATE TABLE shop.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES shop.categories (category_id) ON DELETE RESTRICT,
    name TEXT NOT NULL,
    slug TEXT NOT NULL UNIQUE,
    CONSTRAINT categories_parent_name_unique UNIQUE (parent_id, name)
);
CREATE TABLE shop.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES shop.categories (category_id) ON DELETE RESTRICT,
    sku VARCHAR(64) NOT NULL UNIQUE,
    name TEXT NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE shop.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES shop.customers (customer_id) ON DELETE RESTRICT,
    status shop.order_status NOT NULL DEFAULT 'pending',
    order_total NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (order_total >= 0),
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    shipped_at TIMESTAMPTZ,
    CONSTRAINT orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE shop.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES shop.orders (order_id) ON DELETE RESTRICT,
    product_id BIGINT NOT NULL REFERENCES shop.products (product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    line_total NUMERIC(14, 2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT order_items_line_total_consistent CHECK (line_total = quantity * unit_price),
    CONSTRAINT order_items_order_product_unique UNIQUE (order_id, product_id)
);
CREATE TABLE shop.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    entity_name TEXT NOT NULL,
    entity_id BIGINT NOT NULL,
    action TEXT NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    performed_by TEXT NOT NULL DEFAULT current_user
);
CREATE INDEX idx_products_category ON shop.products (category_id);
CREATE INDEX idx_products_active_name ON shop.products (name) WHERE is_active = TRUE;
CREATE INDEX idx_orders_customer_placed ON shop.orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_open_status ON shop.orders (status) WHERE status <> 'delivered';
CREATE INDEX idx_order_items_product ON shop.order_items (product_id);
CREATE INDEX idx_audit_entity ON shop.audit_log (entity_name, entity_id, occurred_at DESC);
ALTER TABLE shop.orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE shop.audit_log ENABLE ROW LEVEL SECURITY;
CREATE VIEW shop.v_order_summary AS
SELECT
    o.order_id,
    c.email AS customer_email,
    o.status,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.line_total), 0) AS computed_total,
    o.order_total AS stored_total
FROM shop.orders o
JOIN shop.customers c ON c.customer_id = o.customer_id
LEFT JOIN shop.order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.email, o.status, o.order_total;
INSERT INTO shop.categories (parent_id, name, slug) VALUES
    (NULL, 'Electronics', 'electronics'),
    (NULL, 'Books', 'books');
INSERT INTO shop.categories (parent_id, name, slug)
SELECT c.category_id, 'Laptops', 'laptops'
FROM shop.categories c
WHERE c.slug = 'electronics';
INSERT INTO shop.products (category_id, sku, name, description, unit_price, stock_quantity) 
SELECT c.category_id, 'LP-001', 'Ultrabook 14', 'Lightweight 14 inch laptop', 1299.00, 25
FROM shop.categories c WHERE c.slug = 'laptops';
INSERT INTO shop.products (category_id, sku, name, description, unit_price, stock_quantity)
SELECT c.category_id, 'BK-001', 'Database Internals', 'Guide to storage engines', 49.90, 120
FROM shop.categories c WHERE c.slug = 'books';
INSERT INTO shop.products (category_id, sku, name, description, unit_price, stock_quantity)
SELECT c.category_id, 'BK-002', 'Practical SQL', 'Hands-on SQL handbook', 39.50, 80
FROM shop.categories c WHERE c.slug = 'books';
INSERT INTO shop.customers (email, full_name, phone) VALUES
    ('alice@example.com', 'Alice Keller', '+49 30 1234567'),
    ('bob@example.com', 'Bob Marin', '+49 40 7654321');
INSERT INTO shop.orders (customer_id, status, placed_at)
SELECT c.customer_id, 'paid', now() - INTERVAL '3 days'
FROM shop.customers c WHERE c.email = 'alice@example.com';
INSERT INTO shop.orders (customer_id, status, placed_at)
SELECT c.customer_id, 'pending', now() - INTERVAL '1 day'
FROM shop.customers c WHERE c.email = 'bob@example.com';
INSERT INTO shop.order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, 1 * p.unit_price
FROM shop.orders o
JOIN shop.customers c ON c.customer_id = o.customer_id AND c.email = 'alice@example.com'
JOIN shop.products p ON p.sku = 'LP-001';
INSERT INTO shop.order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 2, p.unit_price, 2 * p.unit_price
FROM shop.orders o
JOIN shop.customers c ON c.customer_id = o.customer_id AND c.email = 'bob@example.com'
JOIN shop.products p ON p.sku = 'BK-001';
INSERT INTO shop.order_items (order_id, product_id, quantity, unit_price, line_total)
SELECT o.order_id, p.product_id, 1, p.unit_price, 1 * p.unit_price
FROM shop.orders o
JOIN shop.customers c ON c.customer_id = o.customer_id AND c.email = 'bob@example.com'
JOIN shop.products p ON p.sku = 'BK-002';
UPDATE shop.orders o
SET order_total = s.total
FROM (
    SELECT oi.order_id, SUM(oi.line_total) AS total
    FROM shop.order_items oi
    GROUP BY oi.order_id
) s
WHERE s.order_id = o.order_id;
CREATE ROLE shop_reader LOGIN NOINHERIT PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE shop_writer LOGIN NOINHERIT PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE shop_reporting LOGIN NOINHERIT PASSWORD 'iAmAHighlySecure!Password!1';
REVOKE ALL ON SCHEMA shop FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA shop FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA shop FROM PUBLIC;
GRANT USAGE ON SCHEMA shop TO shop_reader, shop_writer, shop_reporting;
GRANT SELECT ON ALL TABLES IN SCHEMA shop TO shop_reader, shop_reporting;
GRANT SELECT, INSERT, UPDATE ON shop.customers, shop.categories, shop.products, shop.orders, shop.order_items TO shop_writer;
GRANT INSERT ON shop.audit_log TO shop_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA shop TO shop_writer;
GRANT SELECT ON shop.v_order_summary TO shop_reporting;
REVOKE UPDATE, DELETE ON shop.audit_log FROM shop_writer;
REVOKE INSERT, UPDATE, DELETE ON shop.audit_log FROM shop_reader, shop_reporting;
CREATE POLICY orders_writer_full_access ON shop.orders FOR ALL TO shop_writer USING (TRUE) WITH CHECK (TRUE);
CREATE POLICY orders_reader_visible ON shop.orders FOR SELECT TO shop_reader, shop_reporting USING (status <> 'cancelled');
CREATE POLICY audit_writer_insert ON shop.audit_log FOR INSERT TO shop_writer WITH CHECK (TRUE);
CREATE POLICY audit_reporting_select ON shop.audit_log FOR SELECT TO shop_reporting USING (TRUE);
COMMIT;