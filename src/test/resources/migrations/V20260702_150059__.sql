DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS audit_events CASCADE;
DROP TABLE IF EXISTS payment_transactions CASCADE;
DROP TABLE IF EXISTS purchase_order_items CASCADE;
DROP TABLE IF EXISTS purchase_orders CASCADE;
DROP TABLE IF EXISTS sales_order_items CASCADE;
DROP TABLE IF EXISTS sales_orders CASCADE;
DROP TABLE IF EXISTS inventory_movements CASCADE;
DROP TABLE IF EXISTS inventory_batches CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS addresses CASCADE;
DROP TABLE IF EXISTS app_users CASCADE;
DROP TABLE IF EXISTS tenants CASCADE;

DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_rw_user;
DROP USER IF EXISTS app_ro_user;

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_rw_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_ro_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    tenant_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(250) NOT NULL,
    default_currency CHAR(3) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    external_ref VARCHAR(80) NOT NULL,
    email VARCHAR(320) NOT NULL,
    password_hash TEXT NOT NULL,
    full_name VARCHAR(180) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, external_ref),
    UNIQUE (tenant_id, email)
);

CREATE TABLE addresses (
    address_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    label VARCHAR(80) NOT NULL,
    line1 VARCHAR(180) NOT NULL,
    line2 VARCHAR(180),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(20),
    country_code CHAR(2) NOT NULL,
    latitude NUMERIC(10, 7),
    longitude NUMERIC(10, 7),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, label, line1, city, country_code)
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    address_id BIGINT REFERENCES addresses(address_id) ON DELETE RESTRICT,
    customer_number VARCHAR(60) NOT NULL,
    customer_name VARCHAR(220) NOT NULL,
    billing_email VARCHAR(320),
    phone VARCHAR(40),
    credit_limit NUMERIC(18, 2) NOT NULL DEFAULT 0,
    outstanding_balance NUMERIC(18, 2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'prospect',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, customer_number)
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    address_id BIGINT REFERENCES addresses(address_id) ON DELETE RESTRICT,
    supplier_code VARCHAR(60) NOT NULL,
    supplier_name VARCHAR(220) NOT NULL,
    contact_email VARCHAR(320),
    contact_phone VARCHAR(40),
    lead_time_days INTEGER NOT NULL DEFAULT 0,
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    is_preferred BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, supplier_code)
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    parent_category_id BIGINT REFERENCES categories(category_id) ON DELETE CASCADE,
    category_code VARCHAR(60) NOT NULL,
    category_name VARCHAR(180) NOT NULL,
    depth_level INTEGER NOT NULL DEFAULT 0,
    path TEXT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, category_code)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    category_id BIGINT REFERENCES categories(category_id) ON DELETE RESTRICT,
    preferred_supplier_id BIGINT REFERENCES suppliers(supplier_id) ON DELETE RESTRICT,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(220) NOT NULL,
    description TEXT,
    unit_of_measure VARCHAR(20) NOT NULL DEFAULT 'unit',
    unit_cost NUMERIC(18, 4) NOT NULL DEFAULT 0,
    unit_price NUMERIC(18, 4) NOT NULL DEFAULT 0,
    reorder_point NUMERIC(18, 4) NOT NULL DEFAULT 0,
    reorder_quantity NUMERIC(18, 4) NOT NULL DEFAULT 0,
    is_serialized BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, sku)
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    address_id BIGINT REFERENCES addresses(address_id) ON DELETE RESTRICT,
    warehouse_code VARCHAR(60) NOT NULL,
    warehouse_name VARCHAR(180) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, warehouse_code)
);

CREATE TABLE inventory_batches (
    batch_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    batch_number VARCHAR(80) NOT NULL,
    received_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    quantity_received NUMERIC(18, 4) NOT NULL DEFAULT 0,
    quantity_available NUMERIC(18, 4) NOT NULL DEFAULT 0,
    unit_cost NUMERIC(18, 4) NOT NULL DEFAULT 0,
    source_document VARCHAR(120),
    UNIQUE (tenant_id, product_id, warehouse_id, batch_number)
);

CREATE TABLE inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    batch_id BIGINT REFERENCES inventory_batches(batch_id) ON DELETE RESTRICT,
    moved_by_user_id BIGINT REFERENCES app_users(user_id) ON DELETE RESTRICT,
    movement_type VARCHAR(30) NOT NULL,
    quantity_delta NUMERIC(18, 4) NOT NULL,
    reference_type VARCHAR(40),
    reference_id BIGINT,
    reason TEXT,
    moved_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE sales_orders (
    sales_order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    created_by_user_id BIGINT REFERENCES app_users(user_id) ON DELETE RESTRICT,
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    order_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    requested_ship_date TIMESTAMPTZ,
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    notes TEXT,
    UNIQUE (tenant_id, order_number)
);

CREATE TABLE sales_order_items (
    sales_order_item_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES sales_orders(sales_order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity_ordered NUMERIC(18, 4) NOT NULL DEFAULT 0,
    quantity_fulfilled NUMERIC(18, 4) NOT NULL DEFAULT 0,
    unit_price NUMERIC(18, 4) NOT NULL DEFAULT 0,
    discount_rate NUMERIC(9, 6) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(9, 6) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(18, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    UNIQUE (sales_order_id, line_number)
);

CREATE TABLE purchase_orders (
    purchase_order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    supplier_id BIGINT NOT NULL REFERENCES suppliers(supplier_id) ON DELETE RESTRICT,
    created_by_user_id BIGINT REFERENCES app_users(user_id) ON DELETE RESTRICT,
    po_number VARCHAR(80) NOT NULL,
    po_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    order_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expected_receipt_date TIMESTAMPTZ,
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    terms_text TEXT,
    UNIQUE (tenant_id, po_number)
);

CREATE TABLE purchase_order_items (
    purchase_order_item_id BIGSERIAL PRIMARY KEY,
    purchase_order_id BIGINT NOT NULL REFERENCES purchase_orders(purchase_order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity_ordered NUMERIC(18, 4) NOT NULL DEFAULT 0,
    quantity_received NUMERIC(18, 4) NOT NULL DEFAULT 0,
    unit_cost NUMERIC(18, 4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(9, 6) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    UNIQUE (purchase_order_id, line_number)
);

CREATE TABLE payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    sales_order_id BIGINT REFERENCES sales_orders(sales_order_id) ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    transaction_reference VARCHAR(120) NOT NULL,
    payment_provider VARCHAR(80) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    amount NUMERIC(18, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    processed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    raw_payload JSON NOT NULL DEFAULT '{}'::json,
    UNIQUE (tenant_id, transaction_reference)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_users(user_id) ON DELETE RESTRICT,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT NOT NULL,
    action_type VARCHAR(40) NOT NULL,
    before_state JSON,
    after_state JSON,
    request_id UUID,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_users(user_id) ON DELETE CASCADE,
    issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    last_seen_at TIMESTAMPTZ,
    refresh_token_hash TEXT NOT NULL,
    client_fingerprint TEXT,
    device_label VARCHAR(120),
    UNIQUE (tenant_id, user_id, session_id)
);

CREATE INDEX IF NOT EXISTS idx_app_users_tenant_active ON app_users (tenant_id, is_active);
CREATE INDEX IF NOT EXISTS idx_addresses_tenant_country_city ON addresses (tenant_id, country_code, city);
CREATE INDEX IF NOT EXISTS idx_customers_tenant_status ON customers (tenant_id, status);
CREATE INDEX IF NOT EXISTS idx_suppliers_tenant_preferred ON suppliers (tenant_id, is_preferred);
CREATE INDEX IF NOT EXISTS idx_products_tenant_active_category ON products (tenant_id, is_active, category_id);
CREATE INDEX IF NOT EXISTS idx_inventory_batches_lookup ON inventory_batches (tenant_id, product_id, warehouse_id, expires_at);
CREATE INDEX IF NOT EXISTS idx_inventory_movements_lookup ON inventory_movements (tenant_id, product_id, warehouse_id, moved_at);
CREATE INDEX IF NOT EXISTS idx_sales_orders_tenant_customer_date ON sales_orders (tenant_id, customer_id, order_date);
CREATE INDEX IF NOT EXISTS idx_sales_order_items_order_product ON sales_order_items (sales_order_id, product_id);
CREATE INDEX IF NOT EXISTS idx_purchase_orders_tenant_supplier_date ON purchase_orders (tenant_id, supplier_id, order_date);
CREATE INDEX IF NOT EXISTS idx_purchase_order_items_order_product ON purchase_order_items (purchase_order_id, product_id);
CREATE INDEX IF NOT EXISTS idx_payment_transactions_tenant_status_date ON payment_transactions (tenant_id, transaction_status, processed_at);
CREATE INDEX IF NOT EXISTS idx_audit_events_tenant_entity_created ON audit_events (tenant_id, entity_type, entity_id, created_at);
CREATE INDEX IF NOT EXISTS idx_user_sessions_user_expiry ON user_sessions (user_id, expires_at);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_ro_user;
GRANT USAGE ON SCHEMA public TO app_rw_user;
GRANT USAGE ON SCHEMA public TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_ro_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_rw_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_ro_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_rw_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;