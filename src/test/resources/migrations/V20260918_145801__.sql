DROP TABLE IF EXISTS app_audit_log;
DROP TABLE IF EXISTS app_order_items;
DROP TABLE IF EXISTS app_orders;
DROP TABLE IF EXISTS app_product_categories;
DROP TABLE IF EXISTS app_products;
DROP TABLE IF EXISTS app_categories;
DROP TABLE IF EXISTS app_addresses;
DROP TABLE IF EXISTS app_customers;
DROP TABLE IF EXISTS app_organizations;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;
DROP ROLE IF EXISTS app_service_user;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_readonly
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_service_user
    LOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS business_app;

CREATE TABLE business_app.app_organizations
(
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    display_name VARCHAR(160) NOT NULL,
    tax_identifier VARCHAR(80),
    primary_email VARCHAR(320),
    primary_phone VARCHAR(40),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata_text TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_organizations_code_expression
        CHECK (length(btrim(organization_code)) >= 3),
    CONSTRAINT app_organizations_name_expression
        CHECK (length(btrim(legal_name)) >= 2)
);

CREATE TABLE business_app.app_customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_customer_code VARCHAR(80) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_customers_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES business_app.app_organizations (organization_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_customers_external_code_uq
        UNIQUE (organization_id, external_customer_code),
    CONSTRAINT app_customers_email_expression
        CHECK (position('@' IN email_address) > 1),
    CONSTRAINT app_customers_credit_limit_expression
        CHECK (credit_limit >= 0.00),
    CONSTRAINT app_customers_status_expression
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect'))
);

CREATE TABLE business_app.app_addresses
(
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL,
    address_line_1 VARCHAR(240) NOT NULL,
    address_line_2 VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region_code VARCHAR(80),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL DEFAULT 'US',
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES business_app.app_customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_addresses_type_expression
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT app_addresses_country_expression
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT app_addresses_postal_expression
        CHECK (length(btrim(postal_code)) >= 3)
);

CREATE TABLE business_app.app_categories
(
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_code VARCHAR(50) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL,
    category_description TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_categories_parent_fk
        FOREIGN KEY (parent_category_id)
        REFERENCES business_app.app_categories (category_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_categories_sort_expression
        CHECK (sort_order >= 0),
    CONSTRAINT app_categories_name_expression
        CHECK (length(btrim(category_name)) >= 2)
);

CREATE TABLE business_app.app_products
(
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    product_sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(18,2) NOT NULL,
    cost_price NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    quantity_on_hand NUMERIC(18,3) NOT NULL DEFAULT 0.000,
    reorder_level NUMERIC(18,3) NOT NULL DEFAULT 0.000,
    product_status VARCHAR(30) NOT NULL DEFAULT 'active',
    is_taxable BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_products_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES business_app.app_organizations (organization_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_products_sku_uq
        UNIQUE (organization_id, product_sku),
    CONSTRAINT app_products_unit_price_expression
        CHECK (unit_price >= 0.00),
    CONSTRAINT app_products_cost_price_expression
        CHECK (cost_price >= 0.00),
    CONSTRAINT app_products_quantity_expression
        CHECK (quantity_on_hand >= 0.000),
    CONSTRAINT app_products_reorder_expression
        CHECK (reorder_level >= 0.000),
    CONSTRAINT app_products_status_expression
        CHECK (product_status IN ('active', 'inactive', 'discontinued'))
);

CREATE TABLE business_app.app_product_categories
(
    product_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by VARCHAR(160) NOT NULL DEFAULT CURRENT_USER,
    PRIMARY KEY (product_id, category_id),
    CONSTRAINT app_product_categories_product_fk
        FOREIGN KEY (product_id)
        REFERENCES business_app.app_products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_product_categories_category_fk
        FOREIGN KEY (category_id)
        REFERENCES business_app.app_categories (category_id)
        ON DELETE RESTRICT
);

CREATE TABLE business_app.app_orders
(
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    billing_address_id BIGINT,
    shipping_address_id BIGINT,
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at TIMESTAMPTZ,
    notes TEXT,
    CONSTRAINT app_orders_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES business_app.app_organizations (organization_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES business_app.app_customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES business_app.app_addresses (address_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES business_app.app_addresses (address_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_orders_number_uq
        UNIQUE (organization_id, order_number),
    CONSTRAINT app_orders_status_expression
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT app_orders_currency_expression
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT app_orders_subtotal_expression
        CHECK (subtotal_amount >= 0.00),
    CONSTRAINT app_orders_discount_expression
        CHECK (discount_amount >= 0.00),
    CONSTRAINT app_orders_tax_expression
        CHECK (tax_amount >= 0.00),
    CONSTRAINT app_orders_shipping_expression
        CHECK (shipping_amount >= 0.00),
    CONSTRAINT app_orders_total_expression
        CHECK (total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount)
);

CREATE TABLE business_app.app_order_items
(
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    product_sku_snapshot VARCHAR(80) NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    quantity NUMERIC(18,3) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES business_app.app_orders (order_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES business_app.app_products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_order_items_line_uq
        UNIQUE (order_id, line_number),
    CONSTRAINT app_order_items_line_number_expression
        CHECK (line_number > 0),
    CONSTRAINT app_order_items_quantity_expression
        CHECK (quantity > 0.000),
    CONSTRAINT app_order_items_unit_price_expression
        CHECK (unit_price >= 0.00),
    CONSTRAINT app_order_items_discount_expression
        CHECK (discount_amount >= 0.00),
    CONSTRAINT app_order_items_tax_expression
        CHECK (tax_amount >= 0.00),
    CONSTRAINT app_order_items_total_expression
        CHECK (line_total = (quantity * unit_price) - discount_amount + tax_amount)
);

CREATE TABLE business_app.app_audit_log
(
    audit_log_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_name VARCHAR(160) NOT NULL DEFAULT CURRENT_USER,
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(160),
    event_payload TEXT,
    client_address INET,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_audit_log_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES business_app.app_organizations (organization_id)
        ON DELETE RESTRICT,
    CONSTRAINT app_audit_log_event_expression
        CHECK (length(btrim(event_type)) >= 2),
    CONSTRAINT app_audit_log_entity_expression
        CHECK (length(btrim(entity_name)) >= 2)
);

CREATE INDEX app_customers_organization_idx
    ON business_app.app_customers (organization_id);

CREATE INDEX app_customers_email_idx
    ON business_app.app_customers (lower(email_address));

CREATE INDEX app_addresses_customer_idx
    ON business_app.app_addresses (customer_id, address_type);

CREATE INDEX app_products_organization_status_idx
    ON business_app.app_products (organization_id, product_status);

CREATE INDEX app_orders_customer_date_idx
    ON business_app.app_orders (customer_id, ordered_at DESC);

CREATE INDEX app_orders_status_date_idx
    ON business_app.app_orders (order_status, ordered_at DESC);

CREATE INDEX app_order_items_product_idx
    ON business_app.app_order_items (product_id);

CREATE INDEX app_audit_log_entity_idx
    ON business_app.app_audit_log (entity_name, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA business_app TO app_owner;
GRANT USAGE ON SCHEMA business_app TO app_writer;
GRANT USAGE ON SCHEMA business_app TO app_readonly;
GRANT USAGE ON SCHEMA business_app TO app_service_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA business_app TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA business_app TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA business_app TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA business_app TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA business_app TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON business_app.app_customers TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON business_app.app_addresses TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON business_app.app_orders TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON business_app.app_order_items TO app_service_user;
GRANT SELECT ON business_app.app_products TO app_service_user;
GRANT SELECT ON business_app.app_categories TO app_service_user;
GRANT SELECT ON business_app.app_organizations TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA business_app TO app_service_user;

GRANT app_owner TO app_service_user;
GRANT app_writer TO app_service_user;
GRANT app_readonly TO app_writer;