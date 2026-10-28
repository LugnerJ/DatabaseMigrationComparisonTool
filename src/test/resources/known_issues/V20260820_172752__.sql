DROP VIEW IF EXISTS migration_lab.customer_order_summary;
DROP VIEW IF EXISTS migration_lab.active_product_catalog;
DROP FUNCTION IF EXISTS migration_lab.calculate_order_total(integer);
DROP TABLE IF EXISTS migration_lab.audit_events;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.customers;
DROP TABLE IF EXISTS migration_lab.accounts;
DROP SEQUENCE IF EXISTS migration_lab.accounts_account_id_seq;
DROP ROLE IF EXISTS migration_lab_reader;
DROP ROLE IF EXISTS migration_lab_writer;
DROP ROLE IF EXISTS migration_lab_admin;

CREATE SCHEMA IF NOT EXISTS migration_lab;

CREATE ROLE migration_lab_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE;

CREATE ROLE migration_lab_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE;

CREATE ROLE migration_lab_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE;

CREATE TABLE migration_lab.accounts (
    account_id serial PRIMARY KEY,
    account_code varchar(40) NOT NULL,
    account_name varchar(180) NOT NULL,
    billing_email varchar(320) NOT NULL,
    industry varchar(120),
    account_status varchar(30) NOT NULL DEFAULT 'active',
    annual_revenue numeric(18,2),
    employee_count integer,
    established_on date,
    preferences json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_lab.customers (
    customer_id serial PRIMARY KEY,
    account_id integer NOT NULL,
    external_reference varchar(100) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    loyalty_points integer NOT NULL DEFAULT 0,
    customer_status varchar(30) NOT NULL DEFAULT 'prospect',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz
);

CREATE TABLE migration_lab.products (
    product_id serial PRIMARY KEY,
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 10,
    is_discontinued boolean NOT NULL DEFAULT false,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    retired_at timestamptz
);

CREATE TABLE migration_lab.orders (
    order_id serial PRIMARY KEY,
    account_id integer NOT NULL,
    customer_id integer NOT NULL,
    order_number varchar(60) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_by date,
    shipped_at timestamptz,
    shipping_address text,
    billing_address text,
    subtotal numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0,
    total_amount numeric(16,2) NOT NULL DEFAULT 0,
    notes text
);

CREATE TABLE migration_lab.order_items (
    order_item_id serial PRIMARY KEY,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_percent numeric(6,3) NOT NULL DEFAULT 0,
    extended_amount numeric(16,2) NOT NULL DEFAULT 0,
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_lab.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    account_id integer,
    actor_name varchar(180) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip_address varchar(64),
    request_identifier uuid,
    event_payload json,
    processing_duration interval,
    severity_level varchar(20) NOT NULL DEFAULT 'info'
);

ALTER TABLE migration_lab.customers
    ADD CONSTRAINT customers_accounts_fk
    FOREIGN KEY (account_id)
    REFERENCES migration_lab.accounts (account_id);

ALTER TABLE migration_lab.orders
    ADD CONSTRAINT orders_accounts_fk
    FOREIGN KEY (account_id)
    REFERENCES migration_lab.accounts (account_id);

ALTER TABLE migration_lab.orders
    ADD CONSTRAINT orders_customers_fk
    FOREIGN KEY (customer_id)
    REFERENCES migration_lab.customers (customer_id);

ALTER TABLE migration_lab.order_items
    ADD CONSTRAINT order_items_orders_fk
    FOREIGN KEY (order_id)
    REFERENCES migration_lab.orders (order_id);

ALTER TABLE migration_lab.order_items
    ADD CONSTRAINT order_items_products_fk
    FOREIGN KEY (product_id)
    REFERENCES migration_lab.products (product_id);

ALTER TABLE migration_lab.audit_events
    ADD CONSTRAINT audit_events_accounts_fk
    FOREIGN KEY (account_id)
    REFERENCES migration_lab.accounts (account_id);

ALTER TABLE migration_lab.accounts
    ADD CONSTRAINT accounts_code_unique
    UNIQUE (account_code);

ALTER TABLE migration_lab.customers
    ADD CONSTRAINT customers_external_reference_unique
    UNIQUE (external_reference);

ALTER TABLE migration_lab.products
    ADD CONSTRAINT products_sku_unique
    UNIQUE (sku);

ALTER TABLE migration_lab.orders
    ADD CONSTRAINT orders_number_unique
    UNIQUE (order_number);

ALTER TABLE migration_lab.order_items
    ADD CONSTRAINT order_items_order_line_unique
    UNIQUE (order_id, line_number);

CREATE INDEX accounts_status_idx
    ON migration_lab.accounts (account_status);

CREATE INDEX accounts_industry_idx
    ON migration_lab.accounts (industry);

CREATE INDEX customers_account_idx
    ON migration_lab.customers (account_id);

CREATE INDEX customers_email_idx
    ON migration_lab.customers (lower(email));

CREATE INDEX customers_status_registered_idx
    ON migration_lab.customers (customer_status, registered_at DESC);

CREATE INDEX products_category_price_idx
    ON migration_lab.products (category_name, unit_price);

CREATE INDEX products_available_idx
    ON migration_lab.products (available_quantity, reorder_level)
    WHERE is_discontinued = false;

CREATE INDEX orders_account_date_idx
    ON migration_lab.orders (account_id, ordered_at DESC);

CREATE INDEX orders_customer_status_idx
    ON migration_lab.orders (customer_id, order_status);

CREATE INDEX order_items_product_idx
    ON migration_lab.order_items (product_id);

CREATE INDEX audit_events_account_time_idx
    ON migration_lab.audit_events (account_id, event_timestamp DESC);

CREATE INDEX audit_events_type_time_idx
    ON migration_lab.audit_events (event_type, event_timestamp DESC);

CREATE FUNCTION migration_lab.calculate_order_total(input_order_id integer)
RETURNS numeric(16,2)
LANGUAGE sql
STABLE
AS $function$
    SELECT COALESCE(
        SUM(
            ROUND(
                oi.quantity::numeric
                * oi.unit_price
                * (1 - oi.discount_percent / 100),
                2
            )
        ),
        0
    )::numeric(16,2)
    FROM migration_lab.order_items AS oi
    WHERE oi.order_id = input_order_id
$function$;

CREATE VIEW migration_lab.active_product_catalog AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.product_description,
    p.category_name,
    p.unit_price,
    p.currency_code,
    p.available_quantity,
    p.reorder_level,
    CASE
        WHEN p.available_quantity = 0 THEN 'out_of_stock'
        WHEN p.available_quantity <= p.reorder_level THEN 'reorder'
        ELSE 'available'
    END AS inventory_status,
    p.created_at
FROM migration_lab.products AS p
WHERE p.is_discontinued = false
  AND p.retired_at IS NULL;

CREATE VIEW migration_lab.customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id)::bigint AS order_count,
    COALESCE(SUM(o.total_amount), 0)::numeric(16,2) AS lifetime_value,
    MAX(o.ordered_at) AS most_recent_order_at,
    COUNT(o.order_id) FILTER (
        WHERE o.order_status IN ('pending', 'processing', 'backordered')
    )::bigint AS open_order_count
FROM migration_lab.customers AS c
LEFT JOIN migration_lab.orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

GRANT USAGE ON SCHEMA migration_lab
    TO migration_lab_admin;

GRANT USAGE ON SCHEMA migration_lab
    TO migration_lab_writer;

GRANT USAGE ON SCHEMA migration_lab
    TO migration_lab_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA migration_lab
    TO migration_lab_admin;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA migration_lab
    TO migration_lab_admin;

GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(integer)
    TO migration_lab_admin;

GRANT SELECT, INSERT, UPDATE ON migration_lab.accounts
    TO migration_lab_writer;

GRANT SELECT, INSERT, UPDATE ON migration_lab.customers
    TO migration_lab_writer;

GRANT SELECT, INSERT, UPDATE ON migration_lab.products
    TO migration_lab_writer;

GRANT SELECT, INSERT, UPDATE ON migration_lab.orders
    TO migration_lab_writer;

GRANT SELECT, INSERT, UPDATE ON migration_lab.order_items
    TO migration_lab_writer;

GRANT INSERT, SELECT ON migration_lab.audit_events
    TO migration_lab_writer;

GRANT SELECT ON migration_lab.accounts
    TO migration_lab_reader;

GRANT SELECT ON migration_lab.customers
    TO migration_lab_reader;

GRANT SELECT ON migration_lab.products
    TO migration_lab_reader;

GRANT SELECT ON migration_lab.orders
    TO migration_lab_reader;

GRANT SELECT ON migration_lab.order_items
    TO migration_lab_reader;

GRANT SELECT ON migration_lab.audit_events
    TO migration_lab_reader;

GRANT SELECT ON migration_lab.active_product_catalog
    TO migration_lab_reader;

GRANT SELECT ON migration_lab.customer_order_summary
    TO migration_lab_reader;

GRANT EXECUTE ON FUNCTION migration_lab.calculate_order_total(integer)
    TO migration_lab_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab
    TO migration_lab_writer;

REVOKE DELETE ON ALL TABLES IN SCHEMA migration_lab
    FROM migration_lab_writer;

REVOKE TRUNCATE ON ALL TABLES IN SCHEMA migration_lab
    FROM migration_lab_writer;

REVOKE UPDATE, INSERT, DELETE, TRUNCATE
    ON ALL TABLES IN SCHEMA migration_lab
    FROM migration_lab_reader;

GRANT migration_lab_reader TO migration_lab_writer;

GRANT migration_lab_writer TO migration_lab_admin;