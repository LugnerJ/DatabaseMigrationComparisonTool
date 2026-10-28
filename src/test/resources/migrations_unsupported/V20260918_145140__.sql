DROP VIEW IF EXISTS audit_event;
DROP VIEW IF EXISTS payment_transaction;
DROP VIEW IF EXISTS order_item;
DROP VIEW IF EXISTS customer_order;
DROP VIEW IF EXISTS product_catalog;
DROP VIEW IF EXISTS customer_account;
DROP VIEW IF EXISTS tenant;
DROP VIEW IF EXISTS application_setting;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS tenant;
DROP TABLE IF EXISTS application_setting;

DROP INDEX IF EXISTS idx_audit_event_tenant_created;
DROP INDEX IF EXISTS idx_payment_transaction_order_status;
DROP INDEX IF EXISTS idx_order_item_product;
DROP INDEX IF EXISTS idx_customer_order_customer_created;
DROP INDEX IF EXISTS idx_product_catalog_tenant_active;
DROP INDEX IF EXISTS idx_customer_account_tenant_email;
DROP INDEX IF EXISTS idx_application_setting_tenant_key;

DROP ROLE IF EXISTS migration_api;
DROP ROLE IF EXISTS migration_reporting;
DROP ROLE IF EXISTS migration_owner;
DROP ROLE IF EXISTS migration_readonly;

CREATE ROLE migration_readonly NOLOGIN;
CREATE ROLE migration_reporting NOLOGIN;
CREATE ROLE migration_owner NOLOGIN;
CREATE ROLE migration_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenant (
    tenant_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_code varchar(64) NOT NULL UNIQUE,
    tenant_name varchar(200) NOT NULL,
    billing_email varchar(320),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenant_code_nonempty CHECK (length(btrim(tenant_code)) > 0),
    CONSTRAINT tenant_name_nonempty CHECK (length(btrim(tenant_name)) > 0)
);

CREATE TABLE application_setting (
    setting_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id) ON DELETE CASCADE,
    setting_key varchar(150) NOT NULL,
    setting_value text,
    value_type varchar(30) NOT NULL DEFAULT 'text',
    is_secret boolean NOT NULL DEFAULT false,
    is_editable boolean NOT NULL DEFAULT true,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_type_valid
        CHECK (value_type IN ('text', 'number', 'boolean', 'date', 'json')),
    CONSTRAINT application_setting_key_nonempty
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_setting_unique_key
        UNIQUE (tenant_id, setting_key)
);

CREATE TABLE customer_account (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id) ON DELETE CASCADE,
    external_reference varchar(120),
    email_address varchar(320) NOT NULL,
    display_name varchar(240) NOT NULL,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    attributes json,
    CONSTRAINT customer_account_status_valid
        CHECK (status IN ('active', 'inactive', 'blocked', 'pending')),
    CONSTRAINT customer_account_email_nonempty
        CHECK (length(btrim(email_address)) > 3),
    CONSTRAINT customer_account_display_name_nonempty
        CHECK (length(btrim(display_name)) > 0),
    CONSTRAINT customer_account_tenant_external_unique
        UNIQUE (tenant_id, external_reference)
);

CREATE TABLE product_catalog (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id) ON DELETE CASCADE,
    product_code varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    tax_rate numeric(7, 4) NOT NULL DEFAULT 0,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_catalog_code_nonempty
        CHECK (length(btrim(product_code)) > 0),
    CONSTRAINT product_catalog_name_nonempty
        CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT product_catalog_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_catalog_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_catalog_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_catalog_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT product_catalog_tenant_code_unique
        UNIQUE (tenant_id, product_code)
);

CREATE TABLE customer_order (
    order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id) ON DELETE CASCADE,
    customer_id bigint NOT NULL REFERENCES customer_account (customer_id) ON DELETE RESTRICT,
    order_number varchar(80) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'draft',
    subtotal_amount numeric(18, 4) NOT NULL DEFAULT 0,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18, 4) NOT NULL DEFAULT 0,
    total_amount numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    shipping_address json,
    billing_address json,
    notes text,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_number_nonempty
        CHECK (length(btrim(order_number)) > 0),
    CONSTRAINT customer_order_status_valid
        CHECK (order_status IN ('draft', 'placed', 'paid', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT customer_order_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT customer_order_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT customer_order_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT customer_order_shipping_nonnegative
        CHECK (shipping_amount >= 0),
    CONSTRAINT customer_order_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT customer_order_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_order_tenant_number_unique
        UNIQUE (tenant_id, order_number)
);

CREATE TABLE order_item (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product_catalog (product_id) ON DELETE RESTRICT,
    line_number integer NOT NULL,
    quantity numeric(18, 4) NOT NULL,
    unit_price numeric(18, 4) NOT NULL,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    line_total numeric(18, 4) NOT NULL,
    item_description text,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT order_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_item_order_line_unique
        UNIQUE (order_id, line_number)
);

CREATE TABLE payment_transaction (
    payment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id) ON DELETE CASCADE,
    order_id bigint NOT NULL REFERENCES customer_order (order_id) ON DELETE RESTRICT,
    provider_name varchar(80) NOT NULL,
    provider_reference varchar(180),
    transaction_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_method varchar(40) NOT NULL,
    amount numeric(18, 4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    failure_code varchar(80),
    failure_message text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_status_valid
        CHECK (transaction_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_transaction_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash', 'other')),
    CONSTRAINT payment_transaction_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_transaction_provider_nonempty
        CHECK (length(btrim(provider_name)) > 0)
);

CREATE TABLE audit_event (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tenant_id bigint REFERENCES tenant (tenant_id) ON DELETE SET NULL,
    actor_identifier varchar(180),
    event_type varchar(100) NOT NULL,
    entity_type varchar(100),
    entity_identifier varchar(180),
    event_message text,
    event_payload json,
    request_identifier varchar(180),
    source_ip_address varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0)
);

CREATE INDEX idx_application_setting_tenant_key
    ON application_setting (tenant_id, setting_key);

CREATE INDEX idx_customer_account_tenant_email
    ON customer_account (tenant_id, lower(email_address));

CREATE INDEX idx_product_catalog_tenant_active
    ON product_catalog (tenant_id, is_active, product_name);

CREATE INDEX idx_customer_order_customer_created
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX idx_order_item_product
    ON order_item (product_id, order_id);

CREATE INDEX idx_payment_transaction_order_status
    ON payment_transaction (order_id, transaction_status, created_at DESC);

CREATE INDEX idx_audit_event_tenant_created
    ON audit_event (tenant_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_reporting;
GRANT USAGE ON SCHEMA public TO migration_owner;
GRANT USAGE ON SCHEMA public TO migration_api;

GRANT SELECT ON tenant TO migration_readonly;
GRANT SELECT ON application_setting TO migration_readonly;
GRANT SELECT ON customer_account TO migration_readonly;
GRANT SELECT ON product_catalog TO migration_readonly;
GRANT SELECT ON customer_order TO migration_readonly;
GRANT SELECT ON order_item TO migration_readonly;
GRANT SELECT ON payment_transaction TO migration_readonly;
GRANT SELECT ON audit_event TO migration_readonly;

GRANT SELECT ON tenant TO migration_reporting;
GRANT SELECT ON customer_account TO migration_reporting;
GRANT SELECT ON product_catalog TO migration_reporting;
GRANT SELECT ON customer_order TO migration_reporting;
GRANT SELECT ON order_item TO migration_reporting;
GRANT SELECT ON payment_transaction TO migration_reporting;
GRANT SELECT ON audit_event TO migration_reporting;

GRANT SELECT, INSERT, UPDATE, DELETE ON tenant TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_setting TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_account TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_catalog TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_order TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transaction TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_event TO migration_owner;

GRANT SELECT, INSERT, UPDATE ON tenant TO migration_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_setting TO migration_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_account TO migration_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_catalog TO migration_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_order TO migration_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO migration_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transaction TO migration_api;
GRANT SELECT, INSERT ON audit_event TO migration_api;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_api;

GRANT migration_readonly TO migration_reporting;
GRANT migration_readonly TO migration_api;

REVOKE UPDATE, INSERT, DELETE ON audit_event FROM migration_readonly;
REVOKE UPDATE, INSERT, DELETE ON audit_event FROM migration_reporting;