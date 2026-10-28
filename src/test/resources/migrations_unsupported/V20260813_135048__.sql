DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS account_activity_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_contacts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS account_events;
DROP TABLE IF EXISTS accounts;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_operator;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_writer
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

CREATE TABLE accounts (
    account_id bigint PRIMARY KEY,
    account_code varchar(64) NOT NULL UNIQUE,
    account_name varchar(200) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    industry varchar(120),
    annual_revenue numeric(18,2),
    employee_count integer,
    established_on date,
    is_verified boolean NOT NULL DEFAULT false,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE account_events (
    event_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    event_type varchar(80) NOT NULL,
    event_source varchar(120) NOT NULL,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_events_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    external_customer_code varchar(100) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0,
    acquisition_channel varchar(100),
    preferences json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE,
    CONSTRAINT customers_account_code_unique
        UNIQUE (account_id, external_customer_code)
);

CREATE TABLE customer_contacts (
    contact_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    contact_type varchar(40) NOT NULL,
    contact_value varchar(320) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    verified_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_contacts_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE CASCADE
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    product_code varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id bigint PRIMARY KEY,
    account_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    payment_status varchar(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    ordered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    CONSTRAINT orders_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_sequence integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    item_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_items_sequence_unique
        UNIQUE (order_id, item_sequence)
);

CREATE INDEX accounts_status_created_idx
    ON accounts (account_status, created_at DESC);

CREATE INDEX accounts_name_search_idx
    ON accounts (lower(account_name));

CREATE INDEX account_events_account_occurred_idx
    ON account_events (account_id, occurred_at DESC);

CREATE INDEX account_events_type_source_idx
    ON account_events (event_type, event_source, occurred_at DESC);

CREATE INDEX customers_account_status_idx
    ON customers (account_id, customer_status);

CREATE INDEX customers_email_lower_idx
    ON customers (lower(email));

CREATE INDEX customers_name_search_idx
    ON customers (lower(last_name), lower(first_name));

CREATE INDEX customer_contacts_customer_primary_idx
    ON customer_contacts (customer_id, is_primary DESC, contact_type);

CREATE INDEX products_category_active_idx
    ON products (product_category, is_active, product_name);

CREATE INDEX products_price_range_idx
    ON products (unit_price, currency_code);

CREATE INDEX orders_account_date_idx
    ON orders (account_id, ordered_at DESC);

CREATE INDEX orders_customer_status_idx
    ON orders (customer_id, order_status, ordered_at DESC);

CREATE INDEX orders_payment_fulfillment_idx
    ON orders (payment_status, fulfillment_status, ordered_at);

CREATE INDEX order_items_product_idx
    ON order_items (product_id, created_at DESC);

CREATE INDEX order_items_order_total_idx
    ON order_items (order_id, line_total DESC);

CREATE VIEW account_activity_summary AS
SELECT
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status,
    COUNT(DISTINCT ae.event_id) AS event_count,
    COUNT(DISTINCT c.customer_id) AS customer_count,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0::numeric) AS gross_order_value,
    MAX(ae.occurred_at) AS latest_event_at,
    MAX(o.ordered_at) AS latest_order_at,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 0::numeric
        ELSE ROUND(
            COALESCE(SUM(o.total_amount), 0::numeric)
            / COUNT(DISTINCT o.order_id)::numeric,
            2
        )
    END AS average_order_value
FROM accounts AS a
LEFT JOIN account_events AS ae
    ON ae.account_id = a.account_id
LEFT JOIN customers AS c
    ON c.account_id = a.account_id
LEFT JOIN orders AS o
    ON o.account_id = a.account_id
GROUP BY
    a.account_id,
    a.account_code,
    a.account_name,
    a.account_status;

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.account_id,
    c.external_customer_code,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.quantity), 0) AS total_units_ordered,
    COALESCE(SUM(o.total_amount), 0::numeric) AS total_order_value,
    COALESCE(AVG(o.total_amount), 0::numeric) AS average_order_value,
    MAX(o.ordered_at) AS latest_order_at,
    MIN(o.ordered_at) AS first_order_at,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'never_ordered'
        WHEN MAX(o.ordered_at) < CURRENT_TIMESTAMP - INTERVAL '365 days' THEN 'inactive'
        WHEN MAX(o.ordered_at) < CURRENT_TIMESTAMP - INTERVAL '90 days' THEN 'dormant'
        ELSE 'active'
    END AS engagement_segment
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.account_id,
    c.external_customer_code,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status;

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO migration_operator;

GRANT SELECT, INSERT, UPDATE ON accounts TO application_writer;
GRANT SELECT, INSERT, UPDATE ON account_events TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer_contacts TO application_writer;
GRANT SELECT, INSERT, UPDATE ON products TO application_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO application_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_writer;

GRANT SELECT ON accounts TO reporting_reader;
GRANT SELECT ON account_events TO reporting_reader;
GRANT SELECT ON customers TO reporting_reader;
GRANT SELECT ON customer_contacts TO reporting_reader;
GRANT SELECT ON products TO reporting_reader;
GRANT SELECT ON orders TO reporting_reader;
GRANT SELECT ON order_items TO reporting_reader;
GRANT SELECT ON account_activity_summary TO reporting_reader;
GRANT SELECT ON customer_order_summary TO reporting_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON accounts TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON account_events TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_contacts TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_operator;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_operator;
GRANT SELECT ON account_activity_summary TO migration_operator;
GRANT SELECT ON customer_order_summary TO migration_operator;

REVOKE DELETE ON accounts FROM application_writer;
REVOKE DELETE ON account_events FROM application_writer;
REVOKE DELETE ON customers FROM application_writer;
REVOKE DELETE ON customer_contacts FROM application_writer;
REVOKE DELETE ON products FROM application_writer;
REVOKE DELETE ON orders FROM application_writer;
REVOKE DELETE ON order_items FROM application_writer;

ALTER TABLE accounts OWNER TO migration_operator;
ALTER TABLE account_events OWNER TO migration_operator;
ALTER TABLE customers OWNER TO migration_operator;
ALTER TABLE customer_contacts OWNER TO migration_operator;
ALTER TABLE products OWNER TO migration_operator;
ALTER TABLE orders OWNER TO migration_operator;
ALTER TABLE order_items OWNER TO migration_operator;

ALTER VIEW account_activity_summary OWNER TO migration_operator;
ALTER VIEW customer_order_summary OWNER TO migration_operator;

GRANT SELECT ON account_activity_summary TO application_writer;
GRANT SELECT ON customer_order_summary TO application_writer;