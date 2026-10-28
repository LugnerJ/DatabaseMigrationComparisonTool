DROP VIEW IF EXISTS customer_order_summary;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_events;
DROP SEQUENCE IF EXISTS customer_id_seq;
DROP SEQUENCE IF EXISTS product_category_id_seq;
DROP SEQUENCE IF EXISTS product_id_seq;
DROP SEQUENCE IF EXISTS customer_order_id_seq;
DROP SEQUENCE IF EXISTS order_item_id_seq;
DROP SEQUENCE IF EXISTS payment_transaction_id_seq;
DROP SEQUENCE IF EXISTS shipment_event_id_seq;
DROP SEQUENCE IF EXISTS product_inventory_id_seq;
DROP SEQUENCE IF EXISTS audit_event_id_seq;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE SEQUENCE customer_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE product_category_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE product_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customer_order_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE order_item_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE payment_transaction_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE shipment_event_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE product_inventory_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_event_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY DEFAULT nextval('customer_id_seq'),
    external_reference varchar(80) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    given_name varchar(120) NOT NULL,
    family_name varchar(120) NOT NULL,
    phone_number varchar(40),
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_account_status_ck
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_email_format_ck
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE product_categories (
    category_id bigint PRIMARY KEY DEFAULT nextval('product_category_id_seq'),
    category_code varchar(40) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    description text,
    parent_category_id bigint REFERENCES product_categories(category_id),
    display_order integer NOT NULL DEFAULT 0,
    is_visible boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_display_order_ck
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY DEFAULT nextval('product_id_seq'),
    category_id bigint NOT NULL REFERENCES product_categories(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(6,3) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_ck
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_currency_code_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE product_inventory (
    inventory_id bigint PRIMARY KEY DEFAULT nextval('product_inventory_id_seq'),
    product_id bigint NOT NULL UNIQUE REFERENCES products(product_id),
    warehouse_code varchar(40) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    last_restocked_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_inventory_quantity_ck
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT product_inventory_reserved_ck
        CHECK (quantity_reserved >= 0),
    CONSTRAINT product_inventory_threshold_ck
        CHECK (reorder_threshold >= 0),
    CONSTRAINT product_inventory_reservation_limit_ck
        CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE customer_orders (
    order_id bigint PRIMARY KEY DEFAULT nextval('customer_order_id_seq'),
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    order_number varchar(48) NOT NULL UNIQUE,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    billing_email varchar(320) NOT NULL,
    billing_address text NOT NULL,
    shipping_address text NOT NULL,
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_orders_status_ck
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_orders_subtotal_ck
        CHECK (subtotal_amount >= 0),
    CONSTRAINT customer_orders_tax_ck
        CHECK (tax_amount >= 0),
    CONSTRAINT customer_orders_shipping_ck
        CHECK (shipping_amount >= 0),
    CONSTRAINT customer_orders_discount_ck
        CHECK (discount_amount >= 0),
    CONSTRAINT customer_orders_total_ck
        CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY DEFAULT nextval('order_item_id_seq'),
    order_id bigint NOT NULL REFERENCES customer_orders(order_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    sku_snapshot varchar(80) NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_ck
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_ck
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_tax_amount_ck
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_ck
        CHECK (line_total >= 0),
    CONSTRAINT order_items_order_product_uk
        UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigint PRIMARY KEY DEFAULT nextval('payment_transaction_id_seq'),
    order_id bigint NOT NULL REFERENCES customer_orders(order_id),
    provider_name varchar(80) NOT NULL,
    provider_transaction_reference varchar(160) NOT NULL UNIQUE,
    transaction_status varchar(24) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_status_ck
        CHECK (transaction_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_ck
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_ck
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE shipment_events (
    shipment_event_id bigint PRIMARY KEY DEFAULT nextval('shipment_event_id_seq'),
    order_id bigint NOT NULL REFERENCES customer_orders(order_id),
    carrier_name varchar(80),
    tracking_number varchar(160),
    event_code varchar(48) NOT NULL,
    event_description text,
    event_location varchar(240),
    occurred_at timestamptz NOT NULL,
    recorded_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_events_event_code_ck
        CHECK (length(trim(event_code)) > 0)
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY DEFAULT nextval('audit_event_id_seq'),
    actor_identifier varchar(160) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    action_name varchar(80) NOT NULL,
    event_payload text,
    source_ip_address varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_action_name_ck
        CHECK (length(trim(action_name)) > 0)
);

CREATE INDEX customers_status_registered_idx
    ON customers (account_status, registered_at);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active);

CREATE INDEX product_inventory_warehouse_idx
    ON product_inventory (warehouse_code, quantity_on_hand);

CREATE INDEX customer_orders_customer_created_idx
    ON customer_orders (customer_id, created_at DESC);

CREATE INDEX customer_orders_status_created_idx
    ON customer_orders (order_status, created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, transaction_status);

CREATE INDEX shipment_events_order_occurred_idx
    ON shipment_events (order_id, occurred_at DESC);

CREATE INDEX audit_events_entity_occurred_idx
    ON audit_events (entity_type, entity_identifier, occurred_at DESC);

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.email,
    c.given_name,
    c.family_name,
    co.order_id,
    co.order_number,
    co.order_status,
    co.subtotal_amount,
    co.tax_amount,
    co.shipping_amount,
    co.discount_amount,
    co.total_amount,
    co.created_at AS order_created_at,
    co.placed_at,
    co.fulfilled_at,
    COALESCE(oi.item_count, 0::bigint) AS item_count,
    COALESCE(oi.total_quantity, 0::bigint) AS total_quantity,
    COALESCE(pt.successful_payment_count, 0::bigint) AS successful_payment_count,
    COALESCE(pt.successful_payment_amount, 0::numeric) AS successful_payment_amount
FROM customers AS c
JOIN customer_orders AS co
    ON co.customer_id = c.customer_id
LEFT JOIN (
    SELECT
        order_id,
        count(*) AS item_count,
        sum(quantity)::bigint AS total_quantity
    FROM order_items
    GROUP BY order_id
) AS oi
    ON oi.order_id = co.order_id
LEFT JOIN (
    SELECT
        order_id,
        count(*) FILTER (
            WHERE transaction_status IN ('authorized', 'captured')
        ) AS successful_payment_count,
        COALESCE(
            sum(amount) FILTER (
                WHERE transaction_status IN ('authorized', 'captured')
            ),
            0::numeric
        ) AS successful_payment_amount
    FROM payment_transactions
    GROUP BY order_id
) AS pt
    ON pt.order_id = co.order_id;

ALTER SEQUENCE customer_id_seq OWNER TO app_owner;
ALTER SEQUENCE product_category_id_seq OWNER TO app_owner;
ALTER SEQUENCE product_id_seq OWNER TO app_owner;
ALTER SEQUENCE customer_order_id_seq OWNER TO app_owner;
ALTER SEQUENCE order_item_id_seq OWNER TO app_owner;
ALTER SEQUENCE payment_transaction_id_seq OWNER TO app_owner;
ALTER SEQUENCE shipment_event_id_seq OWNER TO app_owner;
ALTER SEQUENCE product_inventory_id_seq OWNER TO app_owner;
ALTER SEQUENCE audit_event_id_seq OWNER TO app_owner;

GRANT app_owner TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO app_writer;
GRANT SELECT, INSERT ON shipment_events TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;
GRANT SELECT ON customer_order_summary TO app_reader;
GRANT SELECT ON customer_order_summary TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transaction_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_event_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_inventory_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_event_id_seq TO app_writer;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON customers FROM app_reader;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON products FROM app_reader;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON customer_orders FROM app_reader;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON order_items FROM app_reader;