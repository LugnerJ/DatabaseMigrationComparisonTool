DROP VIEW IF EXISTS migration_lab.v_customer_order_summary;
DROP VIEW IF EXISTS migration_lab.v_revenue_by_region;

DROP TABLE IF EXISTS migration_lab.audit_events;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.customers;
DROP TABLE IF EXISTS migration_lab.regions;
DROP TABLE IF EXISTS migration_lab.accounts;

DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_analyst;
DROP ROLE IF EXISTS migration_readers;
DROP ROLE IF EXISTS migration_writers;

CREATE SCHEMA IF NOT EXISTS migration_lab;

CREATE ROLE migration_readers NOLOGIN;
CREATE ROLE migration_writers NOLOGIN;
CREATE ROLE migration_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_lab.regions (
    region_id BIGSERIAL PRIMARY KEY,
    region_code VARCHAR(12) NOT NULL UNIQUE,
    region_name VARCHAR(160) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT regions_code_normalized CHECK (region_code = UPPER(BTRIM(region_code))),
    CONSTRAINT regions_name_length CHECK (CHAR_LENGTH(BTRIM(region_name)) BETWEEN 2 AND 160),
    CONSTRAINT regions_timezone_length CHECK (CHAR_LENGTH(BTRIM(timezone_name)) BETWEEN 2 AND 80)
);

CREATE TABLE migration_lab.accounts (
    account_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    account_name VARCHAR(200) NOT NULL,
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    region_id BIGINT NOT NULL REFERENCES migration_lab.regions(region_id),
    opened_on DATE NOT NULL DEFAULT CURRENT_DATE,
    closed_on DATE,
    metadata_text TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_status_allowed CHECK (account_status IN ('pending', 'active', 'suspended', 'closed')),
    CONSTRAINT accounts_reference_normalized CHECK (external_reference = BTRIM(external_reference)),
    CONSTRAINT accounts_name_length CHECK (CHAR_LENGTH(BTRIM(account_name)) BETWEEN 2 AND 200),
    CONSTRAINT accounts_credit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT accounts_dates_consistent CHECK (closed_on IS NULL OR closed_on >= opened_on),
    CONSTRAINT accounts_metadata_reasonable CHECK (CHAR_LENGTH(metadata_text) <= 10000)
);

CREATE TABLE migration_lab.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES migration_lab.accounts(account_id),
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    preferred_language VARCHAR(12) NOT NULL DEFAULT 'en',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    customer_status VARCHAR(24) NOT NULL DEFAULT 'active',
    birth_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_allowed CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT customers_email_format CHECK (
        POSITION('@' IN email_address) > 1
        AND POSITION('.' IN SUBSTRING(email_address FROM POSITION('@' IN email_address) + 1)) > 1
        AND email_address = LOWER(BTRIM(email_address))
    ),
    CONSTRAINT customers_name_content CHECK (
        CHAR_LENGTH(BTRIM(first_name)) BETWEEN 1 AND 100
        AND CHAR_LENGTH(BTRIM(last_name)) BETWEEN 1 AND 100
    ),
    CONSTRAINT customers_birth_date_valid CHECK (
        birth_date IS NULL OR birth_date <= CURRENT_DATE
    )
);

CREATE TABLE migration_lab.products (
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT NOT NULL DEFAULT '',
    product_category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(18, 4) NOT NULL,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0.0000,
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    effective_from TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_normalized CHECK (product_sku = UPPER(BTRIM(product_sku))),
    CONSTRAINT products_name_length CHECK (CHAR_LENGTH(BTRIM(product_name)) BETWEEN 1 AND 240),
    CONSTRAINT products_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT products_tax_valid CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_valid CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_valid CHECK (reorder_threshold >= 0),
    CONSTRAINT products_effective_dates_valid CHECK (
        effective_until IS NULL OR effective_until > effective_from
    )
);

CREATE TABLE migration_lab.orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(48) NOT NULL UNIQUE,
    account_id BIGINT NOT NULL REFERENCES migration_lab.accounts(account_id),
    customer_id BIGINT NOT NULL REFERENCES migration_lab.customers(customer_id),
    order_status VARCHAR(24) NOT NULL DEFAULT 'draft',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    notes TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_allowed CHECK (
        order_status IN ('draft', 'submitted', 'paid', 'processing', 'fulfilled', 'cancelled')
    ),
    CONSTRAINT orders_currency_valid CHECK (currency_code = UPPER(currency_code)),
    CONSTRAINT orders_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT orders_total_reconciles CHECK (
        total_amount = ROUND(subtotal_amount - discount_amount + tax_amount + shipping_amount, 2)
    ),
    CONSTRAINT orders_lifecycle_dates_valid CHECK (
        fulfilled_at IS NULL OR placed_at IS NOT NULL AND fulfilled_at >= placed_at
    ),
    CONSTRAINT orders_cancellation_date_valid CHECK (
        cancelled_at IS NULL OR placed_at IS NULL OR cancelled_at >= placed_at
    )
);

CREATE TABLE migration_lab.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES migration_lab.orders(order_id),
    product_id BIGINT NOT NULL REFERENCES migration_lab.products(product_id),
    line_number INTEGER NOT NULL,
    quantity NUMERIC(14, 3) NOT NULL,
    unit_price NUMERIC(18, 4) NOT NULL,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18, 2) NOT NULL,
    item_notes TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_line_unique UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_items_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_reconciles CHECK (
        line_total = ROUND((quantity * unit_price) - discount_amount + tax_amount, 2)
    ),
    CONSTRAINT order_items_line_number_valid CHECK (line_number BETWEEN 1 AND 100000)
);

CREATE TABLE migration_lab.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(120) NOT NULL,
    event_type VARCHAR(40) NOT NULL,
    actor_name VARCHAR(160) NOT NULL DEFAULT CURRENT_USER,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_payload TEXT NOT NULL DEFAULT '',
    source_system VARCHAR(80) NOT NULL DEFAULT 'migration',
    correlation_reference VARCHAR(120),
    CONSTRAINT audit_entity_name_valid CHECK (CHAR_LENGTH(BTRIM(entity_name)) BETWEEN 1 AND 100),
    CONSTRAINT audit_event_type_valid CHECK (
        event_type IN ('created', 'updated', 'deleted', 'status_changed', 'exported', 'reviewed')
    ),
    CONSTRAINT audit_payload_length CHECK (CHAR_LENGTH(event_payload) <= 50000)
);

CREATE INDEX idx_accounts_region_status
    ON migration_lab.accounts (region_id, account_status, created_at DESC);

CREATE INDEX idx_customers_account_status
    ON migration_lab.customers (account_id, customer_status, last_name, first_name);

CREATE INDEX idx_customers_email_lower
    ON migration_lab.customers (LOWER(email_address));

CREATE INDEX idx_products_category_active
    ON migration_lab.products (product_category, is_discontinued, product_name);

CREATE INDEX idx_orders_account_created
    ON migration_lab.orders (account_id, created_at DESC);

CREATE INDEX idx_orders_customer_status
    ON migration_lab.orders (customer_id, order_status, placed_at DESC);

CREATE INDEX idx_order_items_product
    ON migration_lab.order_items (product_id, created_at DESC);

CREATE INDEX idx_audit_events_entity_time
    ON migration_lab.audit_events (entity_name, entity_identifier, event_timestamp DESC);

CREATE VIEW migration_lab.v_customer_order_summary AS
SELECT
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email_address,
    a.account_id,
    a.account_name,
    r.region_code,
    r.region_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0)::NUMERIC(18, 3) AS total_units,
    COALESCE(SUM(oi.line_total), 0)::NUMERIC(18, 2) AS merchandise_value,
    COALESCE(SUM(CASE WHEN o.order_status IN ('paid', 'processing', 'fulfilled') THEN o.total_amount ELSE 0 END), 0)::NUMERIC(18, 2) AS settled_order_value,
    MAX(o.placed_at) AS latest_order_at,
    CASE
        WHEN COUNT(o.order_id) = 0 THEN 'never_ordered'
        WHEN MAX(o.placed_at) >= CURRENT_TIMESTAMP - INTERVAL '90 days' THEN 'recent'
        WHEN MAX(o.placed_at) >= CURRENT_TIMESTAMP - INTERVAL '365 days' THEN 'dormant'
        ELSE 'inactive'
    END AS engagement_segment
FROM migration_lab.customers AS c
JOIN migration_lab.accounts AS a
    ON a.account_id = c.account_id
JOIN migration_lab.regions AS r
    ON r.region_id = a.region_id
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN migration_lab.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email_address,
    a.account_id,
    a.account_name,
    r.region_code,
    r.region_name;

CREATE VIEW migration_lab.v_revenue_by_region AS
SELECT
    r.region_id,
    r.region_code,
    r.region_name,
    COUNT(DISTINCT a.account_id) AS account_count,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COALESCE(SUM(o.subtotal_amount), 0)::NUMERIC(18, 2) AS gross_subtotal,
    COALESCE(SUM(o.discount_amount), 0)::NUMERIC(18, 2) AS total_discounts,
    COALESCE(SUM(o.tax_amount), 0)::NUMERIC(18, 2) AS total_tax,
    COALESCE(SUM(o.shipping_amount), 0)::NUMERIC(18, 2) AS total_shipping,
    COALESCE(SUM(o.total_amount), 0)::NUMERIC(18, 2) AS total_revenue,
    COALESCE(AVG(NULLIF(o.total_amount, 0)), 0)::NUMERIC(18, 2) AS average_order_value,
    MIN(o.placed_at) AS first_order_at,
    MAX(o.placed_at) AS latest_order_at
FROM migration_lab.regions AS r
LEFT JOIN migration_lab.accounts AS a
    ON a.region_id = r.region_id
LEFT JOIN migration_lab.customers AS c
    ON c.account_id = a.account_id
LEFT JOIN migration_lab.orders AS o
    ON o.account_id = a.account_id
GROUP BY
    r.region_id,
    r.region_code,
    r.region_name;

REVOKE ALL ON SCHEMA migration_lab FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA migration_lab FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA migration_lab FROM PUBLIC;

GRANT USAGE ON SCHEMA migration_lab TO migration_readers;
GRANT USAGE ON SCHEMA migration_lab TO migration_writers;
GRANT USAGE ON SCHEMA migration_lab TO migration_analyst;
GRANT USAGE ON SCHEMA migration_lab TO migration_app;

GRANT SELECT ON migration_lab.regions TO migration_readers;
GRANT SELECT ON migration_lab.accounts TO migration_readers;
GRANT SELECT ON migration_lab.customers TO migration_readers;
GRANT SELECT ON migration_lab.products TO migration_readers;
GRANT SELECT ON migration_lab.orders TO migration_readers;
GRANT SELECT ON migration_lab.order_items TO migration_readers;
GRANT SELECT ON migration_lab.audit_events TO migration_readers;
GRANT SELECT ON migration_lab.v_customer_order_summary TO migration_readers;
GRANT SELECT ON migration_lab.v_revenue_by_region TO migration_readers;

GRANT SELECT, INSERT, UPDATE ON migration_lab.accounts TO migration_writers;
GRANT SELECT, INSERT, UPDATE ON migration_lab.customers TO migration_writers;
GRANT SELECT, INSERT, UPDATE ON migration_lab.products TO migration_writers;
GRANT SELECT, INSERT, UPDATE ON migration_lab.orders TO migration_writers;
GRANT SELECT, INSERT, UPDATE ON migration_lab.order_items TO migration_writers;
GRANT INSERT ON migration_lab.audit_events TO migration_writers;

GRANT SELECT ON migration_lab.v_customer_order_summary TO migration_analyst;
GRANT SELECT ON migration_lab.v_revenue_by_region TO migration_analyst;
GRANT SELECT ON migration_lab.audit_events TO migration_analyst;

GRANT SELECT, INSERT, UPDATE ON migration_lab.accounts TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_lab.customers TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_lab.products TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_lab.orders TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_lab.order_items TO migration_app;
GRANT INSERT ON migration_lab.audit_events TO migration_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_writers;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab TO migration_app;

GRANT migration_readers TO migration_analyst;
GRANT migration_writers TO migration_app;

ALTER DEFAULT PRIVILEGES IN SCHEMA migration_lab
GRANT SELECT ON TABLES TO migration_readers;

ALTER DEFAULT PRIVILEGES IN SCHEMA migration_lab
GRANT SELECT, INSERT, UPDATE ON TABLES TO migration_writers;

ALTER DEFAULT PRIVILEGES IN SCHEMA migration_lab
GRANT USAGE, SELECT ON SEQUENCES TO migration_writers;