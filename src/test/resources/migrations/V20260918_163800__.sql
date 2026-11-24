CREATE SCHEMA IF NOT EXISTS app_migration;

DROP VIEW IF EXISTS app_migration.v_customer_account_summary;
DROP VIEW IF EXISTS app_migration.v_order_financial_summary;
DROP VIEW IF EXISTS app_migration.v_product_inventory_status;

DROP TABLE IF EXISTS app_migration.audit_event;
DROP TABLE IF EXISTS app_migration.payment_transaction;
DROP TABLE IF EXISTS app_migration.order_item;
DROP TABLE IF EXISTS app_migration.sales_order;
DROP TABLE IF EXISTS app_migration.inventory_reservation;
DROP TABLE IF EXISTS app_migration.product_inventory;
DROP TABLE IF EXISTS app_migration.product;
DROP TABLE IF EXISTS app_migration.customer_address;
DROP TABLE IF EXISTS app_migration.customer_account;
DROP TABLE IF EXISTS app_migration.address;
DROP TABLE IF EXISTS app_migration.customer;
DROP TABLE IF EXISTS app_migration.sales_region;

DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_auditor;

CREATE ROLE migration_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE migration_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE app_migration.sales_region (
    region_id bigint PRIMARY KEY,
    region_code varchar(32) NOT NULL UNIQUE,
    region_name varchar(160) NOT NULL,
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_migration.customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_region_id bigint NOT NULL REFERENCES app_migration.sales_region(region_id),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_activity_at timestamptz,
    metadata_text text
);

CREATE TABLE app_migration.address (
    address_id bigserial PRIMARY KEY,
    address_line_one varchar(220) NOT NULL,
    address_line_two varchar(220),
    city_name varchar(120) NOT NULL,
    administrative_area varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_migration.customer_account (
    account_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL UNIQUE REFERENCES app_migration.customer(customer_id),
    account_number varchar(48) NOT NULL UNIQUE,
    account_tier varchar(32) NOT NULL DEFAULT 'standard',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    current_balance numeric(14,2) NOT NULL DEFAULT 0,
    account_status varchar(24) NOT NULL DEFAULT 'open',
    opened_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamptz,
    notes text
);

CREATE TABLE app_migration.customer_address (
    customer_id bigint NOT NULL REFERENCES app_migration.customer(customer_id),
    address_id bigint NOT NULL REFERENCES app_migration.address(address_id),
    address_type varchar(24) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    effective_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamptz,
    PRIMARY KEY (customer_id, address_id, address_type)
);

CREATE TABLE app_migration.product (
    product_id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(220) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    is_active boolean NOT NULL DEFAULT true,
    introduced_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    discontinued_at timestamptz
);

CREATE TABLE app_migration.product_inventory (
    product_id bigint NOT NULL REFERENCES app_migration.product(product_id),
    region_id bigint NOT NULL REFERENCES app_migration.sales_region(region_id),
    warehouse_code varchar(48) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    reorder_quantity integer NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    PRIMARY KEY (product_id, region_id, warehouse_code)
);

CREATE TABLE app_migration.inventory_reservation (
    reservation_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL,
    region_id bigint NOT NULL,
    warehouse_code varchar(48) NOT NULL,
    reservation_reference varchar(96) NOT NULL UNIQUE,
    quantity_reserved integer NOT NULL,
    reservation_status varchar(24) NOT NULL DEFAULT 'active',
    reserved_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at timestamptz,
    CONSTRAINT inventory_reservation_product_region_fk
        FOREIGN KEY (product_id, region_id, warehouse_code)
        REFERENCES app_migration.product_inventory(product_id, region_id, warehouse_code)
);

CREATE TABLE app_migration.sales_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES app_migration.customer(customer_id),
    region_id bigint NOT NULL REFERENCES app_migration.sales_region(region_id),
    order_number varchar(64) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    order_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_migration.order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES app_migration.sales_order(order_id),
    product_id bigint NOT NULL REFERENCES app_migration.product(product_id),
    item_sequence integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    extended_amount numeric(14,2) NOT NULL,
    item_notes text,
    UNIQUE (order_id, item_sequence)
);

CREATE TABLE app_migration.payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES app_migration.sales_order(order_id),
    customer_id bigint NOT NULL REFERENCES app_migration.customer(customer_id),
    payment_reference varchar(96) NOT NULL UNIQUE,
    payment_method varchar(32) NOT NULL,
    payment_status varchar(32) NOT NULL DEFAULT 'authorized',
    requested_amount numeric(14,2) NOT NULL,
    settled_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processor_name varchar(80),
    processor_reference varchar(128),
    authorized_at timestamptz,
    settled_at timestamptz,
    failed_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_migration.audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(128) NOT NULL,
    event_type varchar(64) NOT NULL,
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(160),
    operation_name varchar(32) NOT NULL,
    source_ip_address varchar(64),
    request_identifier varchar(128),
    event_details text
);

CREATE INDEX customer_region_status_idx
    ON app_migration.customer (preferred_region_id, customer_status, registered_at);

CREATE INDEX customer_activity_idx
    ON app_migration.customer (last_activity_at DESC NULLS LAST);

CREATE INDEX customer_address_primary_idx
    ON app_migration.customer_address (customer_id, is_primary, address_type);

CREATE INDEX product_category_active_idx
    ON app_migration.product (product_category, is_active, product_name);

CREATE INDEX product_inventory_region_idx
    ON app_migration.product_inventory (region_id, quantity_on_hand, quantity_reserved);

CREATE INDEX reservation_status_expiry_idx
    ON app_migration.inventory_reservation (reservation_status, expires_at);

CREATE INDEX sales_order_customer_status_idx
    ON app_migration.sales_order (customer_id, order_status, created_at DESC);

CREATE INDEX sales_order_region_date_idx
    ON app_migration.sales_order (region_id, placed_at DESC NULLS LAST);

CREATE INDEX order_item_product_idx
    ON app_migration.order_item (product_id, order_id);

CREATE INDEX payment_order_status_idx
    ON app_migration.payment_transaction (order_id, payment_status, created_at DESC);

CREATE INDEX audit_entity_time_idx
    ON app_migration.audit_event (entity_name, entity_identifier, event_timestamp DESC);

CREATE VIEW app_migration.v_product_inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.product_category,
    r.region_id,
    r.region_code,
    r.region_name,
    pi.warehouse_code,
    pi.quantity_on_hand,
    pi.quantity_reserved,
    pi.quantity_on_hand - pi.quantity_reserved AS quantity_available,
    pi.reorder_threshold,
    pi.reorder_quantity,
    CASE
        WHEN pi.quantity_on_hand - pi.quantity_reserved <= 0 THEN 'out_of_stock'
        WHEN pi.quantity_on_hand - pi.quantity_reserved <= pi.reorder_threshold THEN 'reorder_required'
        WHEN pi.quantity_on_hand - pi.quantity_reserved <= pi.reorder_threshold + pi.reorder_quantity THEN 'reorder_watch'
        ELSE 'adequate'
    END AS inventory_status,
    CASE
        WHEN p.is_active = false THEN 'inactive_product'
        WHEN pi.quantity_on_hand - pi.quantity_reserved < 0 THEN 'negative_available_quantity'
        WHEN pi.quantity_on_hand - pi.quantity_reserved = 0 THEN 'no_available_quantity'
        WHEN pi.quantity_on_hand - pi.quantity_reserved <= pi.reorder_threshold THEN 'below_reorder_threshold'
        ELSE 'available'
    END AS operational_status
FROM app_migration.product AS p
JOIN app_migration.product_inventory AS pi
    ON pi.product_id = p.product_id
JOIN app_migration.sales_region AS r
    ON r.region_id = pi.region_id;

CREATE VIEW app_migration.v_order_financial_summary AS
SELECT
    so.order_id,
    so.order_number,
    so.customer_id,
    c.external_reference,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email_address,
    so.region_id,
    sr.region_code,
    sr.region_name,
    so.order_status,
    so.currency_code,
    COUNT(oi.order_item_id) AS line_count,
    COALESCE(SUM(oi.quantity), 0) AS total_item_quantity,
    COALESCE(SUM(oi.extended_amount), 0)::numeric(14,2) AS calculated_item_total,
    so.subtotal_amount,
    so.discount_amount,
    so.tax_amount,
    so.shipping_amount,
    so.total_amount,
    COALESCE(SUM(pt.settled_amount) FILTER (WHERE pt.payment_status = 'settled'), 0)::numeric(14,2) AS settled_payment_amount,
    (so.total_amount - COALESCE(SUM(pt.settled_amount) FILTER (WHERE pt.payment_status = 'settled'), 0))::numeric(14,2) AS outstanding_amount,
    CASE
        WHEN so.total_amount <= 0 THEN 'zero_value'
        WHEN COALESCE(SUM(pt.settled_amount) FILTER (WHERE pt.payment_status = 'settled'), 0) >= so.total_amount THEN 'paid'
        WHEN COALESCE(SUM(pt.settled_amount) FILTER (WHERE pt.payment_status = 'settled'), 0) > 0 THEN 'partially_paid'
        ELSE 'unpaid'
    END AS payment_state,
    so.placed_at,
    so.created_at,
    so.updated_at
FROM app_migration.sales_order AS so
JOIN app_migration.customer AS c
    ON c.customer_id = so.customer_id
JOIN app_migration.sales_region AS sr
    ON sr.region_id = so.region_id
LEFT JOIN app_migration.order_item AS oi
    ON oi.order_id = so.order_id
LEFT JOIN app_migration.payment_transaction AS pt
    ON pt.order_id = so.order_id
GROUP BY
    so.order_id,
    so.order_number,
    so.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    so.region_id,
    sr.region_code,
    sr.region_name,
    so.order_status,
    so.currency_code,
    so.subtotal_amount,
    so.discount_amount,
    so.tax_amount,
    so.shipping_amount,
    so.total_amount,
    so.placed_at,
    so.created_at,
    so.updated_at;

CREATE VIEW app_migration.v_customer_account_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email_address,
    c.customer_status,
    c.marketing_consent,
    c.registered_at,
    c.last_activity_at,
    ca.account_id,
    ca.account_number,
    ca.account_tier,
    ca.credit_limit,
    ca.current_balance,
    ca.credit_limit - ca.current_balance AS available_credit,
    ca.account_status,
    COUNT(DISTINCT so.order_id) AS order_count,
    COALESCE(SUM(so.total_amount) FILTER (WHERE so.order_status <> 'cancelled'), 0)::numeric(14,2) AS lifetime_order_value,
    MAX(so.placed_at) AS most_recent_order_at,
    COUNT(DISTINCT CASE WHEN so.order_status = 'pending' THEN so.order_id END) AS pending_order_count,
    CASE
        WHEN ca.account_status <> 'open' THEN 'account_unavailable'
        WHEN ca.current_balance > ca.credit_limit THEN 'over_credit_limit'
        WHEN ca.current_balance >= ca.credit_limit * 0.9 THEN 'near_credit_limit'
        WHEN MAX(so.placed_at) IS NULL THEN 'no_orders'
        WHEN MAX(so.placed_at) < CURRENT_TIMESTAMP - INTERVAL '365 days' THEN 'inactive'
        ELSE 'in_good_standing'
    END AS account_health
FROM app_migration.customer AS c
JOIN app_migration.customer_account AS ca
    ON ca.customer_id = c.customer_id
LEFT JOIN app_migration.sales_order AS so
    ON so.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    c.customer_status,
    c.marketing_consent,
    c.registered_at,
    c.last_activity_at,
    ca.account_id,
    ca.account_number,
    ca.account_tier,
    ca.credit_limit,
    ca.current_balance,
    ca.account_status;

REVOKE ALL ON SCHEMA app_migration FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_migration FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_migration FROM PUBLIC;

GRANT USAGE ON SCHEMA app_migration TO migration_reader;
GRANT USAGE ON SCHEMA app_migration TO migration_writer;
GRANT USAGE ON SCHEMA app_migration TO migration_auditor;

GRANT SELECT ON app_migration.v_product_inventory_status TO migration_reader;
GRANT SELECT ON app_migration.v_order_financial_summary TO migration_reader;
GRANT SELECT ON app_migration.v_customer_account_summary TO migration_reader;

GRANT SELECT ON app_migration.v_product_inventory_status TO migration_auditor;
GRANT SELECT ON app_migration.v_order_financial_summary TO migration_auditor;
GRANT SELECT ON app_migration.v_customer_account_summary TO migration_auditor;
GRANT SELECT ON app_migration.audit_event TO migration_auditor;

GRANT SELECT, INSERT, UPDATE ON app_migration.customer TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.address TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.customer_account TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.customer_address TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.product TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.product_inventory TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.inventory_reservation TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.sales_order TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.order_item TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON app_migration.payment_transaction TO migration_writer;
GRANT SELECT, INSERT ON app_migration.audit_event TO migration_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_migration TO migration_writer;
GRANT SELECT ON app_migration.sales_region TO migration_reader;
GRANT SELECT ON app_migration.product TO migration_reader;
GRANT SELECT ON app_migration.product_inventory TO migration_reader;
GRANT SELECT ON app_migration.customer TO migration_reader;
GRANT SELECT ON app_migration.customer_account TO migration_reader;
GRANT SELECT ON app_migration.sales_order TO migration_reader;
GRANT SELECT ON app_migration.order_item TO migration_reader;
GRANT SELECT ON app_migration.payment_transaction TO migration_reader;