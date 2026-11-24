DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    billing_address text,
    shipping_address text,
    marketing_consent boolean NOT NULL DEFAULT false,
    account_balance numeric(14,2) NOT NULL DEFAULT 0.00,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE product_categories (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(50) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT product_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES product_categories (category_id)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    stock_keeping_unit varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    wholesale_price numeric(14,2),
    currency_code char(3) NOT NULL DEFAULT 'USD',
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    is_discontinued boolean NOT NULL DEFAULT false,
    supplier_reference varchar(120),
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id)
        REFERENCES product_categories (category_id)
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(40) NOT NULL DEFAULT 'pending',
    shipping_address text NOT NULL,
    estimated_delivery_date date,
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipments_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
);

CREATE TABLE shipment_items (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    item_weight numeric(12,3),
    warehouse_location varchar(100),
    picked_at timestamptz,
    packed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id),
    CONSTRAINT shipment_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT shipment_items_unique_product
        UNIQUE (shipment_id, product_id)
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(40) NOT NULL DEFAULT 'draft',
    issued_at timestamptz,
    due_at timestamptz,
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    amount_paid numeric(14,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_lines_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    CONSTRAINT invoice_lines_unique_number
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    event_uuid uuid NOT NULL UNIQUE,
    actor_identifier varchar(160),
    event_action varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(160),
    request_identifier varchar(160),
    source_ip_address varchar(64),
    event_payload text,
    severity varchar(30) NOT NULL DEFAULT 'info',
    occurred_at timestamptz NOT NULL DEFAULT now(),
    processed_at timestamptz,
    processing_status varchar(30) NOT NULL DEFAULT 'pending'
);

CREATE INDEX customers_status_idx
    ON customers (customer_status);

CREATE INDEX customers_created_at_idx
    ON customers (created_at);

CREATE INDEX product_categories_parent_idx
    ON product_categories (parent_category_id);

CREATE INDEX products_category_idx
    ON products (category_id);

CREATE INDEX products_active_name_idx
    ON products (is_discontinued, product_name);

CREATE INDEX shipments_customer_idx
    ON shipments (customer_id);

CREATE INDEX shipments_status_idx
    ON shipments (shipment_status);

CREATE INDEX shipment_items_product_idx
    ON shipment_items (product_id);

CREATE INDEX invoices_customer_idx
    ON invoices (customer_id);

CREATE INDEX invoices_status_due_idx
    ON invoices (invoice_status, due_at);

CREATE INDEX invoice_lines_product_idx
    ON invoice_lines (product_id);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_identifier);

CREATE INDEX audit_events_occurred_at_idx
    ON audit_events (occurred_at);

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_categories TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipment_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_lines TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_lines TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE product_categories TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE shipment_items TO app_reader;
GRANT SELECT ON TABLE invoices TO app_reader;
GRANT SELECT ON TABLE invoice_lines TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

REVOKE DELETE ON TABLE customers FROM app_writer;
REVOKE DELETE ON TABLE product_categories FROM app_writer;
REVOKE DELETE ON TABLE products FROM app_writer;
REVOKE DELETE ON TABLE shipments FROM app_writer;
REVOKE DELETE ON TABLE shipment_items FROM app_writer;
REVOKE DELETE ON TABLE invoices FROM app_writer;
REVOKE DELETE ON TABLE invoice_lines FROM app_writer;
REVOKE DELETE ON TABLE audit_events FROM app_writer;

GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO app_writer;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM app_reader;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_owner;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;