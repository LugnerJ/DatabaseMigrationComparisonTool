DROP VIEW IF EXISTS app.order_summary;
DROP TABLE IF EXISTS app.audit_log;
DROP TABLE IF EXISTS app.payments;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.categories;
DROP TABLE IF EXISTS app.customers;
DROP SCHEMA IF EXISTS app;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;
CREATE SCHEMA app;
CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_reader TO app_writer;
GRANT app_writer TO app_service;
CREATE TABLE app.customers (
customer_id BIGSERIAL PRIMARY KEY,
email TEXT NOT NULL UNIQUE,
full_name TEXT NOT NULL,
phone TEXT,
country_code CHAR(2) NOT NULL DEFAULT 'DE',
is_active BOOLEAN NOT NULL DEFAULT TRUE,
loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT chk_customers_email_format CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);
CREATE TABLE app.categories (
category_id BIGSERIAL PRIMARY KEY,
parent_category_id BIGINT REFERENCES app.categories (category_id) ON DELETE RESTRICT,
category_name TEXT NOT NULL,
slug TEXT NOT NULL UNIQUE,
description TEXT,
sort_order SMALLINT NOT NULL DEFAULT 0,
created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT chk_categories_not_self_parent CHECK (parent_category_id IS NULL OR parent_category_id <> category_id)
);
CREATE TABLE app.products (
product_id BIGSERIAL PRIMARY KEY,
category_id BIGINT NOT NULL REFERENCES app.categories (category_id) ON UPDATE CASCADE ON DELETE RESTRICT,
sku VARCHAR(64) NOT NULL UNIQUE,
product_name VARCHAR(255) NOT NULL,
unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
weight_grams NUMERIC(10,3) CHECK (weight_grams IS NULL OR weight_grams > 0),
is_published BOOLEAN NOT NULL DEFAULT FALSE,
tags TEXT[] NOT NULL DEFAULT '{}',
created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app.orders (
order_id BIGSERIAL PRIMARY KEY,
customer_id BIGINT NOT NULL REFERENCES app.customers (customer_id) ON DELETE RESTRICT,
order_status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (order_status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
order_total NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (order_total >= 0),
currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
shipped_at TIMESTAMPTZ,
CONSTRAINT chk_orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE app.order_items (
order_item_id BIGSERIAL PRIMARY KEY,
order_id BIGINT NOT NULL REFERENCES app.orders (order_id) ON DELETE RESTRICT,
product_id BIGINT NOT NULL REFERENCES app.products (product_id) ON DELETE RESTRICT,
quantity INTEGER NOT NULL CHECK (quantity > 0),
unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
line_total NUMERIC(14,2) NOT NULL CHECK (line_total >= 0),
CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id)
);
CREATE TABLE app.payments (
payment_id BIGSERIAL PRIMARY KEY,
order_id BIGINT NOT NULL REFERENCES app.orders (order_id) ON DELETE RESTRICT,
provider VARCHAR(32) NOT NULL,
provider_reference VARCHAR(128) NOT NULL UNIQUE,
amount NUMERIC(14,2) NOT NULL CHECK (amount > 0),
payment_status VARCHAR(20) NOT NULL DEFAULT 'initiated' CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
processed_at TIMESTAMPTZ
);
CREATE TABLE app.audit_log (
audit_id BIGSERIAL PRIMARY KEY,
entity_name TEXT NOT NULL,
entity_key TEXT NOT NULL,
action_name VARCHAR(16) NOT NULL CHECK (action_name IN ('INSERT', 'UPDATE', 'DELETE')),
changed_by TEXT NOT NULL DEFAULT CURRENT_USER,
changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
payload JSONB
);
CREATE INDEX idx_customers_country ON app.customers (country_code);
CREATE INDEX idx_categories_parent ON app.categories (parent_category_id);
CREATE INDEX idx_products_category ON app.products (category_id, is_published);
CREATE INDEX idx_products_tags ON app.products USING GIN (tags);
CREATE INDEX idx_orders_customer_placed ON app.orders (customer_id, placed_at DESC);
CREATE INDEX idx_orders_pending ON app.orders (placed_at) WHERE order_status = 'pending';
CREATE INDEX idx_order_items_product ON app.order_items (product_id);
CREATE INDEX idx_payments_order ON app.payments (order_id);
CREATE INDEX idx_audit_entity ON app.audit_log (entity_name, entity_key, changed_at DESC);
INSERT INTO app.categories (category_name, slug, description, sort_order) VALUES ('Electronics', 'electronics', 'Consumer electronics and gadgets', 1), ('Books', 'books', 'Printed and digital books', 2), ('Home and Garden', 'home-and-garden', 'Furniture and garden supplies', 3);
INSERT INTO app.categories (category_name, slug, parent_category_id, sort_order) SELECT 'Smartphones', 'smartphones', c.category_id, 1 FROM app.categories c WHERE c.slug = 'electronics';
INSERT INTO app.products (category_id, sku, product_name, unit_price, stock_quantity, weight_grams, is_published, tags) SELECT c.category_id, 'SKU-PH-0001', 'Pocket Phone X', 499.00, 25, 180.000, TRUE, ARRAY['phone', 'mobile', 'new'] FROM app.categories c WHERE c.slug = 'smartphones';
INSERT INTO app.customers (email, full_name, phone, country_code, metadata) VALUES ('alice.example@mail.com', 'Alice Example', '+49 30 1234567', 'DE', '{"segment": "vip", "newsletter": true}'::jsonb);
INSERT INTO app.orders (customer_id, order_status, order_total, currency_code) SELECT cu.customer_id, 'pending', 499.00, 'EUR' FROM app.customers cu WHERE cu.email = 'alice.example@mail.com';
INSERT INTO app.order_items (order_id, product_id, quantity, unit_price, line_total) SELECT o.order_id, p.product_id, 1, p.unit_price, p.unit_price FROM app.orders o INNER JOIN app.customers cu ON cu.customer_id = o.customer_id INNER JOIN app.products p ON p.sku = 'SKU-PH-0001' WHERE cu.email = 'alice.example@mail.com';
CREATE VIEW app.order_summary AS SELECT o.order_id, c.email AS customer_email, o.order_status, o.order_total, COUNT(oi.order_item_id) AS item_count, COALESCE(SUM(oi.quantity), 0) AS total_units, o.placed_at FROM app.orders o INNER JOIN app.customers c ON c.customer_id = o.customer_id LEFT JOIN app.order_items oi ON oi.order_id = o.order_id GROUP BY o.order_id, c.email, o.order_status, o.order_total, o.placed_at;
REVOKE ALL ON SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_reader;
GRANT USAGE ON SCHEMA app TO app_writer;
GRANT ALL ON SCHEMA app TO app_owner;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reader;
GRANT SELECT ON app.order_summary TO app_reader;
GRANT SELECT, INSERT, UPDATE ON app.customers, app.categories, app.products, app.orders, app.order_items, app.payments TO app_writer;
GRANT DELETE ON app.order_items TO app_writer;
GRANT SELECT, INSERT ON app.audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;
GRANT ALL ON ALL TABLES IN SCHEMA app TO app_owner;
GRANT ALL ON ALL SEQUENCES IN SCHEMA app TO app_owner;
REVOKE ALL ON app.audit_log FROM PUBLIC;