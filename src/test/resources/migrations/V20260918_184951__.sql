DROP TABLE IF EXISTS complex_migration.audit_event;
DROP TABLE IF EXISTS complex_migration.notification_delivery;
DROP TABLE IF EXISTS complex_migration.notification;
DROP TABLE IF EXISTS complex_migration.invoice_line;
DROP TABLE IF EXISTS complex_migration.invoice;
DROP TABLE IF EXISTS complex_migration.payment;
DROP TABLE IF EXISTS complex_migration.subscription;
DROP TABLE IF EXISTS complex_migration.product;
DROP TABLE IF EXISTS complex_migration.customer_address;
DROP TABLE IF EXISTS complex_migration.customer;
DROP TABLE IF EXISTS complex_migration.organization;
DROP TABLE IF EXISTS complex_migration.account;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS integration_user;

CREATE SCHEMA IF NOT EXISTS complex_migration;

CREATE ROLE migration_admin;
CREATE ROLE application_writer;
CREATE ROLE application_reader;
CREATE USER reporting_user PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER integration_user PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE complex_migration.account
(
    account_id bigint PRIMARY KEY,
    account_code varchar(64) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_status varchar(32) NOT NULL,
    billing_email varchar(320),
    industry_name varchar(160),
    employee_count integer,
    annual_revenue numeric(18,2),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    preferred_language varchar(16) NOT NULL DEFAULT 'en',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE complex_migration.organization
(
    organization_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    organization_code varchar(64) NOT NULL,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(240),
    registration_number varchar(120),
    country_code varchar(3) NOT NULL,
    organization_status varchar(32) NOT NULL DEFAULT 'active',
    primary_contact_email varchar(320),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_account_fk
        FOREIGN KEY (account_id)
        REFERENCES complex_migration.account (account_id),
    CONSTRAINT organization_account_code_uq
        UNIQUE (account_id, organization_code)
);

CREATE TABLE complex_migration.customer
(
    customer_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_customer_reference varchar(128),
    customer_number varchar(64) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    display_name varchar(240) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(64),
    customer_status varchar(32) NOT NULL DEFAULT 'prospect',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    tax_exempt boolean NOT NULL DEFAULT false,
    registered_on date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES complex_migration.organization (organization_id),
    CONSTRAINT customer_organization_number_uq
        UNIQUE (organization_id, customer_number),
    CONSTRAINT customer_organization_external_uq
        UNIQUE (organization_id, external_customer_reference)
);

CREATE TABLE complex_migration.customer_address
(
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(32) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city_name varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code varchar(3) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES complex_migration.customer (customer_id),
    CONSTRAINT customer_address_type_uq
        UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE complex_migration.product
(
    product_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    product_sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    product_description text,
    product_category varchar(120),
    unit_of_measure varchar(32) NOT NULL DEFAULT 'unit',
    list_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4),
    tax_code varchar(32),
    product_status varchar(32) NOT NULL DEFAULT 'active',
    available_from date,
    available_until date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_account_fk
        FOREIGN KEY (account_id)
        REFERENCES complex_migration.account (account_id),
    CONSTRAINT product_account_sku_uq
        UNIQUE (account_id, product_sku)
);

CREATE TABLE complex_migration.subscription
(
    subscription_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    subscription_number varchar(80) NOT NULL UNIQUE,
    subscription_status varchar(32) NOT NULL DEFAULT 'pending',
    billing_interval varchar(32) NOT NULL DEFAULT 'monthly',
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL,
    start_date date NOT NULL,
    end_date date,
    next_billing_date date,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscription_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES complex_migration.customer (customer_id),
    CONSTRAINT subscription_product_fk
        FOREIGN KEY (product_id)
        REFERENCES complex_migration.product (product_id)
);

CREATE TABLE complex_migration.invoice
(
    invoice_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    invoice_date date NOT NULL,
    due_date date NOT NULL,
    currency_code varchar(3) NOT NULL,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    balance_due numeric(18,2) NOT NULL DEFAULT 0,
    billing_email varchar(320),
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_account_fk
        FOREIGN KEY (account_id)
        REFERENCES complex_migration.account (account_id),
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES complex_migration.customer (customer_id),
    CONSTRAINT invoice_account_number_uq
        UNIQUE (account_id, invoice_number)
);

CREATE TABLE complex_migration.invoice_line
(
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    subscription_id bigint,
    line_sequence integer NOT NULL,
    description text NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    service_period_start date,
    service_period_end date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES complex_migration.invoice (invoice_id),
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES complex_migration.product (product_id),
    CONSTRAINT invoice_line_subscription_fk
        FOREIGN KEY (subscription_id)
        REFERENCES complex_migration.subscription (subscription_id),
    CONSTRAINT invoice_line_invoice_sequence_uq
        UNIQUE (invoice_id, line_sequence)
);

CREATE TABLE complex_migration.payment
(
    payment_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_id bigint,
    payment_reference varchar(120) NOT NULL,
    payment_status varchar(32) NOT NULL DEFAULT 'received',
    payment_method varchar(48) NOT NULL,
    payment_date date NOT NULL,
    settlement_date date,
    currency_code varchar(3) NOT NULL,
    payment_amount numeric(18,2) NOT NULL,
    processing_fee numeric(18,2) NOT NULL DEFAULT 0,
    provider_reference varchar(160),
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_account_fk
        FOREIGN KEY (account_id)
        REFERENCES complex_migration.account (account_id),
    CONSTRAINT payment_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES complex_migration.customer (customer_id),
    CONSTRAINT payment_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES complex_migration.invoice (invoice_id),
    CONSTRAINT payment_account_reference_uq
        UNIQUE (account_id, payment_reference)
);

CREATE TABLE complex_migration.notification
(
    notification_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint,
    notification_type varchar(64) NOT NULL,
    subject_text varchar(300) NOT NULL,
    body_text text NOT NULL,
    delivery_channel varchar(32) NOT NULL,
    priority_level varchar(24) NOT NULL DEFAULT 'normal',
    notification_status varchar(32) NOT NULL DEFAULT 'queued',
    scheduled_at timestamptz,
    sent_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_account_fk
        FOREIGN KEY (account_id)
        REFERENCES complex_migration.account (account_id),
    CONSTRAINT notification_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES complex_migration.customer (customer_id)
);

CREATE TABLE complex_migration.notification_delivery
(
    delivery_id bigint PRIMARY KEY,
    notification_id bigint NOT NULL,
    attempt_number integer NOT NULL,
    provider_name varchar(80) NOT NULL,
    provider_message_id varchar(160),
    delivery_status varchar(32) NOT NULL,
    response_code varchar(32),
    response_message text,
    attempted_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamptz,
    CONSTRAINT notification_delivery_notification_fk
        FOREIGN KEY (notification_id)
        REFERENCES complex_migration.notification (notification_id),
    CONSTRAINT notification_delivery_attempt_uq
        UNIQUE (notification_id, attempt_number)
);

CREATE TABLE complex_migration.audit_event
(
    audit_event_id bigint PRIMARY KEY,
    account_id bigint,
    actor_username varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    event_description text NOT NULL,
    source_application varchar(120),
    source_ip_address varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_account_fk
        FOREIGN KEY (account_id)
        REFERENCES complex_migration.account (account_id)
);

CREATE INDEX account_status_idx
    ON complex_migration.account (account_status, is_active);

CREATE INDEX organization_account_idx
    ON complex_migration.organization (account_id, organization_status);

CREATE INDEX customer_organization_status_idx
    ON complex_migration.customer (organization_id, customer_status);

CREATE INDEX customer_email_idx
    ON complex_migration.customer (email_address);

CREATE INDEX customer_address_customer_primary_idx
    ON complex_migration.customer_address (customer_id, is_primary);

CREATE INDEX product_account_status_idx
    ON complex_migration.product (account_id, product_status);

CREATE INDEX subscription_customer_status_idx
    ON complex_migration.subscription (customer_id, subscription_status);

CREATE INDEX subscription_next_billing_idx
    ON complex_migration.subscription (next_billing_date, subscription_status);

CREATE INDEX invoice_customer_date_idx
    ON complex_migration.invoice (customer_id, invoice_date);

CREATE INDEX invoice_status_due_date_idx
    ON complex_migration.invoice (invoice_status, due_date);

CREATE INDEX invoice_line_product_idx
    ON complex_migration.invoice_line (product_id);

CREATE INDEX payment_invoice_status_idx
    ON complex_migration.payment (invoice_id, payment_status);

CREATE INDEX payment_customer_date_idx
    ON complex_migration.payment (customer_id, payment_date);

CREATE INDEX notification_status_schedule_idx
    ON complex_migration.notification (notification_status, scheduled_at);

CREATE INDEX notification_delivery_status_idx
    ON complex_migration.notification_delivery (delivery_status, attempted_at);

CREATE INDEX audit_event_account_time_idx
    ON complex_migration.audit_event (account_id, occurred_at);

GRANT USAGE ON SCHEMA complex_migration TO migration_admin;
GRANT USAGE ON SCHEMA complex_migration TO application_writer;
GRANT USAGE ON SCHEMA complex_migration TO application_reader;
GRANT USAGE ON SCHEMA complex_migration TO reporting_user;
GRANT USAGE ON SCHEMA complex_migration TO integration_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA complex_migration TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA complex_migration TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA complex_migration TO application_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA complex_migration TO application_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA complex_migration TO reporting_user;
GRANT SELECT, INSERT ON complex_migration.audit_event TO integration_user;
GRANT SELECT, INSERT, UPDATE ON complex_migration.customer TO integration_user;
GRANT SELECT ON complex_migration.account TO integration_user;
GRANT SELECT ON complex_migration.organization TO integration_user;

GRANT application_reader TO application_writer;
GRANT application_reader TO reporting_user;
GRANT application_writer TO integration_user;
GRANT migration_admin TO application_writer;