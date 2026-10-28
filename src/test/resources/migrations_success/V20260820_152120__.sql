DROP TABLE IF EXISTS analytics_event_tag;
DROP TABLE IF EXISTS analytics_event;
DROP TABLE IF EXISTS billing_invoice_line;
DROP TABLE IF EXISTS billing_invoice;
DROP TABLE IF EXISTS catalog_product_tag;
DROP TABLE IF EXISTS catalog_product;
DROP TABLE IF EXISTS catalog_tag;
DROP TABLE IF EXISTS crm_customer_address;
DROP TABLE IF EXISTS crm_customer;
DROP TABLE IF EXISTS crm_address;
DROP TABLE IF EXISTS security_api_key;
DROP TABLE IF EXISTS security_role_permission;
DROP TABLE IF EXISTS security_permission;
DROP TABLE IF EXISTS security_application_role;
DROP TABLE IF EXISTS security_application_user;
DROP SCHEMA IF EXISTS analytics;
DROP SCHEMA IF EXISTS billing;
DROP SCHEMA IF EXISTS catalog;
DROP SCHEMA IF EXISTS crm;
DROP SCHEMA IF EXISTS security;
DROP ROLE IF EXISTS migration_reporting;
DROP ROLE IF EXISTS migration_application;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_application
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE SCHEMA security;
CREATE SCHEMA crm;
CREATE SCHEMA catalog;
CREATE SCHEMA billing;
CREATE SCHEMA analytics;

CREATE TABLE security.application_user (
    user_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    external_identifier text NOT NULL UNIQUE,
    email_address text NOT NULL UNIQUE,
    display_name text NOT NULL,
    password_digest text NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamptz,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE security.application_role (
    role_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    role_name text NOT NULL UNIQUE,
    description text NOT NULL DEFAULT '',
    is_system_role boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE security.permission (
    permission_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    permission_key text NOT NULL UNIQUE,
    resource_name text NOT NULL,
    action_name text NOT NULL,
    description text NOT NULL DEFAULT '',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (resource_name, action_name)
);

CREATE TABLE security.role_permission (
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL,
    granted_by_user_id bigint,
    granted_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (role_id, permission_id),
    CONSTRAINT role_permission_role_fk
        FOREIGN KEY (role_id)
        REFERENCES security.application_role (role_id),
    CONSTRAINT role_permission_permission_fk
        FOREIGN KEY (permission_id)
        REFERENCES security.permission (permission_id),
    CONSTRAINT role_permission_granted_by_fk
        FOREIGN KEY (granted_by_user_id)
        REFERENCES security.application_user (user_id)
);

CREATE TABLE security.api_key (
    api_key_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id bigint NOT NULL,
    key_identifier text NOT NULL UNIQUE,
    key_digest text NOT NULL UNIQUE,
    label text NOT NULL,
    expires_at timestamptz,
    revoked_at timestamptz,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_key_user_fk
        FOREIGN KEY (user_id)
        REFERENCES security.application_user (user_id)
);

CREATE TABLE crm.address (
    address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    address_line_1 text NOT NULL,
    address_line_2 text,
    city text NOT NULL,
    region_name text,
    postal_code text NOT NULL,
    country_code char(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE crm.customer (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_number text NOT NULL UNIQUE,
    legal_name text NOT NULL,
    trading_name text,
    primary_email text NOT NULL,
    primary_phone text,
    default_address_id bigint,
    customer_status text NOT NULL DEFAULT 'active',
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_default_address_fk
        FOREIGN KEY (default_address_id)
        REFERENCES crm.address (address_id)
);

CREATE TABLE crm.customer_address (
    customer_id bigint NOT NULL,
    address_id bigint NOT NULL,
    address_type text NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (customer_id, address_id, address_type),
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES crm.customer (customer_id),
    CONSTRAINT customer_address_address_fk
        FOREIGN KEY (address_id)
        REFERENCES crm.address (address_id)
);

CREATE TABLE catalog.tag (
    tag_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tag_name text NOT NULL UNIQUE,
    normalized_name text NOT NULL UNIQUE,
    description text NOT NULL DEFAULT '',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE catalog.product (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    description text NOT NULL DEFAULT '',
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    is_active boolean NOT NULL DEFAULT true,
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0,
    product_attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE catalog.product_tag (
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id),
    CONSTRAINT product_tag_product_fk
        FOREIGN KEY (product_id)
        REFERENCES catalog.product (product_id),
    CONSTRAINT product_tag_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES catalog.tag (tag_id)
);

CREATE TABLE billing.invoice (
    invoice_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_number text NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    invoice_status text NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    subtotal numeric(18,4) NOT NULL DEFAULT 0,
    tax_total numeric(18,4) NOT NULL DEFAULT 0,
    grand_total numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    billing_snapshot jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES crm.customer (customer_id)
);

CREATE TABLE billing.invoice_line (
    invoice_line_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description text NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL,
    line_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES billing.invoice (invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES catalog.product (product_id),
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE analytics.event (
    event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_identifier uuid NOT NULL UNIQUE,
    user_id bigint,
    customer_id bigint,
    event_name text NOT NULL,
    event_source text NOT NULL,
    occurred_at timestamptz NOT NULL,
    received_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT event_user_fk
        FOREIGN KEY (user_id)
        REFERENCES security.application_user (user_id),
    CONSTRAINT event_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES crm.customer (customer_id)
);

CREATE TABLE analytics.event_tag (
    event_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    tagged_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (event_id, tag_id),
    CONSTRAINT event_tag_event_fk
        FOREIGN KEY (event_id)
        REFERENCES analytics.event (event_id),
    CONSTRAINT event_tag_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES catalog.tag (tag_id)
);

CREATE INDEX application_user_active_idx
    ON security.application_user (is_active, created_at);

CREATE INDEX api_key_user_active_idx
    ON security.api_key (user_id, revoked_at, expires_at);

CREATE INDEX customer_status_created_idx
    ON crm.customer (customer_status, created_at);

CREATE INDEX product_active_name_idx
    ON catalog.product (is_active, product_name);

CREATE INDEX invoice_customer_status_idx
    ON billing.invoice (customer_id, invoice_status, created_at);

CREATE INDEX invoice_line_product_idx
    ON billing.invoice_line (product_id);

CREATE INDEX event_name_occurred_idx
    ON analytics.event (event_name, occurred_at);

CREATE INDEX event_customer_occurred_idx
    ON analytics.event (customer_id, occurred_at);

GRANT USAGE ON SCHEMA security TO migration_application;
GRANT USAGE ON SCHEMA crm TO migration_application;
GRANT USAGE ON SCHEMA catalog TO migration_application;
GRANT USAGE ON SCHEMA billing TO migration_application;
GRANT USAGE ON SCHEMA analytics TO migration_application;

GRANT SELECT, INSERT, UPDATE ON security.application_user TO migration_application;
GRANT SELECT ON security.application_role TO migration_application;
GRANT SELECT ON security.permission TO migration_application;
GRANT SELECT, INSERT, UPDATE ON security.api_key TO migration_application;
GRANT SELECT, INSERT, UPDATE ON crm.address TO migration_application;
GRANT SELECT, INSERT, UPDATE ON crm.customer TO migration_application;
GRANT SELECT, INSERT, UPDATE ON crm.customer_address TO migration_application;
GRANT SELECT ON catalog.tag TO migration_application;
GRANT SELECT ON catalog.product TO migration_application;
GRANT SELECT ON catalog.product_tag TO migration_application;
GRANT SELECT, INSERT, UPDATE ON billing.invoice TO migration_application;
GRANT SELECT, INSERT, UPDATE ON billing.invoice_line TO migration_application;
GRANT SELECT, INSERT ON analytics.event TO migration_application;
GRANT SELECT, INSERT ON analytics.event_tag TO migration_application;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA security TO migration_application;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA crm TO migration_application;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA catalog TO migration_application;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA billing TO migration_application;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA analytics TO migration_application;

GRANT USAGE ON SCHEMA crm TO migration_reporting;
GRANT USAGE ON SCHEMA catalog TO migration_reporting;
GRANT USAGE ON SCHEMA billing TO migration_reporting;
GRANT USAGE ON SCHEMA analytics TO migration_reporting;

GRANT SELECT ON crm.address TO migration_reporting;
GRANT SELECT ON crm.customer TO migration_reporting;
GRANT SELECT ON crm.customer_address TO migration_reporting;
GRANT SELECT ON catalog.tag TO migration_reporting;
GRANT SELECT ON catalog.product TO migration_reporting;
GRANT SELECT ON catalog.product_tag TO migration_reporting;
GRANT SELECT ON billing.invoice TO migration_reporting;
GRANT SELECT ON billing.invoice_line TO migration_reporting;
GRANT SELECT ON analytics.event TO migration_reporting;
GRANT SELECT ON analytics.event_tag TO migration_reporting;

GRANT USAGE ON SCHEMA security TO migration_owner;
GRANT USAGE ON SCHEMA crm TO migration_owner;
GRANT USAGE ON SCHEMA catalog TO migration_owner;
GRANT USAGE ON SCHEMA billing TO migration_owner;
GRANT USAGE ON SCHEMA analytics TO migration_owner;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA security TO migration_owner;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA crm TO migration_owner;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA catalog TO migration_owner;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA billing TO migration_owner;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA analytics TO migration_owner;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA security TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA crm TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA catalog TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA billing TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA analytics TO migration_owner;