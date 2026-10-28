DROP ROLE IF EXISTS analytics_reader;
DROP ROLE IF EXISTS operations_writer;
DROP ROLE IF EXISTS application_service;
DROP ROLE IF EXISTS migration_owner;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE application_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE operations_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE analytics_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    customer_number varchar(40) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    telephone_number varchar(48),
    tax_identifier varchar(80),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_address (
    customer_address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type varchar(24) NOT NULL,
    recipient_name varchar(180) NOT NULL,
    street_address varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, street_address, postal_code)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    unit_of_measure varchar(24) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    cost_price numeric(18,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    reorder_level numeric(18,4) NOT NULL DEFAULT 0.0000,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_category (
    product_id bigint NOT NULL REFERENCES product(product_id),
    category_name varchar(120) NOT NULL,
    category_path varchar(480) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_name)
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    invoice_number varchar(48) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    billing_address_id bigint REFERENCES customer_address(customer_address_id),
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    invoice_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(18,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(18,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    line_number integer NOT NULL,
    description varchar(300) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,4) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    shipment_number varchar(48) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    shipping_address_id bigint REFERENCES customer_address(customer_address_id),
    invoice_id bigint REFERENCES invoice(invoice_id),
    shipment_status varchar(32) NOT NULL DEFAULT 'pending',
    carrier_name varchar(120),
    tracking_number varchar(160),
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_item (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity numeric(18,4) NOT NULL,
    picked_at timestamptz,
    packed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (shipment_id, product_id)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(160) NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    operation_summary text NOT NULL,
    source_application varchar(160),
    source_address varchar(160),
    successful boolean NOT NULL DEFAULT true
);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type, is_default);

CREATE INDEX product_active_name_idx
    ON product (active, product_name);

CREATE INDEX invoice_customer_date_idx
    ON invoice (customer_id, invoice_date DESC);

CREATE INDEX invoice_status_due_date_idx
    ON invoice (invoice_status, due_date);

CREATE INDEX invoice_line_product_idx
    ON invoice_line (product_id, invoice_id);

CREATE INDEX shipment_customer_status_idx
    ON shipment (customer_id, shipment_status, created_at DESC);

CREATE INDEX shipment_warehouse_status_idx
    ON shipment (warehouse_id, shipment_status, created_at DESC);

CREATE INDEX shipment_item_product_idx
    ON shipment_item (product_id, shipment_id);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier, event_timestamp DESC);

GRANT USAGE ON SCHEMA public TO application_service;
GRANT USAGE ON SCHEMA public TO operations_writer;
GRANT USAGE ON SCHEMA public TO analytics_reader;

GRANT SELECT, INSERT, UPDATE ON customer TO application_service;
GRANT SELECT, INSERT, UPDATE ON customer_address TO application_service;
GRANT SELECT, INSERT, UPDATE ON invoice TO application_service;
GRANT SELECT, INSERT, UPDATE ON invoice_line TO application_service;
GRANT SELECT, INSERT, UPDATE ON shipment TO application_service;
GRANT SELECT, INSERT, UPDATE ON shipment_item TO application_service;
GRANT SELECT ON product TO application_service;
GRANT SELECT ON product_category TO application_service;
GRANT SELECT ON warehouse TO application_service;
GRANT INSERT ON audit_event TO application_service;

GRANT SELECT, INSERT, UPDATE, DELETE ON customer TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_address TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_category TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_item TO operations_writer;
GRANT SELECT, INSERT, UPDATE ON audit_event TO operations_writer;

GRANT SELECT ON customer TO analytics_reader;
GRANT SELECT ON customer_address TO analytics_reader;
GRANT SELECT ON product TO analytics_reader;
GRANT SELECT ON product_category TO analytics_reader;
GRANT SELECT ON warehouse TO analytics_reader;
GRANT SELECT ON invoice TO analytics_reader;
GRANT SELECT ON invoice_line TO analytics_reader;
GRANT SELECT ON shipment TO analytics_reader;
GRANT SELECT ON shipment_item TO analytics_reader;
GRANT SELECT ON audit_event TO analytics_reader;

GRANT ALL PRIVILEGES ON warehouse TO migration_owner;
GRANT ALL PRIVILEGES ON customer TO migration_owner;
GRANT ALL PRIVILEGES ON customer_address TO migration_owner;
GRANT ALL PRIVILEGES ON product TO migration_owner;
GRANT ALL PRIVILEGES ON product_category TO migration_owner;
GRANT ALL PRIVILEGES ON invoice TO migration_owner;
GRANT ALL PRIVILEGES ON invoice_line TO migration_owner;
GRANT ALL PRIVILEGES ON shipment TO migration_owner;
GRANT ALL PRIVILEGES ON shipment_item TO migration_owner;
GRANT ALL PRIVILEGES ON audit_event TO migration_owner;