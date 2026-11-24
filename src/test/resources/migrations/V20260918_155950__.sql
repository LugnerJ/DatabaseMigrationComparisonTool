DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP SEQUENCE IF EXISTS audit_event_id_seq;
DROP SEQUENCE IF EXISTS shipment_item_id_seq;
DROP SEQUENCE IF EXISTS shipment_id_seq;
DROP SEQUENCE IF EXISTS payment_transaction_id_seq;
DROP SEQUENCE IF EXISTS order_item_id_seq;
DROP SEQUENCE IF EXISTS customer_order_id_seq;
DROP SEQUENCE IF EXISTS product_id_seq;
DROP SEQUENCE IF EXISTS warehouse_id_seq;
DROP SEQUENCE IF EXISTS customer_address_id_seq;
DROP SEQUENCE IF EXISTS customer_id_seq;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS fulfillment_user;
DROP ROLE IF EXISTS application_user;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE fulfillment_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE SEQUENCE customer_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE customer_address_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE warehouse_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE product_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE customer_order_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE order_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE payment_transaction_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE shipment_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE shipment_item_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE audit_event_id_seq
    AS bigint
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE TABLE customer (
    customer_id bigint NOT NULL DEFAULT nextval('customer_id_seq'),
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    marketing_consent boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customer_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customer_email_key UNIQUE (email),
    CONSTRAINT customer_status_key CHECK (status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customer_loyalty_points_key CHECK (loyalty_points >= 0)
);

CREATE TABLE customer_address (
    customer_address_id bigint NOT NULL DEFAULT nextval('customer_address_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_pkey PRIMARY KEY (customer_address_id),
    CONSTRAINT customer_address_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT customer_address_type_key CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_key CHECK (length(country_code) = 2)
);

CREATE TABLE warehouse (
    warehouse_id bigint NOT NULL DEFAULT nextval('warehouse_id_seq'),
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    capacity_units bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_pkey PRIMARY KEY (warehouse_id),
    CONSTRAINT warehouse_code_key UNIQUE (warehouse_code),
    CONSTRAINT warehouse_capacity_key CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_country_key CHECK (length(country_code) = 2)
);

CREATE TABLE product (
    product_id bigint NOT NULL DEFAULT nextval('product_id_seq'),
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams integer,
    available boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_pkey PRIMARY KEY (product_id),
    CONSTRAINT product_sku_key UNIQUE (sku),
    CONSTRAINT product_price_key CHECK (unit_price >= 0),
    CONSTRAINT product_weight_key CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT product_currency_key CHECK (length(currency_code) = 3)
);

CREATE TABLE customer_order (
    customer_order_id bigint NOT NULL DEFAULT nextval('customer_order_id_seq'),
    order_number varchar(60) NOT NULL,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_pkey PRIMARY KEY (customer_order_id),
    CONSTRAINT customer_order_number_key UNIQUE (order_number),
    CONSTRAINT customer_order_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT customer_order_billing_address_fkey FOREIGN KEY (billing_address_id)
        REFERENCES customer_address (customer_address_id),
    CONSTRAINT customer_order_shipping_address_fkey FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address (customer_address_id),
    CONSTRAINT customer_order_status_key CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT customer_order_amounts_key CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT customer_order_currency_key CHECK (length(currency_code) = 3)
);

CREATE TABLE order_item (
    order_item_id bigint NOT NULL DEFAULT nextval('order_item_id_seq'),
    customer_order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_item_order_fkey FOREIGN KEY (customer_order_id)
        REFERENCES customer_order (customer_order_id),
    CONSTRAINT order_item_product_fkey FOREIGN KEY (product_id)
        REFERENCES product (product_id),
    CONSTRAINT order_item_warehouse_fkey FOREIGN KEY (warehouse_id)
        REFERENCES warehouse (warehouse_id),
    CONSTRAINT order_item_quantity_key CHECK (quantity > 0),
    CONSTRAINT order_item_price_key CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_key CHECK (discount_amount >= 0),
    CONSTRAINT order_item_total_key CHECK (line_total >= 0),
    CONSTRAINT order_item_order_product_key UNIQUE (customer_order_id, product_id)
);

CREATE TABLE payment_transaction (
    payment_transaction_id bigint NOT NULL DEFAULT nextval('payment_transaction_id_seq'),
    customer_order_id bigint NOT NULL,
    provider_name varchar(80) NOT NULL,
    provider_transaction_reference varchar(160) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL,
    processed_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_pkey PRIMARY KEY (payment_transaction_id),
    CONSTRAINT payment_transaction_order_fkey FOREIGN KEY (customer_order_id)
        REFERENCES customer_order (customer_order_id),
    CONSTRAINT payment_transaction_provider_key UNIQUE (provider_name, provider_transaction_reference),
    CONSTRAINT payment_transaction_status_key CHECK (transaction_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transaction_type_key CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transaction_amount_key CHECK (amount >= 0),
    CONSTRAINT payment_transaction_currency_key CHECK (length(currency_code) = 3)
);

CREATE TABLE shipment (
    shipment_id bigint NOT NULL DEFAULT nextval('shipment_id_seq'),
    customer_order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(160),
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'queued',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipment_order_fkey FOREIGN KEY (customer_order_id)
        REFERENCES customer_order (customer_order_id),
    CONSTRAINT shipment_warehouse_fkey FOREIGN KEY (warehouse_id)
        REFERENCES warehouse (warehouse_id),
    CONSTRAINT shipment_tracking_key UNIQUE (tracking_number),
    CONSTRAINT shipment_status_key CHECK (shipment_status IN ('queued', 'packed', 'shipped', 'delivered', 'returned', 'cancelled'))
);

CREATE TABLE shipment_item (
    shipment_item_id bigint NOT NULL DEFAULT nextval('shipment_item_id_seq'),
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_pkey PRIMARY KEY (shipment_item_id),
    CONSTRAINT shipment_item_shipment_fkey FOREIGN KEY (shipment_id)
        REFERENCES shipment (shipment_id),
    CONSTRAINT shipment_item_order_item_fkey FOREIGN KEY (order_item_id)
        REFERENCES order_item (order_item_id),
    CONSTRAINT shipment_item_quantity_key CHECK (quantity > 0),
    CONSTRAINT shipment_item_unique_key UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_event (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_event_id_seq'),
    event_type varchar(100) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_pkey PRIMARY KEY (audit_event_id)
);

CREATE INDEX customer_last_name_idx
    ON customer (last_name, first_name);

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type, is_default);

CREATE INDEX warehouse_active_city_idx
    ON warehouse (active, city);

CREATE INDEX product_category_available_idx
    ON product (category_name, available);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_status_created_idx
    ON customer_order (order_status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, customer_order_id);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (customer_order_id, transaction_status);

CREATE INDEX shipment_order_status_idx
    ON shipment (customer_order_id, shipment_status);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, occurred_at DESC);

REVOKE ALL PRIVILEGES ON TABLE customer FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_address FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE warehouse FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_order FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SEQUENCE customer_id_seq TO application_user;
GRANT USAGE ON SEQUENCE customer_address_id_seq TO application_user;
GRANT USAGE ON SEQUENCE warehouse_id_seq TO fulfillment_user;
GRANT USAGE ON SEQUENCE product_id_seq TO application_user;
GRANT USAGE ON SEQUENCE customer_order_id_seq TO application_user;
GRANT USAGE ON SEQUENCE order_item_id_seq TO application_user;
GRANT USAGE ON SEQUENCE payment_transaction_id_seq TO application_user;
GRANT USAGE ON SEQUENCE shipment_id_seq TO fulfillment_user;
GRANT USAGE ON SEQUENCE shipment_item_id_seq TO fulfillment_user;
GRANT USAGE ON SEQUENCE audit_event_id_seq TO application_user;

GRANT SELECT, INSERT, UPDATE ON customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_address TO application_user;
GRANT SELECT ON warehouse TO application_user;
GRANT SELECT, INSERT, UPDATE ON product TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_item TO application_user;
GRANT SELECT, INSERT, UPDATE ON payment_transaction TO application_user;
GRANT SELECT ON shipment TO application_user;
GRANT SELECT ON shipment_item TO application_user;
GRANT INSERT ON audit_event TO application_user;

GRANT SELECT ON customer TO fulfillment_user;
GRANT SELECT ON customer_address TO fulfillment_user;
GRANT SELECT, INSERT, UPDATE ON warehouse TO fulfillment_user;
GRANT SELECT ON product TO fulfillment_user;
GRANT SELECT, UPDATE ON customer_order TO fulfillment_user;
GRANT SELECT, UPDATE ON order_item TO fulfillment_user;
GRANT SELECT ON payment_transaction TO fulfillment_user;
GRANT SELECT, INSERT, UPDATE ON shipment TO fulfillment_user;
GRANT SELECT, INSERT, UPDATE ON shipment_item TO fulfillment_user;
GRANT INSERT ON audit_event TO fulfillment_user;

GRANT SELECT ON customer TO reporting_user;
GRANT SELECT ON customer_address TO reporting_user;
GRANT SELECT ON warehouse TO reporting_user;
GRANT SELECT ON product TO reporting_user;
GRANT SELECT ON customer_order TO reporting_user;
GRANT SELECT ON order_item TO reporting_user;
GRANT SELECT ON payment_transaction TO reporting_user;
GRANT SELECT ON shipment TO reporting_user;
GRANT SELECT ON shipment_item TO reporting_user;
GRANT SELECT ON audit_event TO reporting_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER ON ALL TABLES IN SCHEMA public FROM reporting_user;