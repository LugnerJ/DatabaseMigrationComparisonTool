DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS product_category;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_service;

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE product_category (
    category_id bigserial PRIMARY KEY,
    category_code varchar(40) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    description text,
    parent_category_id bigint REFERENCES product_category(category_id),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    customer_number varchar(40) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    given_name varchar(120) NOT NULL,
    family_name varchar(120) NOT NULL,
    phone_number varchar(40),
    date_of_birth date,
    status varchar(30) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    notes text
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type varchar(30) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    contact_email varchar(320),
    contact_phone varchar(40),
    capacity_units integer NOT NULL DEFAULT 0,
    is_operational boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_id bigint NOT NULL REFERENCES product_category(category_id),
    default_warehouse_id bigint REFERENCES warehouse(warehouse_id),
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(12,3),
    available_quantity integer NOT NULL DEFAULT 0,
    reserved_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    order_number varchar(50) NOT NULL UNIQUE,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    billing_address_id bigint REFERENCES customer_address(address_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    payment_status varchar(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    requested_delivery_date date,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    cancellation_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    warehouse_id bigint REFERENCES warehouse(warehouse_id),
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, line_number)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    shipment_number varchar(60) NOT NULL UNIQUE,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    carrier_name varchar(120),
    service_level varchar(80),
    tracking_number varchar(160),
    shipment_status varchar(40) NOT NULL DEFAULT 'created',
    shipped_at timestamptz,
    estimated_delivery_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(18,2) NOT NULL DEFAULT 0,
    recipient_name varchar(240) NOT NULL,
    recipient_address text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment (
    payment_id bigserial PRIMARY KEY,
    payment_reference varchar(100) NOT NULL UNIQUE,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    payment_method varchar(40) NOT NULL,
    payment_status varchar(40) NOT NULL DEFAULT 'initiated',
    provider_name varchar(100),
    provider_reference varchar(160),
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    authorized_at timestamptz,
    captured_at timestamptz,
    refunded_at timestamptz,
    failure_message text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    invoice_number varchar(60) NOT NULL UNIQUE,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    invoice_status varchar(40) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    billing_name varchar(240) NOT NULL,
    billing_address text NOT NULL,
    issued_at timestamptz,
    paid_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    order_item_id bigint REFERENCES order_item(order_item_id),
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    line_subtotal numeric(18,2) NOT NULL,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_uuid uuid NOT NULL UNIQUE,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_type varchar(80) NOT NULL,
    actor_name varchar(160),
    request_reference varchar(160),
    event_payload text,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_system varchar(100) NOT NULL DEFAULT 'migration',
    severity varchar(30) NOT NULL DEFAULT 'info'
);

CREATE INDEX customer_order_customer_id_idx
    ON customer_order (customer_id);

CREATE INDEX customer_order_status_created_at_idx
    ON customer_order (order_status, created_at);

CREATE INDEX order_item_product_id_idx
    ON order_item (product_id);

CREATE INDEX shipment_order_id_idx
    ON shipment (order_id);

CREATE INDEX shipment_tracking_number_idx
    ON shipment (tracking_number);

CREATE INDEX payment_order_id_status_idx
    ON payment (order_id, payment_status);

CREATE INDEX invoice_customer_id_issue_date_idx
    ON invoice (customer_id, issue_date);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_id, event_timestamp);

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_service;

GRANT SELECT
ON product_category, customer, customer_address, warehouse, product,
   customer_order, order_item, shipment, payment, invoice, invoice_line,
   audit_event
TO migration_readonly;

GRANT SELECT, INSERT, UPDATE
ON product_category, customer, customer_address, warehouse, product,
   customer_order, order_item, shipment, payment, invoice, invoice_line,
   audit_event
TO migration_writer;

GRANT SELECT, INSERT, UPDATE
ON customer, customer_address, customer_order, order_item, shipment,
   payment, invoice, invoice_line, audit_event
TO migration_service;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO migration_writer;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO migration_service;

REVOKE DELETE
ON product_category, customer, customer_address, warehouse, product,
   customer_order, order_item, shipment, payment, invoice, invoice_line,
   audit_event
FROM migration_writer;

REVOKE DELETE
ON customer, customer_address, customer_order, order_item, shipment,
   payment, invoice, invoice_line, audit_event
FROM migration_service;

GRANT migration_readonly TO migration_service;

COMMENT ON TABLE customer IS 'Registered customers and their account lifecycle information';
COMMENT ON TABLE customer_order IS 'Commercial orders submitted by customers';
COMMENT ON TABLE audit_event IS 'Application-level audit records for important business operations';