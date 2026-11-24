DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS subscription;
DROP TABLE IF EXISTS product_price;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS account_profile;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS billing_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE billing_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE account_profile (
    account_id bigint PRIMARY KEY,
    external_reference varchar(160) NOT NULL UNIQUE,
    account_name varchar(240) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    industry_code varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    tax_identifier varchar(120),
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_number varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(80),
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_account_fk
        FOREIGN KEY (account_id)
        REFERENCES account_profile (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(32) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(160) NOT NULL,
    region_code varchar(80),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    address_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    product_code varchar(100) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(120),
    product_status varchar(32) NOT NULL DEFAULT 'active',
    fulfillment_type varchar(40) NOT NULL DEFAULT 'standard',
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE product_price (
    price_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    currency_code char(3) NOT NULL,
    unit_amount numeric(18,6) NOT NULL,
    billing_interval varchar(32) NOT NULL,
    effective_from timestamptz NOT NULL,
    effective_until timestamptz,
    price_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT product_price_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE subscription (
    subscription_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    product_id bigint NOT NULL,
    price_id bigint NOT NULL,
    subscription_reference varchar(120) NOT NULL UNIQUE,
    subscription_status varchar(32) NOT NULL DEFAULT 'trialing',
    started_at timestamptz NOT NULL DEFAULT now(),
    trial_ends_at timestamptz,
    current_period_start timestamptz NOT NULL,
    current_period_end timestamptz NOT NULL,
    canceled_at timestamptz,
    cancellation_reason text,
    subscription_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT subscription_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT subscription_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT subscription_price_fk
        FOREIGN KEY (price_id)
        REFERENCES product_price (price_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE payment_transaction (
    transaction_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    subscription_id bigint,
    transaction_reference varchar(160) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    provider_transaction_id varchar(240),
    transaction_type varchar(40) NOT NULL,
    transaction_status varchar(40) NOT NULL DEFAULT 'pending',
    amount numeric(18,6) NOT NULL,
    currency_code char(3) NOT NULL,
    exchange_rate numeric(18,8),
    processed_at timestamptz,
    failure_code varchar(100),
    failure_message text,
    provider_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT payment_account_fk
        FOREIGN KEY (account_id)
        REFERENCES account_profile (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payment_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payment_subscription_fk
        FOREIGN KEY (subscription_id)
        REFERENCES subscription (subscription_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    subscription_id bigint,
    invoice_number varchar(100) NOT NULL UNIQUE,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL,
    due_date date NOT NULL,
    subtotal_amount numeric(18,6) NOT NULL DEFAULT 0,
    discount_amount numeric(18,6) NOT NULL DEFAULT 0,
    tax_amount numeric(18,6) NOT NULL DEFAULT 0,
    total_amount numeric(18,6) NOT NULL DEFAULT 0,
    amount_paid numeric(18,6) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL,
    billing_details jsonb NOT NULL DEFAULT '{}'::jsonb,
    issued_at timestamptz,
    paid_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoice_account_fk
        FOREIGN KEY (account_id)
        REFERENCES account_profile (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_subscription_fk
        FOREIGN KEY (subscription_id)
        REFERENCES subscription (subscription_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    price_id bigint,
    line_description varchar(500) NOT NULL,
    quantity numeric(18,6) NOT NULL DEFAULT 1,
    unit_amount numeric(18,6) NOT NULL,
    discount_amount numeric(18,6) NOT NULL DEFAULT 0,
    tax_amount numeric(18,6) NOT NULL DEFAULT 0,
    line_total numeric(18,6) NOT NULL,
    line_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoice_line_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_line_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT invoice_line_price_fk
        FOREIGN KEY (price_id)
        REFERENCES product_price (price_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE notification_delivery (
    delivery_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    notification_type varchar(80) NOT NULL,
    delivery_channel varchar(40) NOT NULL,
    destination varchar(320) NOT NULL,
    delivery_status varchar(32) NOT NULL DEFAULT 'queued',
    attempt_count integer NOT NULL DEFAULT 0,
    scheduled_at timestamptz NOT NULL DEFAULT now(),
    sent_at timestamptz,
    provider_message_id varchar(240),
    failure_details jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT notification_account_fk
        FOREIGN KEY (account_id)
        REFERENCES account_profile (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT notification_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    account_id bigint,
    actor_customer_id bigint,
    event_name varchar(160) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(200),
    request_identifier varchar(200),
    source_ip_address varchar(64),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT audit_account_fk
        FOREIGN KEY (account_id)
        REFERENCES account_profile (account_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_customer_fk
        FOREIGN KEY (actor_customer_id)
        REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE INDEX customer_account_status_idx
    ON customer (account_id, customer_status);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email_address));

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX product_status_category_idx
    ON product (product_status, product_category);

CREATE INDEX product_price_product_effective_idx
    ON product_price (product_id, effective_from, effective_until);

CREATE INDEX subscription_customer_status_idx
    ON subscription (customer_id, subscription_status);

CREATE INDEX subscription_period_idx
    ON subscription (current_period_start, current_period_end);

CREATE INDEX payment_customer_created_idx
    ON payment_transaction (customer_id, created_at DESC);

CREATE INDEX payment_status_processed_idx
    ON payment_transaction (transaction_status, processed_at);

CREATE INDEX invoice_account_status_due_idx
    ON invoice (account_id, invoice_status, due_date);

CREATE INDEX invoice_customer_issue_idx
    ON invoice (customer_id, issue_date DESC);

CREATE INDEX invoice_line_invoice_idx
    ON invoice_line (invoice_id);

CREATE INDEX notification_queue_idx
    ON notification_delivery (delivery_status, scheduled_at);

CREATE INDEX audit_account_occurred_idx
    ON audit_event (account_id, occurred_at DESC);

CREATE INDEX audit_entity_lookup_idx
    ON audit_event (entity_type, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO billing_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

GRANT SELECT, INSERT, UPDATE, DELETE
ON account_profile, customer, customer_address, product, product_price,
   subscription, payment_transaction, invoice, invoice_line,
   notification_delivery, audit_event
TO billing_writer;

GRANT SELECT
ON account_profile, customer, customer_address, product, product_price,
   subscription, payment_transaction, invoice, invoice_line,
   notification_delivery, audit_event
TO reporting_reader;

GRANT ALL PRIVILEGES
ON account_profile, customer, customer_address, product, product_price,
   subscription, payment_transaction, invoice, invoice_line,
   notification_delivery, audit_event
TO migration_owner;

REVOKE INSERT, UPDATE, DELETE
ON account_profile, customer, customer_address, product, product_price,
   subscription, payment_transaction, invoice, invoice_line,
   notification_delivery, audit_event
FROM reporting_reader;

REVOKE TRUNCATE, REFERENCES, TRIGGER
ON account_profile, customer, customer_address, product, product_price,
   subscription, payment_transaction, invoice, invoice_line,
   notification_delivery, audit_event
FROM billing_writer;