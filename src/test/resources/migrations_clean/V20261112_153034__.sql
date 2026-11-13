DROP VIEW IF EXISTS customer_order_summary;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT CONNECTION LIMIT 50;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT CONNECTION LIMIT 25;
CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    phone VARCHAR(32),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_email_format_chk CHECK (POSITION('@' IN email) > 1)
);
CREATE TABLE addresses (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (id) ON DELETE CASCADE,
    label VARCHAR(50) NOT NULL DEFAULT 'home',
    line1 VARCHAR(255) NOT NULL,
    line2 VARCHAR(255),
    city VARCHAR(120) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_country_code_chk CHECK (country_code = UPPER(country_code))
);
CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    parent_id BIGINT REFERENCES categories (id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_no_self_parent_chk CHECK (parent_id IS NULL OR parent_id <> id)
);
CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories (id) ON DELETE RESTRICT,
    sku VARCHAR(64) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT products_stock_quantity_chk CHECK (stock_quantity >= 0)
);
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers (id) ON DELETE RESTRICT,
    shipping_address_id BIGINT NOT NULL REFERENCES addresses (id) ON DELETE RESTRICT,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_chk CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT orders_total_amount_chk CHECK (total_amount >= 0)
);
CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products (id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(14, 2) NOT NULL,
    CONSTRAINT order_items_quantity_chk CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT order_items_line_total_chk CHECK (line_total = quantity * unit_price),
    CONSTRAINT order_items_order_product_uq UNIQUE (order_id, product_id)
);
CREATE TABLE payments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id BIGINT NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    amount NUMERIC(14, 2) NOT NULL,
    method VARCHAR(20) NOT NULL,
    provider_reference VARCHAR(100) NOT NULL UNIQUE,
    paid_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_amount_chk CHECK (amount > 0),
    CONSTRAINT payments_method_chk CHECK (method IN ('card', 'bank_transfer', 'paypal', 'cash'))
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(63) NOT NULL,
    entity_id TEXT NOT NULL,
    action VARCHAR(10) NOT NULL,
    changed_by VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload TEXT,
    CONSTRAINT audit_log_action_chk CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_addresses_customer_id ON addresses (customer_id);
CREATE INDEX idx_categories_parent_id ON categories (parent_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_products_published_name ON products (is_published, name);
CREATE INDEX idx_orders_customer_placed ON orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_status ON orders (status);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_payments_order_id ON payments (order_id);
CREATE INDEX idx_audit_log_entity ON audit_log (entity_name, entity_id);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at DESC);
CREATE VIEW customer_order_summary AS
SELECT
    c.id AS customer_id,
    c.email AS email,
    COUNT(o.id) AS order_count,
    COALESCE(SUM(o.total_amount), 0)::NUMERIC(14, 2) AS lifetime_value,
    MAX(o.placed_at) AS last_order_at
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id AND o.status <> 'cancelled'
GROUP BY c.id, c.email;
REVOKE ALL ON audit_log FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON addresses FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON payments FROM PUBLIC;
REVOKE ALL ON customer_order_summary FROM PUBLIC;
GRANT SELECT ON customers, addresses, categories, products, orders, order_items, payments, audit_log, customer_order_summary TO app_reader;
GRANT SELECT, INSERT, UPDATE ON customers, addresses, orders, order_items, payments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories, products TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_reader;
GRANT SELECT ON customer_order_summary TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_writer;
REVOKE DELETE, UPDATE ON audit_log FROM app_writer;
REVOKE DELETE ON orders, order_items, payments, customers, addresses FROM app_writer;
REVOKE INSERT, UPDATE, DELETE ON customer_order_summary FROM app_writer;
REVOKE INSERT, UPDATE, DELETE ON customer_order_summary FROM app_reader;
COMMENT ON TABLE audit_log IS 'Append-only audit trail for entity changes';
COMMENT ON TABLE orders IS 'Customer orders with lifecycle status';
COMMENT ON TABLE payments IS 'Payment transactions linked to orders';