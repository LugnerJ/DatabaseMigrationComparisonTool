DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory_locations;
DROP TABLE IF EXISTS warehouses;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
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

CREATE TABLE warehouses (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_locations (
    location_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouses (warehouse_id),
    location_code varchar(48) NOT NULL,
    aisle_label varchar(32),
    shelf_label varchar(32),
    bin_label varchar(32),
    temperature_zone varchar(32) NOT NULL DEFAULT 'ambient',
    maximum_units integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (warehouse_id, location_code)
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(96) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    phone_number varchar(40),
    preferred_language varchar(16) NOT NULL DEFAULT 'en',
    marketing_consent boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    profile_data json
);

CREATE TABLE addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers (customer_id),
    address_type varchar(24) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    street_line_one varchar(240) NOT NULL,
    street_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_id bigint NOT NULL REFERENCES products (product_id),
    category_code varchar(64) NOT NULL,
    category_name varchar(160) NOT NULL,
    category_path varchar(500),
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_code)
);

CREATE TABLE customer_orders (
    order_id bigserial PRIMARY KEY,
    order_number varchar(48) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customers (customer_id),
    shipping_address_id bigint REFERENCES addresses (address_id),
    billing_address_id bigint REFERENCES addresses (address_id),
    warehouse_id bigint REFERENCES warehouses (warehouse_id),
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_orders (order_id),
    product_id bigint NOT NULL REFERENCES products (product_id),
    quantity integer NOT NULL DEFAULT 1,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transactions (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_orders (order_id),
    transaction_reference varchar(128) NOT NULL UNIQUE,
    payment_provider varchar(64) NOT NULL,
    payment_method varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response json,
    authorized_at timestamptz,
    captured_at timestamptz,
    refunded_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    event_id bigserial PRIMARY KEY,
    actor_identifier varchar(160) NOT NULL,
    event_name varchar(120) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160),
    event_payload json,
    client_ip_text varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_orders_customer_status_idx
    ON customer_orders (customer_id, order_status, created_at);

CREATE INDEX customer_orders_warehouse_idx
    ON customer_orders (warehouse_id, order_status);

CREATE INDEX order_items_product_idx
    ON order_items (product_id, created_at);

CREATE INDEX addresses_customer_type_idx
    ON addresses (customer_id, address_type, is_default);

CREATE INDEX inventory_locations_warehouse_active_idx
    ON inventory_locations (warehouse_id, is_active);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, transaction_status);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_identifier, occurred_at);

CREATE INDEX products_active_name_idx
    ON products (is_discontinued, product_name);

GRANT app_owner TO app_admin;
GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE inventory_locations FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE addresses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE customer_orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE warehouses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE inventory_locations TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE warehouses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_locations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE warehouses TO app_reader;
GRANT SELECT ON TABLE inventory_locations TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE addresses TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE product_categories TO app_reader;
GRANT SELECT ON TABLE customer_orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE payment_transactions TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

GRANT USAGE, SELECT ON SEQUENCE warehouses_warehouse_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_locations_location_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE warehouses_warehouse_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE inventory_locations_location_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE customer_orders_order_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_payment_id_seq TO app_owner;
GRANT USAGE, SELECT ON SEQUENCE audit_events_event_id_seq TO app_owner;

REVOKE ALL PRIVILEGES ON SEQUENCE warehouses_warehouse_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE inventory_locations_location_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE customers_customer_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE addresses_address_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE products_product_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE customer_orders_order_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE order_items_order_item_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE payment_transactions_payment_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE audit_events_event_id_seq FROM PUBLIC;