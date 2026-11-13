DROP VIEW IF EXISTS app.order_summary;
DROP VIEW IF EXISTS app.product_catalog;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.payments;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.categories;
DROP TABLE IF EXISTS app.addresses;
DROP TABLE IF EXISTS app.customers;
DROP TABLE IF EXISTS app.audit_log;
DROP SCHEMA IF EXISTS app;
DROP ROLE IF EXISTS app_reporter;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
CREATE SCHEMA app;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readwrite;
CREATE ROLE app_reporter LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly;
CREATE TABLE app.customers (
customer_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
email text NOT NULL UNIQUE,
first_name varchar(100) NOT NULL,
last_name varchar(100) NOT NULL,
phone varchar(32),
birth_date date,
loyalty_points integer NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
is_active boolean NOT NULL DEFAULT true,
created_at timestamptz NOT NULL DEFAULT now(),
updated_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT customers_email_format CHECK (position('@' IN email) > 1),
CONSTRAINT customers_birth_date_past CHECK (birth_date IS NULL OR birth_date < DATE '2100-01-01')
);
CREATE TABLE app.addresses (
address_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
customer_id uuid NOT NULL REFERENCES app.customers (customer_id) ON DELETE CASCADE,
address_type varchar(20) NOT NULL DEFAULT 'shipping',
street_line_1 varchar(200) NOT NULL,
street_line_2 varchar(200),
city varchar(120) NOT NULL,
postal_code varchar(20) NOT NULL,
country_code char(2) NOT NULL,
is_default boolean NOT NULL DEFAULT false,
created_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT addresses_type_valid CHECK (address_type IN ('shipping', 'billing', 'other')),
CONSTRAINT addresses_country_upper CHECK (country_code = upper(country_code))
);
CREATE TABLE app.categories (
category_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
parent_id uuid REFERENCES app.categories (category_id) ON DELETE CASCADE,
slug varchar(120) NOT NULL UNIQUE,
name varchar(200) NOT NULL,
description text,
sort_order integer NOT NULL DEFAULT 0,
created_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT categories_not_own_parent CHECK (parent_id IS NULL OR parent_id <> category_id)
);
CREATE TABLE app.products (
product_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
category_id uuid NOT NULL REFERENCES app.categories (category_id),
sku varchar(64) NOT NULL UNIQUE,
name varchar(255) NOT NULL,
description text,
unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
currency char(3) NOT NULL DEFAULT 'EUR',
stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
weight_grams numeric(10,2) CHECK (weight_grams IS NULL OR weight_grams > 0),
tags text[] NOT NULL DEFAULT '{}',
is_published boolean NOT NULL DEFAULT false,
created_at timestamptz NOT NULL DEFAULT now(),
updated_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT products_currency_upper CHECK (currency = upper(currency))
);
CREATE TABLE app.orders (
order_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
customer_id uuid NOT NULL REFERENCES app.customers (customer_id),
shipping_address_id uuid REFERENCES app.addresses (address_id),
order_number varchar(32) NOT NULL UNIQUE,
status varchar(20) NOT NULL DEFAULT 'pending',
subtotal numeric(12,2) NOT NULL DEFAULT 0 CHECK (subtotal >= 0),
tax_amount numeric(12,2) NOT NULL DEFAULT 0 CHECK (tax_amount >= 0),
total_amount numeric(12,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
placed_at timestamptz NOT NULL DEFAULT now(),
shipped_at timestamptz,
CONSTRAINT orders_status_valid CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
CONSTRAINT orders_total_consistent CHECK (total_amount = subtotal + tax_amount),
CONSTRAINT orders_shipped_after_placed CHECK (shipped_at IS NULL OR shipped_at >= placed_at)
);
CREATE TABLE app.order_items (
order_item_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
order_id uuid NOT NULL REFERENCES app.orders (order_id) ON DELETE CASCADE,
product_id uuid NOT NULL REFERENCES app.products (product_id),
quantity integer NOT NULL CHECK (quantity > 0),
unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
line_total numeric(12,2) NOT NULL CHECK (line_total >= 0),
CONSTRAINT order_items_unique_product UNIQUE (order_id, product_id),
CONSTRAINT order_items_line_total_consistent CHECK (line_total = round(quantity * unit_price, 2))
);
CREATE TABLE app.payments (
payment_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
order_id uuid NOT NULL REFERENCES app.orders (order_id),
provider varchar(40) NOT NULL,
provider_reference varchar(120) UNIQUE,
amount numeric(12,2) NOT NULL CHECK (amount > 0),
currency char(3) NOT NULL DEFAULT 'EUR',
payment_status varchar(20) NOT NULL DEFAULT 'initiated',
paid_at timestamptz,
created_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT payments_status_valid CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'refunded', 'failed'))
);
CREATE TABLE app.audit_log (
audit_id bigserial PRIMARY KEY,
entity_name text NOT NULL,
entity_id uuid NOT NULL,
action varchar(10) NOT NULL,
changed_by text NOT NULL DEFAULT current_user,
changed_at timestamptz NOT NULL DEFAULT now(),
details text,
CONSTRAINT audit_log_action_valid CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_addresses_customer ON app.addresses (customer_id);
CREATE INDEX idx_products_category ON app.products (category_id);
CREATE INDEX idx_products_tags ON app.products USING gin (tags);
CREATE INDEX idx_orders_customer_placed ON app.orders (customer_id, placed_at DESC);
CREATE INDEX idx_order_items_product ON app.order_items (product_id);
CREATE INDEX idx_payments_order ON app.payments (order_id);
CREATE INDEX idx_audit_entity ON app.audit_log (entity_name, entity_id, changed_at);
CREATE VIEW app.order_summary AS
SELECT o.order_id, o.order_number, c.email, o.status, o.total_amount,
(SELECT COUNT(*) FROM app.order_items oi WHERE oi.order_id = o.order_id) AS item_count,
(SELECT COALESCE(SUM(p.amount), 0) FROM app.payments p WHERE p.order_id = o.order_id AND p.payment_status = 'captured') AS captured_amount
FROM app.orders o
JOIN app.customers c ON c.customer_id = o.customer_id;
CREATE VIEW app.product_catalog AS
SELECT p.product_id, p.sku, p.name, p.unit_price, p.currency, p.stock_quantity,
cat.slug AS category_slug, cat.name AS category_name, p.tags
FROM app.products p
JOIN app.categories cat ON cat.category_id = p.category_id
WHERE p.is_published = true;
GRANT USAGE ON SCHEMA app TO app_readonly, app_readwrite;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_readwrite;
REVOKE UPDATE, DELETE ON app.audit_log FROM app_readwrite;
REVOKE ALL ON app.audit_log FROM PUBLIC;
GRANT SELECT, INSERT ON app.audit_log TO app_readwrite;