DROP VIEW IF EXISTS active_order_summary;
DROP VIEW IF EXISTS customer_account_overview;
DROP VIEW IF EXISTS product_inventory_status;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_accounts;
DROP TABLE IF EXISTS customers;

DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS customer_accounts_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customer_accounts_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE orders_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    preferred_locale varchar(12) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    risk_score numeric(7,4) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT customers_pk PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_uq UNIQUE (external_reference),
    CONSTRAINT customers_email_uq UNIQUE (email)
);

CREATE TABLE customer_accounts (
    account_id bigint NOT NULL DEFAULT nextval('customer_accounts_id_seq'),
    customer_id bigint NOT NULL,
    account_number varchar(40) NOT NULL,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    current_balance numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    opened_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    closed_at timestamptz,
    CONSTRAINT customer_accounts_pk PRIMARY KEY (account_id),
    CONSTRAINT customer_accounts_number_uq UNIQUE (account_number),
    CONSTRAINT customer_accounts_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT customer_accounts_status_uq UNIQUE (customer_id, account_status)
);

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    sku varchar(64) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 10,
    is_active boolean NOT NULL DEFAULT true,
    launched_at timestamptz,
    discontinued_at timestamptz,
    CONSTRAINT products_pk PRIMARY KEY (product_id),
    CONSTRAINT products_sku_uq UNIQUE (sku),
    CONSTRAINT products_price_positive CHECK (unit_price >= 0),
    CONSTRAINT products_tax_nonnegative CHECK (tax_rate >= 0),
    CONSTRAINT products_inventory_nonnegative CHECK (inventory_quantity >= 0)
);

CREATE TABLE orders (
    order_id bigint NOT NULL DEFAULT nextval('orders_id_seq'),
    customer_id bigint NOT NULL,
    account_id bigint,
    order_number varchar(48) NOT NULL,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_status varchar(32) NOT NULL DEFAULT 'unpaid',
    shipping_address text NOT NULL,
    billing_address text NOT NULL,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    CONSTRAINT orders_pk PRIMARY KEY (order_id),
    CONSTRAINT orders_number_uq UNIQUE (order_number),
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT orders_account_fk
        FOREIGN KEY (account_id) REFERENCES customer_accounts(account_id),
    CONSTRAINT orders_subtotal_nonnegative CHECK (subtotal_amount >= 0),
    CONSTRAINT orders_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_nonnegative CHECK (shipping_amount >= 0),
    CONSTRAINT orders_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT orders_total_nonnegative CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    extended_amount numeric(18,2) NOT NULL,
    item_notes text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT order_items_pk PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_items_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_items_extended_nonnegative CHECK (extended_amount >= 0),
    CONSTRAINT order_items_order_product_uq UNIQUE (order_id, product_id)
);

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    event_action varchar(48) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_details text,
    source_ip_address varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT audit_events_pk PRIMARY KEY (audit_event_id)
);

CREATE INDEX customers_last_name_idx
    ON customers (last_name, first_name);

CREATE INDEX customers_created_at_idx
    ON customers (created_at DESC);

CREATE INDEX customer_accounts_customer_idx
    ON customer_accounts (customer_id);

CREATE INDEX customer_accounts_status_idx
    ON customer_accounts (account_status);

CREATE INDEX products_category_active_idx
    ON products (category_name, is_active);

CREATE INDEX products_inventory_idx
    ON products (inventory_quantity, reorder_threshold);

CREATE INDEX orders_customer_placed_idx
    ON orders (customer_id, placed_at DESC);

CREATE INDEX orders_status_placed_idx
    ON orders (order_status, placed_at DESC);

CREATE INDEX order_items_order_idx
    ON order_items (order_id);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW active_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    o.order_status,
    o.payment_status,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    o.placed_at,
    COALESCE(SUM(oi.quantity), 0)::bigint AS total_units,
    COUNT(oi.order_item_id)::bigint AS distinct_line_items
FROM orders AS o
JOIN customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_items AS oi
    ON oi.order_id = o.order_id
WHERE o.order_status NOT IN ('cancelled', 'fulfilled')
GROUP BY
    o.order_id,
    o.order_number,
    o.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    o.order_status,
    o.payment_status,
    o.subtotal_amount,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.total_amount,
    o.placed_at;

CREATE VIEW customer_account_overview AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(ca.account_id)::bigint AS account_count,
    COALESCE(SUM(ca.credit_limit), 0)::numeric(18,2) AS total_credit_limit,
    COALESCE(SUM(ca.current_balance), 0)::numeric(18,2) AS total_current_balance,
    MAX(ca.opened_at) AS latest_account_opened_at
FROM customers AS c
LEFT JOIN customer_accounts AS ca
    ON ca.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

CREATE VIEW product_inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.category_name,
    p.inventory_quantity,
    p.reorder_threshold,
    CASE
        WHEN NOT p.is_active THEN 'inactive'
        WHEN p.inventory_quantity = 0 THEN 'out_of_stock'
        WHEN p.inventory_quantity <= p.reorder_threshold THEN 'reorder_required'
        ELSE 'adequate'
    END AS inventory_status,
    p.is_active,
    p.unit_price
FROM products AS p;

CREATE FUNCTION calculate_order_total(
    p_subtotal numeric,
    p_tax numeric,
    p_shipping numeric,
    p_discount numeric
)
RETURNS numeric
LANGUAGE sql
IMMUTABLE
AS $function$
    SELECT GREATEST(
        0::numeric,
        COALESCE(p_subtotal, 0::numeric)
        + COALESCE(p_tax, 0::numeric)
        + COALESCE(p_shipping, 0::numeric)
        - COALESCE(p_discount, 0::numeric)
    );
$function$;

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_accounts FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_accounts TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE active_order_summary TO app_reader;
GRANT SELECT ON TABLE customer_account_overview TO app_reader;
GRANT SELECT ON TABLE product_inventory_status TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_accounts_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_id_seq TO app_writer;

GRANT EXECUTE ON FUNCTION calculate_order_total(numeric, numeric, numeric, numeric) TO app_reader;
GRANT EXECUTE ON FUNCTION calculate_order_total(numeric, numeric, numeric, numeric) TO app_writer;

GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_accounts TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT ALL PRIVILEGES ON SEQUENCE customers_id_seq TO app_owner;
GRANT ALL PRIVILEGES ON SEQUENCE customer_accounts_id_seq TO app_owner;
GRANT ALL PRIVILEGES ON SEQUENCE products_id_seq TO app_owner;
GRANT ALL PRIVILEGES ON SEQUENCE orders_id_seq TO app_owner;
GRANT ALL PRIVILEGES ON SEQUENCE order_items_id_seq TO app_owner;
GRANT ALL PRIVILEGES ON SEQUENCE audit_events_id_seq TO app_owner;