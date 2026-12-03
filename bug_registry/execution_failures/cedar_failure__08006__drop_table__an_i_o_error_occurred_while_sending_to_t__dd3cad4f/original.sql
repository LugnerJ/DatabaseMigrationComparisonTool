DROP TABLE IF EXISTS audit_events CASCADE;
DROP TABLE IF EXISTS shipment_packages CASCADE;
DROP TABLE IF EXISTS payment_transactions CASCADE;
DROP TABLE IF EXISTS sales_order_items CASCADE;
DROP TABLE IF EXISTS sales_orders CASCADE;
DROP TABLE IF EXISTS cart_items CASCADE;
DROP TABLE IF EXISTS customer_carts CASCADE;
DROP TABLE IF EXISTS inventory_movements CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP TABLE IF EXISTS product_media CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS addresses CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS user_credentials CASCADE;
DROP TABLE IF EXISTS app_users CASCADE;
DROP TABLE IF EXISTS organization_settings CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP ROLE IF EXISTS app_analyst;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_admin
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
INHERIT
CREATEROLE
CREATEDB;

CREATE ROLE app_writer
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
INHERIT;

CREATE ROLE app_reader
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
INHERIT;

CREATE ROLE app_analyst
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
INHERIT;

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    external_key VARCHAR(64) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'active',
    contact_email VARCHAR(320) NOT NULL,
    contact_phone VARCHAR(64),
    country_code CHAR(2) NOT NULL,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE organization_settings (
    setting_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    setting_group VARCHAR(64) NOT NULL,
    setting_key VARCHAR(128) NOT NULL,
    setting_value JSON NOT NULL DEFAULT '{}'::JSON,
    is_encrypted BOOLEAN NOT NULL DEFAULT FALSE,
    version_no INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id, setting_group, setting_key)
);

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    user_code VARCHAR(40) NOT NULL,
    email VARCHAR(320) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(64),
    locale VARCHAR(16) NOT NULL DEFAULT 'en-US',
    timezone_name VARCHAR(64) NOT NULL DEFAULT 'UTC',
    role_name VARCHAR(64) NOT NULL DEFAULT 'member',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile JSON NOT NULL DEFAULT '{}'::JSON,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id, user_code),
    UNIQUE (organization_id, email)
);

CREATE TABLE user_credentials (
    credential_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id) ON DELETE CASCADE,
    password_hash TEXT NOT NULL,
    password_algo VARCHAR(32) NOT NULL DEFAULT 'argon2id',
    password_salt TEXT,
    mfa_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    mfa_secret TEXT,
    failed_attempts INTEGER NOT NULL DEFAULT 0,
    locked_until TIMESTAMPTZ,
    password_changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (user_id)
);

CREATE TABLE user_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id) ON DELETE CASCADE,
    session_token TEXT NOT NULL UNIQUE,
    refresh_token TEXT NOT NULL UNIQUE,
    ip_address INET,
    user_agent TEXT,
    client_fingerprint TEXT,
    issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    metadata JSON NOT NULL DEFAULT '{}'::JSON
);

CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    address_label VARCHAR(100) NOT NULL DEFAULT 'primary',
    recipient_name VARCHAR(255) NOT NULL,
    line_1 VARCHAR(255) NOT NULL,
    line_2 VARCHAR(255),
    city VARCHAR(128) NOT NULL,
    state_region VARCHAR(128),
    postal_code VARCHAR(32) NOT NULL,
    country_code CHAR(2) NOT NULL,
    latitude NUMERIC(10,7),
    longitude NUMERIC(10,7),
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    parent_category_id BIGINT REFERENCES product_categories(category_id) ON DELETE CASCADE,
    category_code VARCHAR(64) NOT NULL,
    category_name VARCHAR(255) NOT NULL,
    category_description TEXT,
    sort_order INTEGER NOT NULL DEFAULT 1000,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id, category_code)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    category_id BIGINT REFERENCES product_categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(64) NOT NULL,
    barcode VARCHAR(64),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(32) NOT NULL DEFAULT 'draft',
    base_price NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    cost_price NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    tax_code VARCHAR(32),
    weight_kg NUMERIC(12,4) NOT NULL DEFAULT 0.0000,
    dimension_mm JSON NOT NULL DEFAULT '{"length":0,"width":0,"height":0}'::JSON,
    attributes JSON NOT NULL DEFAULT '{}'::JSON,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    available_from TIMESTAMPTZ,
    available_until TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id, sku)
);

CREATE TABLE product_media (
    media_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    media_type VARCHAR(32) NOT NULL,
    media_url TEXT NOT NULL,
    alt_text VARCHAR(512),
    sort_order INTEGER NOT NULL DEFAULT 0,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    address_id BIGINT REFERENCES addresses(address_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(64) NOT NULL,
    warehouse_name VARCHAR(255) NOT NULL,
    timezone_name VARCHAR(64) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id, warehouse_code)
);

CREATE TABLE inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    movement_type VARCHAR(32) NOT NULL,
    quantity_delta NUMERIC(14,3) NOT NULL,
    unit_cost NUMERIC(14,4) NOT NULL DEFAULT 0.0000,
    reference_type VARCHAR(64),
    reference_id VARCHAR(128),
    reason TEXT,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_by_user_id BIGINT REFERENCES app_users(user_id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE customer_carts (
    cart_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES app_users(user_id) ON DELETE CASCADE,
    cart_token VARCHAR(128) NOT NULL UNIQUE,
    status VARCHAR(32) NOT NULL DEFAULT 'open',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE cart_items (
    cart_item_id BIGSERIAL PRIMARY KEY,
    cart_id BIGINT NOT NULL REFERENCES customer_carts(cart_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity NUMERIC(14,3) NOT NULL DEFAULT 1.000,
    unit_price NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (cart_id, product_id)
);

CREATE TABLE sales_orders (
    order_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    cart_id BIGINT REFERENCES customer_carts(cart_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES app_users(user_id) ON DELETE CASCADE,
    billing_address_id BIGINT REFERENCES addresses(address_id) ON DELETE CASCADE,
    shipping_address_id BIGINT REFERENCES addresses(address_id) ON DELETE CASCADE,
    order_number VARCHAR(64) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    cancellation_reason TEXT,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (organization_id, order_number)
);

CREATE TABLE sales_order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    sku_snapshot VARCHAR(64) NOT NULL,
    name_snapshot VARCHAR(255) NOT NULL,
    quantity NUMERIC(14,3) NOT NULL DEFAULT 1.000,
    unit_price NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    metadata JSON NOT NULL DEFAULT '{}'::JSON
);

CREATE TABLE payment_transactions (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    provider_name VARCHAR(64) NOT NULL,
    provider_reference VARCHAR(128),
    payment_method VARCHAR(64) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'initiated',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    requested_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    processed_at TIMESTAMPTZ,
    failure_code VARCHAR(64),
    failure_message TEXT,
    metadata JSON NOT NULL DEFAULT '{}'::JSON
);

CREATE TABLE shipment_packages (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    warehouse_id BIGINT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    tracking_number VARCHAR(128),
    carrier_name VARCHAR(64),
    service_level VARCHAR(64),
    status VARCHAR(32) NOT NULL DEFAULT 'preparing',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipping_cost NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    package_weight_kg NUMERIC(12,4) NOT NULL DEFAULT 0.0000,
    metadata JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_users(user_id) ON DELETE CASCADE,
    event_domain VARCHAR(64) NOT NULL,
    event_type VARCHAR(128) NOT NULL,
    target_table VARCHAR(128),
    target_id VARCHAR(128),
    request_id VARCHAR(128),
    correlation_id VARCHAR(128),
    ip_address INET,
    user_agent TEXT,
    payload_before JSON NOT NULL DEFAULT '{}'::JSON,
    payload_after JSON NOT NULL DEFAULT '{}'::JSON,
    diff JSON NOT NULL DEFAULT '{}'::JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

DROP INDEX IF EXISTS idx_app_users_lower_email;
DROP INDEX IF EXISTS idx_products_search_vector;
DROP INDEX IF EXISTS idx_inventory_movements_lookup;
DROP INDEX IF EXISTS idx_sales_orders_status_created;
DROP INDEX IF EXISTS idx_audit_events_trace;
DROP INDEX IF EXISTS idx_sessions_active_expiry;

CREATE UNIQUE INDEX idx_app_users_lower_email
ON app_users (organization_id, lower(email));

CREATE INDEX idx_products_search_vector
ON products
USING GIN (to_tsvector('simple', coalesce(name, '') || ' ' || coalesce(description, '') || ' ' || coalesce(attributes::text, '')));

CREATE INDEX idx_inventory_movements_lookup
ON inventory_movements (organization_id, warehouse_id, product_id, created_at DESC);

CREATE INDEX idx_sales_orders_status_created
ON sales_orders (organization_id, status, created_at DESC);

CREATE INDEX idx_audit_events_trace
ON audit_events (organization_id, event_domain, event_type, occurred_at DESC);

CREATE INDEX idx_sessions_active_expiry
ON user_sessions (user_id, expires_at)
WHERE revoked_at IS NULL;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_admin;
GRANT app_reader TO app_analyst;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_analyst;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_settings TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_credentials TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_media TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_movements TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_carts TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON cart_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales_order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_packages TO app_writer;
GRANT SELECT, INSERT, UPDATE ON audit_events TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_analyst;

REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_analyst;