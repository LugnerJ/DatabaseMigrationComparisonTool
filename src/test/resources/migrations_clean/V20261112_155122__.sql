DROP VIEW IF EXISTS app_core.v_order_summary;
DROP TABLE IF EXISTS app_core.audit_log;
DROP TABLE IF EXISTS app_core.payments;
DROP TABLE IF EXISTS app_core.order_items;
DROP TABLE IF EXISTS app_core.orders;
DROP TABLE IF EXISTS app_core.product_categories;
DROP TABLE IF EXISTS app_core.products;
DROP TABLE IF EXISTS app_core.categories;
DROP TABLE IF EXISTS app_core.addresses;
DROP TABLE IF EXISTS app_core.customers;
DROP SCHEMA IF EXISTS app_core;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app_core;
CREATE TABLE app_core.customers (
customer_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
email varchar(320) NOT NULL UNIQUE,
first_name varchar(100) NOT NULL,
last_name varchar(100) NOT NULL,
phone varchar(32),
is_active boolean NOT NULL DEFAULT true,
metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
created_at timestamptz NOT NULL DEFAULT now(),
updated_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT chk_customers_email_format CHECK (position('@' in email) > 1)
);
CREATE TABLE app_core.addresses (
address_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
customer_id uuid NOT NULL REFERENCES app_core.customers (customer_id) ON DELETE CASCADE,
address_type varchar(20) NOT NULL,
street varchar(255) NOT NULL,
city varchar(120) NOT NULL,
postal_code varchar(20) NOT NULL,
country_code char(2) NOT NULL,
is_default boolean NOT NULL DEFAULT false,
created_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT chk_addresses_type CHECK (address_type IN ('billing', 'shipping')),
CONSTRAINT chk_addresses_country CHECK (country_code = upper(country_code))
);
CREATE TABLE app_core.categories (
category_id bigserial PRIMARY KEY,
parent_id bigint REFERENCES app_core.categories (category_id) ON DELETE CASCADE,
name varchar(120) NOT NULL UNIQUE,
slug varchar(140) NOT NULL UNIQUE,
description text,
created_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT chk_categories_not_self_parent CHECK (parent_id IS NULL OR parent_id <> category_id)
);
CREATE TABLE app_core.products (
product_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
sku varchar(64) NOT NULL UNIQUE,
name varchar(200) NOT NULL,
description text,
unit_price numeric(12, 2) NOT NULL CHECK (unit_price >= 0),
currency_code char(3) NOT NULL DEFAULT 'EUR',
stock_quantity integer NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
is_published boolean NOT NULL DEFAULT false,
created_at timestamptz NOT NULL DEFAULT now(),
updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app_core.product_categories (
product_id uuid NOT NULL REFERENCES app_core.products (product_id) ON DELETE CASCADE,
category_id bigint NOT NULL REFERENCES app_core.categories (category_id) ON DELETE CASCADE,
assigned_at timestamptz NOT NULL DEFAULT now(),
PRIMARY KEY (product_id, category_id)
);
CREATE TABLE app_core.orders (
order_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
customer_id uuid NOT NULL REFERENCES app_core.customers (customer_id) ON DELETE RESTRICT,
order_number varchar(32) NOT NULL UNIQUE,
status varchar(20) NOT NULL DEFAULT 'pending',
subtotal numeric(12, 2) NOT NULL DEFAULT 0 CHECK (subtotal >= 0),
tax_total numeric(12, 2) NOT NULL DEFAULT 0 CHECK (tax_total >= 0),
grand_total numeric(12, 2) NOT NULL DEFAULT 0 CHECK (grand_total >= 0),
placed_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT chk_orders_status CHECK (status IN ('pending', 'paid', 'shipped', 'delivered', 'cancelled')),
CONSTRAINT chk_orders_total CHECK (grand_total = subtotal + tax_total)
);
CREATE TABLE app_core.order_items (
order_item_id bigserial PRIMARY KEY,
order_id uuid NOT NULL REFERENCES app_core.orders (order_id) ON DELETE CASCADE,
product_id uuid NOT NULL REFERENCES app_core.products (product_id) ON DELETE RESTRICT,
quantity integer NOT NULL CHECK (quantity > 0),
unit_price numeric(12, 2) NOT NULL CHECK (unit_price >= 0),
line_total numeric(12, 2) NOT NULL CHECK (line_total >= 0),
CONSTRAINT uq_order_items_order_product UNIQUE (order_id, product_id),
CONSTRAINT chk_order_items_line_total CHECK (line_total = quantity * unit_price)
);
CREATE TABLE app_core.payments (
payment_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
order_id uuid NOT NULL REFERENCES app_core.orders (order_id) ON DELETE RESTRICT,
provider varchar(40) NOT NULL,
provider_reference varchar(120) NOT NULL,
amount numeric(12, 2) NOT NULL CHECK (amount > 0),
payment_status varchar(20) NOT NULL DEFAULT 'initiated',
captured_at timestamptz,
created_at timestamptz NOT NULL DEFAULT now(),
CONSTRAINT uq_payments_provider_reference UNIQUE (provider, provider_reference),
CONSTRAINT chk_payments_status CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded'))
);
CREATE TABLE app_core.audit_log (
audit_id bigserial PRIMARY KEY,
table_name varchar(63) NOT NULL,
record_id text NOT NULL,
action varchar(10) NOT NULL,
changed_by varchar(100) NOT NULL DEFAULT current_user,
changed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
change_payload jsonb,
CONSTRAINT chk_audit_log_action CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX idx_addresses_customer ON app_core.addresses (customer_id);
CREATE INDEX idx_orders_customer_placed ON app_core.orders (customer_id, placed_at DESC);
CREATE INDEX idx_order_items_product ON app_core.order_items (product_id);
CREATE INDEX idx_payments_order ON app_core.payments (order_id);
CREATE INDEX idx_audit_log_table_changed ON app_core.audit_log (table_name, changed_at DESC);
CREATE INDEX idx_products_published ON app_core.products (is_published) WHERE is_published = true;
CREATE INDEX idx_customers_email_lower ON app_core.customers (lower(email));
CREATE INDEX idx_product_categories_category ON app_core.product_categories (category_id);
CREATE VIEW app_core.v_order_summary AS
SELECT
o.order_id,
o.order_number,
c.email AS customer_email,
o.status,
o.grand_total,
o.placed_at,
COUNT(oi.order_item_id) AS item_count
FROM app_core.orders o
JOIN app_core.customers c ON c.customer_id = o.customer_id
LEFT JOIN app_core.order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.order_number, c.email, o.status, o.grand_total, o.placed_at;
GRANT USAGE ON SCHEMA app_core TO app_reader;
GRANT USAGE ON SCHEMA app_core TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;
REVOKE UPDATE, DELETE ON app_core.audit_log FROM app_writer;
GRANT SELECT ON app_core.v_order_summary TO app_writer;
GRANT INSERT ON app_core.audit_log TO app_writer;