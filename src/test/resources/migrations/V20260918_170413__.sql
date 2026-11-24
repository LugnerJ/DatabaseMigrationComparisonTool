DROP TABLE IF EXISTS project_audit_log;
DROP TABLE IF EXISTS invoice_line_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS product_prices;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS app_user_profiles;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE organizations
(
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    tax_identifier VARCHAR(80),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_legal_name_not_blank
        CHECK (length(btrim(legal_name)) > 0),
    CONSTRAINT organizations_display_name_not_blank
        CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE app_user_profiles
(
    user_profile_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_user_id UUID NOT NULL UNIQUE,
    username VARCHAR(120) NOT NULL UNIQUE,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    preferred_name VARCHAR(160),
    administrator BOOLEAN NOT NULL DEFAULT FALSE,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    last_authenticated_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_user_profiles_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT app_user_profiles_email_lowercase
        CHECK (email_address = lower(email_address))
);

CREATE TABLE customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_number VARCHAR(50) NOT NULL,
    legal_name VARCHAR(240) NOT NULL,
    contact_name VARCHAR(180),
    email_address VARCHAR(320),
    telephone_number VARCHAR(60),
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_organization_number_unique
        UNIQUE (organization_id, customer_number)
);

CREATE TABLE customer_addresses
(
    customer_address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_one VARCHAR(220) NOT NULL,
    address_line_two VARCHAR(220),
    city VARCHAR(120) NOT NULL,
    region_code VARCHAR(80),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_addresses_type_not_blank
        CHECK (length(btrim(address_type)) > 0),
    CONSTRAINT customer_addresses_country_format
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE warehouses
(
    warehouse_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    warehouse_code VARCHAR(40) NOT NULL,
    warehouse_name VARCHAR(180) NOT NULL,
    address_line_one VARCHAR(220) NOT NULL,
    address_line_two VARCHAR(220),
    city VARCHAR(120) NOT NULL,
    region_code VARCHAR(80),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    capacity_units NUMERIC(18,3) NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_country_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT warehouses_organization_code_unique
        UNIQUE (organization_id, warehouse_code)
);

CREATE TABLE products
(
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    product_sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(220) NOT NULL,
    description TEXT,
    unit_of_measure VARCHAR(30) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    reorder_level NUMERIC(18,3) NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_tax_rate_range
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_reorder_level_nonnegative
        CHECK (reorder_level >= 0),
    CONSTRAINT products_organization_sku_unique
        UNIQUE (organization_id, product_sku)
);

CREATE TABLE product_prices
(
    product_price_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    currency_code CHAR(3) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    effective_from TIMESTAMPTZ NOT NULL,
    effective_until TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_prices_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_prices_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT product_prices_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_prices_valid_period
        CHECK (effective_until IS NULL OR effective_until > effective_from),
    CONSTRAINT product_prices_product_currency_start_unique
        UNIQUE (product_id, currency_code, effective_from)
);

CREATE TABLE shipments
(
    shipment_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    shipment_reference VARCHAR(80) NOT NULL,
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    requested_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    dispatched_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipping_address_id BIGINT,
    notes TEXT,
    CONSTRAINT shipments_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_addresses (customer_address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipments_status_allowed
        CHECK (shipment_status IN ('pending','allocated','dispatched','delivered','cancelled')),
    CONSTRAINT shipments_delivery_sequence
        CHECK (delivered_at IS NULL OR dispatched_at IS NOT NULL),
    CONSTRAINT shipments_organization_reference_unique
        UNIQUE (organization_id, shipment_reference)
);

CREATE TABLE shipment_items
(
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    requested_quantity NUMERIC(18,3) NOT NULL,
    allocated_quantity NUMERIC(18,3) NOT NULL DEFAULT 0,
    shipped_quantity NUMERIC(18,3) NOT NULL DEFAULT 0,
    unit_price NUMERIC(18,4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipment_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT shipment_items_requested_positive
        CHECK (requested_quantity > 0),
    CONSTRAINT shipment_items_allocated_valid
        CHECK (allocated_quantity >= 0 AND allocated_quantity <= requested_quantity),
    CONSTRAINT shipment_items_shipped_valid
        CHECK (shipped_quantity >= 0 AND shipped_quantity <= allocated_quantity),
    CONSTRAINT shipment_items_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT shipment_items_shipment_product_unique
        UNIQUE (shipment_id, product_id)
);

CREATE TABLE invoices
(
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    shipment_id BIGINT,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(40) NOT NULL DEFAULT 'draft',
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    currency_code CHAR(3) NOT NULL,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    paid_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_status_allowed
        CHECK (invoice_status IN ('draft','issued','partially_paid','paid','void')),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_date >= invoice_date),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0 AND paid_amount >= 0),
    CONSTRAINT invoices_total_matches_components
        CHECK (total_amount = subtotal_amount + tax_amount),
    CONSTRAINT invoices_paid_not_greater_than_total
        CHECK (paid_amount <= total_amount),
    CONSTRAINT invoices_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_organization_number_unique
        UNIQUE (organization_id, invoice_number)
);

CREATE TABLE invoice_line_items
(
    invoice_line_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    description VARCHAR(300) NOT NULL,
    quantity NUMERIC(18,3) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal NUMERIC(18,2) NOT NULL,
    line_tax NUMERIC(18,2) NOT NULL,
    line_total NUMERIC(18,2) NOT NULL,
    CONSTRAINT invoice_line_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_line_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoice_line_items_line_number_positive
        CHECK (line_number > 0),
    CONSTRAINT invoice_line_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_line_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_line_items_tax_rate_range
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_line_items_amounts_nonnegative
        CHECK (line_subtotal >= 0 AND line_tax >= 0 AND line_total >= 0),
    CONSTRAINT invoice_line_items_total_matches_components
        CHECK (line_total = line_subtotal + line_tax),
    CONSTRAINT invoice_line_items_invoice_line_unique
        UNIQUE (invoice_id, line_number)
);

CREATE TABLE project_audit_log
(
    audit_log_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_user_profile_id BIGINT,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    action_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    client_application VARCHAR(160),
    source_ip_address INET,
    before_summary TEXT,
    after_summary TEXT,
    CONSTRAINT project_audit_log_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT project_audit_log_actor_fk
        FOREIGN KEY (actor_user_profile_id)
        REFERENCES app_user_profiles (user_profile_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT project_audit_log_entity_name_not_blank
        CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT project_audit_log_action_name_not_blank
        CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX customers_organization_active_idx
    ON customers (organization_id, active);

CREATE INDEX customer_addresses_customer_primary_idx
    ON customer_addresses (customer_id, is_primary);

CREATE INDEX products_organization_discontinued_idx
    ON products (organization_id, discontinued);

CREATE INDEX product_prices_product_effective_idx
    ON product_prices (product_id, effective_from DESC);

CREATE INDEX shipments_customer_status_idx
    ON shipments (customer_id, shipment_status, requested_at DESC);

CREATE INDEX shipments_warehouse_status_idx
    ON shipments (warehouse_id, shipment_status);

CREATE INDEX shipment_items_product_idx
    ON shipment_items (product_id);

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, invoice_date DESC);

CREATE INDEX invoices_due_date_idx
    ON invoices (due_date, invoice_status);

CREATE INDEX invoice_line_items_product_idx
    ON invoice_line_items (product_id);

CREATE INDEX project_audit_log_entity_lookup_idx
    ON project_audit_log (entity_name, entity_identifier, action_timestamp DESC);

CREATE INDEX project_audit_log_organization_time_idx
    ON project_audit_log (organization_id, action_timestamp DESC);

ALTER TABLE organizations OWNER TO app_owner;
ALTER TABLE app_user_profiles OWNER TO app_owner;
ALTER TABLE customers OWNER TO app_owner;
ALTER TABLE customer_addresses OWNER TO app_owner;
ALTER TABLE warehouses OWNER TO app_owner;
ALTER TABLE products OWNER TO app_owner;
ALTER TABLE product_prices OWNER TO app_owner;
ALTER TABLE shipments OWNER TO app_owner;
ALTER TABLE shipment_items OWNER TO app_owner;
ALTER TABLE invoices OWNER TO app_owner;
ALTER TABLE invoice_line_items OWNER TO app_owner;
ALTER TABLE project_audit_log OWNER TO app_owner;

REVOKE ALL ON TABLE organizations FROM PUBLIC;
REVOKE ALL ON TABLE app_user_profiles FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_prices FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_line_items FROM PUBLIC;
REVOKE ALL ON TABLE project_audit_log FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON app_user_profiles TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON customer_addresses TO app_reader;
GRANT SELECT ON warehouses TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON product_prices TO app_reader;
GRANT SELECT ON shipments TO app_reader;
GRANT SELECT ON shipment_items TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON invoice_line_items TO app_reader;
GRANT SELECT ON project_audit_log TO app_reader;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app_user_profiles TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON warehouses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product_prices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_line_items TO app_writer;
GRANT SELECT, INSERT ON project_audit_log TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_user_profiles TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_prices TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_items TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoices TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_line_items TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_audit_log TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE app_user_profiles_user_profile_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_addresses_customer_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE warehouses_warehouse_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_prices_product_price_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipment_items_shipment_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_line_items_invoice_line_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE project_audit_log_audit_log_id_seq TO app_writer;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_owner;