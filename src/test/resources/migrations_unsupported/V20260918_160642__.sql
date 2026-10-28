DROP VIEW IF EXISTS migration_demo.v_order_summary;
DROP VIEW IF EXISTS migration_demo.v_customer_activity;
DROP TABLE IF EXISTS migration_demo.order_items;
DROP TABLE IF EXISTS migration_demo.orders;
DROP TABLE IF EXISTS migration_demo.products;
DROP TABLE IF EXISTS migration_demo.customers;
DROP TABLE IF EXISTS migration_demo.departments;
DROP TABLE IF EXISTS migration_demo.audit_events;
DROP TABLE IF EXISTS migration_demo.addresses;
DROP TABLE IF EXISTS migration_demo.organizations;
DROP TABLE IF EXISTS migration_demo.import_batches;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE SCHEMA IF NOT EXISTS migration_demo;

CREATE ROLE app_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_demo.organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(250),
    tax_identifier VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_name_unique UNIQUE (organization_name)
);

CREATE TABLE migration_demo.departments (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    department_code VARCHAR(40) NOT NULL,
    department_name VARCHAR(160) NOT NULL,
    manager_name VARCHAR(180),
    annual_budget NUMERIC(16,2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT departments_budget_positive
        CHECK (annual_budget >= 0),
    CONSTRAINT departments_organization_code_unique
        UNIQUE (organization_id, department_code)
);

CREATE TABLE migration_demo.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at TIMESTAMPTZ,
    CONSTRAINT customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customers_external_reference_unique
        UNIQUE (organization_id, external_reference),
    CONSTRAINT customers_email_unique
        UNIQUE (organization_id, email),
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_credit_limit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_loyalty_points_nonnegative
        CHECK (loyalty_points >= 0)
);

CREATE TABLE migration_demo.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_demo.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT addresses_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE migration_demo.products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    department_id BIGINT,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(220) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_department_fk
        FOREIGN KEY (department_id)
        REFERENCES migration_demo.departments (department_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT products_sku_unique
        UNIQUE (organization_id, sku),
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative
        CHECK (cost_price IS NULL OR cost_price >= 0),
    CONSTRAINT products_quantity_nonnegative
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT products_reorder_threshold_nonnegative
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE migration_demo.orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal NUMERIC(16,2) NOT NULL DEFAULT 0,
    discount_total NUMERIC(16,2) NOT NULL DEFAULT 0,
    tax_total NUMERIC(16,2) NOT NULL DEFAULT 0,
    shipping_total NUMERIC(16,2) NOT NULL DEFAULT 0,
    grand_total NUMERIC(16,2) NOT NULL DEFAULT 0,
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    notes TEXT,
    CONSTRAINT orders_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_demo.customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_number_unique
        UNIQUE (organization_id, order_number),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT orders_discount_nonnegative
        CHECK (discount_total >= 0),
    CONSTRAINT orders_tax_nonnegative
        CHECK (tax_total >= 0),
    CONSTRAINT orders_shipping_nonnegative
        CHECK (shipping_total >= 0),
    CONSTRAINT orders_total_nonnegative
        CHECK (grand_total >= 0),
    CONSTRAINT orders_total_calculation_valid
        CHECK (grand_total = subtotal - discount_total + tax_total + shipping_total)
);

CREATE TABLE migration_demo.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(16,2) NOT NULL,
    item_notes TEXT,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_demo.orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_demo.products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_line_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_valid
        CHECK (line_total = quantity * unit_price - discount_amount + tax_amount)
);

CREATE TABLE migration_demo.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_name VARCHAR(180) NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip TEXT,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE migration_demo.import_batches (
    import_batch_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    source_filename VARCHAR(300) NOT NULL,
    source_system VARCHAR(100) NOT NULL,
    import_status VARCHAR(30) NOT NULL DEFAULT 'received',
    total_records INTEGER NOT NULL DEFAULT 0,
    successful_records INTEGER NOT NULL DEFAULT 0,
    failed_records INTEGER NOT NULL DEFAULT 0,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    error_summary TEXT,
    CONSTRAINT import_batches_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES migration_demo.organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT import_batches_status_valid
        CHECK (import_status IN ('received', 'running', 'completed', 'failed', 'cancelled')),
    CONSTRAINT import_batches_total_nonnegative
        CHECK (total_records >= 0),
    CONSTRAINT import_batches_successful_nonnegative
        CHECK (successful_records >= 0),
    CONSTRAINT import_batches_failed_nonnegative
        CHECK (failed_records >= 0),
    CONSTRAINT import_batches_record_counts_valid
        CHECK (successful_records + failed_records <= total_records)
);

CREATE INDEX customers_organization_status_idx
    ON migration_demo.customers (organization_id, customer_status);

CREATE INDEX customers_last_name_first_name_idx
    ON migration_demo.customers (last_name, first_name);

CREATE INDEX addresses_customer_primary_idx
    ON migration_demo.addresses (customer_id, is_primary);

CREATE INDEX products_department_active_idx
    ON migration_demo.products (department_id, is_discontinued);

CREATE INDEX products_name_search_idx
    ON migration_demo.products USING btree (lower(product_name));

CREATE INDEX orders_customer_date_idx
    ON migration_demo.orders (customer_id, ordered_at DESC);

CREATE INDEX orders_status_date_idx
    ON migration_demo.orders (order_status, ordered_at DESC);

CREATE INDEX order_items_product_idx
    ON migration_demo.order_items (product_id);

CREATE INDEX audit_events_entity_idx
    ON migration_demo.audit_events (entity_type, entity_identifier, occurred_at DESC);

CREATE INDEX audit_events_organization_date_idx
    ON migration_demo.audit_events (organization_id, occurred_at DESC);

CREATE INDEX import_batches_status_idx
    ON migration_demo.import_batches (import_status, started_at DESC);

CREATE VIEW migration_demo.v_customer_activity AS
SELECT
    c.customer_id,
    c.organization_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.grand_total), 0)::NUMERIC(16,2) AS lifetime_value,
    MAX(o.ordered_at) AS latest_order_at,
    COUNT(DISTINCT a.address_id) AS address_count
FROM migration_demo.customers AS c
LEFT JOIN migration_demo.orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN migration_demo.addresses AS a
    ON a.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.organization_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    c.customer_status;

CREATE VIEW migration_demo.v_order_summary AS
SELECT
    o.order_id,
    o.organization_id,
    o.customer_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.grand_total,
    o.ordered_at,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    COUNT(oi.order_item_id) AS line_count,
    COALESCE(SUM(oi.quantity), 0) AS item_quantity
FROM migration_demo.orders AS o
JOIN migration_demo.customers AS c
    ON c.customer_id = o.customer_id
LEFT JOIN migration_demo.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    o.order_id,
    o.organization_id,
    o.customer_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.grand_total,
    o.ordered_at,
    c.first_name,
    c.last_name,
    c.email;

GRANT USAGE ON SCHEMA migration_demo TO app_owner;
GRANT USAGE ON SCHEMA migration_demo TO app_writer;
GRANT USAGE ON SCHEMA migration_demo TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA migration_demo TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA migration_demo TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_demo.organizations TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_demo.departments TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_demo.customers TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_demo.addresses TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_demo.products TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_demo.orders TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON migration_demo.order_items TO app_writer;

GRANT SELECT, INSERT
    ON migration_demo.audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON migration_demo.import_batches TO app_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA migration_demo TO app_writer;

GRANT SELECT ON migration_demo.organizations TO app_readonly;
GRANT SELECT ON migration_demo.departments TO app_readonly;
GRANT SELECT ON migration_demo.customers TO app_readonly;
GRANT SELECT ON migration_demo.addresses TO app_readonly;
GRANT SELECT ON migration_demo.products TO app_readonly;
GRANT SELECT ON migration_demo.orders TO app_readonly;
GRANT SELECT ON migration_demo.order_items TO app_readonly;
GRANT SELECT ON migration_demo.audit_events TO app_readonly;
GRANT SELECT ON migration_demo.import_batches TO app_readonly;

GRANT SELECT
    ON migration_demo.v_customer_activity TO app_readonly;

GRANT SELECT
    ON migration_demo.v_order_summary TO app_readonly;

REVOKE ALL
    ON migration_demo.v_customer_activity FROM app_writer;

REVOKE ALL
    ON migration_demo.v_order_summary FROM app_writer;

GRANT SELECT
    ON migration_demo.v_customer_activity TO app_writer;

GRANT SELECT
    ON migration_demo.v_order_summary TO app_writer;