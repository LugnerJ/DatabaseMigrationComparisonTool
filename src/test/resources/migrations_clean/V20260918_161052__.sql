DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_inventory_summary;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS app_reporting;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(150) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_language varchar(12) NOT NULL DEFAULT 'en',
    marketing_consent boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    product_code varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    is_available boolean NOT NULL DEFAULT true,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
    inventory_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_code varchar(40) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    last_restocked_at timestamptz,
    last_counted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (product_id, warehouse_code)
);

CREATE TABLE customer_orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    billing_name varchar(240) NOT NULL,
    billing_address text NOT NULL,
    shipping_name varchar(240) NOT NULL,
    shipping_address text NOT NULL,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_orders(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    product_code varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    quantity integer NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_orders(order_id) ON DELETE RESTRICT,
    transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(50) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'initiated',
    amount numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    actor_name varchar(160),
    request_identifier varchar(160),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customers_last_name_idx
    ON customers (last_name, first_name);

CREATE INDEX customers_account_status_idx
    ON customers (account_status, registered_at);

CREATE INDEX products_category_available_idx
    ON products (category_name, is_available, product_name);

CREATE INDEX product_inventory_warehouse_idx
    ON product_inventory (warehouse_code, quantity_on_hand);

CREATE INDEX customer_orders_customer_created_idx
    ON customer_orders (customer_id, created_at DESC);

CREATE INDEX customer_orders_status_created_idx
    ON customer_orders (order_status, created_at DESC);

CREATE INDEX order_items_order_id_idx
    ON order_items (order_id, product_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, transaction_status);

CREATE INDEX payment_transactions_processed_at_idx
    ON payment_transactions (processed_at DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_identifier, occurred_at DESC);

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address,
    count(o.order_id) AS order_count,
    COALESCE(sum(o.total_amount), 0.00) AS lifetime_order_amount,
    max(o.created_at) AS latest_order_at
FROM customers AS c
LEFT JOIN customer_orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW product_inventory_summary AS
SELECT
    p.product_id,
    p.product_code,
    p.product_name,
    p.category_name,
    p.is_available,
    COALESCE(sum(i.quantity_on_hand), 0) AS total_quantity_on_hand,
    COALESCE(sum(i.quantity_reserved), 0) AS total_quantity_reserved,
    COALESCE(sum(i.quantity_on_hand - i.quantity_reserved), 0) AS total_quantity_available
FROM products AS p
LEFT JOIN product_inventory AS i
    ON i.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_code,
    p.product_name,
    p.category_name,
    p.is_available;

REVOKE ALL ON SCHEMA public FROM app_owner;
REVOKE ALL ON SCHEMA public FROM app_reader;
REVOKE ALL ON SCHEMA public FROM app_writer;
REVOKE ALL ON SCHEMA public FROM app_reporting;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT ALL PRIVILEGES ON TABLE application_settings TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_inventory TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE product_inventory TO app_reader;
GRANT SELECT ON TABLE customer_orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE payment_transactions TO app_reader;
GRANT SELECT ON TABLE customer_order_summary TO app_reader;
GRANT SELECT ON TABLE product_inventory_summary TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_writer;
GRANT INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE customers TO app_reporting;
GRANT SELECT ON TABLE products TO app_reporting;
GRANT SELECT ON TABLE product_inventory TO app_reporting;
GRANT SELECT ON TABLE customer_orders TO app_reporting;
GRANT SELECT ON TABLE order_items TO app_reporting;
GRANT SELECT ON TABLE payment_transactions TO app_reporting;
GRANT SELECT ON TABLE customer_order_summary TO app_reporting;
GRANT SELECT ON TABLE product_inventory_summary TO app_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT app_reader TO app_reporting;
GRANT app_writer TO app_reporting;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_events FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON TABLE application_settings FROM app_writer;
REVOKE UPDATE, DELETE ON TABLE audit_events FROM app_writer;
REVOKE ALL ON TABLE application_settings FROM app_reporting;