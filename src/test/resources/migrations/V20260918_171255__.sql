DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_readonly;

DROP TABLE IF EXISTS migration_audit_events;
DROP TABLE IF EXISTS migration_invoice_items;
DROP TABLE IF EXISTS migration_invoices;
DROP TABLE IF EXISTS migration_product_tags;
DROP TABLE IF EXISTS migration_tags;
DROP TABLE IF EXISTS migration_products;
DROP TABLE IF EXISTS migration_customers;
DROP TABLE IF EXISTS migration_addresses;
DROP TABLE IF EXISTS migration_accounts;

DROP SEQUENCE IF EXISTS migration_audit_events_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_items_id_seq;
DROP SEQUENCE IF EXISTS migration_invoices_id_seq;
DROP SEQUENCE IF EXISTS migration_product_tags_id_seq;
DROP SEQUENCE IF EXISTS migration_tags_id_seq;
DROP SEQUENCE IF EXISTS migration_products_id_seq;
DROP SEQUENCE IF EXISTS migration_customers_id_seq;
DROP SEQUENCE IF EXISTS migration_addresses_id_seq;
DROP SEQUENCE IF EXISTS migration_accounts_id_seq;

CREATE SEQUENCE migration_accounts_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_addresses_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_tags_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_product_tags_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_invoices_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_invoice_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE migration_audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE TABLE migration_accounts
(
    account_id bigint NOT NULL DEFAULT nextval('migration_accounts_id_seq'),
    account_code varchar(40) NOT NULL,
    account_name varchar(160) NOT NULL,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    billing_email varchar(320),
    preferences json,
    is_verified boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_accounts_pkey PRIMARY KEY (account_id),
    CONSTRAINT migration_accounts_code_key UNIQUE (account_code),
    CONSTRAINT migration_accounts_status_check
        CHECK (account_status IN ('active', 'suspended', 'closed'))
);

CREATE TABLE migration_addresses
(
    address_id bigint NOT NULL DEFAULT nextval('migration_addresses_id_seq'),
    account_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(180) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    locality varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT migration_addresses_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts(account_id),
    CONSTRAINT migration_addresses_type_check
        CHECK (address_type IN ('billing', 'shipping', 'office')),
    CONSTRAINT migration_addresses_country_check
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE migration_customers
(
    customer_id bigint NOT NULL DEFAULT nextval('migration_customers_id_seq'),
    account_id bigint NOT NULL,
    external_reference varchar(100),
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT migration_customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT migration_customers_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts(account_id),
    CONSTRAINT migration_customers_email_key
        UNIQUE (account_id, email),
    CONSTRAINT migration_customers_status_check
        CHECK (customer_status IN ('active', 'inactive', 'blocked'))
);

CREATE TABLE migration_products
(
    product_id bigint NOT NULL DEFAULT nextval('migration_products_id_seq'),
    account_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    description text,
    unit_price numeric(18, 4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    product_status varchar(30) NOT NULL DEFAULT 'draft',
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_products_pkey PRIMARY KEY (product_id),
    CONSTRAINT migration_products_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts(account_id),
    CONSTRAINT migration_products_sku_key
        UNIQUE (account_id, sku),
    CONSTRAINT migration_products_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT migration_products_inventory_check
        CHECK (inventory_quantity >= 0),
    CONSTRAINT migration_products_status_check
        CHECK (product_status IN ('draft', 'active', 'archived'))
);

CREATE TABLE migration_tags
(
    tag_id bigint NOT NULL DEFAULT nextval('migration_tags_id_seq'),
    account_id bigint NOT NULL,
    tag_name varchar(80) NOT NULL,
    tag_description varchar(300),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_tags_pkey PRIMARY KEY (tag_id),
    CONSTRAINT migration_tags_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts(account_id),
    CONSTRAINT migration_tags_name_key
        UNIQUE (account_id, tag_name)
);

CREATE TABLE migration_product_tags
(
    product_tag_id bigint NOT NULL DEFAULT nextval('migration_product_tags_id_seq'),
    product_id bigint NOT NULL,
    tag_id bigint NOT NULL,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_product_tags_pkey PRIMARY KEY (product_tag_id),
    CONSTRAINT migration_product_tags_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_products(product_id),
    CONSTRAINT migration_product_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES migration_tags(tag_id),
    CONSTRAINT migration_product_tags_unique_key
        UNIQUE (product_id, tag_id)
);

CREATE TABLE migration_invoices
(
    invoice_id bigint NOT NULL DEFAULT nextval('migration_invoices_id_seq'),
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'pending',
    issued_at timestamptz,
    due_at timestamptz,
    subtotal numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    total_amount numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoices_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT migration_invoices_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts(account_id),
    CONSTRAINT migration_invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_customers(customer_id),
    CONSTRAINT migration_invoices_number_key
        UNIQUE (account_id, invoice_number),
    CONSTRAINT migration_invoices_status_check
        CHECK (invoice_status IN ('pending', 'issued', 'paid', 'void')),
    CONSTRAINT migration_invoices_subtotal_check
        CHECK (subtotal >= 0),
    CONSTRAINT migration_invoices_tax_check
        CHECK (tax_amount >= 0),
    CONSTRAINT migration_invoices_total_check
        CHECK (total_amount >= 0)
);

CREATE TABLE migration_invoice_items
(
    invoice_item_id bigint NOT NULL DEFAULT nextval('migration_invoice_items_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    description varchar(300) NOT NULL,
    quantity numeric(18, 4) NOT NULL,
    unit_price numeric(18, 4) NOT NULL,
    line_total numeric(18, 4) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_items_pkey PRIMARY KEY (invoice_item_id),
    CONSTRAINT migration_invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES migration_invoices(invoice_id),
    CONSTRAINT migration_invoice_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_products(product_id),
    CONSTRAINT migration_invoice_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT migration_invoice_items_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT migration_invoice_items_total_check
        CHECK (line_total >= 0)
);

CREATE TABLE migration_audit_events
(
    audit_event_id bigint NOT NULL DEFAULT nextval('migration_audit_events_id_seq'),
    account_id bigint,
    actor_identifier varchar(200) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(200),
    event_payload json,
    request_identifier varchar(120),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT migration_audit_events_account_fk
        FOREIGN KEY (account_id)
        REFERENCES migration_accounts(account_id)
);

CREATE INDEX migration_addresses_account_idx
    ON migration_addresses (account_id, address_type, is_primary);

CREATE INDEX migration_customers_account_status_idx
    ON migration_customers
    (account_id, customer_status, last_name, first_name);

CREATE INDEX migration_products_account_status_idx
    ON migration_products
    (account_id, product_status, product_name);

CREATE INDEX migration_product_tags_tag_idx
    ON migration_product_tags (tag_id, product_id);

CREATE INDEX migration_invoices_customer_status_idx
    ON migration_invoices
    (customer_id, invoice_status, due_at);

CREATE INDEX migration_invoice_items_invoice_idx
    ON migration_invoice_items (invoice_id, product_id);

CREATE INDEX migration_audit_events_account_time_idx
    ON migration_audit_events
    (account_id, occurred_at DESC);

CREATE INDEX migration_audit_events_entity_idx
    ON migration_audit_events
    (entity_type, entity_identifier, occurred_at DESC);

CREATE USER migration_app
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE migration_writer
    WITH NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE migration_readonly
    WITH NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_accounts,
       migration_addresses,
       migration_customers,
       migration_products,
       migration_tags,
       migration_product_tags,
       migration_invoices,
       migration_invoice_items,
       migration_audit_events
    TO migration_writer;

GRANT SELECT
    ON migration_accounts,
       migration_addresses,
       migration_customers,
       migration_products,
       migration_tags,
       migration_product_tags,
       migration_invoices,
       migration_invoice_items,
       migration_audit_events
    TO migration_readonly;

GRANT USAGE, SELECT
    ON migration_accounts_id_seq,
       migration_addresses_id_seq,
       migration_customers_id_seq,
       migration_products_id_seq,
       migration_tags_id_seq,
       migration_product_tags_id_seq,
       migration_invoices_id_seq,
       migration_invoice_items_id_seq,
       migration_audit_events_id_seq
    TO migration_writer;

GRANT migration_writer TO migration_app;

REVOKE INSERT, UPDATE, DELETE
    ON migration_audit_events
    FROM migration_app;

GRANT SELECT
    ON migration_audit_events
    TO migration_app;

GRANT SELECT
    ON migration_accounts,
       migration_customers,
       migration_products
    TO migration_app;

REVOKE ALL PRIVILEGES
    ON ALL TABLES IN SCHEMA public
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON ALL SEQUENCES IN SCHEMA public
    FROM PUBLIC;

REVOKE ALL PRIVILEGES
    ON ALL FUNCTIONS IN SCHEMA public
    FROM PUBLIC;