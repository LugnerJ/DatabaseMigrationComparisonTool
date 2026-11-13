DROP VIEW IF EXISTS order_summary;
DROP FUNCTION IF EXISTS format_order_ref(BIGINT);
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;
DROP ROLE IF EXISTS shop_app_user;
DROP ROLE IF EXISTS shop_writer;
DROP ROLE IF EXISTS shop_reader;
CREATE ROLE shop_reader NOLOGIN;
CREATE ROLE shop_writer NOLOGIN;
GRANT shop_reader TO shop_writer;
CREATE ROLE shop_app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE shop_writer;
CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    phone VARCHAR(32),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE addresses (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (id) ON DELETE CASCADE,
    street TEXT NOT NULL,
    city TEXT NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE product_categories (
    id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES product_categories (id) ON DELETE RESTRICT,
    name TEXT NOT NULL UNIQUE,
    slug TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES product_categories (id) ON DELETE RESTRICT,
    sku VARCHAR(64) NOT NULL UNIQUE,
    name TEXT NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (id) ON DELETE RESTRICT,
    status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    shipped_at TIMESTAMPTZ
);
CREATE TABLE order_items (
    order_id BIGINT NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products (id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    action TEXT NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by TEXT NOT NULL DEFAULT current_user,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    payload TEXT
);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS coupon_code VARCHAR(32);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS currency_code CHAR(3) NOT NULL DEFAULT 'EUR';
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_grams INTEGER CHECK (weight_grams IS NULL OR weight_grams > 0);
CREATE INDEX IF NOT EXISTS idx_addresses_customer_id ON addresses (customer_id);
CREATE INDEX IF NOT EXISTS idx_products_category_id ON products (category_id);
CREATE INDEX IF NOT EXISTS idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX IF NOT EXISTS idx_order_items_product_id ON order_items (product_id);
CREATE INDEX IF NOT EXISTS idx_audit_log_table_changed ON audit_log (table_name, changed_at DESC);
CREATE FUNCTION format_order_ref(p_order_id BIGINT) RETURNS TEXT LANGUAGE SQL IMMUTABLE AS $$ SELECT 'ORD-' || lpad(p_order_id::text, 8, '0') $$;
CREATE VIEW order_summary AS
SELECT
    o.id AS order_id,
    format_order_ref(o.id) AS order_reference,
    c.email AS customer_email,
    c.full_name AS customer_name,
    o.status AS order_status,
    COUNT(oi.product_id) AS line_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS computed_total,
    o.total_amount AS stored_total,
    o.placed_at AS placed_at
FROM orders AS o
INNER JOIN customers AS c ON c.id = o.customer_id
LEFT JOIN order_items AS oi ON oi.order_id = o.id
GROUP BY o.id, o.status, o.total_amount, o.placed_at, c.email, c.full_name;
INSERT INTO product_categories (parent_id, name, slug) VALUES (NULL, 'Electronics', 'electronics') ON CONFLICT (name) DO NOTHING;
INSERT INTO product_categories (parent_id, name, slug) VALUES (NULL, 'Books', 'books') ON CONFLICT (name) DO NOTHING;
INSERT INTO product_categories (parent_id, name, slug) VALUES ((SELECT id FROM product_categories WHERE slug = 'electronics'), 'Laptops', 'laptops') ON CONFLICT (name) DO NOTHING;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON addresses FROM PUBLIC;
REVOKE ALL ON product_categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;
REVOKE ALL ON order_summary FROM PUBLIC;
GRANT SELECT ON customers, addresses, product_categories, products, orders, order_items, order_summary TO shop_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers, addresses, products, orders, order_items TO shop_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO shop_writer;
GRANT SELECT, INSERT ON audit_log TO shop_writer;
GRANT SELECT ON audit_log TO shop_reader;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq, addresses_id_seq, product_categories_id_seq, products_id_seq, orders_id_seq, audit_log_id_seq TO shop_writer;
GRANT EXECUTE ON FUNCTION format_order_ref(BIGINT) TO shop_reader;
GRANT EXECUTE ON FUNCTION format_order_ref(BIGINT) TO shop_writer;