DROP VIEW IF EXISTS app.order_summary;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.categories;
DROP TABLE IF EXISTS app.customer_profiles;
DROP TABLE IF EXISTS app.customers;
DROP TABLE IF EXISTS app.audit_log;
DROP SCHEMA IF EXISTS app;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
CREATE SCHEMA app;
CREATE TABLE app.customers (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    phone VARCHAR(32),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_email_format_chk CHECK (email LIKE '%_@_%._%')
);
CREATE TABLE app.customer_profiles (
    customer_id BIGINT PRIMARY KEY REFERENCES app.customers (id) ON DELETE CASCADE,
    date_of_birth DATE,
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE
);
CREATE TABLE app.categories (
    id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES app.categories (id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL UNIQUE,
    CONSTRAINT categories_parent_name_uq UNIQUE (parent_id, name)
);
CREATE TABLE app.products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES app.categories (id) ON DELETE CASCADE,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_qty INTEGER NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    tags TEXT[] NOT NULL DEFAULT '{}',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app.orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app.customers (id) ON DELETE CASCADE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    currency CHAR(3) NOT NULL DEFAULT 'EUR',
    notes TEXT
);
CREATE TABLE app.order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders (id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES app.products (id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    line_total NUMERIC(14,2) NOT NULL CHECK (line_total >= 0),
    CONSTRAINT order_items_order_product_uq UNIQUE (order_id, product_id)
);
CREATE TABLE app.audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_id TEXT NOT NULL,
    action VARCHAR(10) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    payload JSONB,
    actor TEXT NOT NULL DEFAULT CURRENT_USER,
    logged_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_customers_active ON app.customers (is_active) WHERE is_active;
CREATE INDEX idx_orders_customer_placed ON app.orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_open_status ON app.orders (status) WHERE status <> 'delivered';
CREATE INDEX idx_order_items_product ON app.order_items (product_id);
CREATE INDEX idx_products_category ON app.products (category_id);
CREATE INDEX idx_products_tags ON app.products USING GIN (tags);
CREATE INDEX idx_products_published_price ON app.products (unit_price) WHERE is_published;
CREATE INDEX idx_audit_table_logged ON app.audit_log (table_name, logged_at);
CREATE INDEX idx_audit_payload ON app.audit_log USING GIN (payload jsonb_path_ops);
CREATE VIEW app.order_summary AS
SELECT
    o.id AS order_id,
    c.email AS customer_email,
    c.full_name AS customer_name,
    o.status AS order_status,
    o.placed_at AS placed_at,
    COUNT(oi.id) AS item_count,
    COALESCE(SUM(oi.line_total), 0) AS computed_total,
    o.total_amount AS stored_total,
    CASE
        WHEN o.total_amount = COALESCE(SUM(oi.line_total), 0) THEN 'consistent'
        ELSE 'mismatch'
    END AS reconciliation_state
FROM app.orders o
INNER JOIN app.customers c ON c.id = o.customer_id
LEFT JOIN app.order_items oi ON oi.order_id = o.id
GROUP BY o.id, c.email, c.full_name, o.status, o.placed_at, o.total_amount;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
REVOKE ALL ON SCHEMA app FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_reader, app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reader;
GRANT SELECT ON app.order_summary TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.customers, app.customer_profiles, app.categories, app.products, app.orders, app.order_items TO app_writer;
GRANT INSERT ON app.audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;