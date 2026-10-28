DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS operations_writer;
DROP ROLE IF EXISTS application_user;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE operations_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE customers
(
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0.00,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_activity_at timestamptz,
    created_by varchar(120) NOT NULL DEFAULT current_user,
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE customer_addresses
(
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    address_label varchar(40) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (customer_id, address_label)
);

CREATE TABLE product_catalog
(
    product_id bigserial PRIMARY KEY,
    stock_keeping_unit varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    product_status varchar(30) NOT NULL DEFAULT 'available',
    supplier_reference varchar(120),
    introduced_at date NOT NULL DEFAULT current_date,
    discontinued_at date,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE shipments
(
    shipment_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    shipping_address_id bigint NOT NULL REFERENCES customer_addresses(address_id),
    tracking_reference varchar(160) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(40) NOT NULL DEFAULT 'prepared',
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0.00,
    package_count integer NOT NULL DEFAULT 1,
    requested_at timestamptz NOT NULL DEFAULT now(),
    dispatched_at timestamptz,
    delivered_at timestamptz,
    delivery_notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE shipment_items
(
    shipment_item_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id),
    product_id bigint NOT NULL REFERENCES product_catalog(product_id),
    quantity integer NOT NULL,
    declared_unit_value numeric(18,2) NOT NULL,
    warehouse_location varchar(80),
    packed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (shipment_id, product_id)
);

CREATE TABLE invoices
(
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    shipment_id bigint REFERENCES shipments(shipment_id),
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'issued',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    issued_at timestamptz NOT NULL DEFAULT now(),
    due_at timestamptz,
    paid_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE invoice_lines
(
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id),
    product_id bigint REFERENCES product_catalog(product_id),
    line_description varchar(400) NOT NULL,
    quantity numeric(14,3) NOT NULL DEFAULT 1.000,
    unit_price numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    line_tax numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE audit_events
(
    audit_event_id bigserial PRIMARY KEY,
    event_timestamp timestamptz NOT NULL DEFAULT now(),
    actor_name varchar(160) NOT NULL DEFAULT current_user,
    entity_name varchar(160) NOT NULL,
    entity_identifier varchar(160),
    event_action varchar(80) NOT NULL,
    event_source varchar(160),
    request_reference varchar(160),
    severity_level varchar(30) NOT NULL DEFAULT 'information',
    event_message text NOT NULL,
    previous_value text,
    new_value text,
    client_address text,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX customers_status_activity_idx
    ON customers (customer_status, last_activity_at);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses (customer_id, is_primary);

CREATE INDEX product_catalog_category_status_idx
    ON product_catalog (category_name, product_status);

CREATE INDEX shipments_customer_status_idx
    ON shipments (customer_id, shipment_status, requested_at);

CREATE INDEX shipment_items_product_idx
    ON shipment_items (product_id, shipment_id);

CREATE INDEX invoices_customer_issued_idx
    ON invoices (customer_id, issued_at, invoice_status);

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id, product_id);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, event_timestamp);

REVOKE ALL PRIVILEGES ON SCHEMA public FROM application_user;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM operations_writer;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM reporting_reader;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO operations_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;

REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_catalog FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoices FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoice_lines FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO application_user;
GRANT SELECT, INSERT, UPDATE ON product_catalog TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipments TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO application_user;
GRANT SELECT, INSERT, UPDATE ON invoices TO application_user;
GRANT SELECT, INSERT, UPDATE ON invoice_lines TO application_user;
GRANT SELECT, INSERT ON audit_events TO application_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_catalog TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_items TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO operations_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_lines TO operations_writer;
GRANT SELECT, INSERT, UPDATE ON audit_events TO operations_writer;

GRANT SELECT ON customers TO reporting_reader;
GRANT SELECT ON customer_addresses TO reporting_reader;
GRANT SELECT ON product_catalog TO reporting_reader;
GRANT SELECT ON shipments TO reporting_reader;
GRANT SELECT ON shipment_items TO reporting_reader;
GRANT SELECT ON invoices TO reporting_reader;
GRANT SELECT ON invoice_lines TO reporting_reader;
GRANT SELECT ON audit_events TO reporting_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO operations_writer;

REVOKE INSERT, UPDATE, DELETE ON audit_events FROM reporting_reader;
REVOKE INSERT, UPDATE, DELETE ON audit_events FROM application_user;
GRANT SELECT, INSERT, UPDATE ON audit_events TO operations_writer;