DROP VIEW IF EXISTS audit_event;
DROP VIEW IF EXISTS shipment_tracking;
DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS payment_transaction;
DROP VIEW IF EXISTS shipment;
DROP VIEW IF EXISTS order_item;
DROP VIEW IF EXISTS sales_order;
DROP VIEW IF EXISTS product;
DROP VIEW IF EXISTS warehouse;
DROP VIEW IF EXISTS customer_address;
DROP VIEW IF EXISTS customer;
DROP VIEW IF EXISTS application_user;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_user;

DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS customer_support;

CREATE ROLE migration_app
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE customer_support
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_user (
    user_id bigint PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    username varchar(120) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    user_status varchar(40) NOT NULL,
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    user_id bigint NOT NULL UNIQUE,
    customer_number varchar(50) NOT NULL UNIQUE,
    legal_name varchar(250) NOT NULL,
    tax_identifier varchar(100),
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    account_balance numeric(18,2) NOT NULL DEFAULT 0,
    customer_status varchar(40) NOT NULL,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_user_fk
        FOREIGN KEY (user_id)
        REFERENCES application_user (user_id)
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(250) NOT NULL,
    address_line_two varchar(250),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT customer_address_unique_type
        UNIQUE (customer_id, address_type)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(200) NOT NULL,
    address_line_one varchar(250) NOT NULL,
    address_line_two varchar(250),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    manager_user_id bigint,
    capacity_units bigint NOT NULL DEFAULT 0,
    warehouse_status varchar(40) NOT NULL,
    opened_at date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_manager_fk
        FOREIGN KEY (manager_user_id)
        REFERENCES application_user (user_id)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(250) NOT NULL,
    product_description text,
    product_category varchar(120) NOT NULL,
    unit_of_measure varchar(30) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4) NOT NULL,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    reorder_level bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes jsonb,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES application_user (user_id)
);

CREATE TABLE sales_order (
    order_id bigint PRIMARY KEY,
    order_number varchar(60) NOT NULL UNIQUE,
    customer_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    order_status varchar(40) NOT NULL,
    order_currency char(3) NOT NULL,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT sales_order_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_address (address_id),
    CONSTRAINT sales_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address (address_id),
    CONSTRAINT sales_order_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouse (warehouse_id),
    CONSTRAINT sales_order_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES application_user (user_id)
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    fulfillment_status varchar(40) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_order (order_id),
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id),
    CONSTRAINT order_item_unique_product
        UNIQUE (order_id, product_id)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    shipment_number varchar(70) NOT NULL UNIQUE,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    carrier_name varchar(120),
    service_level varchar(100),
    tracking_number varchar(150),
    shipment_status varchar(40) NOT NULL,
    package_count integer NOT NULL DEFAULT 1,
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_order (order_id),
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouse (warehouse_id)
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    transaction_reference varchar(150) NOT NULL UNIQUE,
    payment_provider varchar(100) NOT NULL,
    payment_method varchar(60) NOT NULL,
    payment_status varchar(40) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response_code varchar(100),
    provider_response_message text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES sales_order (order_id),
    CONSTRAINT payment_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
);

CREATE TABLE shipment_tracking (
    tracking_event_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    event_code varchar(60) NOT NULL,
    event_description text NOT NULL,
    facility_name varchar(200),
    event_city varchar(120),
    event_state_region varchar(120),
    event_country_code char(2),
    event_at timestamptz NOT NULL,
    recorded_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_tracking_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipment (shipment_id)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    user_id bigint,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    action_name varchar(80) NOT NULL,
    before_data jsonb,
    after_data jsonb,
    request_identifier varchar(160),
    source_ip_address varchar(64),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_user_fk
        FOREIGN KEY (user_id)
        REFERENCES application_user (user_id)
);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id);

CREATE INDEX sales_order_customer_status_idx
    ON sales_order (customer_id, order_status, created_at);

CREATE INDEX sales_order_warehouse_status_idx
    ON sales_order (warehouse_id, order_status, created_at);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_tracking_shipment_event_idx
    ON shipment_tracking (shipment_id, event_at);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, payment_status, processed_at);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, created_at);

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO customer_support;

GRANT SELECT, INSERT, UPDATE, DELETE ON application_user TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_address TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON product TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales_order TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transaction TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_tracking TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_event TO migration_app;

GRANT SELECT ON application_user TO reporting_reader;
GRANT SELECT ON customer TO reporting_reader;
GRANT SELECT ON customer_address TO reporting_reader;
GRANT SELECT ON warehouse TO reporting_reader;
GRANT SELECT ON product TO reporting_reader;
GRANT SELECT ON sales_order TO reporting_reader;
GRANT SELECT ON order_item TO reporting_reader;
GRANT SELECT ON shipment TO reporting_reader;
GRANT SELECT ON payment_transaction TO reporting_reader;
GRANT SELECT ON shipment_tracking TO reporting_reader;
GRANT SELECT ON audit_event TO reporting_reader;

GRANT SELECT ON customer TO customer_support;
GRANT SELECT ON customer_address TO customer_support;
GRANT SELECT ON sales_order TO customer_support;
GRANT SELECT ON order_item TO customer_support;
GRANT SELECT ON shipment TO customer_support;
GRANT SELECT ON shipment_tracking TO customer_support;
GRANT SELECT, INSERT ON audit_event TO customer_support;

REVOKE INSERT, UPDATE, DELETE ON application_user FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON customer FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON customer_address FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON warehouse FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON product FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON sales_order FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON order_item FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON shipment FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON payment_transaction FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON shipment_tracking FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON audit_event FROM reporting_reader;