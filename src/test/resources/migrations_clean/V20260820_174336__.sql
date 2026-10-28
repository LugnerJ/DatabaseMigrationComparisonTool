DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_price;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS inventory_location;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS application_setting;
DROP ROLE IF EXISTS commerce_admin;
DROP ROLE IF EXISTS commerce_writer;
DROP ROLE IF EXISTS commerce_reader;
DROP ROLE IF EXISTS commerce_app;

CREATE ROLE commerce_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE commerce_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE commerce_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE commerce_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

GRANT commerce_reader TO commerce_writer;
GRANT commerce_writer TO commerce_app;
GRANT commerce_admin TO commerce_app;

CREATE TABLE application_setting (
    setting_key text PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_account (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(96) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    display_name varchar(180) NOT NULL,
    phone_number varchar(48),
    account_status varchar(32) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    profile_data json
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer_account(customer_id) ON DELETE CASCADE,
    address_type varchar(24) NOT NULL,
    recipient_name varchar(180) NOT NULL,
    address_line_one varchar(220) NOT NULL,
    address_line_two varchar(220),
    city_name varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(220) NOT NULL,
    product_description text,
    product_status varchar(32) NOT NULL DEFAULT 'draft',
    category_path text,
    weight_grams numeric(14,3),
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_price (
    price_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL REFERENCES product(product_id) ON DELETE CASCADE,
    currency_code char(3) NOT NULL,
    amount numeric(19,4) NOT NULL,
    effective_from timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    effective_until timestamptz,
    pricing_context varchar(48) NOT NULL DEFAULT 'standard',
    UNIQUE (product_id, currency_code, pricing_context, effective_from)
);

CREATE TABLE inventory_location (
    location_id bigserial PRIMARY KEY,
    location_code varchar(48) NOT NULL UNIQUE,
    location_name varchar(180) NOT NULL,
    address_id bigint REFERENCES customer_address(address_id),
    operational_status varchar(32) NOT NULL DEFAULT 'active',
    capacity_units bigint NOT NULL DEFAULT 0,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    order_number varchar(64) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customer_account(customer_id),
    billing_address_id bigint REFERENCES customer_address(address_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL,
    subtotal_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    total_amount numeric(19,4) NOT NULL DEFAULT 0,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    notes text,
    context_data json
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity integer NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL,
    item_description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    location_id bigint REFERENCES inventory_location(location_id),
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(96),
    shipment_status varchar(32) NOT NULL DEFAULT 'created',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipment_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id) ON DELETE CASCADE,
    order_item_id bigint NOT NULL REFERENCES order_item(order_item_id),
    quantity integer NOT NULL,
    packed_at timestamptz,
    UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    provider_name varchar(96) NOT NULL,
    provider_reference varchar(180) NOT NULL,
    transaction_type varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL,
    amount numeric(19,4) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    response_code varchar(64),
    response_message text,
    provider_payload json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (provider_name, provider_reference, transaction_type)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    actor_identifier varchar(180),
    event_type varchar(96) NOT NULL,
    entity_type varchar(96) NOT NULL,
    entity_identifier varchar(180),
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    request_identifier varchar(180),
    source_address varchar(128),
    event_payload json,
    severity varchar(24) NOT NULL DEFAULT 'info'
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, registered_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, is_default);

CREATE INDEX product_status_category_idx
    ON product (product_status, category_path);

CREATE INDEX product_price_effective_idx
    ON product_price (product_id, effective_from, effective_until);

CREATE INDEX inventory_location_status_idx
    ON inventory_location (operational_status, location_code);

CREATE INDEX customer_order_customer_date_idx
    ON customer_order (customer_id, placed_at DESC);

CREATE INDEX customer_order_status_date_idx
    ON customer_order (order_status, placed_at DESC);

CREATE INDEX order_item_order_idx
    ON order_item (order_id, product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_transaction_order_idx
    ON payment_transaction (order_id, created_at DESC);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_identifier, event_timestamp DESC);

CREATE INDEX audit_event_timestamp_idx
    ON audit_event (event_timestamp DESC);

REVOKE ALL ON TABLE application_setting FROM PUBLIC;
REVOKE ALL ON TABLE customer_account FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE product_price FROM PUBLIC;
REVOKE ALL ON TABLE inventory_location FROM PUBLIC;
REVOKE ALL ON TABLE customer_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_setting TO commerce_admin;
GRANT SELECT ON TABLE application_setting TO commerce_reader;
GRANT SELECT ON TABLE application_setting TO commerce_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_account TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_address TO commerce_writer;
GRANT SELECT ON TABLE customer_account, customer_address TO commerce_reader;
GRANT SELECT ON TABLE customer_account, customer_address TO commerce_app;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE product_price TO commerce_writer;
GRANT SELECT ON TABLE product, product_price TO commerce_reader;
GRANT SELECT ON TABLE product, product_price TO commerce_app;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_location TO commerce_writer;
GRANT SELECT ON TABLE inventory_location TO commerce_reader;
GRANT SELECT ON TABLE inventory_location TO commerce_app;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_order TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_item TO commerce_writer;
GRANT SELECT ON TABLE customer_order, order_item TO commerce_reader;
GRANT SELECT ON TABLE customer_order, order_item TO commerce_app;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_item TO commerce_writer;
GRANT SELECT ON TABLE shipment, shipment_item TO commerce_reader;
GRANT SELECT ON TABLE shipment, shipment_item TO commerce_app;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transaction TO commerce_writer;
GRANT SELECT ON TABLE payment_transaction TO commerce_reader;
GRANT SELECT ON TABLE payment_transaction TO commerce_app;

GRANT INSERT, SELECT ON TABLE audit_event TO commerce_app;
GRANT SELECT ON TABLE audit_event TO commerce_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_event TO commerce_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_account_customer_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_address_address_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE product_product_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE product_price_price_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE inventory_location_location_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_order_order_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_item_order_item_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipment_shipment_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipment_item_shipment_item_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE payment_transaction_payment_id_seq TO commerce_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_event_audit_event_id_seq TO commerce_app;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_event_audit_event_id_seq TO commerce_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE customer_account TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO commerce_app;
GRANT SELECT ON TABLE product, product_price, inventory_location TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_order, order_item TO commerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment, shipment_item TO commerce_app;
GRANT SELECT, INSERT ON TABLE payment_transaction TO commerce_app;