DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS addresses;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_auditor;

CREATE USER app_reader
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE USER app_writer
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE USER app_auditor
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    address_type VARCHAR(20) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(100) NOT NULL,
    state_region VARCHAR(100),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT addresses_postal_code_valid
        CHECK (length(btrim(postal_code)) BETWEEN 3 AND 30)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL,
    phone VARCHAR(50),
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    preferred_address_id BIGINT REFERENCES addresses(address_id),
    profile_data JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT customers_status_valid
        CHECK (status IN ('active', 'inactive', 'blocked', 'prospect')),
    CONSTRAINT customers_email_valid
        CHECK (position('@' IN email) > 1),
    CONSTRAINT customers_name_valid
        CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0)
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES product_categories(category_id),
    category_code VARCHAR(50) NOT NULL,
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_categories_code_valid
        CHECK (length(btrim(category_code)) BETWEEN 2 AND 50),
    CONSTRAINT product_categories_name_valid
        CHECK (length(btrim(category_name)) > 0),
    CONSTRAINT product_categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES product_categories(category_id),
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid
        CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_stock_quantity_valid
        CHECK (stock_quantity >= 0),
    CONSTRAINT products_reorder_level_valid
        CHECK (reorder_level >= 0),
    CONSTRAINT products_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    invoice_number VARCHAR(60) NOT NULL,
    invoice_status VARCHAR(20) NOT NULL DEFAULT 'draft',
    issued_at TIMESTAMPTZ,
    due_at TIMESTAMPTZ,
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_amounts_valid
        CHECK (subtotal >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at),
    CONSTRAINT invoices_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES invoices(invoice_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    item_description VARCHAR(300) NOT NULL,
    quantity NUMERIC(12,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_discount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_discount_valid
        CHECK (line_discount >= 0),
    CONSTRAINT invoice_items_total_valid
        CHECK (line_total >= 0)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    invoice_id BIGINT REFERENCES invoices(invoice_id),
    shipping_address_id BIGINT NOT NULL REFERENCES addresses(address_id),
    tracking_number VARCHAR(150),
    carrier_name VARCHAR(100),
    shipment_status VARCHAR(20) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    estimated_delivery_at TIMESTAMPTZ,
    shipping_cost NUMERIC(14,2) NOT NULL DEFAULT 0,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'cancelled')),
    CONSTRAINT shipments_shipping_cost_valid
        CHECK (shipping_cost >= 0),
    CONSTRAINT shipments_delivery_dates_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipments(shipment_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_quantity_valid
        CHECK (quantity > 0)
);

CREATE TABLE audit_log (
    audit_log_id BIGSERIAL PRIMARY KEY,
    actor_name VARCHAR(150) NOT NULL,
    action_name VARCHAR(100) NOT NULL,
    entity_name VARCHAR(100) NOT NULL,
    entity_id BIGINT,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    client_address INET,
    old_values JSONB,
    new_values JSONB,
    correlation_id UUID,
    CONSTRAINT audit_log_actor_valid
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_log_action_valid
        CHECK (length(btrim(action_name)) > 0),
    CONSTRAINT audit_log_entity_valid
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE UNIQUE INDEX customers_external_reference_uq
    ON customers (external_reference);

CREATE UNIQUE INDEX customers_email_lower_uq
    ON customers (lower(email));

CREATE UNIQUE INDEX product_categories_code_uq
    ON product_categories (category_code);

CREATE UNIQUE INDEX products_sku_uq
    ON products (sku);

CREATE UNIQUE INDEX invoices_number_uq
    ON invoices (invoice_number);

CREATE UNIQUE INDEX shipments_tracking_number_uq
    ON shipments (tracking_number)
    WHERE tracking_number IS NOT NULL;

CREATE INDEX customers_status_registered_idx
    ON customers (status, registered_at DESC);

CREATE INDEX product_categories_parent_idx
    ON product_categories (parent_category_id);

CREATE INDEX products_category_active_idx
    ON products (category_id, is_active);

CREATE INDEX products_low_stock_idx
    ON products (stock_quantity, reorder_level)
    WHERE is_active = TRUE;

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, created_at DESC);

CREATE INDEX invoice_items_invoice_idx
    ON invoice_items (invoice_id);

CREATE INDEX shipments_customer_status_idx
    ON shipments (customer_id, shipment_status, created_at DESC);

CREATE INDEX shipment_items_shipment_idx
    ON shipment_items (shipment_id);

CREATE INDEX audit_log_entity_time_idx
    ON audit_log (entity_name, entity_id, event_time DESC);

CREATE INDEX audit_log_actor_time_idx
    ON audit_log (actor_name, event_time DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_auditor;

GRANT SELECT ON addresses TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON product_categories TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON invoice_items TO app_reader;
GRANT SELECT ON shipments TO app_reader;
GRANT SELECT ON shipment_items TO app_reader;
GRANT SELECT ON audit_log TO app_reader;

GRANT SELECT, INSERT, UPDATE ON addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO app_writer;
GRANT INSERT ON audit_log TO app_writer;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON invoices TO app_auditor;
GRANT SELECT ON invoice_items TO app_auditor;
GRANT SELECT ON shipments TO app_auditor;
GRANT SELECT ON shipment_items TO app_auditor;

GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_categories_category_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_items_invoice_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_items_shipment_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_log_id_seq TO app_writer;

REVOKE DELETE ON addresses FROM app_writer;
REVOKE DELETE ON customers FROM app_writer;
REVOKE DELETE ON products FROM app_writer;
REVOKE DELETE ON invoices FROM app_writer;
REVOKE DELETE ON shipments FROM app_writer;
REVOKE ALL ON audit_log FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_auditor;