DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_user;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER app_writer
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER app_reader
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE application_user
(
    user_id bigserial PRIMARY KEY,
    external_reference uuid NOT NULL UNIQUE,
    username varchar(120) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    preferred_locale varchar(16) NOT NULL DEFAULT 'en-US',
    is_active boolean NOT NULL DEFAULT true,
    metadata json,
    labels text[] NOT NULL DEFAULT ARRAY[]::text[],
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_user_email_format_ck
        CHECK (
            position('@' IN email_address) > 1
            AND length(email_address) BETWEEN 5 AND 320
        ),
    CONSTRAINT application_user_display_name_ck
        CHECK (length(btrim(display_name)) >= 1),
    CONSTRAINT application_user_locale_ck
        CHECK (preferred_locale ~ '^[a-z]{2}(-[A-Z]{2})?$')
);

CREATE TABLE customer
(
    customer_id bigserial PRIMARY KEY,
    customer_reference uuid NOT NULL UNIQUE,
    account_user_id bigint NOT NULL
        REFERENCES application_user(user_id),
    legal_name varchar(240) NOT NULL,
    tax_identifier varchar(80),
    customer_status varchar(24) NOT NULL DEFAULT 'prospect',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    risk_score numeric(6,3),
    tags text[] NOT NULL DEFAULT ARRAY[]::text[],
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_ck
        CHECK (customer_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_credit_limit_ck
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_risk_score_ck
        CHECK (risk_score IS NULL OR risk_score BETWEEN 0 AND 100)
);

CREATE TABLE customer_address
(
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    address_type varchar(16) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_ck
        CHECK (address_type IN ('billing', 'shipping', 'registered')),
    CONSTRAINT customer_address_country_ck
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_primary_ck
        CHECK (is_primary IN (true, false))
);

CREATE TABLE product
(
    product_id bigserial PRIMARY KEY,
    product_code varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(18,4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity numeric(18,4) NOT NULL DEFAULT 0,
    reorder_threshold numeric(18,4) NOT NULL DEFAULT 0,
    is_taxable boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_code_ck
        CHECK (product_code ~ '^[A-Z0-9][A-Z0-9_-]{2,63}$'),
    CONSTRAINT product_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT product_inventory_quantity_ck
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_threshold_ck
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_currency_code_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE payment_transaction
(
    payment_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    transaction_reference uuid NOT NULL UNIQUE,
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    payment_status varchar(24) NOT NULL DEFAULT 'pending',
    provider_name varchar(80) NOT NULL,
    provider_reference varchar(160),
    failure_reason text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_amount_ck
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_ck
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_transaction_status_ck
        CHECK (
            payment_status IN (
                'pending',
                'authorized',
                'captured',
                'failed',
                'refunded'
            )
        )
);

CREATE TABLE invoice
(
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    invoice_number varchar(48) NOT NULL UNIQUE,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_by bigint NOT NULL
        REFERENCES application_user(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_status_ck
        CHECK (
            invoice_status IN (
                'draft',
                'issued',
                'partially_paid',
                'paid',
                'void'
            )
        ),
    CONSTRAINT invoice_due_date_ck
        CHECK (due_date >= issue_date),
    CONSTRAINT invoice_subtotal_ck
        CHECK (subtotal_amount >= 0),
    CONSTRAINT invoice_tax_ck
        CHECK (tax_amount >= 0),
    CONSTRAINT invoice_total_ck
        CHECK (total_amount = subtotal_amount + tax_amount),
    CONSTRAINT invoice_currency_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice_line
(
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL
        REFERENCES invoice(invoice_id),
    product_id bigint NOT NULL
        REFERENCES product(product_id),
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_invoice_number_uq
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_quantity_ck
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_ck
        CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_rate_ck
        CHECK (tax_rate BETWEEN 0 AND 100),
    CONSTRAINT invoice_line_total_ck
        CHECK (line_total >= 0)
);

CREATE TABLE audit_event
(
    audit_event_id bigserial PRIMARY KEY,
    actor_user_id bigint
        REFERENCES application_user(user_id),
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    request_identifier uuid,
    event_payload json NOT NULL DEFAULT '{}',
    source_ip_text varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_ck
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_entity_name_ck
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT audit_event_identifier_ck
        CHECK (length(btrim(entity_identifier)) > 0)
);

CREATE INDEX customer_account_user_idx
    ON customer (account_user_id);

CREATE INDEX customer_status_created_idx
    ON customer (customer_status, created_at DESC);

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type);

CREATE UNIQUE INDEX customer_primary_address_idx
    ON customer_address (customer_id)
    WHERE is_primary = true;

CREATE INDEX product_name_search_idx
    ON product (lower(product_name));

CREATE INDEX payment_customer_status_idx
    ON payment_transaction (customer_id, payment_status, created_at DESC);

CREATE INDEX invoice_customer_date_idx
    ON invoice (customer_id, issue_date DESC);

CREATE INDEX invoice_open_status_idx
    ON invoice (invoice_status, due_date)
    WHERE invoice_status IN ('issued', 'partially_paid');

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, occurred_at DESC);

CREATE INDEX audit_event_actor_time_idx
    ON audit_event (actor_user_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON
    application_user,
    customer,
    customer_address,
    product,
    payment_transaction,
    invoice,
    invoice_line,
    audit_event
TO app_reader;

GRANT SELECT, INSERT, UPDATE ON
    application_user,
    customer,
    customer_address,
    product,
    payment_transaction,
    invoice,
    invoice_line,
    audit_event
TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
TO app_writer;

GRANT ALL PRIVILEGES ON
    application_user,
    customer,
    customer_address,
    product,
    payment_transaction,
    invoice,
    invoice_line,
    audit_event
TO app_owner;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public
TO app_owner;

REVOKE ALL PRIVILEGES ON
    application_user,
    customer,
    customer_address,
    product,
    payment_transaction,
    invoice,
    invoice_line,
    audit_event
FROM PUBLIC;

REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public
FROM PUBLIC;

ALTER TABLE application_user OWNER TO app_owner;
ALTER TABLE customer OWNER TO app_owner;
ALTER TABLE customer_address OWNER TO app_owner;
ALTER TABLE product OWNER TO app_owner;
ALTER TABLE payment_transaction OWNER TO app_owner;
ALTER TABLE invoice OWNER TO app_owner;
ALTER TABLE invoice_line OWNER TO app_owner;
ALTER TABLE audit_event OWNER TO app_owner;