DROP VIEW IF EXISTS app.v_order_summary;
DROP VIEW IF EXISTS app.v_product_catalog;
DROP TABLE IF EXISTS app.audit_log;
DROP TABLE IF EXISTS app.payments;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.categories;
DROP TABLE IF EXISTS app.addresses;
DROP TABLE IF EXISTS app.customers;
DROP SCHEMA IF EXISTS app;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_user;
CREATE SCHEMA app;
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200) NOT NULL,
    phone VARCHAR(32),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app.customers (customer_id) ON DELETE CASCADE,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(120) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.categories (
    category_id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES app.categories (category_id) ON DELETE CASCADE,
    name VARCHAR(120) NOT NULL,
    slug VARCHAR(140) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES app.categories (category_id) ON DELETE CASCADE,
    sku VARCHAR(64) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_qty INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app.customers (customer_id) ON DELETE CASCADE,
    shipping_address_id BIGINT REFERENCES app.addresses (address_id),
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    shipped_at TIMESTAMPTZ
);
CREATE TABLE app.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders (order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app.products (product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) NOT NULL,
    CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id)
);
CREATE TABLE app.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders (order_id) ON DELETE CASCADE,
    amount NUMERIC(12, 2) NOT NULL,
    method VARCHAR(30) NOT NULL,
    paid_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    reference_code VARCHAR(64) UNIQUE
);
CREATE TABLE app.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    row_key TEXT NOT NULL,
    action VARCHAR(10) NOT NULL,
    changed_by TEXT NOT NULL DEFAULT current_user,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    details TEXT
);
CREATE INDEX idx_addresses_customer ON app.addresses (customer_id);
CREATE INDEX idx_products_category ON app.products (category_id);
CREATE INDEX idx_orders_customer ON app.orders (customer_id);
CREATE INDEX idx_orders_status ON app.orders (status);
CREATE INDEX idx_order_items_product ON app.order_items (product_id);
CREATE INDEX idx_payments_order ON app.payments (order_id);
CREATE INDEX idx_audit_table_row ON app.audit_log (table_name, row_key);
CREATE VIEW app.v_order_summary AS
SELECT
    o.order_id,
    c.email,
    o.status,
    o.total_amount,
    (SELECT COUNT(*) FROM app.order_items oi WHERE oi.order_id = o.order_id) AS item_count,
    (SELECT COALESCE(SUM(p.amount), 0) FROM app.payments p WHERE p.order_id = o.order_id) AS paid_amount,
    o.placed_at
FROM app.orders o
JOIN app.customers c ON c.customer_id = o.customer_id;
CREATE VIEW app.v_product_catalog AS
SELECT
    p.product_id,
    p.sku,
    p.name,
    cat.name AS category_name,
    p.unit_price,
    p.stock_qty,
    p.is_active
FROM app.products p
JOIN app.categories cat ON cat.category_id = p.category_id
WHERE p.is_active = TRUE;
REVOKE CREATE ON SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_user, reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_user;
REVOKE UPDATE, DELETE ON app.audit_log FROM app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO reporting_user;
GRANT SELECT ON app.v_order_summary, app.v_product_catalog TO reporting_user;