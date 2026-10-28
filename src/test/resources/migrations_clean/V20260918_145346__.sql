DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_contact;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS migration_admin;

CREATE ROLE migration_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE application_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE application_writer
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
    NOINHERIT;

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL UNIQUE,
    warehouse_name varchar(200) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    available_units integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    opened_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_code_nonempty CHECK (length(trim(warehouse_code)) > 0),
    CONSTRAINT warehouse_capacity_valid CHECK (capacity_units >= 0 AND available_units >= 0 AND available_units <= capacity_units),
    CONSTRAINT warehouse_country_valid CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    tax_identifier varchar(80),
    customer_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_reference_nonempty CHECK (length(trim(external_reference)) > 0),
    CONSTRAINT customer_name_nonempty CHECK (length(trim(legal_name)) > 0 AND length(trim(display_name)) > 0),
    CONSTRAINT customer_status_valid CHECK (customer_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customer_credit_limit_valid CHECK (credit_limit >= 0),
    CONSTRAINT customer_currency_valid CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_contact (
    contact_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    contact_type varchar(24) NOT NULL,
    contact_value varchar(240) NOT NULL,
    contact_label varchar(120),
    is_primary boolean NOT NULL DEFAULT false,
    verified_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT contact_type_valid CHECK (contact_type IN ('email', 'phone', 'mobile', 'billing', 'shipping')),
    CONSTRAINT contact_value_nonempty CHECK (length(trim(contact_value)) > 0)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    product_status varchar(24) NOT NULL DEFAULT 'active',
    unit_of_measure varchar(24) NOT NULL DEFAULT 'unit',
    unit_price numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    supplier_reference varchar(120),
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_nonempty CHECK (length(trim(sku)) > 0),
    CONSTRAINT product_name_nonempty CHECK (length(trim(product_name)) > 0),
    CONSTRAINT product_status_valid CHECK (product_status IN ('draft', 'active', 'discontinued', 'archived')),
    CONSTRAINT product_price_valid CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_reorder_level_valid CHECK (reorder_level >= 0)
);

CREATE TABLE invoice (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    invoice_number varchar(64) NOT NULL UNIQUE,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    invoice_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL DEFAULT (CURRENT_DATE + INTERVAL '30 days'),
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    discount_total numeric(18,2) NOT NULL DEFAULT 0,
    grand_total numeric(18,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_number_nonempty CHECK (length(trim(invoice_number)) > 0),
    CONSTRAINT invoice_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_dates_valid CHECK (due_date >= invoice_date),
    CONSTRAINT invoice_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoice_amounts_valid CHECK (subtotal >= 0 AND tax_total >= 0 AND discount_total >= 0 AND grand_total = subtotal + tax_total - discount_total)
);

CREATE TABLE invoice_line (
    invoice_line_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice(invoice_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    line_number integer NOT NULL,
    quantity numeric(18,4) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    description varchar(500),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_line_order_unique UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_line_number_valid CHECK (line_number > 0),
    CONSTRAINT invoice_line_quantity_valid CHECK (quantity > 0),
    CONSTRAINT invoice_line_price_valid CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT invoice_line_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT invoice_line_total_valid CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount)
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    invoice_id bigint REFERENCES invoice(invoice_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    tracking_number varchar(120) UNIQUE,
    shipment_status varchar(24) NOT NULL DEFAULT 'pending',
    shipping_method varchar(48) NOT NULL,
    shipped_at timestamptz,
    delivered_at timestamptz,
    destination_address text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_valid CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipment_method_nonempty CHECK (length(trim(shipping_method)) > 0),
    CONSTRAINT shipment_delivery_dates_valid CHECK (delivered_at IS NULL OR shipped_at IS NOT NULL AND delivered_at >= shipped_at)
);

CREATE TABLE shipment_item (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    quantity numeric(18,4) NOT NULL,
    picked_at timestamptz,
    packed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_item_quantity_valid CHECK (quantity > 0),
    CONSTRAINT shipment_item_process_dates_valid CHECK (packed_at IS NULL OR picked_at IS NOT NULL AND packed_at >= picked_at)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(120) NOT NULL,
    entity_id bigint NOT NULL,
    event_type varchar(64) NOT NULL,
    actor_name varchar(160) NOT NULL,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    correlation_key varchar(120),
    old_values json,
    new_values json,
    event_description text,
    CONSTRAINT audit_entity_name_nonempty CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_event_type_nonempty CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_actor_nonempty CHECK (length(trim(actor_name)) > 0)
);

CREATE INDEX customer_status_idx ON customer (customer_status, created_at);
CREATE INDEX customer_contact_customer_idx ON customer_contact (customer_id, contact_type);
CREATE INDEX product_status_idx ON product (product_status, product_name);
CREATE INDEX invoice_customer_date_idx ON invoice (customer_id, invoice_date DESC);
CREATE INDEX invoice_status_due_date_idx ON invoice (invoice_status, due_date);
CREATE INDEX invoice_line_product_idx ON invoice_line (product_id, invoice_id);
CREATE INDEX shipment_customer_status_idx ON shipment (customer_id, shipment_status);
CREATE INDEX shipment_warehouse_status_idx ON shipment (warehouse_id, shipment_status);
CREATE INDEX shipment_item_product_idx ON shipment_item (product_id, shipment_id);
CREATE INDEX audit_entity_time_idx ON audit_event (entity_name, entity_id, event_time DESC);
CREATE INDEX audit_event_type_time_idx ON audit_event (event_type, event_time DESC);

REVOKE ALL ON TABLE warehouse, customer, customer_contact, product, invoice, invoice_line, shipment, shipment_item, audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE warehouse, customer, customer_contact, product, invoice, invoice_line, shipment, shipment_item, audit_event TO application_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE warehouse, customer, customer_contact, product, invoice, invoice_line, shipment, shipment_item TO application_writer;
GRANT INSERT ON TABLE audit_event TO application_writer;
GRANT SELECT ON TABLE customer, product, invoice, invoice_line, shipment, shipment_item, warehouse TO reporting_user;
GRANT SELECT ON TABLE warehouse, customer, customer_contact, product, invoice, invoice_line, shipment, shipment_item, audit_event TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON TABLE warehouse, customer, customer_contact, product, invoice, invoice_line, shipment, shipment_item, audit_event TO migration_admin;

GRANT application_reader TO application_writer;
GRANT application_reader TO reporting_user;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM application_reader;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM reporting_user;
REVOKE UPDATE, DELETE ON TABLE customer, product, invoice, invoice_line, shipment, shipment_item, warehouse FROM application_reader;