DROP VIEW IF EXISTS migration_complex.customer_order_summary;
DROP VIEW IF EXISTS migration_complex.customer_account_summary;
DROP TABLE IF EXISTS migration_complex.order_items;
DROP TABLE IF EXISTS migration_complex.orders;
DROP TABLE IF EXISTS migration_complex.products;
DROP TABLE IF EXISTS migration_complex.customers;
DROP TABLE IF EXISTS migration_complex.accounts;
DROP TABLE IF EXISTS migration_complex.audit_events;
DROP TABLE IF EXISTS migration_complex.addresses;
DROP TABLE IF EXISTS migration_complex.departments;
DROP SEQUENCE IF EXISTS migration_complex.order_items_id_seq;
DROP SEQUENCE IF EXISTS migration_complex.orders_id_seq;
DROP SEQUENCE IF EXISTS migration_complex.products_id_seq;
DROP SEQUENCE IF EXISTS migration_complex.customers_id_seq;
DROP SEQUENCE IF EXISTS migration_complex.accounts_id_seq;
DROP SEQUENCE IF EXISTS migration_complex.audit_events_id_seq;
DROP SEQUENCE IF EXISTS migration_complex.addresses_id_seq;
DROP SEQUENCE IF EXISTS migration_complex.departments_id_seq;
DROP SCHEMA IF EXISTS migration_complex;
DROP ROLE IF EXISTS migration_reporting;
DROP ROLE IF EXISTS migration_app_rw;
DROP ROLE IF EXISTS migration_app_ro;
DROP ROLE IF EXISTS migration_service;

CREATE ROLE migration_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE migration_app_ro
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_app_rw
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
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

CREATE SCHEMA migration_complex;

CREATE SEQUENCE migration_complex.departments_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_complex.departments (
    department_id bigint NOT NULL DEFAULT nextval('migration_complex.departments_id_seq'),
    department_code varchar(32) NOT NULL,
    department_name varchar(160) NOT NULL,
    manager_name varchar(200),
    budget numeric(14,2) NOT NULL DEFAULT 0.00,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_pkey PRIMARY KEY (department_id),
    CONSTRAINT departments_code_key UNIQUE (department_code),
    CONSTRAINT departments_budget_positive CHECK (budget >= 0)
);

CREATE SEQUENCE migration_complex.accounts_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 50;

CREATE TABLE migration_complex.accounts (
    account_id bigint NOT NULL DEFAULT nextval('migration_complex.accounts_id_seq'),
    account_number varchar(40) NOT NULL,
    account_name varchar(200) NOT NULL,
    account_type varchar(30) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    current_balance numeric(18,2) NOT NULL DEFAULT 0.00,
    opened_at date NOT NULL DEFAULT CURRENT_DATE,
    closed_at date,
    status varchar(20) NOT NULL DEFAULT 'open',
    CONSTRAINT accounts_pkey PRIMARY KEY (account_id),
    CONSTRAINT accounts_number_key UNIQUE (account_number),
    CONSTRAINT accounts_status_valid CHECK (status IN ('open', 'suspended', 'closed')),
    CONSTRAINT accounts_balance_valid CHECK (current_balance >= -1000000000.00),
    CONSTRAINT accounts_dates_valid CHECK (closed_at IS NULL OR closed_at >= opened_at)
);

CREATE SEQUENCE migration_complex.customers_id_seq
    AS bigint
    START WITH 10000
    INCREMENT BY 1
    MINVALUE 10000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE migration_complex.customers (
    customer_id bigint NOT NULL DEFAULT nextval('migration_complex.customers_id_seq'),
    account_id bigint NOT NULL,
    department_id bigint,
    external_reference varchar(80) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    birth_date date,
    loyalty_points integer NOT NULL DEFAULT 0,
    preferred_language varchar(10) NOT NULL DEFAULT 'en',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_key UNIQUE (email_address),
    CONSTRAINT customers_account_fkey FOREIGN KEY (account_id)
        REFERENCES migration_complex.accounts (account_id),
    CONSTRAINT customers_department_fkey FOREIGN KEY (department_id)
        REFERENCES migration_complex.departments (department_id),
    CONSTRAINT customers_loyalty_points_valid CHECK (loyalty_points >= 0)
);

CREATE SEQUENCE migration_complex.products_id_seq
    AS bigint
    START WITH 50000
    INCREMENT BY 1
    MINVALUE 50000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE migration_complex.products (
    product_id bigint NOT NULL DEFAULT nextval('migration_complex.products_id_seq'),
    department_id bigint NOT NULL,
    product_sku varchar(64) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(16,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (product_sku),
    CONSTRAINT products_department_fkey FOREIGN KEY (department_id)
        REFERENCES migration_complex.departments (department_id),
    CONSTRAINT products_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_tax_valid CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_inventory_valid CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_valid CHECK (reorder_level >= 0)
);

CREATE SEQUENCE migration_complex.orders_id_seq
    AS bigint
    START WITH 90000
    INCREMENT BY 1
    MINVALUE 90000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE migration_complex.orders (
    order_id bigint NOT NULL DEFAULT nextval('migration_complex.orders_id_seq'),
    customer_id bigint NOT NULL,
    account_id bigint NOT NULL,
    order_reference varchar(80) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    order_channel varchar(30) NOT NULL DEFAULT 'online',
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(18,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(18,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    notes text,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_reference_key UNIQUE (order_reference),
    CONSTRAINT orders_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES migration_complex.customers (customer_id),
    CONSTRAINT orders_account_fkey FOREIGN KEY (account_id)
        REFERENCES migration_complex.accounts (account_id),
    CONSTRAINT orders_status_valid CHECK (order_status IN ('pending', 'confirmed', 'fulfilled', 'cancelled', 'refunded')),
    CONSTRAINT orders_channel_valid CHECK (order_channel IN ('online', 'branch', 'phone', 'partner')),
    CONSTRAINT orders_amounts_valid CHECK (subtotal >= 0 AND tax_total >= 0 AND discount_total >= 0 AND grand_total >= 0),
    CONSTRAINT orders_fulfillment_valid CHECK (fulfilled_at IS NULL OR fulfilled_at >= placed_at)
);

CREATE SEQUENCE migration_complex.order_items_id_seq
    AS bigint
    START WITH 150000
    INCREMENT BY 1
    MINVALUE 150000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE migration_complex.order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('migration_complex.order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(16,2) NOT NULL,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_items_order_fkey FOREIGN KEY (order_id)
        REFERENCES migration_complex.orders (order_id),
    CONSTRAINT order_items_product_fkey FOREIGN KEY (product_id)
        REFERENCES migration_complex.products (product_id),
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_items_amounts_valid CHECK (tax_amount >= 0 AND discount_amount >= 0 AND line_total >= 0)
);

CREATE SEQUENCE migration_complex.addresses_id_seq
    AS bigint
    START WITH 200000
    INCREMENT BY 1
    MINVALUE 200000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE migration_complex.addresses (
    address_id bigint NOT NULL DEFAULT nextval('migration_complex.addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT addresses_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES migration_complex.customers (customer_id),
    CONSTRAINT addresses_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_valid CHECK (length(country_code) = 2)
);

CREATE SEQUENCE migration_complex.audit_events_id_seq
    AS bigint
    START WITH 300000
    INCREMENT BY 1
    MINVALUE 300000
    NO MAXVALUE
    CACHE 100;

CREATE TABLE migration_complex.audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('migration_complex.audit_events_id_seq'),
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    event_type varchar(40) NOT NULL,
    actor_name varchar(200) NOT NULL,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    event_payload json,
    source_system varchar(80) NOT NULL DEFAULT 'migration',
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id)
);

CREATE INDEX customers_account_id_idx
    ON migration_complex.customers (account_id);

CREATE INDEX customers_department_id_idx
    ON migration_complex.customers (department_id);

CREATE INDEX products_department_id_idx
    ON migration_complex.products (department_id);

CREATE INDEX orders_customer_id_idx
    ON migration_complex.orders (customer_id);

CREATE INDEX orders_status_placed_at_idx
    ON migration_complex.orders (order_status, placed_at);

CREATE INDEX order_items_product_id_idx
    ON migration_complex.order_items (product_id);

CREATE INDEX addresses_customer_primary_idx
    ON migration_complex.addresses (customer_id, is_primary);

CREATE INDEX audit_events_entity_idx
    ON migration_complex.audit_events (entity_name, entity_identifier, event_timestamp);

CREATE VIEW migration_complex.customer_account_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    a.account_number,
    a.account_type,
    a.currency_code,
    a.current_balance,
    a.status AS account_status,
    COALESCE(SUM(o.grand_total), 0.00) AS lifetime_order_value,
    COUNT(o.order_id) AS order_count
FROM migration_complex.customers AS c
JOIN migration_complex.accounts AS a
    ON a.account_id = c.account_id
LEFT JOIN migration_complex.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    a.account_number,
    a.account_type,
    a.currency_code,
    a.current_balance,
    a.status;

CREATE VIEW migration_complex.customer_order_summary AS
SELECT
    o.order_id,
    o.order_reference,
    o.order_status,
    o.order_channel,
    o.placed_at,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email_address,
    COUNT(oi.order_item_id) AS line_count,
    COALESCE(SUM(oi.quantity), 0) AS item_count,
    o.subtotal,
    o.tax_total,
    o.discount_total,
    o.grand_total
FROM migration_complex.orders AS o
JOIN migration_complex.customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN migration_complex.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.order_reference,
    o.order_status,
    o.order_channel,
    o.placed_at,
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email_address,
    o.subtotal,
    o.tax_total,
    o.discount_total,
    o.grand_total;

REVOKE ALL ON SCHEMA migration_complex FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA migration_complex FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA migration_complex FROM PUBLIC;

GRANT USAGE ON SCHEMA migration_complex
    TO migration_app_ro,
       migration_app_rw,
       migration_reporting,
       migration_service;

GRANT SELECT ON ALL TABLES IN SCHEMA migration_complex
    TO migration_app_ro,
       migration_reporting;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA migration_complex
    TO migration_app_rw,
       migration_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_complex
    TO migration_app_rw,
       migration_service;

GRANT SELECT ON migration_complex.customer_account_summary
    TO migration_app_ro,
       migration_reporting,
       migration_service;

GRANT SELECT ON migration_complex.customer_order_summary
    TO migration_app_ro,
       migration_reporting,
       migration_service;

GRANT migration_app_ro TO migration_reporting;
GRANT migration_app_ro TO migration_service;

REVOKE INSERT, UPDATE, DELETE
    ON migration_complex.audit_events
    FROM migration_app_rw;

GRANT INSERT, SELECT
    ON migration_complex.audit_events
    TO migration_service;

REVOKE UPDATE, DELETE
    ON migration_complex.customer_account_summary
    FROM migration_app_rw,
         migration_service;

REVOKE UPDATE, DELETE
    ON migration_complex.customer_order_summary
    FROM migration_app_rw,
         migration_service;