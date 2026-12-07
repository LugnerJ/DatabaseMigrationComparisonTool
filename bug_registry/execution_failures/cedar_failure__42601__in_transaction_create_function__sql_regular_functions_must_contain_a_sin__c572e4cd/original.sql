DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS active_customer_accounts;
DROP FUNCTION IF EXISTS calculate_order_total(bigint);
DROP FUNCTION IF EXISTS normalize_email(text);
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS account_statuses;
DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP SEQUENCE IF EXISTS account_statuses_id_seq;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_reporting;

CREATE ROLE migration_app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE SEQUENCE account_statuses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 32;

CREATE TABLE account_statuses (
    status_id integer NOT NULL DEFAULT nextval('account_statuses_id_seq'),
    status_code varchar(32) NOT NULL,
    status_label varchar(120) NOT NULL,
    is_terminal boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_statuses_pkey PRIMARY KEY (status_id),
    CONSTRAINT account_statuses_code_key UNIQUE (status_code),
    CONSTRAINT account_statuses_label_key UNIQUE (status_label)
);

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1000
    NO MAXVALUE
    CACHE 64;

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    status_id integer NOT NULL,
    external_reference varchar(80) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    profile_notes text,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_key UNIQUE (email),
    CONSTRAINT customers_status_fkey FOREIGN KEY (status_id)
        REFERENCES account_statuses(status_id)
        ON UPDATE CASCADE
);

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 5000
    INCREMENT BY 1
    MINVALUE 5000
    NO MAXVALUE
    CACHE 64;

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    product_code varchar(64) NOT NULL,
    product_name varchar(180) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0.0000,
    available_quantity integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_product_code_key UNIQUE (product_code),
    CONSTRAINT products_unit_price_positive CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_available_quantity_valid CHECK (available_quantity >= 0)
);

CREATE SEQUENCE orders_id_seq
    AS bigint
    START WITH 100000
    INCREMENT BY 1
    MINVALUE 100000
    NO MAXVALUE
    CACHE 128;

CREATE TABLE orders (
    order_id bigint NOT NULL DEFAULT nextval('orders_id_seq'),
    customer_id bigint NOT NULL,
    order_number varchar(40) NOT NULL,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(16,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    shipping_address text,
    billing_address text,
    internal_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_order_number_key UNIQUE (order_number),
    CONSTRAINT orders_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT orders_status_valid CHECK (
        order_status IN ('pending', 'paid', 'processing', 'shipped', 'completed', 'cancelled')
    ),
    CONSTRAINT orders_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    ),
    CONSTRAINT orders_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    )
);

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 1000000
    INCREMENT BY 1
    MINVALUE 1000000
    NO MAXVALUE
    CACHE 256;

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(16,2) NOT NULL,
    item_description varchar(240),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_items_order_fkey FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON UPDATE CASCADE,
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_valid CHECK (line_total >= 0)
);

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 256;

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_role varchar(128) NOT NULL DEFAULT CURRENT_USER,
    entity_type varchar(80) NOT NULL,
    entity_id varchar(128),
    event_name varchar(120) NOT NULL,
    event_description text,
    source_ip varchar(64),
    correlation_id uuid,
    event_success boolean NOT NULL DEFAULT true,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_entity_type_valid CHECK (length(entity_type) > 0),
    CONSTRAINT audit_events_name_valid CHECK (length(event_name) > 0)
);

CREATE INDEX customers_status_idx
    ON customers(status_id);

CREATE INDEX customers_registered_at_idx
    ON customers(registered_at DESC);

CREATE INDEX customers_last_seen_at_idx
    ON customers(last_seen_at DESC);

CREATE INDEX products_active_name_idx
    ON products(is_active, product_name);

CREATE INDEX products_price_idx
    ON products(unit_price);

CREATE INDEX orders_customer_created_idx
    ON orders(customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders(order_status, created_at DESC);

CREATE INDEX orders_placed_at_idx
    ON orders(placed_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items(product_id);

CREATE INDEX audit_events_entity_idx
    ON audit_events(entity_type, entity_id);

CREATE INDEX audit_events_timestamp_idx
    ON audit_events(event_timestamp DESC);

CREATE OR REPLACE FUNCTION normalize_email(input_email text)
RETURNS text
LANGUAGE SQL
IMMUTABLE
RETURNS NULL ON NULL INPUT
AS $function$
    SELECT lower(
        regexp_replace(
            btrim(input_email),
            '\s+',
            '',
            'g'
        )
    )
$function$;

CREATE OR REPLACE FUNCTION calculate_order_total(input_order_id bigint)
RETURNS numeric
LANGUAGE SQL
STABLE
RETURNS NULL ON NULL INPUT
AS $function$
    SELECT COALESCE(
        SUM(
            (
                (oi.quantity::numeric * oi.unit_price)
                - oi.discount_amount
                + oi.tax_amount
            )
        ),
        0.00
    )::numeric(16,2)
    FROM order_items AS oi
    WHERE oi.order_id = input_order_id
$function$;

INSERT INTO account_statuses
    (status_code, status_label, is_terminal)
VALUES
    ('active', 'Active Customer', false),
    ('inactive', 'Inactive Customer', false),
    ('suspended', 'Suspended Customer', false),
    ('closed', 'Closed Customer', true);

INSERT INTO products
    (product_code, product_name, description, unit_price, tax_rate, available_quantity)
VALUES
    ('SKU-1001', 'Professional Support Plan', 'Priority support and service management.', 299.00, 0.0825, 1000),
    ('SKU-1002', 'Advanced Analytics Package', 'Extended analytics and operational reporting.', 499.00, 0.0825, 500),
    ('SKU-1003', 'Data Retention Add-on', 'Additional retention capacity for archived records.', 89.50, 0.0825, 2500);

CREATE VIEW active_customer_accounts AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.registered_at,
    s.status_code,
    s.status_label
FROM customers AS c
INNER JOIN account_statuses AS s
    ON s.status_id = c.status_id
WHERE s.is_terminal = false
  AND c.marketing_opt_in = true;

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(o.order_id)::bigint AS order_count,
    COALESCE(SUM(o.total_amount), 0.00)::numeric(16,2) AS lifetime_order_value,
    MAX(o.placed_at) AS most_recent_order_at,
    COUNT(*) FILTER (
        WHERE o.order_status IN ('pending', 'paid', 'processing', 'shipped')
    )::bigint AS open_order_count
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

REVOKE ALL ON TABLE account_statuses FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;
REVOKE ALL ON SEQUENCE account_statuses_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE customers_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE products_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE orders_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE order_items_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE audit_events_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_app_reader;
GRANT USAGE ON SCHEMA public TO migration_app_writer;
GRANT USAGE ON SCHEMA public TO migration_reporting;

GRANT SELECT ON account_statuses TO migration_app_reader;
GRANT SELECT ON products TO migration_app_reader;
GRANT SELECT ON active_customer_accounts TO migration_app_reader;
GRANT SELECT ON customer_order_summary TO migration_app_reader;

GRANT SELECT, INSERT, UPDATE ON customers TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON orders TO migration_app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO migration_app_writer;
GRANT SELECT, INSERT ON audit_events TO migration_app_writer;
GRANT SELECT ON account_statuses TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO migration_app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_id_seq TO migration_app_writer;

GRANT SELECT ON customers TO migration_reporting;
GRANT SELECT ON products TO migration_reporting;
GRANT SELECT ON orders TO migration_reporting;
GRANT SELECT ON order_items TO migration_reporting;
GRANT SELECT ON audit_events TO migration_reporting;
GRANT SELECT ON active_customer_accounts TO migration_reporting;
GRANT SELECT ON customer_order_summary TO migration_reporting;

GRANT EXECUTE ON FUNCTION normalize_email(text) TO migration_app_reader;
GRANT EXECUTE ON FUNCTION normalize_email(text) TO migration_app_writer;
GRANT EXECUTE ON FUNCTION normalize_email(text) TO migration_reporting;
GRANT EXECUTE ON FUNCTION calculate_order_total(bigint) TO migration_app_reader;
GRANT EXECUTE ON FUNCTION calculate_order_total(bigint) TO migration_app_writer;
GRANT EXECUTE ON FUNCTION calculate_order_total(bigint) TO migration_reporting;

ALTER TABLE account_statuses OWNER TO migration_app_writer;
ALTER TABLE customers OWNER TO migration_app_writer;
ALTER TABLE products OWNER TO migration_app_writer;
ALTER TABLE orders OWNER TO migration_app_writer;
ALTER TABLE order_items OWNER TO migration_app_writer;
ALTER TABLE audit_events OWNER TO migration_app_writer;