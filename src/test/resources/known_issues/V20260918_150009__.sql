DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse_inventory;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;
DROP TABLE IF EXISTS tenant;
DROP ROLE IF EXISTS commerce_owner;
DROP ROLE IF EXISTS commerce_writer;
DROP ROLE IF EXISTS commerce_reader;

CREATE ROLE commerce_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE commerce_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE commerce_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE tenant (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(64) NOT NULL UNIQUE,
    tenant_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT tenant_code_not_blank CHECK (length(btrim(tenant_code)) > 0),
    CONSTRAINT tenant_name_not_blank CHECK (length(btrim(tenant_name)) > 0),
    CONSTRAINT tenant_email_not_blank CHECK (position('@' IN billing_email) > 1)
);

CREATE TABLE application_setting (
    setting_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    setting_key VARCHAR(150) NOT NULL,
    setting_value TEXT,
    value_type VARCHAR(30) NOT NULL DEFAULT 'string',
    encrypted BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT application_setting_unique_key
        UNIQUE (tenant_id, setting_key),
    CONSTRAINT application_setting_type_check
        CHECK (value_type IN ('string', 'integer', 'decimal', 'boolean', 'json')),
    CONSTRAINT application_setting_key_check
        CHECK (length(btrim(setting_key)) BETWEEN 1 AND 150)
);

CREATE TABLE customer (
    customer_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    external_reference VARCHAR(120),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL,
    phone_number VARCHAR(40),
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMPTZ,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    profile JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT customer_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT customer_tenant_email_unique
        UNIQUE (tenant_id, email),
    CONSTRAINT customer_status_check
        CHECK (status IN ('active', 'inactive', 'suspended', 'deleted')),
    CONSTRAINT customer_currency_check
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_email_check
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE customer_address (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL DEFAULT 'shipping',
    recipient_name VARCHAR(200) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT customer_address_type_check
        CHECK (address_type IN ('billing', 'shipping', 'office', 'other')),
    CONSTRAINT customer_address_country_check
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE warehouse (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    warehouse_code VARCHAR(50) NOT NULL,
    warehouse_name VARCHAR(180) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    active BOOLEAN NOT NULL DEFAULT TRUE,
    capacity_units NUMERIC(18,3) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT warehouse_code_unique
        UNIQUE (tenant_id, warehouse_code),
    CONSTRAINT warehouse_country_check
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT warehouse_capacity_check
        CHECK (capacity_units >= 0)
);

CREATE TABLE product (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    unit_price NUMERIC(19,4) NOT NULL,
    cost_price NUMERIC(19,4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    weight_kg NUMERIC(12,4),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT product_sku_unique
        UNIQUE (tenant_id, sku),
    CONSTRAINT product_price_check
        CHECK (unit_price >= 0 AND cost_price >= 0),
    CONSTRAINT product_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT product_weight_check
        CHECK (weight_kg IS NULL OR weight_kg >= 0)
);

CREATE TABLE product_category (
    category_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    parent_category_id BIGINT,
    category_code VARCHAR(80) NOT NULL,
    category_name VARCHAR(160) NOT NULL,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT product_category_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT product_category_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES product_category (category_id),
    CONSTRAINT product_category_code_unique
        UNIQUE (tenant_id, category_code),
    CONSTRAINT product_category_order_check
        CHECK (display_order >= 0)
);

CREATE TABLE order_item (
    order_item_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    quantity NUMERIC(18,3) NOT NULL,
    unit_price NUMERIC(19,4) NOT NULL,
    discount_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    item_total NUMERIC(19,4) NOT NULL,
    product_snapshot JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product (product_id),
    CONSTRAINT order_item_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT order_item_amounts_check
        CHECK (unit_price >= 0 AND discount_amount >= 0 AND tax_amount >= 0),
    CONSTRAINT order_item_total_check
        CHECK (item_total >= 0)
);

CREATE TABLE customer_order (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    billing_address JSON NOT NULL DEFAULT '{}'::json,
    shipping_address JSON NOT NULL DEFAULT '{}'::json,
    notes TEXT,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT customer_order_number_unique
        UNIQUE (tenant_id, order_number),
    CONSTRAINT customer_order_status_check
        CHECK (order_status IN ('pending', 'confirmed', 'paid', 'packed', 'shipped', 'completed', 'cancelled', 'refunded')),
    CONSTRAINT customer_order_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_order_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND shipping_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE shipment (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    tracking_number VARCHAR(160),
    carrier_name VARCHAR(100),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'queued',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    estimated_delivery_at TIMESTAMPTZ,
    shipping_label JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order (order_id),
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouse (warehouse_id),
    CONSTRAINT shipment_status_check
        CHECK (shipment_status IN ('queued', 'processing', 'shipped', 'in_transit', 'delivered', 'returned', 'cancelled')),
    CONSTRAINT shipment_delivery_order_check
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(180) NOT NULL UNIQUE,
    provider_name VARCHAR(80) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'initiated',
    amount NUMERIC(19,4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response JSON NOT NULL DEFAULT '{}'::json,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order (order_id),
    CONSTRAINT payment_status_check
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'voided', 'refunded')),
    CONSTRAINT payment_method_check
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash', 'other')),
    CONSTRAINT payment_amount_check
        CHECK (amount > 0),
    CONSTRAINT payment_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE warehouse_inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_on_hand NUMERIC(18,3) NOT NULL DEFAULT 0,
    quantity_reserved NUMERIC(18,3) NOT NULL DEFAULT 0,
    reorder_level NUMERIC(18,3) NOT NULL DEFAULT 0,
    last_counted_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouse (warehouse_id),
    CONSTRAINT inventory_product_fk
        FOREIGN KEY (product_id) REFERENCES product (product_id),
    CONSTRAINT inventory_product_location_unique
        UNIQUE (warehouse_id, product_id),
    CONSTRAINT inventory_quantities_check
        CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0 AND reorder_level >= 0),
    CONSTRAINT inventory_reserved_check
        CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT,
    actor_name VARCHAR(200) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(180),
    request_identifier VARCHAR(180),
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip INET,
    event_payload JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT audit_event_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT audit_event_actor_check
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_event_type_check
        CHECK (length(btrim(event_type)) > 0)
);

CREATE INDEX customer_tenant_status_idx
    ON customer (tenant_id, status);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX product_tenant_active_idx
    ON product (tenant_id, active);

CREATE INDEX product_category_parent_idx
    ON product_category (parent_category_id);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_tenant_status_idx
    ON customer_order (tenant_id, order_status, created_at DESC);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_order_status_idx
    ON payment_transaction (order_id, payment_status);

CREATE INDEX inventory_product_idx
    ON warehouse_inventory (product_id);

CREATE INDEX audit_event_tenant_timestamp_idx
    ON audit_event (tenant_id, event_timestamp DESC);

GRANT USAGE ON SCHEMA public TO commerce_owner;
GRANT USAGE ON SCHEMA public TO commerce_writer;
GRANT USAGE ON SCHEMA public TO commerce_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO commerce_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO commerce_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON tenant TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_setting TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_address TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_category TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_order TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transaction TO commerce_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse_inventory TO commerce_writer;
GRANT SELECT, INSERT ON audit_event TO commerce_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO commerce_writer;

GRANT SELECT ON tenant TO commerce_reader;
GRANT SELECT ON application_setting TO commerce_reader;
GRANT SELECT ON customer TO commerce_reader;
GRANT SELECT ON customer_address TO commerce_reader;
GRANT SELECT ON warehouse TO commerce_reader;
GRANT SELECT ON product TO commerce_reader;
GRANT SELECT ON product_category TO commerce_reader;
GRANT SELECT ON customer_order TO commerce_reader;
GRANT SELECT ON order_item TO commerce_reader;
GRANT SELECT ON shipment TO commerce_reader;
GRANT SELECT ON payment_transaction TO commerce_reader;
GRANT SELECT ON warehouse_inventory TO commerce_reader;
GRANT SELECT ON audit_event TO commerce_reader;

GRANT commerce_reader TO commerce_writer;
GRANT commerce_writer TO commerce_owner;

REVOKE CREATE ON SCHEMA public FROM commerce_reader;
REVOKE CREATE ON SCHEMA public FROM commerce_writer;
REVOKE CREATE ON SCHEMA public FROM commerce_owner;