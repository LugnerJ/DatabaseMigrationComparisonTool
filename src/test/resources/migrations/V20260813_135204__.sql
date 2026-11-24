DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS app_user;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_operator;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 5;

CREATE ROLE application_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE app_user (
    user_id bigint PRIMARY KEY,
    external_identifier varchar(128) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    display_name varchar(200) NOT NULL,
    password_digest varchar(512) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    account_number varchar(40) NOT NULL UNIQUE,
    legal_name varchar(300) NOT NULL,
    preferred_name varchar(200),
    primary_email varchar(320),
    primary_phone varchar(40),
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    lifetime_value numeric(20,2) NOT NULL DEFAULT 0.00,
    risk_score numeric(7,4) NOT NULL DEFAULT 0.0000,
    is_business boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_by bigint REFERENCES app_user(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id) ON DELETE CASCADE,
    address_type varchar(30) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, address_line_1, postal_code)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(30) NOT NULL UNIQUE,
    warehouse_name varchar(200) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    operating_timezone varchar(80) NOT NULL DEFAULT 'UTC',
    capacity_units bigint NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    opened_at date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(300) NOT NULL,
    product_description text,
    category_name varchar(150) NOT NULL,
    unit_price numeric(18,2) NOT NULL DEFAULT 0.00,
    cost_price numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0.00000,
    weight_grams numeric(12,3),
    reorder_threshold bigint NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    attributes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tag (
    tag_id bigint PRIMARY KEY,
    tag_name varchar(100) NOT NULL UNIQUE,
    tag_description varchar(500),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_tag (
    product_id bigint NOT NULL REFERENCES product(product_id) ON DELETE CASCADE,
    tag_id bigint NOT NULL REFERENCES tag(tag_id) ON DELETE CASCADE,
    assigned_by bigint REFERENCES app_user(user_id),
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(120),
    shipping_method varchar(100) NOT NULL,
    shipment_status varchar(40) NOT NULL DEFAULT 'pending',
    package_count bigint NOT NULL DEFAULT 1,
    total_weight_grams numeric(14,3) NOT NULL DEFAULT 0.000,
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    shipment_id bigint REFERENCES shipment(shipment_id),
    invoice_number varchar(50) NOT NULL UNIQUE,
    invoice_status varchar(40) NOT NULL DEFAULT 'draft',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(20,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(20,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(20,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(20,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(20,2) NOT NULL DEFAULT 0.00,
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    notes text,
    created_by bigint REFERENCES app_user(user_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES product(product_id),
    description varchar(500) NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1.0000,
    unit_price numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_rate numeric(8,5) NOT NULL DEFAULT 0.00000,
    tax_rate numeric(8,5) NOT NULL DEFAULT 0.00000,
    line_subtotal numeric(20,2) NOT NULL DEFAULT 0.00,
    line_tax numeric(20,2) NOT NULL DEFAULT 0.00,
    line_total numeric(20,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment (
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    payment_reference varchar(150) NOT NULL UNIQUE,
    payment_method varchar(50) NOT NULL,
    payment_status varchar(40) NOT NULL DEFAULT 'pending',
    amount numeric(20,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_name varchar(120),
    provider_transaction_id varchar(200),
    received_at timestamptz,
    reconciled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    actor_user_id bigint REFERENCES app_user(user_id),
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(200) NOT NULL,
    request_identifier varchar(150),
    event_summary varchar(1000) NOT NULL,
    event_details text,
    source_ip_text varchar(80),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_email_idx
    ON customer (lower(primary_email));

CREATE INDEX customer_created_at_idx
    ON customer (created_at DESC);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, is_primary);

CREATE INDEX product_category_active_idx
    ON product (category_name, is_discontinued);

CREATE INDEX product_tag_tag_idx
    ON product_tag (tag_id, product_id);

CREATE INDEX shipment_customer_status_idx
    ON shipment (customer_id, shipment_status, created_at DESC);

CREATE INDEX shipment_warehouse_date_idx
    ON shipment (warehouse_id, estimated_delivery_date);

CREATE INDEX invoice_customer_status_idx
    ON invoice (customer_id, invoice_status, issued_at DESC);

CREATE INDEX invoice_due_at_idx
    ON invoice (due_at, invoice_status);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id, invoice_id);

CREATE INDEX payment_customer_received_idx
    ON payment (customer_id, received_at DESC);

CREATE INDEX payment_invoice_status_idx
    ON payment (invoice_id, payment_status);

CREATE INDEX audit_entity_time_idx
    ON audit_event (entity_type, entity_identifier, occurred_at DESC);

REVOKE ALL ON TABLE app_user FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE tag FROM PUBLIC;
REVOKE ALL ON TABLE product_tag FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE invoice FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line FROM PUBLIC;
REVOKE ALL ON TABLE payment FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO migration_operator;

GRANT SELECT, INSERT, UPDATE ON app_user TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer TO application_writer;
GRANT SELECT, INSERT, UPDATE ON customer_address TO application_writer;
GRANT SELECT, INSERT, UPDATE ON warehouse TO application_writer;
GRANT SELECT, INSERT, UPDATE ON product TO application_writer;
GRANT SELECT, INSERT, UPDATE ON tag TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_tag TO application_writer;
GRANT SELECT, INSERT, UPDATE ON shipment TO application_writer;
GRANT SELECT, INSERT, UPDATE ON invoice TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_line TO application_writer;
GRANT SELECT, INSERT, UPDATE ON payment TO application_writer;
GRANT SELECT, INSERT ON audit_event TO application_writer;

GRANT SELECT ON app_user TO reporting_reader;
GRANT SELECT ON customer TO reporting_reader;
GRANT SELECT ON customer_address TO reporting_reader;
GRANT SELECT ON warehouse TO reporting_reader;
GRANT SELECT ON product TO reporting_reader;
GRANT SELECT ON tag TO reporting_reader;
GRANT SELECT ON product_tag TO reporting_reader;
GRANT SELECT ON shipment TO reporting_reader;
GRANT SELECT ON invoice TO reporting_reader;
GRANT SELECT ON invoice_line TO reporting_reader;
GRANT SELECT ON payment TO reporting_reader;
GRANT SELECT ON audit_event TO reporting_reader;

GRANT application_writer TO migration_operator;
GRANT reporting_reader TO migration_operator;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_reader;

REVOKE DELETE ON app_user FROM application_writer;
REVOKE DELETE ON customer FROM application_writer;
REVOKE DELETE ON customer_address FROM application_writer;
REVOKE DELETE ON warehouse FROM application_writer;
REVOKE DELETE ON product FROM application_writer;
REVOKE DELETE ON tag FROM application_writer;
REVOKE DELETE ON shipment FROM application_writer;
REVOKE DELETE ON invoice FROM application_writer;
REVOKE DELETE ON payment FROM application_writer;
REVOKE DELETE ON audit_event FROM application_writer;