DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS app_setting;
DROP TABLE IF EXISTS currency;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER migration_service
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE currency (
    currency_code varchar(3) PRIMARY KEY,
    currency_name varchar(100) NOT NULL,
    decimal_places smallint NOT NULL DEFAULT 2,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT currency_decimal_places_valid CHECK (decimal_places BETWEEN 0 AND 6)
);

CREATE TABLE app_setting (
    setting_key varchar(150) PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    birth_date date,
    customer_status varchar(20) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_valid CHECK (customer_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customer_email_nonempty CHECK (length(trim(email)) > 0)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id) ON UPDATE CASCADE ON DELETE CASCADE,
    address_type varchar(20) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(100) NOT NULL,
    region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_valid CHECK (length(country_code) = 2)
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(30) NOT NULL UNIQUE,
    warehouse_name varchar(150) NOT NULL,
    address_id bigint REFERENCES customer_address(address_id) ON UPDATE CASCADE,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    capacity_units integer NOT NULL DEFAULT 0,
    is_operational boolean NOT NULL DEFAULT true,
    opened_at date,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_capacity_valid CHECK (capacity_units >= 0)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    product_description text,
    currency_code varchar(3) NOT NULL REFERENCES currency(currency_code) ON UPDATE CASCADE,
    unit_price numeric(14,2) NOT NULL,
    weight_grams numeric(12,3),
    stock_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT product_weight_valid CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT product_stock_valid CHECK (stock_quantity >= 0),
    CONSTRAINT product_reorder_valid CHECK (reorder_level >= 0)
);

CREATE TABLE tag (
    tag_id bigserial PRIMARY KEY,
    tag_name varchar(80) NOT NULL UNIQUE,
    tag_description text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_tag (
    product_id bigint NOT NULL REFERENCES product(product_id) ON UPDATE CASCADE ON DELETE CASCADE,
    tag_id bigint NOT NULL REFERENCES tag(tag_id) ON UPDATE CASCADE ON DELETE CASCADE,
    assigned_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id) ON UPDATE CASCADE,
    billing_address_id bigint NOT NULL REFERENCES customer_address(address_id) ON UPDATE CASCADE,
    shipping_address_id bigint NOT NULL REFERENCES customer_address(address_id) ON UPDATE CASCADE,
    order_number varchar(40) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code varchar(3) NOT NULL REFERENCES currency(currency_code) ON UPDATE CASCADE,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_status_valid CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_order_subtotal_valid CHECK (subtotal >= 0),
    CONSTRAINT customer_order_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT customer_order_shipping_valid CHECK (shipping_amount >= 0),
    CONSTRAINT customer_order_total_valid CHECK (total_amount = subtotal + tax_amount + shipping_amount)
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id) ON UPDATE CASCADE ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product(product_id) ON UPDATE CASCADE,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_item_line_total_valid CHECK (line_total = quantity * unit_price - discount_amount)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id) ON UPDATE CASCADE ON DELETE CASCADE,
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id) ON UPDATE CASCADE,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'ready',
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('ready', 'packed', 'shipped', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipment_delivery_sequence_valid CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_item (
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id) ON UPDATE CASCADE ON DELETE CASCADE,
    order_item_id bigint NOT NULL REFERENCES order_item(order_item_id) ON UPDATE CASCADE,
    quantity integer NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_item_quantity_valid CHECK (quantity > 0)
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id) ON UPDATE CASCADE,
    transaction_reference varchar(120) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    currency_code varchar(3) NOT NULL REFERENCES currency(currency_code) ON UPDATE CASCADE,
    amount numeric(14,2) NOT NULL,
    provider_response text,
    processed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_status_valid CHECK (payment_status IN ('authorized', 'captured', 'failed', 'refunded', 'partially_refunded')),
    CONSTRAINT payment_method_valid CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_amount_valid CHECK (amount > 0)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_name varchar(100) NOT NULL,
    entity_id bigint,
    event_type varchar(60) NOT NULL,
    actor_name varchar(150) NOT NULL,
    event_payload json,
    request_identifier varchar(120),
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_nonempty CHECK (length(trim(event_type)) > 0)
);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_id, order_status, created_at DESC);

CREATE INDEX customer_order_placed_at_idx
    ON customer_order (placed_at DESC)
    WHERE placed_at IS NOT NULL;

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX product_active_name_idx
    ON product (is_active, product_name);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_transaction_order_idx
    ON payment_transaction (order_id, created_at DESC);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_id, occurred_at DESC);

REVOKE ALL ON TABLE
    currency,
    app_setting,
    customer,
    customer_address,
    warehouse,
    product,
    tag,
    product_tag,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    payment_transaction,
    audit_event
FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO migration_service;

GRANT SELECT ON TABLE
    currency,
    customer,
    customer_address,
    warehouse,
    product,
    tag,
    product_tag,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    payment_transaction,
    audit_event
TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE
    customer,
    customer_address,
    customer_order,
    order_item,
    payment_transaction
TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    product,
    tag,
    product_tag,
    warehouse,
    shipment,
    shipment_item
TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    currency,
    app_setting,
    audit_event
TO migration_service;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    customer,
    customer_address,
    warehouse,
    product,
    tag,
    product_tag,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    payment_transaction
TO migration_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_service;

REVOKE INSERT, UPDATE, DELETE ON TABLE
    currency,
    app_setting,
    audit_event
FROM app_reader;

REVOKE UPDATE, DELETE ON TABLE
    currency,
    app_setting
FROM app_writer;