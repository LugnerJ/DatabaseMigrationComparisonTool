DROP INDEX IF EXISTS app.organizations_active_idx;
DROP INDEX IF EXISTS app.addresses_organization_idx;
DROP INDEX IF EXISTS app.customers_organization_status_idx;
DROP INDEX IF EXISTS app.products_organization_active_idx;
DROP INDEX IF EXISTS app.orders_customer_status_idx;
DROP INDEX IF EXISTS app.orders_organization_created_idx;
DROP INDEX IF EXISTS app.order_items_product_idx;
DROP INDEX IF EXISTS app.shipments_order_status_idx;
DROP INDEX IF EXISTS app.invoices_organization_status_idx;
DROP INDEX IF EXISTS app.audit_events_entity_idx;
DROP TABLE IF EXISTS app.audit_events;
DROP TABLE IF EXISTS app.invoice_items;
DROP TABLE IF EXISTS app.invoices;
DROP TABLE IF EXISTS app.shipment_items;
DROP TABLE IF EXISTS app.shipments;
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.customers;
DROP TABLE IF EXISTS app.addresses;
DROP TABLE IF EXISTS app.organizations;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_owner;
CREATE SCHEMA IF NOT EXISTS app;
CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE USER app_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    organization_name VARCHAR(200) NOT NULL,
    industry_name VARCHAR(120),
    billing_email VARCHAR(320),
    telephone_number VARCHAR(40),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app.organizations (organization_id),
    address_label VARCHAR(80) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city_name VARCHAR(120) NOT NULL,
    region_name VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app.organizations (organization_id),
    customer_number VARCHAR(60) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    preferred_address_id BIGINT REFERENCES app.addresses (address_id),
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at TIMESTAMPTZ,
    CONSTRAINT customers_organization_number_key UNIQUE (organization_id, customer_number),
    CONSTRAINT customers_organization_email_key UNIQUE (organization_id, email_address)
);
CREATE TABLE app.products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app.organizations (organization_id),
    product_sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(18,4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_sku_key UNIQUE (organization_id, product_sku)
);
CREATE TABLE app.orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app.organizations (organization_id),
    customer_id BIGINT NOT NULL REFERENCES app.customers (customer_id),
    billing_address_id BIGINT REFERENCES app.addresses (address_id),
    shipping_address_id BIGINT REFERENCES app.addresses (address_id),
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_organization_number_key UNIQUE (organization_id, order_number)
);
CREATE TABLE app.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders (order_id),
    product_id BIGINT NOT NULL REFERENCES app.products (product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    line_total_amount NUMERIC(18,4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id)
);
CREATE TABLE app.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.orders (order_id),
    shipping_address_id BIGINT REFERENCES app.addresses (address_id),
    carrier_name VARCHAR(100),
    service_name VARCHAR(100),
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'created',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app.shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES app.shipments (shipment_id),
    order_item_id BIGINT NOT NULL REFERENCES app.order_items (order_item_id),
    quantity INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_order_item_key UNIQUE (shipment_id, order_item_id)
);
CREATE TABLE app.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app.organizations (organization_id),
    order_id BIGINT NOT NULL REFERENCES app.orders (order_id),
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'issued',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    net_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    gross_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    CONSTRAINT invoices_organization_number_key UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_order_key UNIQUE (order_id)
);
CREATE TABLE app.invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app.invoices (invoice_id),
    product_id BIGINT REFERENCES app.products (product_id),
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18,4) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    line_total_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT REFERENCES app.organizations (organization_id),
    actor_name VARCHAR(200) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(100) NOT NULL,
    entity_id BIGINT,
    event_summary VARCHAR(500) NOT NULL,
    event_details TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX organizations_active_idx
    ON app.organizations (is_active, organization_name);
CREATE INDEX addresses_organization_idx
    ON app.addresses (organization_id, city_name, country_code);
CREATE INDEX customers_organization_status_idx
    ON app.customers (organization_id, customer_status, last_name, first_name);
CREATE INDEX products_organization_active_idx
    ON app.products (organization_id, is_discontinued, product_name);
CREATE INDEX orders_customer_status_idx
    ON app.orders (customer_id, order_status, created_at);
CREATE INDEX orders_organization_created_idx
    ON app.orders (organization_id, created_at);
CREATE INDEX order_items_product_idx
    ON app.order_items (product_id, order_id);
CREATE INDEX shipments_order_status_idx
    ON app.shipments (order_id, shipment_status);
CREATE INDEX invoices_organization_status_idx
    ON app.invoices (organization_id, invoice_status, issued_at);
CREATE INDEX audit_events_entity_idx
    ON app.audit_events (entity_name, entity_id, occurred_at);
GRANT USAGE ON SCHEMA app TO app_owner;
GRANT USAGE ON SCHEMA app TO app_writer;
GRANT USAGE ON SCHEMA app TO app_readonly;
GRANT USAGE ON SCHEMA app TO app_service;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.invoice_items TO app_writer;
GRANT SELECT, INSERT ON app.audit_events TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON app.audit_events TO app_service;
GRANT SELECT, INSERT, UPDATE ON app.orders TO app_service;
GRANT SELECT ON app.organizations TO app_service;
GRANT SELECT ON app.customers TO app_service;
GRANT SELECT ON app.products TO app_service;
GRANT SELECT ON app.order_items TO app_service;
GRANT SELECT, INSERT, UPDATE ON app.shipments TO app_service;
GRANT SELECT, INSERT, UPDATE ON app.shipment_items TO app_service;
GRANT SELECT, INSERT, UPDATE ON app.invoices TO app_service;
GRANT SELECT, INSERT, UPDATE ON app.invoice_items TO app_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_service;
GRANT app_writer TO app_service;
REVOKE ALL PRIVILEGES ON app.audit_events FROM app_readonly;
GRANT SELECT ON app.audit_events TO app_readonly;
REVOKE CREATE ON SCHEMA app FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA app FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app FROM PUBLIC;