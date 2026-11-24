DROP VIEW IF EXISTS audit_event;
DROP VIEW IF EXISTS shipment_status_history;
DROP VIEW IF EXISTS shipment_item;
DROP VIEW IF EXISTS shipment;
DROP VIEW IF EXISTS inventory_reservation;
DROP VIEW IF EXISTS inventory_item;
DROP VIEW IF EXISTS product;
DROP VIEW IF EXISTS warehouse;
DROP VIEW IF EXISTS customer_address;
DROP VIEW IF EXISTS customer;
DROP VIEW IF EXISTS application_setting;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_status_history;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS inventory_reservation;
DROP TABLE IF EXISTS inventory_item;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS fulfillment_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;
DROP ROLE IF EXISTS reporting_role;
DROP ROLE IF EXISTS fulfillment_role;
DROP ROLE IF EXISTS application_role;

CREATE ROLE application_role NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
CREATE ROLE fulfillment_role NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;
CREATE ROLE reporting_role NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE fulfillment_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

GRANT application_role TO application_user;
GRANT fulfillment_role TO fulfillment_user;
GRANT reporting_role TO reporting_user;

CREATE TABLE application_setting (
    setting_id bigint PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    setting_description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    email_address varchar(320) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0.00,
    account_balance numeric(14,2) NOT NULL DEFAULT 0.00,
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    last_contacted_at timestamptz,
    metadata json
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id) ON DELETE CASCADE,
    address_label varchar(80) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_billing boolean NOT NULL DEFAULT false,
    is_shipping boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_id bigint REFERENCES customer_address(address_id),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    capacity_units bigint NOT NULL DEFAULT 0,
    is_operational boolean NOT NULL DEFAULT true,
    opened_at date,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    taxable boolean NOT NULL DEFAULT true,
    discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE inventory_item (
    inventory_item_id bigserial PRIMARY KEY,
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity_on_hand bigint NOT NULL DEFAULT 0,
    quantity_allocated bigint NOT NULL DEFAULT 0,
    reorder_threshold bigint NOT NULL DEFAULT 0,
    bin_location varchar(80),
    last_counted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    UNIQUE (warehouse_id, product_id)
);

CREATE TABLE inventory_reservation (
    reservation_id bigserial PRIMARY KEY,
    inventory_item_id bigint NOT NULL REFERENCES inventory_item(inventory_item_id) ON DELETE CASCADE,
    customer_id bigint REFERENCES customer(customer_id),
    reservation_reference varchar(120) NOT NULL UNIQUE,
    reserved_quantity bigint NOT NULL,
    reservation_status varchar(30) NOT NULL DEFAULT 'active',
    expires_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    released_at timestamptz
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    shipment_reference varchar(120) NOT NULL UNIQUE,
    shipment_status varchar(40) NOT NULL DEFAULT 'pending',
    carrier_name varchar(120),
    tracking_reference varchar(180),
    freight_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE shipment_item (
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product(product_id),
    inventory_item_id bigint REFERENCES inventory_item(inventory_item_id),
    ordered_quantity bigint NOT NULL,
    shipped_quantity bigint NOT NULL DEFAULT 0,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE shipment_status_history (
    history_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id) ON DELETE CASCADE,
    previous_status varchar(40),
    current_status varchar(40) NOT NULL,
    changed_by varchar(160) NOT NULL,
    change_reason text,
    changed_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_type varchar(100) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_message text NOT NULL,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT clock_timestamp()
);

CREATE INDEX customer_email_address_idx
    ON customer (lower(email_address));

CREATE INDEX customer_status_registered_idx
    ON customer (customer_status, registered_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_label);

CREATE INDEX warehouse_operational_idx
    ON warehouse (is_operational, warehouse_code);

CREATE INDEX product_category_active_idx
    ON product (product_category, discontinued, product_name);

CREATE INDEX inventory_product_quantity_idx
    ON inventory_item (product_id, quantity_on_hand, quantity_allocated);

CREATE INDEX reservation_status_expiry_idx
    ON inventory_reservation (reservation_status, expires_at);

CREATE INDEX shipment_customer_created_idx
    ON shipment (customer_id, created_at DESC);

CREATE INDEX shipment_status_updated_idx
    ON shipment (shipment_status, updated_at DESC);

CREATE INDEX shipment_item_product_idx
    ON shipment_item (product_id, shipment_id);

CREATE INDEX shipment_history_lookup_idx
    ON shipment_status_history (shipment_id, changed_at DESC);

CREATE INDEX audit_entity_time_idx
    ON audit_event (entity_name, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO application_role;
GRANT USAGE ON SCHEMA public TO fulfillment_role;
GRANT USAGE ON SCHEMA public TO reporting_role;

GRANT SELECT, INSERT, UPDATE ON customer TO application_role;
GRANT SELECT, INSERT, UPDATE ON customer_address TO application_role;
GRANT SELECT ON product TO application_role;
GRANT SELECT ON warehouse TO application_role;
GRANT SELECT, INSERT ON shipment TO application_role;
GRANT SELECT, INSERT ON shipment_item TO application_role;
GRANT SELECT ON shipment_status_history TO application_role;
GRANT SELECT, INSERT ON audit_event TO application_role;
GRANT SELECT ON application_setting TO application_role;

GRANT SELECT ON customer TO fulfillment_role;
GRANT SELECT ON customer_address TO fulfillment_role;
GRANT SELECT, INSERT, UPDATE ON warehouse TO fulfillment_role;
GRANT SELECT ON product TO fulfillment_role;
GRANT SELECT, INSERT, UPDATE ON inventory_item TO fulfillment_role;
GRANT SELECT, INSERT, UPDATE ON inventory_reservation TO fulfillment_role;
GRANT SELECT, INSERT, UPDATE ON shipment TO fulfillment_role;
GRANT SELECT, INSERT, UPDATE ON shipment_item TO fulfillment_role;
GRANT SELECT, INSERT ON shipment_status_history TO fulfillment_role;
GRANT SELECT, INSERT ON audit_event TO fulfillment_role;

GRANT SELECT ON customer TO reporting_role;
GRANT SELECT ON customer_address TO reporting_role;
GRANT SELECT ON warehouse TO reporting_role;
GRANT SELECT ON product TO reporting_role;
GRANT SELECT ON inventory_item TO reporting_role;
GRANT SELECT ON inventory_reservation TO reporting_role;
GRANT SELECT ON shipment TO reporting_role;
GRANT SELECT ON shipment_item TO reporting_role;
GRANT SELECT ON shipment_status_history TO reporting_role;
GRANT SELECT ON audit_event TO reporting_role;
GRANT SELECT ON application_setting TO reporting_role;

GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO application_role;
GRANT USAGE, SELECT ON SEQUENCE customer_address_address_id_seq TO application_role;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO application_role;
GRANT USAGE, SELECT ON SEQUENCE shipment_item_shipment_item_id_seq TO application_role;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO application_role;

GRANT USAGE, SELECT ON SEQUENCE warehouse_warehouse_id_seq TO fulfillment_role;
GRANT USAGE, SELECT ON SEQUENCE inventory_item_inventory_item_id_seq TO fulfillment_role;
GRANT USAGE, SELECT ON SEQUENCE inventory_reservation_reservation_id_seq TO fulfillment_role;
GRANT USAGE, SELECT ON SEQUENCE shipment_shipment_id_seq TO fulfillment_role;
GRANT USAGE, SELECT ON SEQUENCE shipment_item_shipment_item_id_seq TO fulfillment_role;
GRANT USAGE, SELECT ON SEQUENCE shipment_status_history_history_id_seq TO fulfillment_role;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO fulfillment_role;

REVOKE ALL ON application_setting FROM PUBLIC;
REVOKE ALL ON customer FROM PUBLIC;
REVOKE ALL ON customer_address FROM PUBLIC;
REVOKE ALL ON warehouse FROM PUBLIC;
REVOKE ALL ON product FROM PUBLIC;
REVOKE ALL ON inventory_item FROM PUBLIC;
REVOKE ALL ON inventory_reservation FROM PUBLIC;
REVOKE ALL ON shipment FROM PUBLIC;
REVOKE ALL ON shipment_item FROM PUBLIC;
REVOKE ALL ON shipment_status_history FROM PUBLIC;
REVOKE ALL ON audit_event FROM PUBLIC;