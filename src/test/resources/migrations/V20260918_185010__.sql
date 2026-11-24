DROP INDEX IF EXISTS idx_audit_events_actor_created_at;
DROP INDEX IF EXISTS idx_audit_events_resource_type_resource_id;
DROP INDEX IF EXISTS idx_order_items_order_id;
DROP INDEX IF EXISTS idx_orders_customer_status_created_at;
DROP INDEX IF EXISTS idx_product_categories_category_id;
DROP INDEX IF EXISTS idx_products_sku;
DROP INDEX IF EXISTS idx_products_name;
DROP INDEX IF EXISTS idx_customers_email;
DROP INDEX IF EXISTS idx_addresses_customer_id;
DROP INDEX IF EXISTS idx_inventory_product_id;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS fulfillment_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE USER application_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE USER fulfillment_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE USER reporting_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(40),
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    profile_data JSON,
    CONSTRAINT customers_email_lowercase CHECK (email = LOWER(email)),
    CONSTRAINT customers_status_valid CHECK (account_status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customers_name_valid CHECK (LENGTH(BTRIM(first_name)) > 0 AND LENGTH(BTRIM(last_name)) > 0)
);

CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    address_type VARCHAR(20) NOT NULL,
    recipient_name VARCHAR(240) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_valid CHECK (country_code = UPPER(country_code) AND LENGTH(country_code) = 2),
    CONSTRAINT addresses_postal_code_valid CHECK (LENGTH(BTRIM(postal_code)) BETWEEN 3 AND 32)
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_code VARCHAR(60) NOT NULL UNIQUE,
    category_name VARCHAR(180) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_code_valid CHECK (category_code = LOWER(category_code)),
    CONSTRAINT categories_order_valid CHECK (display_order >= 0),
    CONSTRAINT categories_name_valid CHECK (LENGTH(BTRIM(category_name)) > 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    description TEXT,
    unit_price NUMERIC(14,2) NOT NULL,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    weight_grams NUMERIC(12,3),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_tax_valid CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_weight_valid CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT products_sku_valid CHECK (sku = UPPER(sku)),
    CONSTRAINT products_name_valid CHECK (LENGTH(BTRIM(product_name)) > 0)
);

CREATE TABLE product_categories (
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    category_id BIGINT NOT NULL REFERENCES categories(category_id),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by VARCHAR(120) NOT NULL DEFAULT CURRENT_USER,
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL UNIQUE REFERENCES products(product_id),
    warehouse_code VARCHAR(40) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 0,
    last_counted_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_quantity_valid CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_reserved_valid CHECK (quantity_reserved >= 0),
    CONSTRAINT inventory_threshold_valid CHECK (reorder_threshold >= 0),
    CONSTRAINT inventory_reservation_capacity CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    shipping_address_id BIGINT REFERENCES addresses(address_id),
    billing_address_id BIGINT REFERENCES addresses(address_id),
    order_number VARCHAR(64) NOT NULL UNIQUE,
    order_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(24) NOT NULL DEFAULT 'unpaid',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    notes TEXT,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_valid CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_payment_status_valid CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded', 'failed')),
    CONSTRAINT orders_currency_valid CHECK (currency_code = UPPER(currency_code) AND LENGTH(currency_code) = 3),
    CONSTRAINT orders_subtotal_valid CHECK (subtotal_amount >= 0),
    CONSTRAINT orders_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT orders_shipping_valid CHECK (shipping_amount >= 0),
    CONSTRAINT orders_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT orders_total_valid CHECK (total_amount >= 0),
    CONSTRAINT orders_total_reconciled CHECK (total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    sku_snapshot VARCHAR(80) NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_items_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT order_items_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_items_line_total_valid CHECK (line_total >= 0),
    CONSTRAINT order_items_line_reconciled CHECK (line_total = (quantity * unit_price) + tax_amount - discount_amount)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_name VARCHAR(160) NOT NULL DEFAULT CURRENT_USER,
    event_type VARCHAR(80) NOT NULL,
    resource_type VARCHAR(80) NOT NULL,
    resource_id VARCHAR(160),
    event_payload JSON,
    request_identifier VARCHAR(120),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_valid CHECK (LENGTH(BTRIM(event_type)) > 0),
    CONSTRAINT audit_resource_type_valid CHECK (LENGTH(BTRIM(resource_type)) > 0)
);

CREATE INDEX idx_customers_email
    ON customers (email);

CREATE INDEX idx_addresses_customer_id
    ON addresses (customer_id);

CREATE INDEX idx_products_name
    ON products (product_name);

CREATE INDEX idx_products_sku
    ON products (sku);

CREATE INDEX idx_product_categories_category_id
    ON product_categories (category_id);

CREATE INDEX idx_inventory_product_id
    ON inventory (product_id);

CREATE INDEX idx_orders_customer_status_created_at
    ON orders (customer_id, order_status, created_at DESC);

CREATE INDEX idx_order_items_order_id
    ON order_items (order_id);

CREATE INDEX idx_audit_events_actor_created_at
    ON audit_events (actor_name, occurred_at DESC);

CREATE INDEX idx_audit_events_resource_type_resource_id
    ON audit_events (resource_type, resource_id);

GRANT USAGE ON SCHEMA public TO migration_owner;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO fulfillment_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_events TO application_user;

GRANT SELECT ON customers TO fulfillment_user;
GRANT SELECT ON addresses TO fulfillment_user;
GRANT SELECT ON products TO fulfillment_user;
GRANT SELECT, UPDATE ON inventory TO fulfillment_user;
GRANT SELECT ON orders TO fulfillment_user;
GRANT SELECT, UPDATE ON order_items TO fulfillment_user;
GRANT SELECT, INSERT ON audit_events TO fulfillment_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON addresses TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON product_categories TO reporting_user;
GRANT SELECT ON inventory TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_events TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO fulfillment_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO migration_owner;

GRANT migration_owner TO application_user;
GRANT migration_owner TO fulfillment_user;

REVOKE TRUNCATE, REFERENCES, TRIGGER ON customers FROM application_user;
REVOKE TRUNCATE, REFERENCES, TRIGGER ON addresses FROM application_user;
REVOKE TRUNCATE, REFERENCES, TRIGGER ON products FROM fulfillment_user;
REVOKE TRUNCATE, REFERENCES, TRIGGER ON orders FROM fulfillment_user;
REVOKE INSERT, UPDATE, DELETE ON audit_events FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON products FROM reporting_user;
REVOKE INSERT, UPDATE, DELETE ON orders FROM reporting_user;