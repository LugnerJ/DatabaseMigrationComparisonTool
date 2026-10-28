DROP VIEW IF EXISTS migration_core.customer_order_summary;
DROP VIEW IF EXISTS migration_core.account_activity_summary;

DROP TABLE IF EXISTS migration_core.audit_events;
DROP TABLE IF EXISTS migration_core.payment_transactions;
DROP TABLE IF EXISTS migration_core.shipment_items;
DROP TABLE IF EXISTS migration_core.shipments;
DROP TABLE IF EXISTS migration_core.order_items;
DROP TABLE IF EXISTS migration_core.orders;
DROP TABLE IF EXISTS migration_core.product_categories;
DROP TABLE IF EXISTS migration_core.products;
DROP TABLE IF EXISTS migration_core.customers;
DROP TABLE IF EXISTS migration_core.accounts;
DROP TABLE IF EXISTS migration_core.organizations;

DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_app;

CREATE SCHEMA IF NOT EXISTS migration_core;

CREATE ROLE migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE migration_core.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    organization_name VARCHAR(240) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_format
        CHECK (organization_code ~ '^[A-Z0-9][A-Z0-9_-]{2,39}$'),
    CONSTRAINT organizations_name_nonempty
        CHECK (length(btrim(organization_name)) >= 2),
    CONSTRAINT organizations_email_nonempty
        CHECK (length(btrim(billing_email)) >= 5)
);

CREATE TABLE migration_core.accounts (
    account_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES migration_core.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    account_code VARCHAR(48) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    account_type VARCHAR(32) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    current_balance NUMERIC(19,4) NOT NULL DEFAULT 0,
    credit_limit NUMERIC(19,4) NOT NULL DEFAULT 0,
    is_suspended BOOLEAN NOT NULL DEFAULT FALSE,
    opened_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at TIMESTAMPTZ,
    UNIQUE (organization_id, account_code),
    CONSTRAINT accounts_type_allowed
        CHECK (account_type IN ('customer', 'vendor', 'internal', 'settlement')),
    CONSTRAINT accounts_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT accounts_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT accounts_closed_after_opened
        CHECK (closed_at IS NULL OR closed_at >= opened_at)
);

CREATE TABLE migration_core.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES migration_core.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    account_id BIGINT NOT NULL
        REFERENCES migration_core.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    external_reference VARCHAR(120) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    customer_status VARCHAR(24) NOT NULL DEFAULT 'active',
    date_of_birth DATE,
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_reference),
    UNIQUE (organization_id, email_address),
    CONSTRAINT customers_status_allowed
        CHECK (customer_status IN ('active', 'inactive', 'blocked', 'prospect')),
    CONSTRAINT customers_email_format
        CHECK (position('@' IN email_address) > 1),
    CONSTRAINT customers_name_length
        CHECK (length(btrim(first_name)) >= 1 AND length(btrim(last_name)) >= 1)
);

CREATE TABLE migration_core.product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES migration_core.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    parent_category_id BIGINT
        REFERENCES migration_core.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    category_code VARCHAR(50) NOT NULL,
    category_name VARCHAR(180) NOT NULL,
    category_path TEXT NOT NULL,
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, category_code),
    CONSTRAINT categories_code_nonempty
        CHECK (length(btrim(category_code)) >= 2),
    CONSTRAINT categories_path_nonempty
        CHECK (length(btrim(category_path)) >= 2)
);

CREATE TABLE migration_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES migration_core.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    category_id BIGINT
        REFERENCES migration_core.product_categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    unit_price NUMERIC(19,4) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    available_quantity NUMERIC(18,4) NOT NULL DEFAULT 0,
    reorder_threshold NUMERIC(18,4) NOT NULL DEFAULT 0,
    product_status VARCHAR(24) NOT NULL DEFAULT 'active',
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, sku),
    CONSTRAINT products_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_quantity_nonnegative
        CHECK (available_quantity >= 0 AND reorder_threshold >= 0),
    CONSTRAINT products_status_allowed
        CHECK (product_status IN ('draft', 'active', 'discontinued', 'archived'))
);

CREATE TABLE migration_core.orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES migration_core.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    customer_id BIGINT NOT NULL
        REFERENCES migration_core.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    order_number VARCHAR(64) NOT NULL,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    order_currency CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, order_number),
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_currency_format
        CHECK (order_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT orders_total_consistent
        CHECK (
            total_amount =
            subtotal_amount - discount_amount + tax_amount + shipping_amount
        ),
    CONSTRAINT orders_fulfilled_after_placed
        CHECK (fulfilled_at IS NULL OR placed_at IS NULL OR fulfilled_at >= placed_at),
    CONSTRAINT orders_cancelled_after_created
        CHECK (cancelled_at IS NULL OR cancelled_at >= created_at)
);

CREATE TABLE migration_core.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL
        REFERENCES migration_core.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    product_id BIGINT NOT NULL
        REFERENCES migration_core.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(19,4) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    line_total NUMERIC(19,4) NOT NULL,
    item_description VARCHAR(240) NOT NULL,
    UNIQUE (order_id, line_number),
    CONSTRAINT order_items_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_total_consistent
        CHECK (
            line_total =
            round((quantity * unit_price) - discount_amount, 4)
        )
);

CREATE TABLE migration_core.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL
        REFERENCES migration_core.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    shipment_number VARCHAR(64) NOT NULL UNIQUE,
    carrier_name VARCHAR(120),
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(24) NOT NULL DEFAULT 'created',
    shipping_address JSONB NOT NULL DEFAULT '{}'::jsonb,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_allowed
        CHECK (shipment_status IN ('created', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_sequence
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE migration_core.shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL
        REFERENCES migration_core.shipments (shipment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    order_item_id BIGINT NOT NULL
        REFERENCES migration_core.order_items (order_item_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    quantity NUMERIC(18,4) NOT NULL,
    UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_items_quantity_positive
        CHECK (quantity > 0)
);

CREATE TABLE migration_core.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES migration_core.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    order_id BIGINT
        REFERENCES migration_core.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    account_id BIGINT NOT NULL
        REFERENCES migration_core.accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    transaction_type VARCHAR(24) NOT NULL,
    transaction_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    amount NUMERIC(19,4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processor_response JSONB NOT NULL DEFAULT '{}'::jsonb,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_type_allowed
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'chargeback')),
    CONSTRAINT payments_status_allowed
        CHECK (transaction_status IN ('pending', 'successful', 'failed', 'reversed')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payments_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE migration_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT
        REFERENCES migration_core.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    actor_name VARCHAR(160) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    event_hash BYTEA,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_actor_nonempty
        CHECK (length(btrim(actor_name)) >= 1),
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(btrim(event_type)) >= 2),
    CONSTRAINT audit_entity_type_nonempty
        CHECK (length(btrim(entity_type)) >= 2)
);

CREATE INDEX IF NOT EXISTS organizations_active_idx
    ON migration_core.organizations (is_active, organization_name);

CREATE INDEX IF NOT EXISTS accounts_organization_status_idx
    ON migration_core.accounts (organization_id, is_suspended, account_type);

CREATE INDEX IF NOT EXISTS customers_organization_status_idx
    ON migration_core.customers (organization_id, customer_status);

CREATE INDEX IF NOT EXISTS products_category_status_idx
    ON migration_core.products (category_id, product_status);

CREATE INDEX IF NOT EXISTS orders_customer_created_idx
    ON migration_core.orders (customer_id, created_at DESC);

CREATE INDEX IF NOT EXISTS orders_status_created_idx
    ON migration_core.orders (order_status, created_at DESC);

CREATE INDEX IF NOT EXISTS order_items_product_idx
    ON migration_core.order_items (product_id);

CREATE INDEX IF NOT EXISTS shipments_order_status_idx
    ON migration_core.shipments (order_id, shipment_status);

CREATE INDEX IF NOT EXISTS payments_account_created_idx
    ON migration_core.payment_transactions (account_id, created_at DESC);

CREATE INDEX IF NOT EXISTS payments_status_processed_idx
    ON migration_core.payment_transactions (transaction_status, processed_at);

CREATE INDEX IF NOT EXISTS audit_events_entity_idx
    ON migration_core.audit_events (entity_type, entity_id, occurred_at DESC);

CREATE INDEX IF NOT EXISTS audit_events_payload_gin_idx
    ON migration_core.audit_events USING GIN (event_payload);

CREATE VIEW migration_core.customer_order_summary AS
SELECT
    c.customer_id,
    c.organization_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0)::NUMERIC(19,4) AS lifetime_order_value,
    MAX(o.created_at) AS last_order_at
FROM migration_core.customers AS c
LEFT JOIN migration_core.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.organization_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW migration_core.account_activity_summary AS
SELECT
    a.account_id,
    a.organization_id,
    a.account_code,
    a.display_name,
    a.current_balance,
    COUNT(p.payment_transaction_id) AS payment_count,
    COALESCE(SUM(
        CASE
            WHEN p.transaction_status = 'successful' THEN p.amount
            ELSE 0
        END
    ), 0)::NUMERIC(19,4) AS successful_payment_amount,
    MAX(p.created_at) AS last_payment_at
FROM migration_core.accounts AS a
LEFT JOIN migration_core.payment_transactions AS p
    ON p.account_id = a.account_id
GROUP BY
    a.account_id,
    a.organization_id,
    a.account_code,
    a.display_name,
    a.current_balance;

REVOKE ALL ON SCHEMA migration_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA migration_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA migration_core FROM PUBLIC;

GRANT USAGE ON SCHEMA migration_core TO migration_app;
GRANT USAGE ON SCHEMA migration_core TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON ALL TABLES IN SCHEMA migration_core
    TO migration_app;

GRANT SELECT
    ON ALL TABLES IN SCHEMA migration_core
    TO migration_readonly;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA migration_core
    TO migration_app;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA migration_core
    TO migration_readonly;

GRANT SELECT
    ON migration_core.customer_order_summary
    TO migration_app;

GRANT SELECT
    ON migration_core.account_activity_summary
    TO migration_app;

GRANT SELECT
    ON migration_core.customer_order_summary
    TO migration_readonly;

GRANT SELECT
    ON migration_core.account_activity_summary
    TO migration_readonly;

GRANT migration_readonly TO migration_app;