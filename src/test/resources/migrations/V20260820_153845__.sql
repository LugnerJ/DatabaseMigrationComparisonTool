DROP TABLE IF EXISTS migration_demo.audit_events;
DROP TABLE IF EXISTS migration_demo.invoice_lines;
DROP TABLE IF EXISTS migration_demo.invoices;
DROP TABLE IF EXISTS migration_demo.product_tags;
DROP TABLE IF EXISTS migration_demo.products;
DROP TABLE IF EXISTS migration_demo.orders;
DROP TABLE IF EXISTS migration_demo.customers;
DROP TABLE IF EXISTS migration_demo.account_users;
DROP SEQUENCE IF EXISTS migration_demo.audit_events_id_seq;
DROP SEQUENCE IF EXISTS migration_demo.invoice_lines_id_seq;
DROP SEQUENCE IF EXISTS migration_demo.invoices_id_seq;
DROP SEQUENCE IF EXISTS migration_demo.product_tags_id_seq;
DROP SEQUENCE IF EXISTS migration_demo.products_id_seq;
DROP SEQUENCE IF EXISTS migration_demo.orders_id_seq;
DROP SEQUENCE IF EXISTS migration_demo.customers_id_seq;
DROP SEQUENCE IF EXISTS migration_demo.account_users_id_seq;
DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_admin;
CREATE SCHEMA IF NOT EXISTS migration_demo;
CREATE ROLE migration_reader NOLOGIN;
CREATE ROLE migration_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SEQUENCE migration_demo.account_users_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE migration_demo.customers_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE migration_demo.orders_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE migration_demo.products_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE migration_demo.product_tags_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE migration_demo.invoices_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE migration_demo.invoice_lines_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE SEQUENCE migration_demo.audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;
CREATE TABLE migration_demo.account_users (
    account_user_id bigint NOT NULL DEFAULT nextval('migration_demo.account_users_id_seq'),
    external_reference text NOT NULL,
    email_address text NOT NULL,
    display_name text NOT NULL,
    password_changed_at timestamptz,
    is_active boolean NOT NULL DEFAULT true,
    preferences json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_users_pkey PRIMARY KEY (account_user_id),
    CONSTRAINT account_users_external_reference_key UNIQUE (external_reference),
    CONSTRAINT account_users_email_address_key UNIQUE (email_address),
    CONSTRAINT account_users_email_format_check CHECK (position('@' IN email_address) > 1),
    CONSTRAINT account_users_display_name_length_check CHECK (char_length(display_name) BETWEEN 1 AND 200)
);
CREATE TABLE migration_demo.customers (
    customer_id bigint NOT NULL DEFAULT nextval('migration_demo.customers_id_seq'),
    account_user_id bigint,
    customer_code text NOT NULL,
    legal_name text NOT NULL,
    billing_email text,
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    preferred_currency text NOT NULL DEFAULT 'USD',
    customer_status text NOT NULL DEFAULT 'active',
    metadata json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_customer_code_key UNIQUE (customer_code),
    CONSTRAINT customers_account_user_id_key UNIQUE (account_user_id),
    CONSTRAINT customers_credit_limit_check CHECK (credit_limit >= 0),
    CONSTRAINT customers_currency_check CHECK (char_length(preferred_currency) = 3),
    CONSTRAINT customers_status_check CHECK (customer_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_account_user_fkey FOREIGN KEY (account_user_id)
        REFERENCES migration_demo.account_users (account_user_id)
        ON UPDATE CASCADE
);
CREATE TABLE migration_demo.products (
    product_id bigint NOT NULL DEFAULT nextval('migration_demo.products_id_seq'),
    sku text NOT NULL,
    product_name text NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0.000,
    available_quantity integer NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (sku),
    CONSTRAINT products_unit_price_check CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_check CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_available_quantity_check CHECK (available_quantity >= 0),
    CONSTRAINT products_name_length_check CHECK (char_length(product_name) BETWEEN 1 AND 500)
);
CREATE TABLE migration_demo.product_tags (
    product_tag_id bigint NOT NULL DEFAULT nextval('migration_demo.product_tags_id_seq'),
    product_id bigint NOT NULL,
    tag_name text NOT NULL,
    normalized_tag_name text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_tags_pkey PRIMARY KEY (product_tag_id),
    CONSTRAINT product_tags_product_tag_key UNIQUE (product_id, normalized_tag_name),
    CONSTRAINT product_tags_product_fkey FOREIGN KEY (product_id)
        REFERENCES migration_demo.products (product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT product_tags_name_check CHECK (char_length(trim(tag_name)) > 0)
);
CREATE TABLE migration_demo.orders (
    order_id bigint NOT NULL DEFAULT nextval('migration_demo.orders_id_seq'),
    customer_id bigint NOT NULL,
    order_number text NOT NULL,
    order_status text NOT NULL DEFAULT 'pending',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(14,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(14,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_order_number_key UNIQUE (order_number),
    CONSTRAINT orders_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES migration_demo.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_status_check CHECK (order_status IN ('pending', 'confirmed', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_subtotal_check CHECK (subtotal >= 0),
    CONSTRAINT orders_tax_total_check CHECK (tax_total >= 0),
    CONSTRAINT orders_grand_total_check CHECK (grand_total = round(subtotal + tax_total, 2)),
    CONSTRAINT orders_fulfillment_order_check CHECK (fulfilled_at IS NULL OR placed_at IS NULL OR fulfilled_at >= placed_at)
);
CREATE TABLE migration_demo.invoices (
    invoice_id bigint NOT NULL DEFAULT nextval('migration_demo.invoices_id_seq'),
    order_id bigint NOT NULL,
    invoice_number text NOT NULL,
    invoice_status text NOT NULL DEFAULT 'issued',
    issued_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at timestamptz NOT NULL,
    paid_at timestamptz,
    amount_due numeric(14,2) NOT NULL,
    amount_paid numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code text NOT NULL DEFAULT 'USD',
    CONSTRAINT invoices_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT invoices_order_id_key UNIQUE (order_id),
    CONSTRAINT invoices_invoice_number_key UNIQUE (invoice_number),
    CONSTRAINT invoices_order_fkey FOREIGN KEY (order_id)
        REFERENCES migration_demo.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_status_check CHECK (invoice_status IN ('issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_due_date_check CHECK (due_at >= issued_at),
    CONSTRAINT invoices_amount_due_check CHECK (amount_due >= 0),
    CONSTRAINT invoices_amount_paid_check CHECK (amount_paid >= 0 AND amount_paid <= amount_due),
    CONSTRAINT invoices_paid_state_check CHECK ((invoice_status = 'paid' AND paid_at IS NOT NULL) OR invoice_status <> 'paid'),
    CONSTRAINT invoices_currency_code_check CHECK (char_length(currency_code) = 3)
);
CREATE TABLE migration_demo.invoice_lines (
    invoice_line_id bigint NOT NULL DEFAULT nextval('migration_demo.invoice_lines_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_description text NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT invoice_lines_invoice_fkey FOREIGN KEY (invoice_id)
        REFERENCES migration_demo.invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT invoice_lines_product_fkey FOREIGN KEY (product_id)
        REFERENCES migration_demo.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_lines_quantity_check CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_check CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_total_check CHECK (line_total = round(quantity * unit_price, 2))
);
CREATE TABLE migration_demo.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('migration_demo.audit_events_id_seq'),
    account_user_id bigint,
    entity_name text NOT NULL,
    entity_identifier text NOT NULL,
    event_action text NOT NULL,
    event_payload json NOT NULL DEFAULT '{}'::json,
    request_identifier text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_user_fkey FOREIGN KEY (account_user_id)
        REFERENCES migration_demo.account_users (account_user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_action_check CHECK (event_action IN ('create', 'read', 'update', 'delete', 'login', 'logout')),
    CONSTRAINT audit_events_entity_check CHECK (char_length(trim(entity_name)) > 0),
    CONSTRAINT audit_events_identifier_check CHECK (char_length(trim(entity_identifier)) > 0)
);
CREATE INDEX IF NOT EXISTS customers_status_created_idx
    ON migration_demo.customers (customer_status, created_at DESC);
CREATE INDEX IF NOT EXISTS products_active_name_idx
    ON migration_demo.products (is_discontinued, product_name);
CREATE INDEX IF NOT EXISTS product_tags_normalized_idx
    ON migration_demo.product_tags (normalized_tag_name);
CREATE INDEX IF NOT EXISTS orders_customer_status_idx
    ON migration_demo.orders (customer_id, order_status, created_at DESC);
CREATE INDEX IF NOT EXISTS invoices_due_status_idx
    ON migration_demo.invoices (invoice_status, due_at);
CREATE INDEX IF NOT EXISTS invoice_lines_product_idx
    ON migration_demo.invoice_lines (product_id);
CREATE INDEX IF NOT EXISTS audit_events_entity_time_idx
    ON migration_demo.audit_events (entity_name, entity_identifier, occurred_at DESC);
REVOKE ALL ON SCHEMA migration_demo FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA migration_demo FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA migration_demo FROM PUBLIC;
GRANT USAGE ON SCHEMA migration_demo TO migration_reader;
GRANT USAGE ON SCHEMA migration_demo TO migration_writer;
GRANT USAGE ON SCHEMA migration_demo TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA migration_demo TO migration_reader;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA migration_demo TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA migration_demo TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_demo TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA migration_demo TO migration_admin;
GRANT migration_reader TO migration_writer;
GRANT migration_reader TO migration_admin;
GRANT migration_writer TO migration_admin;
GRANT SELECT ON migration_demo.products TO migration_reader;
GRANT SELECT ON migration_demo.product_tags TO migration_reader;
GRANT SELECT ON migration_demo.orders TO migration_reader;
GRANT SELECT ON migration_demo.invoices TO migration_reader;
GRANT INSERT, UPDATE ON migration_demo.customers TO migration_writer;
GRANT INSERT, UPDATE ON migration_demo.orders TO migration_writer;
GRANT INSERT, UPDATE ON migration_demo.invoice_lines TO migration_writer;
GRANT INSERT ON migration_demo.audit_events TO migration_writer;
REVOKE DELETE ON migration_demo.customers FROM migration_writer;
REVOKE DELETE ON migration_demo.products FROM migration_writer;
REVOKE DELETE ON migration_demo.orders FROM migration_writer;
REVOKE DELETE ON migration_demo.invoices FROM migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.account_users TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.customers TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.products TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.product_tags TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.orders TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.invoices TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.invoice_lines TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON migration_demo.audit_events TO migration_admin;