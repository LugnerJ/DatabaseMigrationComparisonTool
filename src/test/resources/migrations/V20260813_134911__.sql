DROP TABLE IF EXISTS migration_audit_event;
DROP TABLE IF EXISTS migration_invoice_line;
DROP TABLE IF EXISTS migration_invoice;
DROP TABLE IF EXISTS migration_payment;
DROP TABLE IF EXISTS migration_subscription;
DROP TABLE IF EXISTS migration_product;
DROP TABLE IF EXISTS migration_customer;
DROP TABLE IF EXISTS migration_organization;
DROP SEQUENCE IF EXISTS migration_audit_event_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_line_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_id_seq;
DROP SEQUENCE IF EXISTS migration_payment_id_seq;
DROP SEQUENCE IF EXISTS migration_subscription_id_seq;
DROP SEQUENCE IF EXISTS migration_product_id_seq;
DROP SEQUENCE IF EXISTS migration_customer_id_seq;
DROP SEQUENCE IF EXISTS migration_organization_id_seq;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_writer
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

CREATE SEQUENCE migration_organization_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_organization (
    organization_id bigint NOT NULL DEFAULT nextval('migration_organization_id_seq'),
    organization_code varchar(64) NOT NULL,
    legal_name varchar(255) NOT NULL,
    billing_email varchar(320) NOT NULL,
    country_code char(2) NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_organization_pk PRIMARY KEY (organization_id),
    CONSTRAINT migration_organization_code_uq UNIQUE (organization_code),
    CONSTRAINT migration_organization_email_uq UNIQUE (billing_email)
);

CREATE SEQUENCE migration_customer_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_customer (
    customer_id bigint NOT NULL DEFAULT nextval('migration_customer_id_seq'),
    organization_id bigint NOT NULL,
    external_reference varchar(128) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    status varchar(24) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT migration_customer_pk PRIMARY KEY (customer_id),
    CONSTRAINT migration_customer_external_uq UNIQUE (organization_id, external_reference),
    CONSTRAINT migration_customer_email_uq UNIQUE (organization_id, email),
    CONSTRAINT migration_customer_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id)
);

CREATE SEQUENCE migration_product_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_product (
    product_id bigint NOT NULL DEFAULT nextval('migration_product_id_seq'),
    organization_id bigint NOT NULL,
    product_code varchar(80) NOT NULL,
    product_name varchar(255) NOT NULL,
    description text,
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    available boolean NOT NULL DEFAULT true,
    metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_product_pk PRIMARY KEY (product_id),
    CONSTRAINT migration_product_code_uq UNIQUE (organization_id, product_code),
    CONSTRAINT migration_product_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id)
);

CREATE SEQUENCE migration_subscription_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_subscription (
    subscription_id bigint NOT NULL DEFAULT nextval('migration_subscription_id_seq'),
    customer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    subscription_code varchar(96) NOT NULL,
    state varchar(24) NOT NULL DEFAULT 'trialing',
    quantity integer NOT NULL DEFAULT 1,
    started_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    trial_ends_at timestamptz,
    current_period_start timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    current_period_end timestamptz NOT NULL,
    canceled_at timestamptz,
    CONSTRAINT migration_subscription_pk PRIMARY KEY (subscription_id),
    CONSTRAINT migration_subscription_code_uq UNIQUE (subscription_code),
    CONSTRAINT migration_subscription_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id),
    CONSTRAINT migration_subscription_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_product (product_id)
);

CREATE SEQUENCE migration_invoice_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_invoice (
    invoice_id bigint NOT NULL DEFAULT nextval('migration_invoice_id_seq'),
    organization_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    subtotal numeric(18,4) NOT NULL DEFAULT 0,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL DEFAULT 0,
    amount_paid numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_pk PRIMARY KEY (invoice_id),
    CONSTRAINT migration_invoice_number_uq UNIQUE (organization_id, invoice_number),
    CONSTRAINT migration_invoice_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id),
    CONSTRAINT migration_invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id)
);

CREATE SEQUENCE migration_invoice_line_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_invoice_line (
    invoice_line_id bigint NOT NULL DEFAULT nextval('migration_invoice_line_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    line_description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    line_discount numeric(18,4) NOT NULL DEFAULT 0,
    line_tax numeric(18,4) NOT NULL DEFAULT 0,
    line_total numeric(18,4) NOT NULL DEFAULT 0,
    CONSTRAINT migration_invoice_line_pk PRIMARY KEY (invoice_line_id),
    CONSTRAINT migration_invoice_line_order_uq UNIQUE (invoice_id, line_number),
    CONSTRAINT migration_invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_invoice (invoice_id),
    CONSTRAINT migration_invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_product (product_id)
);

CREATE SEQUENCE migration_payment_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_payment (
    payment_id bigint NOT NULL DEFAULT nextval('migration_payment_id_seq'),
    invoice_id bigint NOT NULL,
    payment_reference varchar(128) NOT NULL,
    payment_status varchar(24) NOT NULL DEFAULT 'pending',
    payment_method varchar(32) NOT NULL,
    amount numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz,
    provider_message text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_payment_pk PRIMARY KEY (payment_id),
    CONSTRAINT migration_payment_reference_uq UNIQUE (payment_reference),
    CONSTRAINT migration_payment_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_invoice (invoice_id)
);

CREATE SEQUENCE migration_audit_event_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE migration_audit_event (
    audit_event_id bigint NOT NULL DEFAULT nextval('migration_audit_event_id_seq'),
    organization_id bigint,
    customer_id bigint,
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    actor_identifier varchar(160) NOT NULL,
    event_summary text NOT NULL,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_audit_event_pk PRIMARY KEY (audit_event_id),
    CONSTRAINT migration_audit_event_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_organization (organization_id),
    CONSTRAINT migration_audit_event_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customer (customer_id)
);

CREATE INDEX migration_customer_organization_idx
    ON migration_customer (organization_id);

CREATE INDEX migration_customer_status_idx
    ON migration_customer (status, registered_at);

CREATE INDEX migration_product_available_idx
    ON migration_product (organization_id, available);

CREATE INDEX migration_subscription_customer_state_idx
    ON migration_subscription (customer_id, state);

CREATE INDEX migration_subscription_period_idx
    ON migration_subscription (current_period_end, state);

CREATE INDEX migration_invoice_customer_date_idx
    ON migration_invoice (customer_id, issue_date DESC);

CREATE INDEX migration_invoice_status_due_idx
    ON migration_invoice (invoice_status, due_date);

CREATE INDEX migration_invoice_line_product_idx
    ON migration_invoice_line (product_id);

CREATE INDEX migration_payment_invoice_status_idx
    ON migration_payment (invoice_id, payment_status);

CREATE INDEX migration_audit_event_entity_idx
    ON migration_audit_event (entity_type, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO migration_owner;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_readonly;

GRANT ALL PRIVILEGES ON TABLE
    migration_organization,
    migration_customer,
    migration_product,
    migration_subscription,
    migration_invoice,
    migration_invoice_line,
    migration_payment,
    migration_audit_event
TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    migration_organization,
    migration_customer,
    migration_product,
    migration_subscription,
    migration_invoice,
    migration_invoice_line,
    migration_payment,
    migration_audit_event
TO migration_writer;

GRANT SELECT ON TABLE
    migration_organization,
    migration_customer,
    migration_product,
    migration_subscription,
    migration_invoice,
    migration_invoice_line,
    migration_payment,
    migration_audit_event
TO migration_readonly;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE
    migration_organization_id_seq,
    migration_customer_id_seq,
    migration_product_id_seq,
    migration_subscription_id_seq,
    migration_invoice_id_seq,
    migration_invoice_line_id_seq,
    migration_payment_id_seq,
    migration_audit_event_id_seq
TO migration_owner;

GRANT USAGE, SELECT ON SEQUENCE
    migration_organization_id_seq,
    migration_customer_id_seq,
    migration_product_id_seq,
    migration_subscription_id_seq,
    migration_invoice_id_seq,
    migration_invoice_line_id_seq,
    migration_payment_id_seq,
    migration_audit_event_id_seq
TO migration_writer;

REVOKE ALL PRIVILEGES ON TABLE
    migration_audit_event
FROM migration_readonly;

GRANT SELECT (
    audit_event_id,
    organization_id,
    customer_id,
    event_type,
    entity_type,
    entity_identifier,
    actor_identifier,
    event_summary,
    occurred_at
)
ON migration_audit_event
TO migration_readonly;