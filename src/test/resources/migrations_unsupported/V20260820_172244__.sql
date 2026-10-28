DROP VIEW IF EXISTS migration_lab_order_summary;
DROP VIEW IF EXISTS migration_lab_customer_activity;
DROP TABLE IF EXISTS migration_lab_audit_events;
DROP TABLE IF EXISTS migration_lab_order_items;
DROP TABLE IF EXISTS migration_lab_orders;
DROP TABLE IF EXISTS migration_lab_products;
DROP TABLE IF EXISTS migration_lab_customers;
DROP TABLE IF EXISTS migration_lab_regions;
DROP TABLE IF EXISTS migration_lab_addresses;
DROP TABLE IF EXISTS migration_lab_accounts;
DROP ROLE IF EXISTS migration_lab_reader;
DROP ROLE IF EXISTS migration_lab_writer;
DROP ROLE IF EXISTS migration_lab_owner;
CREATE ROLE migration_lab_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_lab_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_lab_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS migration_lab;
CREATE TABLE migration_lab_regions (
    region_id bigserial PRIMARY KEY,
    region_code varchar(16) NOT NULL UNIQUE,
    region_name varchar(160) NOT NULL,
    country_code varchar(3) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_regions_code_check CHECK (length(region_code) >= 2),
    CONSTRAINT migration_lab_regions_name_check CHECK (length(region_name) > 0)
);
CREATE TABLE migration_lab_accounts (
    account_id bigserial PRIMARY KEY,
    account_code varchar(40) NOT NULL UNIQUE,
    account_name varchar(240) NOT NULL,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    account_metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_accounts_status_check CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT migration_lab_accounts_credit_check CHECK (credit_limit >= 0),
    CONSTRAINT migration_lab_accounts_name_check CHECK (length(trim(account_name)) >= 2)
);
CREATE TABLE migration_lab_addresses (
    address_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES migration_lab_accounts(account_id),
    region_id bigint REFERENCES migration_lab_regions(region_id),
    address_type varchar(24) NOT NULL DEFAULT 'billing',
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    postal_code varchar(32) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_addresses_type_check CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT migration_lab_addresses_line_check CHECK (length(trim(address_line_1)) >= 3)
);
CREATE TABLE migration_lab_customers (
    customer_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES migration_lab_accounts(account_id),
    customer_number varchar(48) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(48),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT migration_lab_customers_status_check CHECK (customer_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT migration_lab_customers_email_check CHECK (position('@' IN email) > 1),
    CONSTRAINT migration_lab_customers_name_check CHECK (length(trim(first_name)) > 0 AND length(trim(last_name)) > 0)
);
CREATE TABLE migration_lab_products (
    product_id bigserial PRIMARY KEY,
    product_sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    product_status varchar(24) NOT NULL DEFAULT 'available',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_products_price_check CHECK (unit_price >= 0),
    CONSTRAINT migration_lab_products_tax_check CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT migration_lab_products_inventory_check CHECK (inventory_quantity >= 0),
    CONSTRAINT migration_lab_products_status_check CHECK (product_status IN ('available', 'discontinued', 'backorder'))
);
CREATE TABLE migration_lab_orders (
    order_id bigserial PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES migration_lab_accounts(account_id),
    customer_id bigint NOT NULL REFERENCES migration_lab_customers(customer_id),
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    CONSTRAINT migration_lab_orders_status_check CHECK (order_status IN ('pending', 'confirmed', 'fulfilled', 'cancelled')),
    CONSTRAINT migration_lab_orders_subtotal_check CHECK (subtotal >= 0),
    CONSTRAINT migration_lab_orders_tax_check CHECK (tax_amount >= 0),
    CONSTRAINT migration_lab_orders_shipping_check CHECK (shipping_amount >= 0),
    CONSTRAINT migration_lab_orders_total_check CHECK (total_amount = subtotal + tax_amount + shipping_amount)
);
CREATE TABLE migration_lab_order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES migration_lab_orders(order_id),
    product_id bigint NOT NULL REFERENCES migration_lab_products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT migration_lab_order_items_price_check CHECK (unit_price >= 0),
    CONSTRAINT migration_lab_order_items_discount_check CHECK (discount_amount >= 0),
    CONSTRAINT migration_lab_order_items_total_check CHECK (line_total = (quantity * unit_price) - discount_amount)
);
CREATE TABLE migration_lab_audit_events (
    audit_event_id bigserial PRIMARY KEY,
    account_id bigint REFERENCES migration_lab_accounts(account_id),
    customer_id bigint REFERENCES migration_lab_customers(customer_id),
    event_type varchar(64) NOT NULL,
    event_source varchar(96) NOT NULL,
    event_message text NOT NULL,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_lab_audit_events_type_check CHECK (length(trim(event_type)) > 0),
    CONSTRAINT migration_lab_audit_events_source_check CHECK (length(trim(event_source)) > 0)
);
CREATE INDEX migration_lab_addresses_account_idx
    ON migration_lab_addresses (account_id);
CREATE INDEX migration_lab_addresses_region_idx
    ON migration_lab_addresses (region_id);
CREATE INDEX migration_lab_customers_account_idx
    ON migration_lab_customers (account_id);
CREATE INDEX migration_lab_customers_status_idx
    ON migration_lab_customers (customer_status, registered_at);
CREATE INDEX migration_lab_products_status_idx
    ON migration_lab_products (product_status, product_name);
CREATE INDEX migration_lab_orders_account_date_idx
    ON migration_lab_orders (account_id, ordered_at DESC);
CREATE INDEX migration_lab_orders_customer_date_idx
    ON migration_lab_orders (customer_id, ordered_at DESC);
CREATE INDEX migration_lab_orders_status_date_idx
    ON migration_lab_orders (order_status, ordered_at DESC);
CREATE INDEX migration_lab_order_items_order_idx
    ON migration_lab_order_items (order_id);
CREATE INDEX migration_lab_order_items_product_idx
    ON migration_lab_order_items (product_id);
CREATE INDEX migration_lab_audit_events_account_date_idx
    ON migration_lab_audit_events (account_id, occurred_at DESC);
CREATE INDEX migration_lab_audit_events_type_date_idx
    ON migration_lab_audit_events (event_type, occurred_at DESC);
CREATE VIEW migration_lab_customer_activity AS
SELECT
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    a.account_id,
    a.account_code,
    a.account_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0)::numeric(18,2) AS lifetime_value,
    MAX(o.ordered_at) AS last_ordered_at,
    COUNT(DISTINCT e.audit_event_id) AS audit_event_count,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'no_orders'
        WHEN MAX(o.ordered_at) >= CURRENT_TIMESTAMP - INTERVAL '30 days' THEN 'recent'
        WHEN MAX(o.ordered_at) >= CURRENT_TIMESTAMP - INTERVAL '180 days' THEN 'occasional'
        ELSE 'dormant'
    END AS engagement_segment
FROM migration_lab_customers c
JOIN migration_lab_accounts a
    ON a.account_id = c.account_id
LEFT JOIN migration_lab_orders o
    ON o.customer_id = c.customer_id
   AND o.order_status <> 'cancelled'
LEFT JOIN migration_lab_audit_events e
    ON e.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    a.account_id,
    a.account_code,
    a.account_name;
CREATE VIEW migration_lab_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.ordered_at,
    a.account_code,
    a.account_name,
    c.customer_number,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units,
    COALESCE(SUM(oi.line_total), 0)::numeric(18,2) AS calculated_item_total,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    CASE
        WHEN o.total_amount = 0 THEN 0::numeric
        ELSE ROUND((o.tax_amount / o.total_amount) * 100, 2)
    END AS tax_percentage,
    CASE
        WHEN o.fulfilled_at IS NULL THEN NULL
        ELSE EXTRACT(EPOCH FROM (o.fulfilled_at - o.ordered_at)) / 86400
    END AS fulfillment_days
FROM migration_lab_orders o
JOIN migration_lab_accounts a
    ON a.account_id = o.account_id
JOIN migration_lab_customers c
    ON c.customer_id = o.customer_id
LEFT JOIN migration_lab_order_items oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.ordered_at,
    o.fulfilled_at,
    a.account_code,
    a.account_name,
    c.customer_number,
    c.first_name,
    c.last_name,
    o.subtotal,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount;
GRANT USAGE ON SCHEMA migration_lab TO migration_lab_reader;
GRANT USAGE ON SCHEMA migration_lab TO migration_lab_writer;
GRANT USAGE ON SCHEMA migration_lab TO migration_lab_owner;
GRANT SELECT ON ALL TABLES IN SCHEMA migration_lab TO migration_lab_reader;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA migration_lab TO migration_lab_writer;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA migration_lab TO migration_lab_owner;
GRANT SELECT ON migration_lab_customer_activity TO migration_lab_reader;
GRANT SELECT ON migration_lab_order_summary TO migration_lab_reader;
GRANT SELECT, INSERT, UPDATE ON migration_lab_customer_activity TO migration_lab_writer;
GRANT SELECT, INSERT, UPDATE ON migration_lab_order_summary TO migration_lab_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_lab_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_lab_owner;
GRANT migration_lab_reader TO migration_lab_writer;
GRANT migration_lab_writer TO migration_lab_owner;
REVOKE DELETE ON ALL TABLES IN SCHEMA migration_lab FROM migration_lab_writer;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA migration_lab FROM migration_lab_writer;
REVOKE ALL ON migration_lab_audit_events FROM migration_lab_reader;
REVOKE ALL ON migration_lab_accounts FROM migration_lab_reader;
GRANT SELECT (account_id, account_code, account_name, account_status, created_at)
    ON migration_lab_accounts TO migration_lab_reader;
GRANT SELECT (customer_id, customer_number, first_name, last_name, customer_status, registered_at)
    ON migration_lab_customers TO migration_lab_reader;
GRANT SELECT (product_id, product_sku, product_name, unit_price, product_status)
    ON migration_lab_products TO migration_lab_reader;
GRANT SELECT (order_id, order_number, order_status, currency_code, total_amount, ordered_at, fulfilled_at)
    ON migration_lab_orders TO migration_lab_reader;
ALTER TABLE migration_lab_regions OWNER TO migration_lab_owner;
ALTER TABLE migration_lab_accounts OWNER TO migration_lab_owner;
ALTER TABLE migration_lab_addresses OWNER TO migration_lab_owner;
ALTER TABLE migration_lab_customers OWNER TO migration_lab_owner;
ALTER TABLE migration_lab_products OWNER TO migration_lab_owner;
ALTER TABLE migration_lab_orders OWNER TO migration_lab_owner;
ALTER TABLE migration_lab_order_items OWNER TO migration_lab_owner;
ALTER TABLE migration_lab_audit_events OWNER TO migration_lab_owner;
ALTER VIEW migration_lab_customer_activity OWNER TO migration_lab_owner;
ALTER VIEW migration_lab_order_summary OWNER TO migration_lab_owner;