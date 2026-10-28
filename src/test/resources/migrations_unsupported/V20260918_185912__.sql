DROP VIEW IF EXISTS app_core.customer_account_summary;
DROP VIEW IF EXISTS app_core.order_revenue_summary;
DROP TABLE IF EXISTS app_core.audit_events;
DROP TABLE IF EXISTS app_core.payment_transactions;
DROP TABLE IF EXISTS app_core.order_items;
DROP TABLE IF EXISTS app_core.orders;
DROP TABLE IF EXISTS app_core.products;
DROP TABLE IF EXISTS app_core.customers;
DROP TABLE IF EXISTS app_core.addresses;
DROP TABLE IF EXISTS app_core.categories;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;

CREATE SCHEMA IF NOT EXISTS app_core;

CREATE ROLE application_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE app_core.categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_code VARCHAR(40) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    display_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_code_not_blank CHECK (length(btrim(category_code)) > 0),
    CONSTRAINT categories_name_not_blank CHECK (length(btrim(category_name)) > 0),
    CONSTRAINT categories_display_order_valid CHECK (display_order >= 0)
);

CREATE TABLE app_core.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    address_line_1 VARCHAR(220) NOT NULL,
    address_line_2 VARCHAR(220),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_line_not_blank CHECK (length(btrim(address_line_1)) > 0),
    CONSTRAINT addresses_city_not_blank CHECK (length(btrim(city)) > 0),
    CONSTRAINT addresses_postal_not_blank CHECK (length(btrim(postal_code)) > 0),
    CONSTRAINT addresses_country_format CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE app_core.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(32) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    billing_address_id BIGINT REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    CONSTRAINT customers_number_not_blank CHECK (length(btrim(customer_number)) > 0),
    CONSTRAINT customers_first_name_not_blank CHECK (length(btrim(first_name)) > 0),
    CONSTRAINT customers_last_name_not_blank CHECK (length(btrim(last_name)) > 0),
    CONSTRAINT customers_email_format CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_status_valid CHECK (status IN ('active', 'inactive', 'suspended', 'pending'))
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES app_core.categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(220) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    available_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_not_blank CHECK (length(btrim(sku)) > 0),
    CONSTRAINT products_name_not_blank CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT products_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT products_quantity_nonnegative CHECK (available_quantity >= 0),
    CONSTRAINT products_reorder_nonnegative CHECK (reorder_level >= 0),
    CONSTRAINT products_currency_format CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE app_core.orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES app_core.customers(customer_id) ON DELETE RESTRICT,
    billing_address_id BIGINT NOT NULL REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT NOT NULL REFERENCES app_core.addresses(address_id) ON DELETE RESTRICT,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(24) NOT NULL DEFAULT 'unpaid',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    notes TEXT,
    CONSTRAINT orders_number_not_blank CHECK (length(btrim(order_number)) > 0),
    CONSTRAINT orders_status_valid CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_valid CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_subtotal_nonnegative CHECK (subtotal_amount >= 0),
    CONSTRAINT orders_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_nonnegative CHECK (shipping_amount >= 0),
    CONSTRAINT orders_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT orders_total_nonnegative CHECK (total_amount >= 0),
    CONSTRAINT orders_currency_format CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_total_consistent CHECK (total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount)
);

CREATE TABLE app_core.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE RESTRICT,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_items_line_total_nonnegative CHECK (line_total >= 0),
    CONSTRAINT order_items_total_consistent CHECK (line_total = (quantity * unit_price) - discount_amount),
    CONSTRAINT order_items_order_product_unique UNIQUE (order_id, product_id)
);

CREATE TABLE app_core.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE RESTRICT,
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    transaction_type VARCHAR(24) NOT NULL,
    transaction_status VARCHAR(24) NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_name VARCHAR(80) NOT NULL,
    provider_response TEXT,
    processed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_reference_not_blank CHECK (length(btrim(transaction_reference)) > 0),
    CONSTRAINT payments_type_valid CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payments_status_valid CHECK (transaction_status IN ('pending', 'successful', 'failed', 'reversed')),
    CONSTRAINT payments_amount_positive CHECK (amount > 0),
    CONSTRAINT payments_currency_format CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payments_provider_not_blank CHECK (length(btrim(provider_name)) > 0)
);

CREATE TABLE app_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(160) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160),
    request_identifier VARCHAR(120),
    event_details TEXT,
    source_address VARCHAR(120),
    CONSTRAINT audit_actor_not_blank CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_type_not_blank CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_entity_not_blank CHECK (length(btrim(entity_name)) > 0)
);

CREATE INDEX idx_customers_status_registered
    ON app_core.customers (status, registered_at DESC);

CREATE INDEX idx_customers_last_name_first_name
    ON app_core.customers (last_name, first_name);

CREATE INDEX idx_products_category_active
    ON app_core.products (category_id, is_discontinued, product_name);

CREATE INDEX idx_products_inventory_reorder
    ON app_core.products (available_quantity, reorder_level)
    WHERE is_discontinued = FALSE;

CREATE INDEX idx_orders_customer_placed
    ON app_core.orders (customer_id, placed_at DESC);

CREATE INDEX idx_orders_status_placed
    ON app_core.orders (order_status, placed_at DESC);

CREATE INDEX idx_order_items_product
    ON app_core.order_items (product_id, order_id);

CREATE INDEX idx_payments_order_processed
    ON app_core.payment_transactions (order_id, processed_at DESC);

CREATE INDEX idx_audit_events_entity_time
    ON app_core.audit_events (entity_name, entity_identifier, event_time DESC);

CREATE VIEW app_core.customer_account_summary AS
SELECT
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email,
    c.status AS customer_status,
    COUNT(o.order_id)::BIGINT AS order_count,
    COALESCE(SUM(o.total_amount), 0::NUMERIC(14,2)) AS lifetime_order_value,
    MAX(o.placed_at) AS latest_order_at,
    COALESCE(SUM(CASE WHEN o.order_status = 'completed' THEN o.total_amount ELSE 0::NUMERIC(14,2) END), 0::NUMERIC(14,2)) AS completed_order_value,
    COALESCE(SUM(CASE WHEN o.order_status IN ('pending', 'confirmed', 'processing', 'shipped') THEN o.total_amount ELSE 0::NUMERIC(14,2) END), 0::NUMERIC(14,2)) AS open_order_value
FROM app_core.customers AS c
LEFT JOIN app_core.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email,
    c.status;

CREATE VIEW app_core.order_revenue_summary AS
SELECT
    date_trunc('day', o.placed_at)::DATE AS order_date,
    o.currency_code,
    COUNT(DISTINCT o.order_id)::BIGINT AS order_count,
    COUNT(DISTINCT o.customer_id)::BIGINT AS customer_count,
    COALESCE(SUM(o.subtotal_amount), 0::NUMERIC(14,2)) AS subtotal_value,
    COALESCE(SUM(o.tax_amount), 0::NUMERIC(14,2)) AS tax_value,
    COALESCE(SUM(o.shipping_amount), 0::NUMERIC(14,2)) AS shipping_value,
    COALESCE(SUM(o.discount_amount), 0::NUMERIC(14,2)) AS discount_value,
    COALESCE(SUM(o.total_amount), 0::NUMERIC(14,2)) AS gross_revenue
FROM app_core.orders AS o
WHERE o.order_status <> 'cancelled'
GROUP BY
    date_trunc('day', o.placed_at)::DATE,
    o.currency_code;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO application_reader;
GRANT USAGE ON SCHEMA app_core TO application_writer;
GRANT USAGE ON SCHEMA app_core TO reporting_user;

GRANT SELECT ON app_core.categories TO application_reader;
GRANT SELECT ON app_core.addresses TO application_reader;
GRANT SELECT ON app_core.customers TO application_reader;
GRANT SELECT ON app_core.products TO application_reader;
GRANT SELECT ON app_core.orders TO application_reader;
GRANT SELECT ON app_core.order_items TO application_reader;
GRANT SELECT ON app_core.payment_transactions TO application_reader;
GRANT SELECT ON app_core.audit_events TO application_reader;
GRANT SELECT ON app_core.customer_account_summary TO application_reader;
GRANT SELECT ON app_core.order_revenue_summary TO application_reader;

GRANT SELECT, INSERT, UPDATE ON app_core.categories TO application_writer;
GRANT SELECT, INSERT, UPDATE ON app_core.addresses TO application_writer;
GRANT SELECT, INSERT, UPDATE ON app_core.customers TO application_writer;
GRANT SELECT, INSERT, UPDATE ON app_core.products TO application_writer;
GRANT SELECT, INSERT, UPDATE ON app_core.orders TO application_writer;
GRANT SELECT, INSERT, UPDATE ON app_core.order_items TO application_writer;
GRANT SELECT, INSERT, UPDATE ON app_core.payment_transactions TO application_writer;
GRANT SELECT, INSERT ON app_core.audit_events TO application_writer;
GRANT SELECT ON app_core.customer_account_summary TO application_writer;
GRANT SELECT ON app_core.order_revenue_summary TO application_writer;

GRANT SELECT ON app_core.customer_account_summary TO reporting_user;
GRANT SELECT ON app_core.order_revenue_summary TO reporting_user;
GRANT SELECT ON app_core.categories TO reporting_user;
GRANT SELECT ON app_core.products TO reporting_user;
GRANT SELECT ON app_core.orders TO reporting_user;
GRANT SELECT ON app_core.order_items TO reporting_user;

GRANT USAGE, SELECT ON SEQUENCE app_core.categories_category_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE app_core.addresses_address_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE app_core.customers_customer_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE app_core.products_product_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE app_core.orders_order_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE app_core.order_items_order_item_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE app_core.payment_transactions_payment_transaction_id_seq TO application_writer;
GRANT USAGE, SELECT ON SEQUENCE app_core.audit_events_audit_event_id_seq TO application_writer;

REVOKE INSERT, UPDATE, DELETE ON app_core.customer_account_summary FROM application_reader;
REVOKE INSERT, UPDATE, DELETE ON app_core.order_revenue_summary FROM reporting_user;
REVOKE ALL ON app_core.audit_events FROM reporting_user;