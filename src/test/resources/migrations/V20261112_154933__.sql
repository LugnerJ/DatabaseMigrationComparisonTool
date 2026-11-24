DROP VIEW IF EXISTS app.order_summary;
DROP INDEX IF EXISTS app.idx_audit_log_table_record;
DROP INDEX IF EXISTS app.idx_order_items_product;
DROP INDEX IF EXISTS app.idx_orders_customer;
DROP TABLE IF EXISTS app.audit_log;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.customers;
DROP TYPE IF EXISTS app.account_type;
DROP SCHEMA IF EXISTS app;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_reader TO app_writer;
GRANT app_writer TO app_service;
CREATE SCHEMA app;
CREATE TYPE app.account_type AS ENUM ('free', 'pro', 'enterprise');
CREATE TABLE app.customers (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    account_tier app.account_type NOT NULL DEFAULT 'free',
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_email_format_chk CHECK (email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'),
    CONSTRAINT customers_loyalty_nonneg_chk CHECK (loyalty_points >= 0),
    CONSTRAINT customers_updated_after_created_chk CHECK (updated_at >= created_at)
);
CREATE TABLE app.products (
    id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_chk CHECK (unit_price >= 0),
    CONSTRAINT products_stock_chk CHECK (stock_quantity >= 0)
);
CREATE TABLE app.orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app.customers (id) ON DELETE CASCADE,
    order_status VARCHAR(20) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMPTZ,
    CONSTRAINT orders_status_chk CHECK (order_status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT orders_total_chk CHECK (total_amount >= 0),
    CONSTRAINT orders_shipped_chk CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE app.order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders (id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app.products (id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL,
    CONSTRAINT order_items_order_product_uq UNIQUE (order_id, product_id),
    CONSTRAINT order_items_quantity_chk CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT order_items_line_total_chk CHECK (line_total = quantity * unit_price)
);
CREATE TABLE app.audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(63) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    changed_by VARCHAR(63) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    change_details TEXT,
    CONSTRAINT audit_log_action_chk CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_orders_customer ON app.orders (customer_id);
CREATE INDEX idx_order_items_product ON app.order_items (product_id);
CREATE INDEX idx_audit_log_table_record ON app.audit_log (table_name, record_id);
INSERT INTO app.customers (email, full_name, account_tier, loyalty_points)
VALUES
    ('alice.morgan@example.com', 'Alice Morgan', 'enterprise', 1500),
    ('bruno.kessler@example.org', 'Bruno Kessler', 'pro', 320),
    ('chen.wei@example.net', 'Chen Wei', 'free', 0);
INSERT INTO app.products (sku, product_name, description, unit_price, stock_quantity, is_active)
VALUES
    ('SKU-1001', 'Industrial Sensor Hub', 'Multi-channel sensor aggregation unit', 249.99, 120, TRUE),
    ('SKU-1002', 'Wireless Gateway', 'Low-power wide-area network gateway', 129.50, 75, TRUE),
    ('SKU-1003', 'Legacy Adapter Kit', 'Discontinued adapter bundle', 19.90, 0, FALSE);
CREATE VIEW app.order_summary AS
SELECT
    o.id AS order_id,
    c.email AS customer_email,
    o.order_status,
    COUNT(oi.id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    o.total_amount,
    CASE
        WHEN o.total_amount >= 1000 AND c.account_tier = 'enterprise' THEN 'priority_high_value'
        WHEN o.total_amount >= 1000 THEN 'high_value'
        WHEN o.total_amount >= 100 AND c.account_tier IN ('pro', 'enterprise') THEN 'premium_standard'
        ELSE 'standard'
    END AS order_segment
FROM app.orders o
INNER JOIN app.customers c ON c.id = o.customer_id
LEFT JOIN app.order_items oi ON oi.order_id = o.id
GROUP BY o.id, c.email, o.order_status, o.total_amount, c.account_tier;
REVOKE ALL ON SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_reader;
GRANT USAGE ON SCHEMA app TO app_writer;
GRANT SELECT ON app.customers, app.products, app.orders, app.order_items, app.audit_log, app.order_summary TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.customers, app.products, app.orders, app.order_items TO app_writer;
GRANT INSERT ON app.audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;
GRANT USAGE ON TYPE app.account_type TO app_writer