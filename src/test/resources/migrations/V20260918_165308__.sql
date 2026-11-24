DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS shipment_items_id_seq;
DROP SEQUENCE IF EXISTS shipments_id_seq;
DROP SEQUENCE IF EXISTS invoice_lines_id_seq;
DROP SEQUENCE IF EXISTS invoices_id_seq;
DROP SEQUENCE IF EXISTS product_tags_id_seq;
DROP SEQUENCE IF EXISTS tags_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS customer_addresses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS application_readonly;

CREATE ROLE application_readonly;
CREATE ROLE migration_writer;
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE customer_addresses_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE tags_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE product_tags_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE invoices_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE invoice_lines_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE shipments_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE shipment_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY DEFAULT nextval('customers_id_seq'),
    external_reference uuid NOT NULL UNIQUE,
    email text NOT NULL UNIQUE,
    display_name text NOT NULL,
    account_status text NOT NULL DEFAULT 'active',
    preferred_currency character(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0.00,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customers_status_allowed
        CHECK (account_status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_lifetime_value_nonnegative
        CHECK (lifetime_value >= 0)
);

CREATE TABLE customer_addresses (
    address_id bigint PRIMARY KEY DEFAULT nextval('customer_addresses_id_seq'),
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_type text NOT NULL DEFAULT 'shipping',
    recipient_name text NOT NULL,
    address_line_one text NOT NULL,
    address_line_two text,
    locality text NOT NULL,
    administrative_area text,
    postal_code text NOT NULL,
    country_code character(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_addresses_type_allowed
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_addresses_country_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY DEFAULT nextval('products_id_seq'),
    sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    description text,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL DEFAULT 0.00,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative
        CHECK (cost_price >= 0),
    CONSTRAINT products_inventory_nonnegative
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE tags (
    tag_id bigint PRIMARY KEY DEFAULT nextval('tags_id_seq'),
    tag_name text NOT NULL UNIQUE,
    tag_description text,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE product_tags (
    product_tag_id bigint PRIMARY KEY DEFAULT nextval('product_tags_id_seq'),
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    tag_id bigint NOT NULL REFERENCES tags(tag_id) ON DELETE CASCADE,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    assigned_by text NOT NULL DEFAULT current_user,
    CONSTRAINT product_tags_unique_assignment
        UNIQUE (product_id, tag_id)
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY DEFAULT nextval('invoices_id_seq'),
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    invoice_number text NOT NULL UNIQUE,
    invoice_status text NOT NULL DEFAULT 'draft',
    invoice_currency character(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(18,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(18,2) NOT NULL DEFAULT 0.00,
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoices_status_allowed
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_currency_format
        CHECK (invoice_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT invoices_discount_nonnegative
        CHECK (discount_total >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_total >= 0),
    CONSTRAINT invoices_total_nonnegative
        CHECK (grand_total >= 0),
    CONSTRAINT invoices_dates_ordered
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigint PRIMARY KEY DEFAULT nextval('invoice_lines_id_seq'),
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    line_description text NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    line_discount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_tax numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT invoice_lines_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_discount_nonnegative
        CHECK (line_discount >= 0),
    CONSTRAINT invoice_lines_tax_nonnegative
        CHECK (line_tax >= 0),
    CONSTRAINT invoice_lines_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY DEFAULT nextval('shipments_id_seq'),
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    invoice_id bigint REFERENCES invoices(invoice_id) ON DELETE SET NULL,
    tracking_number text UNIQUE,
    carrier_name text,
    shipment_status text NOT NULL DEFAULT 'pending',
    shipping_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipments_status_allowed
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipments_delivery_order
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_items (
    shipment_item_id bigint PRIMARY KEY DEFAULT nextval('shipment_items_id_seq'),
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity integer NOT NULL,
    picked_at timestamptz,
    packed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT shipment_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_packing_order
        CHECK (packed_at IS NULL OR picked_at IS NULL OR packed_at >= picked_at),
    CONSTRAINT shipment_items_unique_product
        UNIQUE (shipment_id, product_id)
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY DEFAULT nextval('audit_events_id_seq'),
    entity_type text NOT NULL,
    entity_id bigint NOT NULL,
    event_name text NOT NULL,
    actor_name text NOT NULL DEFAULT current_user,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    request_identifier uuid,
    event_timestamp timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT audit_events_entity_type_not_empty
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT audit_events_event_name_not_empty
        CHECK (length(trim(event_name)) > 0)
);

CREATE INDEX customers_status_created_idx
    ON customers (account_status, created_at DESC);

CREATE INDEX customer_addresses_customer_type_idx
    ON customer_addresses (customer_id, address_type, is_default DESC);

CREATE INDEX products_active_name_idx
    ON products (is_active, product_name);

CREATE INDEX products_inventory_reorder_idx
    ON products (inventory_quantity, reorder_threshold)
    WHERE is_active = true;

CREATE INDEX product_tags_tag_product_idx
    ON product_tags (tag_id, product_id);

CREATE INDEX invoices_customer_status_date_idx
    ON invoices (customer_id, invoice_status, created_at DESC);

CREATE INDEX invoices_due_at_idx
    ON invoices (due_at)
    WHERE invoice_status IN ('issued', 'partially_paid');

CREATE INDEX invoice_lines_invoice_product_idx
    ON invoice_lines (invoice_id, product_id);

CREATE INDEX shipments_customer_status_idx
    ON shipments (customer_id, shipment_status, created_at DESC);

CREATE INDEX shipments_tracking_number_lower_idx
    ON shipments (lower(tracking_number))
    WHERE tracking_number IS NOT NULL;

CREATE INDEX shipment_items_product_idx
    ON shipment_items (product_id, shipment_id);

CREATE INDEX audit_events_entity_timestamp_idx
    ON audit_events (entity_type, entity_id, event_timestamp DESC);

CREATE INDEX audit_events_event_name_timestamp_idx
    ON audit_events (event_name, event_timestamp DESC);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE tags FROM PUBLIC;
REVOKE ALL ON TABLE product_tags FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

REVOKE ALL ON SEQUENCE customers_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE customer_addresses_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE products_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE tags_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE product_tags_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE invoices_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE invoice_lines_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE shipments_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE shipment_items_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE audit_events_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_readonly;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON customers TO application_readonly;
GRANT SELECT ON customer_addresses TO application_readonly;
GRANT SELECT ON products TO application_readonly;
GRANT SELECT ON tags TO application_readonly;
GRANT SELECT ON product_tags TO application_readonly;
GRANT SELECT ON invoices TO application_readonly;
GRANT SELECT ON invoice_lines TO application_readonly;
GRANT SELECT ON shipments TO application_readonly;
GRANT SELECT ON shipment_items TO application_readonly;
GRANT SELECT ON audit_events TO application_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tags TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_tags TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_lines TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_items TO application_user;
GRANT SELECT, INSERT ON audit_events TO application_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tags TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_tags TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_lines TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_items TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO migration_writer;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON customer_addresses TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON invoices TO reporting_user;
GRANT SELECT ON invoice_lines TO reporting_user;
GRANT SELECT ON shipments TO reporting_user;
GRANT SELECT ON shipment_items TO reporting_user;
GRANT SELECT ON audit_events TO reporting_user;

GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE tags_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE product_tags_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE invoices_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE invoice_lines_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE shipments_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE shipment_items_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE audit_events_id_seq TO application_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_writer;
GRANT application_readonly TO application_user;
GRANT application_readonly TO reporting_user;
GRANT migration_writer TO application_user;