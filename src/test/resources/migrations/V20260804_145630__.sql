DROP TABLE IF EXISTS migration_audit_event;
DROP TABLE IF EXISTS migration_invoice_line;
DROP TABLE IF EXISTS migration_invoice;
DROP TABLE IF EXISTS migration_payment;
DROP TABLE IF EXISTS migration_subscription;
DROP TABLE IF EXISTS migration_product;
DROP TABLE IF EXISTS migration_customer_address;
DROP TABLE IF EXISTS migration_customer;
DROP TABLE IF EXISTS migration_organization;
DROP TABLE IF EXISTS migration_account;
DROP SEQUENCE IF EXISTS migration_audit_event_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_line_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_id_seq;
DROP SEQUENCE IF EXISTS migration_payment_id_seq;
DROP SEQUENCE IF EXISTS migration_subscription_id_seq;
DROP SEQUENCE IF EXISTS migration_product_id_seq;
DROP SEQUENCE IF EXISTS migration_customer_address_id_seq;
DROP SEQUENCE IF EXISTS migration_customer_id_seq;
DROP SEQUENCE IF EXISTS migration_organization_id_seq;
DROP SEQUENCE IF EXISTS migration_account_id_seq;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_reporting;

CREATE ROLE migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_readonly
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE SEQUENCE migration_account_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_organization_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_customer_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_customer_address_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_product_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_subscription_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_payment_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_invoice_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_invoice_line_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE migration_audit_event_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_account (
    account_id bigint NOT NULL DEFAULT nextval('migration_account_id_seq'),
    account_code varchar(48) NOT NULL,
    account_name varchar(180) NOT NULL,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    billing_email varchar(320),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata text,
    CONSTRAINT migration_account_pkey PRIMARY KEY (account_id),
    CONSTRAINT migration_account_code_key UNIQUE (account_code),
    CONSTRAINT migration_account_status_check CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT migration_account_name_check CHECK (length(btrim(account_name)) >= 2)
);

CREATE TABLE migration_organization (
    organization_id bigint NOT NULL DEFAULT nextval('migration_organization_id_seq'),
    account_id bigint NOT NULL,
    legal_name varchar(240) NOT NULL,
    registration_number varchar(96),
    industry_code varchar(32),
    employee_count integer,
    established_on date,
    active_from timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    active_until timestamp with time zone,
    CONSTRAINT migration_organization_pkey PRIMARY KEY (organization_id),
    CONSTRAINT migration_organization_account_fk FOREIGN KEY (account_id)
        REFERENCES migration_account(account_id),
    CONSTRAINT migration_organization_registration_key UNIQUE (registration_number),
    CONSTRAINT migration_organization_employee_check CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT migration_organization_period_check CHECK (active_until IS NULL OR active_until > active_from)
);

CREATE TABLE migration_customer (
    customer_id bigint NOT NULL DEFAULT nextval('migration_customer_id_seq'),
    account_id bigint NOT NULL,
    organization_id bigint,
    external_reference varchar(128) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    customer_status varchar(24) NOT NULL DEFAULT 'prospect',
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0,
    preferred_contact_time time without time zone,
    enrolled_on date NOT NULL DEFAULT CURRENT_DATE,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_customer_pkey PRIMARY KEY (customer_id),
    CONSTRAINT migration_customer_account_fk FOREIGN KEY (account_id)
        REFERENCES migration_account(account_id),
    CONSTRAINT migration_customer_organization_fk FOREIGN KEY (organization_id)
        REFERENCES migration_organization(organization_id),
    CONSTRAINT migration_customer_reference_key UNIQUE (account_id, external_reference),
    CONSTRAINT migration_customer_status_check CHECK (customer_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT migration_customer_value_check CHECK (lifetime_value >= 0),
    CONSTRAINT migration_customer_email_check CHECK (position('@' IN email) > 1)
);

CREATE TABLE migration_customer_address (
    address_id bigint NOT NULL DEFAULT nextval('migration_customer_address_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(24) NOT NULL,
    address_line_1 varchar(180) NOT NULL,
    address_line_2 varchar(180),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(24) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    valid_from date NOT NULL DEFAULT CURRENT_DATE,
    valid_until date,
    CONSTRAINT migration_customer_address_pkey PRIMARY KEY (address_id),
    CONSTRAINT migration_customer_address_customer_fk FOREIGN KEY (customer_id)
        REFERENCES migration_customer(customer_id),
    CONSTRAINT migration_customer_address_type_check CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT migration_customer_address_country_check CHECK (country_code = upper(country_code)),
    CONSTRAINT migration_customer_address_period_check CHECK (valid_until IS NULL OR valid_until >= valid_from)
);

CREATE TABLE migration_product (
    product_id bigint NOT NULL DEFAULT nextval('migration_product_id_seq'),
    account_id bigint NOT NULL,
    sku varchar(64) NOT NULL,
    product_name varchar(200) NOT NULL,
    description text,
    product_type varchar(32) NOT NULL DEFAULT 'service',
    unit_price numeric(18,4) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    available_from date NOT NULL DEFAULT CURRENT_DATE,
    available_until date,
    CONSTRAINT migration_product_pkey PRIMARY KEY (product_id),
    CONSTRAINT migration_product_account_fk FOREIGN KEY (account_id)
        REFERENCES migration_account(account_id),
    CONSTRAINT migration_product_sku_key UNIQUE (account_id, sku),
    CONSTRAINT migration_product_type_check CHECK (product_type IN ('service', 'license', 'usage', 'hardware')),
    CONSTRAINT migration_product_price_check CHECK (unit_price >= 0),
    CONSTRAINT migration_product_tax_check CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT migration_product_currency_check CHECK (currency_code = upper(currency_code)),
    CONSTRAINT migration_product_period_check CHECK (available_until IS NULL OR available_until >= available_from)
);

CREATE TABLE migration_subscription (
    subscription_id bigint NOT NULL DEFAULT nextval('migration_subscription_id_seq'),
    customer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    subscription_code varchar(80) NOT NULL,
    subscription_status varchar(24) NOT NULL DEFAULT 'pending',
    started_on date NOT NULL,
    ended_on date,
    billing_interval varchar(24) NOT NULL DEFAULT 'monthly',
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    recurring_amount numeric(18,2) NOT NULL,
    next_billing_on date,
    auto_renew boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_subscription_pkey PRIMARY KEY (subscription_id),
    CONSTRAINT migration_subscription_customer_fk FOREIGN KEY (customer_id)
        REFERENCES migration_customer(customer_id),
    CONSTRAINT migration_subscription_product_fk FOREIGN KEY (product_id)
        REFERENCES migration_product(product_id),
    CONSTRAINT migration_subscription_code_key UNIQUE (subscription_code),
    CONSTRAINT migration_subscription_status_check CHECK (subscription_status IN ('pending', 'active', 'paused', 'cancelled', 'expired')),
    CONSTRAINT migration_subscription_interval_check CHECK (billing_interval IN ('weekly', 'monthly', 'quarterly', 'annual')),
    CONSTRAINT migration_subscription_quantity_check CHECK (quantity > 0),
    CONSTRAINT migration_subscription_amount_check CHECK (recurring_amount >= 0),
    CONSTRAINT migration_subscription_period_check CHECK (ended_on IS NULL OR ended_on >= started_on)
);

CREATE TABLE migration_payment (
    payment_id bigint NOT NULL DEFAULT nextval('migration_payment_id_seq'),
    customer_id bigint NOT NULL,
    subscription_id bigint,
    payment_reference varchar(120) NOT NULL,
    payment_status varchar(24) NOT NULL DEFAULT 'initiated',
    payment_method varchar(32) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    processed_at timestamp with time zone,
    failure_reason text,
    processor_response text,
    CONSTRAINT migration_payment_pkey PRIMARY KEY (payment_id),
    CONSTRAINT migration_payment_customer_fk FOREIGN KEY (customer_id)
        REFERENCES migration_customer(customer_id),
    CONSTRAINT migration_payment_subscription_fk FOREIGN KEY (subscription_id)
        REFERENCES migration_subscription(subscription_id),
    CONSTRAINT migration_payment_reference_key UNIQUE (payment_reference),
    CONSTRAINT migration_payment_status_check CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT migration_payment_method_check CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit')),
    CONSTRAINT migration_payment_amount_check CHECK (amount > 0),
    CONSTRAINT migration_payment_currency_check CHECK (currency_code = upper(currency_code))
);

CREATE TABLE migration_invoice (
    invoice_id bigint NOT NULL DEFAULT nextval('migration_invoice_id_seq'),
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    discount_total numeric(18,2) NOT NULL DEFAULT 0,
    grand_total numeric(18,2) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT migration_invoice_customer_fk FOREIGN KEY (customer_id)
        REFERENCES migration_customer(customer_id),
    CONSTRAINT migration_invoice_number_key UNIQUE (invoice_number),
    CONSTRAINT migration_invoice_status_check CHECK (invoice_status IN ('draft', 'issued', 'paid', 'void', 'overdue')),
    CONSTRAINT migration_invoice_dates_check CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on),
    CONSTRAINT migration_invoice_amounts_check CHECK (subtotal >= 0 AND tax_total >= 0 AND discount_total >= 0 AND grand_total >= 0),
    CONSTRAINT migration_invoice_currency_check CHECK (currency_code = upper(currency_code))
);

CREATE TABLE migration_invoice_line (
    invoice_line_id bigint NOT NULL DEFAULT nextval('migration_invoice_line_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    line_description varchar(400) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT migration_invoice_line_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT migration_invoice_line_invoice_fk FOREIGN KEY (invoice_id)
        REFERENCES migration_invoice(invoice_id),
    CONSTRAINT migration_invoice_line_product_fk FOREIGN KEY (product_id)
        REFERENCES migration_product(product_id),
    CONSTRAINT migration_invoice_line_number_key UNIQUE (invoice_id, line_number),
    CONSTRAINT migration_invoice_line_number_check CHECK (line_number > 0),
    CONSTRAINT migration_invoice_line_quantity_check CHECK (quantity > 0),
    CONSTRAINT migration_invoice_line_price_check CHECK (unit_price >= 0),
    CONSTRAINT migration_invoice_line_tax_check CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT migration_invoice_line_amount_check CHECK (line_subtotal >= 0 AND line_tax >= 0 AND line_total >= 0)
);

CREATE TABLE migration_audit_event (
    audit_event_id bigint NOT NULL DEFAULT nextval('migration_audit_event_id_seq'),
    account_id bigint,
    customer_id bigint,
    event_type varchar(64) NOT NULL,
    event_source varchar(64) NOT NULL,
    event_key varchar(160) NOT NULL,
    event_payload text,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    succeeded boolean NOT NULL DEFAULT true,
    CONSTRAINT migration_audit_event_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT migration_audit_event_account_fk FOREIGN KEY (account_id)
        REFERENCES migration_account(account_id),
    CONSTRAINT migration_audit_event_customer_fk FOREIGN KEY (customer_id)
        REFERENCES migration_customer(customer_id),
    CONSTRAINT migration_audit_event_type_check CHECK (length(btrim(event_type)) >= 3),
    CONSTRAINT migration_audit_event_source_check CHECK (length(btrim(event_source)) >= 3)
);

CREATE INDEX migration_organization_account_idx
    ON migration_organization(account_id);

CREATE INDEX migration_customer_account_status_idx
    ON migration_customer(account_id, customer_status);

CREATE INDEX migration_customer_email_idx
    ON migration_customer(lower(email));

CREATE INDEX migration_customer_address_customer_idx
    ON migration_customer_address(customer_id, address_type);

CREATE INDEX migration_product_account_active_idx
    ON migration_product(account_id, is_active, product_type);

CREATE INDEX migration_subscription_customer_status_idx
    ON migration_subscription(customer_id, subscription_status);

CREATE INDEX migration_subscription_next_billing_idx
    ON migration_subscription(next_billing_on, subscription_status);

CREATE INDEX migration_payment_customer_processed_idx
    ON migration_payment(customer_id, processed_at);

CREATE INDEX migration_payment_status_idx
    ON migration_payment(payment_status, processed_at);

CREATE INDEX migration_invoice_customer_status_idx
    ON migration_invoice(customer_id, invoice_status);

CREATE INDEX migration_invoice_due_idx
    ON migration_invoice(due_on, invoice_status);

CREATE INDEX migration_invoice_line_invoice_idx
    ON migration_invoice_line(invoice_id);

CREATE INDEX migration_audit_event_account_time_idx
    ON migration_audit_event(account_id, occurred_at);

CREATE INDEX migration_audit_event_customer_time_idx
    ON migration_audit_event(customer_id, occurred_at);

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_reporting;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_account TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_organization TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_customer TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_customer_address TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_product TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_subscription TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_payment TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_invoice TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_invoice_line TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_audit_event TO migration_app;

GRANT SELECT ON migration_account TO migration_readonly;
GRANT SELECT ON migration_organization TO migration_readonly;
GRANT SELECT ON migration_customer TO migration_readonly;
GRANT SELECT ON migration_customer_address TO migration_readonly;
GRANT SELECT ON migration_product TO migration_readonly;
GRANT SELECT ON migration_subscription TO migration_readonly;
GRANT SELECT ON migration_payment TO migration_readonly;
GRANT SELECT ON migration_invoice TO migration_readonly;
GRANT SELECT ON migration_invoice_line TO migration_readonly;
GRANT SELECT ON migration_audit_event TO migration_readonly;

GRANT SELECT ON migration_account TO migration_reporting;
GRANT SELECT ON migration_organization TO migration_reporting;
GRANT SELECT ON migration_customer TO migration_reporting;
GRANT SELECT ON migration_product TO migration_reporting;
GRANT SELECT ON migration_subscription TO migration_reporting;
GRANT SELECT ON migration_payment TO migration_reporting;
GRANT SELECT ON migration_invoice TO migration_reporting;
GRANT SELECT ON migration_invoice_line TO migration_reporting;
GRANT SELECT ON migration_audit_event TO migration_reporting;

GRANT USAGE, SELECT ON SEQUENCE migration_account_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_organization_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_customer_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_customer_address_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_product_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_subscription_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_payment_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_invoice_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_invoice_line_id_seq TO migration_app;
GRANT USAGE, SELECT ON SEQUENCE migration_audit_event_id_seq TO migration_app;

GRANT migration_readonly TO migration_reporting;