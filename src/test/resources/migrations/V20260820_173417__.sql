DROP TABLE IF EXISTS migration_audit_event;
DROP TABLE IF EXISTS migration_webhook_delivery;
DROP TABLE IF EXISTS migration_invoice_line;
DROP TABLE IF EXISTS migration_payment;
DROP TABLE IF EXISTS migration_invoice;
DROP TABLE IF EXISTS migration_subscription;
DROP TABLE IF EXISTS migration_product;
DROP TABLE IF EXISTS migration_customer;

DROP SEQUENCE IF EXISTS migration_audit_event_id_seq;
DROP SEQUENCE IF EXISTS migration_webhook_delivery_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_line_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_id_seq;
DROP SEQUENCE IF EXISTS migration_payment_id_seq;
DROP SEQUENCE IF EXISTS migration_subscription_id_seq;
DROP SEQUENCE IF EXISTS migration_product_id_seq;
DROP SEQUENCE IF EXISTS migration_customer_id_seq;

DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_operator;

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE SEQUENCE migration_customer_id_seq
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

CREATE SEQUENCE migration_webhook_delivery_id_seq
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

CREATE TABLE migration_customer (
    customer_id bigint NOT NULL DEFAULT nextval('migration_customer_id_seq'),
    external_reference varchar(160) NOT NULL,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    primary_email varchar(320) NOT NULL,
    billing_email varchar(320),
    phone_number varchar(64),
    country_code char(2) NOT NULL,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    account_status varchar(32) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    risk_score numeric(8,4) NOT NULL DEFAULT 0.0000,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_customer_pk PRIMARY KEY (customer_id),
    CONSTRAINT migration_customer_external_reference_uq UNIQUE (external_reference),
    CONSTRAINT migration_customer_email_uq UNIQUE (primary_email)
);

CREATE TABLE migration_product (
    product_id bigint NOT NULL DEFAULT nextval('migration_product_id_seq'),
    product_code varchar(96) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_family varchar(96) NOT NULL,
    billing_interval varchar(32) NOT NULL DEFAULT 'month',
    billing_interval_count integer NOT NULL DEFAULT 1,
    unit_price numeric(18,6) NOT NULL DEFAULT 0.000000,
    tax_category varchar(64) NOT NULL DEFAULT 'standard',
    is_active boolean NOT NULL DEFAULT true,
    launched_at timestamptz,
    retired_at timestamptz,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_product_pk PRIMARY KEY (product_id),
    CONSTRAINT migration_product_code_uq UNIQUE (product_code)
);

CREATE TABLE migration_subscription (
    subscription_id bigint NOT NULL DEFAULT nextval('migration_subscription_id_seq'),
    customer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    subscription_reference varchar(160) NOT NULL,
    subscription_status varchar(32) NOT NULL DEFAULT 'trialing',
    started_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at timestamptz,
    current_period_start timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    current_period_end timestamptz NOT NULL,
    canceled_at timestamptz,
    cancellation_reason varchar(240),
    quantity numeric(18,6) NOT NULL DEFAULT 1.000000,
    unit_price numeric(18,6) NOT NULL DEFAULT 0.000000,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    auto_renew boolean NOT NULL DEFAULT true,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_subscription_pk PRIMARY KEY (subscription_id),
    CONSTRAINT migration_subscription_reference_uq UNIQUE (subscription_reference),
    CONSTRAINT migration_subscription_customer_fk
        FOREIGN KEY (customer_id) REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_subscription_product_fk
        FOREIGN KEY (product_id) REFERENCES migration_product (product_id)
);

CREATE TABLE migration_payment (
    payment_id bigint NOT NULL DEFAULT nextval('migration_payment_id_seq'),
    customer_id bigint NOT NULL,
    subscription_id bigint,
    payment_reference varchar(160) NOT NULL,
    payment_provider varchar(96) NOT NULL,
    provider_transaction_id varchar(240),
    payment_status varchar(32) NOT NULL DEFAULT 'pending',
    amount numeric(18,6) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    payment_method_type varchar(64) NOT NULL,
    payment_method_token varchar(240),
    initiated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    settled_at timestamptz,
    failed_at timestamptz,
    failure_code varchar(96),
    failure_message text,
    provider_response json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_payment_pk PRIMARY KEY (payment_id),
    CONSTRAINT migration_payment_reference_uq UNIQUE (payment_reference),
    CONSTRAINT migration_payment_customer_fk
        FOREIGN KEY (customer_id) REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_payment_subscription_fk
        FOREIGN KEY (subscription_id) REFERENCES migration_subscription (subscription_id)
);

CREATE TABLE migration_invoice (
    invoice_id bigint NOT NULL DEFAULT nextval('migration_invoice_id_seq'),
    customer_id bigint NOT NULL,
    subscription_id bigint,
    invoice_number varchar(96) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL DEFAULT CURRENT_DATE,
    period_start timestamptz,
    period_end timestamptz,
    subtotal numeric(18,6) NOT NULL DEFAULT 0.000000,
    discount_total numeric(18,6) NOT NULL DEFAULT 0.000000,
    tax_total numeric(18,6) NOT NULL DEFAULT 0.000000,
    total_amount numeric(18,6) NOT NULL DEFAULT 0.000000,
    amount_paid numeric(18,6) NOT NULL DEFAULT 0.000000,
    amount_due numeric(18,6) NOT NULL DEFAULT 0.000000,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    invoice_url varchar(1000),
    memo text,
    finalized_at timestamptz,
    paid_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_pk PRIMARY KEY (invoice_id),
    CONSTRAINT migration_invoice_number_uq UNIQUE (invoice_number),
    CONSTRAINT migration_invoice_customer_fk
        FOREIGN KEY (customer_id) REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_invoice_subscription_fk
        FOREIGN KEY (subscription_id) REFERENCES migration_subscription (subscription_id)
);

CREATE TABLE migration_invoice_line (
    invoice_line_id bigint NOT NULL DEFAULT nextval('migration_invoice_line_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    description varchar(500) NOT NULL,
    quantity numeric(18,6) NOT NULL DEFAULT 1.000000,
    unit_price numeric(18,6) NOT NULL DEFAULT 0.000000,
    line_subtotal numeric(18,6) NOT NULL DEFAULT 0.000000,
    discount_amount numeric(18,6) NOT NULL DEFAULT 0.000000,
    tax_amount numeric(18,6) NOT NULL DEFAULT 0.000000,
    line_total numeric(18,6) NOT NULL DEFAULT 0.000000,
    service_period_start timestamptz,
    service_period_end timestamptz,
    line_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_line_pk PRIMARY KEY (invoice_line_id),
    CONSTRAINT migration_invoice_line_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES migration_invoice (invoice_id),
    CONSTRAINT migration_invoice_line_product_fk
        FOREIGN KEY (product_id) REFERENCES migration_product (product_id)
);

CREATE TABLE migration_webhook_delivery (
    webhook_delivery_id bigint NOT NULL DEFAULT nextval('migration_webhook_delivery_id_seq'),
    customer_id bigint,
    event_type varchar(160) NOT NULL,
    endpoint_url varchar(1000) NOT NULL,
    request_identifier varchar(160) NOT NULL,
    delivery_status varchar(32) NOT NULL DEFAULT 'queued',
    attempt_number integer NOT NULL DEFAULT 1,
    max_attempts integer NOT NULL DEFAULT 12,
    next_attempt_at timestamptz,
    delivered_at timestamptz,
    response_status integer,
    response_headers json,
    response_body text,
    request_payload json NOT NULL,
    last_error text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_webhook_delivery_pk PRIMARY KEY (webhook_delivery_id),
    CONSTRAINT migration_webhook_request_uq UNIQUE (request_identifier),
    CONSTRAINT migration_webhook_customer_fk
        FOREIGN KEY (customer_id) REFERENCES migration_customer (customer_id)
);

CREATE TABLE migration_audit_event (
    audit_event_id bigint NOT NULL DEFAULT nextval('migration_audit_event_id_seq'),
    customer_id bigint,
    actor_role varchar(160) NOT NULL,
    event_name varchar(160) NOT NULL,
    entity_type varchar(96) NOT NULL,
    entity_identifier varchar(240) NOT NULL,
    correlation_identifier varchar(240),
    source_ip_text varchar(64),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_audit_event_pk PRIMARY KEY (audit_event_id),
    CONSTRAINT migration_audit_customer_fk
        FOREIGN KEY (customer_id) REFERENCES migration_customer (customer_id)
);

CREATE INDEX migration_customer_status_idx
    ON migration_customer (account_status, created_at);

CREATE INDEX migration_product_family_active_idx
    ON migration_product (product_family, is_active);

CREATE INDEX migration_subscription_customer_status_idx
    ON migration_subscription (customer_id, subscription_status);

CREATE INDEX migration_subscription_period_idx
    ON migration_subscription (current_period_end, subscription_status);

CREATE INDEX migration_payment_customer_created_idx
    ON migration_payment (customer_id, created_at);

CREATE INDEX migration_payment_status_idx
    ON migration_payment (payment_status, initiated_at);

CREATE INDEX migration_invoice_customer_date_idx
    ON migration_invoice (customer_id, issue_date);

CREATE INDEX migration_invoice_status_due_idx
    ON migration_invoice (invoice_status, due_date);

CREATE INDEX migration_invoice_line_invoice_idx
    ON migration_invoice_line (invoice_id);

CREATE INDEX migration_webhook_status_attempt_idx
    ON migration_webhook_delivery (delivery_status, next_attempt_at);

CREATE INDEX migration_audit_customer_time_idx
    ON migration_audit_event (customer_id, occurred_at);

REVOKE ALL PRIVILEGES ON TABLE migration_customer FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_product FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_subscription FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_payment FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_invoice FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_invoice_line FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_webhook_delivery FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE migration_audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_operator;

GRANT SELECT ON TABLE migration_customer TO migration_readonly;
GRANT SELECT ON TABLE migration_product TO migration_readonly;
GRANT SELECT ON TABLE migration_subscription TO migration_readonly;
GRANT SELECT ON TABLE migration_payment TO migration_readonly;
GRANT SELECT ON TABLE migration_invoice TO migration_readonly;
GRANT SELECT ON TABLE migration_invoice_line TO migration_readonly;
GRANT SELECT ON TABLE migration_webhook_delivery TO migration_readonly;
GRANT SELECT ON TABLE migration_audit_event TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE migration_customer TO migration_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_product TO migration_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_subscription TO migration_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_payment TO migration_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_invoice TO migration_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_invoice_line TO migration_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_webhook_delivery TO migration_operator;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_audit_event TO migration_operator;

GRANT USAGE, SELECT ON SEQUENCE migration_customer_id_seq TO migration_operator;
GRANT USAGE, SELECT ON SEQUENCE migration_product_id_seq TO migration_operator;
GRANT USAGE, SELECT ON SEQUENCE migration_subscription_id_seq TO migration_operator;
GRANT USAGE, SELECT ON SEQUENCE migration_payment_id_seq TO migration_operator;
GRANT USAGE, SELECT ON SEQUENCE migration_invoice_id_seq TO migration_operator;
GRANT USAGE, SELECT ON SEQUENCE migration_invoice_line_id_seq TO migration_operator;
GRANT USAGE, SELECT ON SEQUENCE migration_webhook_delivery_id_seq TO migration_operator;
GRANT USAGE, SELECT ON SEQUENCE migration_audit_event_id_seq TO migration_operator;

GRANT SELECT ON SEQUENCE migration_customer_id_seq TO migration_readonly;
GRANT SELECT ON SEQUENCE migration_product_id_seq TO migration_readonly;
GRANT SELECT ON SEQUENCE migration_subscription_id_seq TO migration_readonly;
GRANT SELECT ON SEQUENCE migration_payment_id_seq TO migration_readonly;
GRANT SELECT ON SEQUENCE migration_invoice_id_seq TO migration_readonly;
GRANT SELECT ON SEQUENCE migration_invoice_line_id_seq TO migration_readonly;
GRANT SELECT ON SEQUENCE migration_webhook_delivery_id_seq TO migration_readonly;
GRANT SELECT ON SEQUENCE migration_audit_event_id_seq TO migration_readonly;