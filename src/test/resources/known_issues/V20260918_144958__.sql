DROP TABLE IF EXISTS app_core.audit_events;
DROP TABLE IF EXISTS app_core.payment_transactions;
DROP TABLE IF EXISTS app_core.shipment_items;
DROP TABLE IF EXISTS app_core.shipments;
DROP TABLE IF EXISTS app_core.order_items;
DROP TABLE IF EXISTS app_core.orders;
DROP TABLE IF EXISTS app_core.products;
DROP TABLE IF EXISTS app_core.categories;
DROP TABLE IF EXISTS app_core.customer_addresses;
DROP TABLE IF EXISTS app_core.customers;

DROP ROLE IF EXISTS app_auditor;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS app_core;

CREATE TABLE app_core.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    customer_status VARCHAR(24) NOT NULL DEFAULT 'active',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMPTZ,
    metadata JSON,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT customers_email_nonempty
        CHECK (length(trim(email_address)) > 3)
);

CREATE TABLE app_core.customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(20) NOT NULL,
    recipient_name VARCHAR(240) NOT NULL,
    address_line_1 VARCHAR(240) NOT NULL,
    address_line_2 VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES app_core.customers (customer_id),
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_valid
        CHECK (length(country_code) = 2)
);

CREATE TABLE app_core.categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT,
    category_name VARCHAR(160) NOT NULL,
    category_slug VARCHAR(180) NOT NULL UNIQUE,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES app_core.categories (category_id),
    CONSTRAINT categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id) REFERENCES app_core.categories (category_id),
    CONSTRAINT products_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT products_inventory_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT products_reorder_level_valid
        CHECK (reorder_level >= 0)
);

CREATE TABLE app_core.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    shipping_address_id BIGINT,
    billing_address_id BIGINT,
    order_number VARCHAR(48) NOT NULL UNIQUE,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(24) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(24) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES app_core.customers (customer_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES app_core.customer_addresses (address_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES app_core.customer_addresses (address_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed', 'refunded')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'failed', 'refunded')),
    CONSTRAINT orders_fulfillment_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'processing', 'shipped', 'delivered', 'returned')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE app_core.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    item_description VARCHAR(500),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES app_core.orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES app_core.products (product_id),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_line_total_valid
        CHECK (line_total >= 0)
);

CREATE TABLE app_core.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    shipping_address_id BIGINT,
    carrier_name VARCHAR(120),
    service_name VARCHAR(120),
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id) REFERENCES app_core.orders (order_id),
    CONSTRAINT shipments_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES app_core.customer_addresses (address_id),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned', 'cancelled'))
);

CREATE TABLE app_core.shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    order_item_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES app_core.shipments (shipment_id),
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES app_core.order_items (order_item_id),
    CONSTRAINT shipment_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE app_core.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    transaction_reference VARCHAR(160) NOT NULL UNIQUE,
    provider_name VARCHAR(120) NOT NULL,
    transaction_type VARCHAR(24) NOT NULL,
    transaction_status VARCHAR(24) NOT NULL,
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response_code VARCHAR(80),
    provider_response_message TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES app_core.orders (order_id),
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('pending', 'approved', 'declined', 'failed', 'reversed')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount >= 0)
);

CREATE TABLE app_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_role VARCHAR(128),
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(128) NOT NULL,
    entity_id VARCHAR(128),
    request_identifier VARCHAR(160),
    source_ip INET,
    event_payload JSON,
    event_message TEXT
);

CREATE INDEX customers_status_idx
    ON app_core.customers (customer_status);

CREATE INDEX customers_created_at_idx
    ON app_core.customers (created_at);

CREATE INDEX customer_addresses_customer_idx
    ON app_core.customer_addresses (customer_id);

CREATE INDEX customer_addresses_default_idx
    ON app_core.customer_addresses (customer_id, is_default);

CREATE INDEX categories_parent_idx
    ON app_core.categories (parent_category_id);

CREATE INDEX products_category_idx
    ON app_core.products (category_id);

CREATE INDEX products_active_idx
    ON app_core.products (is_active);

CREATE INDEX products_name_idx
    ON app_core.products (product_name);

CREATE INDEX orders_customer_idx
    ON app_core.orders (customer_id);

CREATE INDEX orders_status_idx
    ON app_core.orders (order_status, created_at);

CREATE INDEX orders_payment_status_idx
    ON app_core.orders (payment_status);

CREATE INDEX order_items_order_idx
    ON app_core.order_items (order_id);

CREATE INDEX order_items_product_idx
    ON app_core.order_items (product_id);

CREATE INDEX shipments_order_idx
    ON app_core.shipments (order_id);

CREATE INDEX shipments_status_idx
    ON app_core.shipments (shipment_status);

CREATE INDEX shipment_items_shipment_idx
    ON app_core.shipment_items (shipment_id);

CREATE INDEX payment_transactions_order_idx
    ON app_core.payment_transactions (order_id);

CREATE INDEX payment_transactions_status_idx
    ON app_core.payment_transactions (transaction_status);

CREATE INDEX audit_events_time_idx
    ON app_core.audit_events (event_time);

CREATE INDEX audit_events_entity_idx
    ON app_core.audit_events (entity_name, entity_id);

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_owner;
GRANT USAGE ON SCHEMA app_core TO app_writer;
GRANT USAGE ON SCHEMA app_core TO app_reader;
GRANT USAGE ON SCHEMA app_core TO app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.shipment_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.payment_transactions TO app_writer;
GRANT SELECT, INSERT ON app_core.audit_events TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;

GRANT SELECT ON app_core.customers TO app_reader;
GRANT SELECT ON app_core.customer_addresses TO app_reader;
GRANT SELECT ON app_core.categories TO app_reader;
GRANT SELECT ON app_core.products TO app_reader;
GRANT SELECT ON app_core.orders TO app_reader;
GRANT SELECT ON app_core.order_items TO app_reader;
GRANT SELECT ON app_core.shipments TO app_reader;
GRANT SELECT ON app_core.shipment_items TO app_reader;
GRANT SELECT ON app_core.payment_transactions TO app_reader;

GRANT SELECT ON app_core.customers TO app_auditor;
GRANT SELECT ON app_core.orders TO app_auditor;
GRANT SELECT ON app_core.order_items TO app_auditor;
GRANT SELECT ON app_core.payment_transactions TO app_auditor;
GRANT SELECT, INSERT ON app_core.audit_events TO app_auditor;

ALTER DEFAULT PRIVILEGES IN SCHEMA app_core
    GRANT SELECT ON TABLES TO app_reader;

ALTER DEFAULT PRIVILEGES IN SCHEMA app_core
    GRANT USAGE, SELECT ON SEQUENCES TO app_writer;

GRANT app_reader TO app_auditor;