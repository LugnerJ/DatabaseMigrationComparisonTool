CREATE SCHEMA IF NOT EXISTS enterprise_migration;

DROP TABLE IF EXISTS enterprise_migration.audit_event;
DROP TABLE IF EXISTS enterprise_migration.invoice_line;
DROP TABLE IF EXISTS enterprise_migration.invoice;
DROP TABLE IF EXISTS enterprise_migration.payment;
DROP TABLE IF EXISTS enterprise_migration.subscription;
DROP TABLE IF EXISTS enterprise_migration.product;
DROP TABLE IF EXISTS enterprise_migration.customer_address;
DROP TABLE IF EXISTS enterprise_migration.customer;
DROP TABLE IF EXISTS enterprise_migration.organization;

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
    NOREPLICATION;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE enterprise_migration.organization (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(160) NOT NULL,
    industry varchar(120),
    country_code char(2) NOT NULL,
    tax_identifier varchar(80),
    active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_migration.customer (
    customer_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES enterprise_migration.organization (organization_id),
    external_reference varchar(100),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(60),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    risk_score numeric(12,4),
    birth_date date,
    notes text,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_reference),
    UNIQUE (organization_id, email)
);

CREATE TABLE enterprise_migration.customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES enterprise_migration.customer (customer_id),
    address_type varchar(30) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_migration.product (
    product_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES enterprise_migration.organization (organization_id),
    product_code varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    product_type varchar(60) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    available_from timestamptz,
    available_until timestamptz,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, product_code)
);

CREATE TABLE enterprise_migration.subscription (
    subscription_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES enterprise_migration.customer (customer_id),
    product_id bigint NOT NULL
        REFERENCES enterprise_migration.product (product_id),
    subscription_reference varchar(120) NOT NULL UNIQUE,
    status varchar(40) NOT NULL,
    billing_interval varchar(30) NOT NULL,
    quantity numeric(18,6) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL,
    starts_at timestamptz NOT NULL,
    ends_at timestamptz,
    trial_ends_at timestamptz,
    auto_renew boolean NOT NULL DEFAULT true,
    cancellation_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_migration.invoice (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES enterprise_migration.organization (organization_id),
    customer_id bigint NOT NULL
        REFERENCES enterprise_migration.customer (customer_id),
    subscription_id bigint
        REFERENCES enterprise_migration.subscription (subscription_id),
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(40) NOT NULL,
    issue_date date NOT NULL,
    due_date date NOT NULL,
    subtotal numeric(18,4) NOT NULL,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL,
    amount_paid numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL,
    billing_email varchar(320),
    billing_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_migration.invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL
        REFERENCES enterprise_migration.invoice (invoice_id),
    product_id bigint
        REFERENCES enterprise_migration.product (product_id),
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,6) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,4) NOT NULL,
    line_tax numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE enterprise_migration.payment (
    payment_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL
        REFERENCES enterprise_migration.organization (organization_id),
    customer_id bigint NOT NULL
        REFERENCES enterprise_migration.customer (customer_id),
    invoice_id bigint
        REFERENCES enterprise_migration.invoice (invoice_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_status varchar(40) NOT NULL,
    payment_method varchar(40) NOT NULL,
    provider_name varchar(100),
    provider_transaction_id varchar(180),
    amount numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    settled_at timestamptz,
    failure_code varchar(80),
    failure_message text,
    provider_payload json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_migration.audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint
        REFERENCES enterprise_migration.organization (organization_id),
    actor_identifier varchar(240) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(180),
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(180),
    source_address varchar(80),
    before_state json,
    after_state json,
    event_message text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX organization_active_idx
    ON enterprise_migration.organization (active, organization_code);

CREATE INDEX customer_organization_name_idx
    ON enterprise_migration.customer
    (organization_id, last_name, first_name);

CREATE INDEX customer_email_idx
    ON enterprise_migration.customer
    (lower(email));

CREATE INDEX customer_address_customer_type_idx
    ON enterprise_migration.customer_address
    (customer_id, address_type, is_primary);

CREATE INDEX product_organization_active_idx
    ON enterprise_migration.product
    (organization_id, active, product_type);

CREATE INDEX subscription_customer_status_idx
    ON enterprise_migration.subscription
    (customer_id, status, starts_at);

CREATE INDEX subscription_product_period_idx
    ON enterprise_migration.subscription
    (product_id, starts_at, ends_at);

CREATE INDEX invoice_customer_status_idx
    ON enterprise_migration.invoice
    (customer_id, invoice_status, due_date);

CREATE INDEX invoice_organization_issue_date_idx
    ON enterprise_migration.invoice
    (organization_id, issue_date, invoice_status);

CREATE INDEX invoice_line_product_idx
    ON enterprise_migration.invoice_line
    (product_id, invoice_id);

CREATE INDEX payment_invoice_status_idx
    ON enterprise_migration.payment
    (invoice_id, payment_status, processed_at);

CREATE INDEX payment_customer_processed_idx
    ON enterprise_migration.payment
    (customer_id, processed_at);

CREATE INDEX audit_event_entity_idx
    ON enterprise_migration.audit_event
    (entity_type, entity_identifier, event_timestamp);

CREATE INDEX audit_event_organization_time_idx
    ON enterprise_migration.audit_event
    (organization_id, event_timestamp);

REVOKE ALL ON SCHEMA enterprise_migration FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA enterprise_migration FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise_migration FROM PUBLIC;

GRANT USAGE ON SCHEMA enterprise_migration
    TO migration_reader, migration_writer, migration_auditor;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise_migration
    TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA enterprise_migration
    TO migration_writer;

GRANT SELECT, INSERT ON enterprise_migration.audit_event
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.organization
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.customer
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.customer_address
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.product
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.subscription
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.invoice
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.invoice_line
    TO migration_auditor;

GRANT SELECT ON enterprise_migration.payment
    TO migration_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_migration
    TO migration_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_migration
    TO migration_auditor;

ALTER DEFAULT PRIVILEGES IN SCHEMA enterprise_migration
    GRANT SELECT ON TABLES TO migration_reader;

ALTER DEFAULT PRIVILEGES IN SCHEMA enterprise_migration
    GRANT SELECT, INSERT, UPDATE ON TABLES TO migration_writer;

ALTER DEFAULT PRIVILEGES IN SCHEMA enterprise_migration
    GRANT USAGE, SELECT ON SEQUENCES TO migration_writer;

ALTER DEFAULT PRIVILEGES IN SCHEMA enterprise_migration
    GRANT SELECT ON TABLES TO migration_auditor;