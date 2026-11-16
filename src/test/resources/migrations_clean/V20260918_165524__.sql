DROP TABLE IF EXISTS app_data.audit_events;
DROP TABLE IF EXISTS app_data.invoice_items;
DROP TABLE IF EXISTS app_data.invoices;
DROP TABLE IF EXISTS app_data.product_tags;
DROP TABLE IF EXISTS app_data.tags;
DROP TABLE IF EXISTS app_data.products;
DROP TABLE IF EXISTS app_data.customers;
DROP TABLE IF EXISTS app_data.addresses;
DROP TABLE IF EXISTS app_data.user_profiles;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_auditor;

CREATE SCHEMA IF NOT EXISTS app_data;

CREATE USER app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_data.user_profiles
(
    user_profile_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    preferred_locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT user_profiles_email_not_blank
        CHECK (length(trim(email_address)) > 0),
    CONSTRAINT user_profiles_display_name_not_blank
        CHECK (length(trim(display_name)) > 0)
);

CREATE TABLE app_data.addresses
(
    address_id BIGSERIAL PRIMARY KEY,
    user_profile_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_user_profile_fk
        FOREIGN KEY (user_profile_id)
        REFERENCES app_data.user_profiles (user_profile_id)
        ON DELETE RESTRICT,
    CONSTRAINT addresses_type_not_blank
        CHECK (length(trim(address_type)) > 0),
    CONSTRAINT addresses_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE app_data.customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    user_profile_id BIGINT NOT NULL UNIQUE,
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_identifier VARCHAR(80),
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at TIMESTAMPTZ,
    CONSTRAINT customers_user_profile_fk
        FOREIGN KEY (user_profile_id)
        REFERENCES app_data.user_profiles (user_profile_id)
        ON DELETE RESTRICT,
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect'))
);

CREATE TABLE app_data.products
(
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0),
    CONSTRAINT products_currency_code_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT products_name_not_blank
        CHECK (length(trim(product_name)) > 0)
);

CREATE TABLE app_data.tags
(
    tag_id BIGSERIAL PRIMARY KEY,
    tag_name VARCHAR(100) NOT NULL UNIQUE,
    tag_description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_name_not_blank
        CHECK (length(trim(tag_name)) > 0)
);

CREATE TABLE app_data.product_tags
(
    product_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by BIGINT,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES app_data.products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES app_data.tags (tag_id)
        ON DELETE RESTRICT,
    CONSTRAINT product_tags_assigned_by_fk
        FOREIGN KEY (assigned_by)
        REFERENCES app_data.user_profiles (user_profile_id)
        ON DELETE RESTRICT
);

CREATE TABLE app_data.invoices
(
    invoice_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    invoice_number VARCHAR(60) NOT NULL UNIQUE,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES app_data.customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_date >= invoice_date),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoices_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoices_total_nonnegative
        CHECK (total_amount >= 0)
);

CREATE TABLE app_data.invoice_items
(
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    item_description VARCHAR(300) NOT NULL,
    quantity NUMERIC(12,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    line_discount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES app_data.invoices (invoice_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES app_data.products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT invoice_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_discount_nonnegative
        CHECK (line_discount >= 0),
    CONSTRAINT invoice_items_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE app_data.audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_user_profile_id BIGINT,
    event_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(150) NOT NULL,
    entity_identifier VARCHAR(150),
    event_payload TEXT,
    source_ip_address INET,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_profile_id)
        REFERENCES app_data.user_profiles (user_profile_id)
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_type_not_blank
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_entity_not_blank
        CHECK (length(trim(entity_name)) > 0)
);

CREATE INDEX user_profiles_active_idx
    ON app_data.user_profiles (is_active, created_at);

CREATE INDEX addresses_user_profile_idx
    ON app_data.addresses (user_profile_id, address_type);

CREATE INDEX customers_status_idx
    ON app_data.customers (customer_status, joined_at);

CREATE INDEX products_inventory_idx
    ON app_data.products (is_discontinued, inventory_quantity);

CREATE INDEX product_tags_tag_idx
    ON app_data.product_tags (tag_id, product_id);

CREATE INDEX invoices_customer_status_idx
    ON app_data.invoices (customer_id, invoice_status, invoice_date);

CREATE INDEX invoices_due_date_idx
    ON app_data.invoices (due_date, invoice_status);

CREATE INDEX invoice_items_product_idx
    ON app_data.invoice_items (product_id, invoice_id);

CREATE INDEX audit_events_entity_idx
    ON app_data.audit_events (entity_name, entity_identifier, occurred_at);

CREATE INDEX audit_events_actor_idx
    ON app_data.audit_events (actor_user_profile_id, occurred_at);

GRANT USAGE ON SCHEMA app_data TO app_admin;
GRANT USAGE ON SCHEMA app_data TO app_writer;
GRANT USAGE ON SCHEMA app_data TO app_reader;
GRANT USAGE ON SCHEMA app_data TO app_auditor;

GRANT ALL PRIVILEGES
    ON ALL TABLES IN SCHEMA app_data
    TO app_admin;

GRANT ALL PRIVILEGES
    ON ALL SEQUENCES IN SCHEMA app_data
    TO app_admin;

GRANT SELECT, INSERT, UPDATE
    ON app_data.user_profiles
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_data.addresses
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_data.customers
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_data.products
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_data.tags
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_data.product_tags
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_data.invoices
    TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_data.invoice_items
    TO app_writer;

GRANT INSERT, SELECT
    ON app_data.audit_events
    TO app_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA app_data
    TO app_writer;

GRANT SELECT
    ON ALL TABLES IN SCHEMA app_data
    TO app_reader;

GRANT SELECT
    ON ALL TABLES IN SCHEMA app_data
    TO app_auditor;

GRANT INSERT
    ON app_data.audit_events
    TO app_auditor;

GRANT USAGE, SELECT
    ON app_data.audit_events_audit_event_id_seq
    TO app_auditor;

REVOKE DELETE
    ON ALL TABLES IN SCHEMA app_data
    FROM app_writer;

REVOKE TRUNCATE
    ON ALL TABLES IN SCHEMA app_data
    FROM app_writer;

REVOKE UPDATE, DELETE, TRUNCATE
    ON ALL TABLES IN SCHEMA app_data
    FROM app_auditor;

REVOKE INSERT, UPDATE, DELETE, TRUNCATE
    ON ALL TABLES IN SCHEMA app_data
    FROM app_reader;