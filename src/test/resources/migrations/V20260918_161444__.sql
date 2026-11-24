DROP VIEW IF EXISTS analytics.order_summary;
DROP VIEW IF EXISTS analytics.customer_activity;
DROP TABLE IF EXISTS analytics.audit_events;
DROP TABLE IF EXISTS analytics.payment_transactions;
DROP TABLE IF EXISTS analytics.order_items;
DROP TABLE IF EXISTS analytics.orders;
DROP TABLE IF EXISTS analytics.products;
DROP TABLE IF EXISTS analytics.categories;
DROP TABLE IF EXISTS analytics.customer_addresses;
DROP TABLE IF EXISTS analytics.customers;
DROP TABLE IF EXISTS analytics.app_users;
DROP ROLE IF EXISTS analytics_reader;
DROP ROLE IF EXISTS analytics_writer;

CREATE ROLE analytics_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE analytics_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE analytics.app_users
(
    user_id bigint PRIMARY KEY,
    username varchar(120) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    password_digest varchar(500) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE SEQUENCE analytics.app_users_user_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE analytics.app_users_user_id_seq
    OWNED BY analytics.app_users.user_id;

CREATE TABLE analytics.customers
(
    customer_id bigint PRIMARY KEY,
    external_reference varchar(150) NOT NULL UNIQUE,
    legal_name varchar(250) NOT NULL,
    contact_email varchar(320),
    contact_phone varchar(80),
    tax_identifier varchar(100),
    account_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_by bigint REFERENCES analytics.app_users(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT customers_credit_limit_positive
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_account_status_valid
        CHECK (account_status IN ('active', 'inactive', 'suspended', 'prospect'))
);

CREATE SEQUENCE analytics.customers_customer_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 25;

ALTER SEQUENCE analytics.customers_customer_id_seq
    OWNED BY analytics.customers.customer_id;

CREATE TABLE analytics.customer_addresses
(
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES analytics.customers(customer_id) ON DELETE CASCADE,
    address_type varchar(30) NOT NULL,
    address_line_1 varchar(250) NOT NULL,
    address_line_2 varchar(250),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(40),
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'registered', 'other')),
    CONSTRAINT customer_addresses_country_valid
        CHECK (length(country_code) = 2)
);

CREATE SEQUENCE analytics.customer_addresses_address_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

ALTER SEQUENCE analytics.customer_addresses_address_id_seq
    OWNED BY analytics.customer_addresses.address_id;

CREATE TABLE analytics.categories
(
    category_id bigint PRIMARY KEY,
    parent_category_id bigint REFERENCES analytics.categories(category_id),
    category_code varchar(80) NOT NULL UNIQUE,
    category_name varchar(200) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE SEQUENCE analytics.categories_category_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

ALTER SEQUENCE analytics.categories_category_id_seq
    OWNED BY analytics.categories.category_id;

CREATE TABLE analytics.products
(
    product_id bigint PRIMARY KEY,
    category_id bigint REFERENCES analytics.categories(category_id),
    sku varchar(100) NOT NULL UNIQUE,
    product_name varchar(250) NOT NULL,
    product_description text,
    unit_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4) NOT NULL,
    quantity_on_hand numeric(18,4) NOT NULL DEFAULT 0,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0,
    unit_of_measure varchar(40) NOT NULL DEFAULT 'each',
    is_taxable boolean NOT NULL DEFAULT true,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid
        CHECK (cost_price >= 0),
    CONSTRAINT products_quantity_valid
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT products_reorder_threshold_valid
        CHECK (reorder_threshold >= 0)
);

CREATE SEQUENCE analytics.products_product_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE analytics.products_product_id_seq
    OWNED BY analytics.products.product_id;

CREATE TABLE analytics.orders
(
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES analytics.customers(customer_id),
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    order_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(18,2) NOT NULL DEFAULT 0.00,
    placed_by bigint REFERENCES analytics.app_users(user_id),
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    notes text,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT orders_subtotal_valid
        CHECK (subtotal >= 0),
    CONSTRAINT orders_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT orders_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_valid
        CHECK (shipping_amount >= 0),
    CONSTRAINT orders_total_valid
        CHECK (grand_total >= 0),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled', 'refunded'))
);

CREATE SEQUENCE analytics.orders_order_id_seq
    AS bigint
    START WITH 100000
    INCREMENT BY 1
    MINVALUE 100000
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE analytics.orders_order_id_seq
    OWNED BY analytics.orders.order_id;

CREATE TABLE analytics.order_items
(
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES analytics.orders(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES analytics.products(product_id),
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    item_description varchar(500),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_line_number_valid
        CHECK (line_number > 0),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_valid
        CHECK (line_total >= 0),
    CONSTRAINT order_items_order_line_unique
        UNIQUE (order_id, line_number)
);

CREATE SEQUENCE analytics.order_items_order_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

ALTER SEQUENCE analytics.order_items_order_item_id_seq
    OWNED BY analytics.order_items.order_item_id;

CREATE TABLE analytics.payment_transactions
(
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES analytics.orders(order_id),
    transaction_reference varchar(180) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(50) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'initiated',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response_code varchar(100),
    provider_response_message text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    response_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_status_valid
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'voided', 'refunded'))
);

CREATE SEQUENCE analytics.payment_transactions_payment_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 25;

ALTER SEQUENCE analytics.payment_transactions_payment_id_seq
    OWNED BY analytics.payment_transactions.payment_id;

CREATE TABLE analytics.audit_events
(
    audit_event_id bigint PRIMARY KEY,
    actor_user_id bigint REFERENCES analytics.app_users(user_id),
    entity_type varchar(100) NOT NULL,
    entity_id varchar(150) NOT NULL,
    event_type varchar(100) NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_text varchar(80),
    request_identifier varchar(180),
    before_state jsonb,
    after_state jsonb,
    event_metadata jsonb NOT NULL DEFAULT '{}'::jsonb
);

CREATE SEQUENCE analytics.audit_events_audit_event_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

ALTER SEQUENCE analytics.audit_events_audit_event_id_seq
    OWNED BY analytics.audit_events.audit_event_id;

CREATE UNIQUE INDEX customer_addresses_primary_address_idx
    ON analytics.customer_addresses (customer_id)
    WHERE is_primary = true;

CREATE INDEX customers_account_status_created_at_idx
    ON analytics.customers (account_status, created_at DESC);

CREATE INDEX products_category_active_idx
    ON analytics.products (category_id, is_discontinued, product_name);

CREATE INDEX orders_customer_ordered_at_idx
    ON analytics.orders (customer_id, ordered_at DESC);

CREATE INDEX orders_status_ordered_at_idx
    ON analytics.orders (order_status, ordered_at DESC);

CREATE INDEX order_items_product_id_idx
    ON analytics.order_items (product_id);

CREATE INDEX payment_transactions_order_id_created_at_idx
    ON analytics.payment_transactions (order_id, created_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON analytics.audit_events (entity_type, entity_id, event_timestamp DESC);

CREATE INDEX audit_events_event_type_timestamp_idx
    ON analytics.audit_events (event_type, event_timestamp DESC);

CREATE VIEW analytics.order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.legal_name AS customer_name,
    o.order_status,
    o.order_currency,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.grand_total,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0)::numeric AS total_quantity,
    o.ordered_at,
    o.fulfilled_at
FROM analytics.orders AS o
JOIN analytics.customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN analytics.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.legal_name,
    o.order_status,
    o.order_currency,
    o.subtotal,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.grand_total,
    o.ordered_at,
    o.fulfilled_at;

CREATE VIEW analytics.customer_activity AS
SELECT
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.account_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.grand_total), 0.00)::numeric(18,2) AS lifetime_order_value,
    MAX(o.ordered_at) AS last_ordered_at,
    COUNT(DISTINCT p.payment_id) AS payment_count,
    MAX(p.created_at) AS last_payment_at,
    COUNT(DISTINCT ae.audit_event_id) AS audit_event_count
FROM analytics.customers AS c
LEFT JOIN analytics.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN analytics.payment_transactions AS p
    ON p.order_id = o.order_id
LEFT JOIN analytics.audit_events AS ae
    ON ae.entity_type = 'customer'
    AND ae.entity_id = c.customer_id::varchar
GROUP BY
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.account_status;

GRANT USAGE ON SCHEMA analytics TO analytics_reader;
GRANT USAGE ON SCHEMA analytics TO analytics_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA analytics TO analytics_reader;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA analytics TO analytics_writer;

GRANT SELECT ON analytics.order_summary TO analytics_reader;
GRANT SELECT ON analytics.customer_activity TO analytics_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO analytics_reader;

REVOKE DELETE ON ALL TABLES IN SCHEMA analytics FROM analytics_reader;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA analytics FROM analytics_reader;
REVOKE REFERENCES ON ALL TABLES IN SCHEMA analytics FROM analytics_reader;
REVOKE TRIGGER ON ALL TABLES IN SCHEMA analytics FROM analytics_reader;

REVOKE DELETE ON ALL TABLES IN SCHEMA analytics FROM analytics_writer;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA analytics FROM analytics_writer;
REVOKE REFERENCES ON ALL TABLES IN SCHEMA analytics FROM analytics_writer;
REVOKE TRIGGER ON ALL TABLES IN SCHEMA analytics FROM analytics_writer;