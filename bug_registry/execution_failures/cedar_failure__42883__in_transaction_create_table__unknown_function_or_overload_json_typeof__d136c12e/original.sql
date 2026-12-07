DROP SCHEMA IF EXISTS app CASCADE;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_analytics;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE USER app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analytics WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_owner TO app_readwrite;

CREATE SCHEMA app;

CREATE TYPE app.order_status AS ENUM (
    'draft',
    'submitted',
    'approved',
    'fulfilled',
    'cancelled'
);

CREATE TYPE app.payment_status AS ENUM (
    'pending',
    'authorized',
    'captured',
    'failed',
    'refunded'
);

CREATE TYPE app.job_status AS ENUM (
    'queued',
    'running',
    'succeeded',
    'failed',
    'cancelled'
);

CREATE TABLE app.regions (
    region_id BIGSERIAL PRIMARY KEY,
    region_code VARCHAR(16) NOT NULL UNIQUE,
    region_name VARCHAR(128) NOT NULL,
    timezone_name VARCHAR(64) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    locale_code VARCHAR(16) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (char_length(region_code) >= 2),
    CHECK (char_length(currency_code) = 3)
);

CREATE TABLE app.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    region_id BIGINT NOT NULL REFERENCES app.regions(region_id) ON DELETE RESTRICT,
    tenant_slug VARCHAR(80) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    tax_id VARCHAR(40),
    onboarding_state VARCHAR(32) NOT NULL DEFAULT 'created',
    metadata JSON NOT NULL DEFAULT json_build_object(
        'billing_plan', 'starter',
        'feature_flags', json_build_object(
            'advanced_reporting', false,
            'sso_enabled', false,
            'api_access', true
        ),
        'preferences', json_build_object(
            'date_format', 'YYYY-MM-DD',
            'time_format', '24h',
            'number_format', '1,234.56'
        )
    ),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    activated_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (char_length(tenant_slug) >= 3),
    CHECK (json_typeof(metadata) = 'object')
);

CREATE TABLE app.tenant_domains (
    domain_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    domain_name VARCHAR(255) NOT NULL UNIQUE,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    verification_token VARCHAR(128),
    verification_expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (position('.' in domain_name) > 1)
);

CREATE TABLE app.accounts (
    account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    external_ref VARCHAR(64),
    username VARCHAR(80) NOT NULL,
    password_hash TEXT NOT NULL,
    password_algo VARCHAR(32) NOT NULL DEFAULT 'argon2id',
    account_state VARCHAR(32) NOT NULL DEFAULT 'active',
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    locked_until TIMESTAMPTZ,
    last_login_at TIMESTAMPTZ,
    profile_version INTEGER NOT NULL DEFAULT 1,
    settings JSON NOT NULL DEFAULT json_build_object(
        'notifications', json_build_object(
            'email', true,
            'sms', false,
            'push', true
        ),
        'privacy', json_build_object(
            'profile_visible', false,
            'share_usage_data', false
        ),
        'dashboard', json_build_object(
            'default_view', 'overview',
            'compact_mode', false
        )
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, username),
    CHECK (failed_login_attempts >= 0),
    CHECK (json_typeof(settings) = 'object')
);

CREATE TABLE app.account_emails (
    email_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL REFERENCES app.accounts(account_id) ON DELETE CASCADE,
    email_address VARCHAR(255) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    verification_sent_at TIMESTAMPTZ,
    verified_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (account_id, email_address)
);

CREATE TABLE app.user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL UNIQUE REFERENCES app.accounts(account_id) ON DELETE CASCADE,
    first_name VARCHAR(120),
    last_name VARCHAR(120),
    preferred_name VARCHAR(120),
    phone_number VARCHAR(32),
    avatar_url TEXT,
    birth_date DATE,
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(120),
    state_province VARCHAR(120),
    postal_code VARCHAR(32),
    country_code CHAR(2),
    bio TEXT,
    custom_attributes JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (country_code IS NULL OR char_length(country_code) = 2),
    CHECK (json_typeof(custom_attributes) = 'object')
);

CREATE TABLE app.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    sku VARCHAR(64) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    category_path TEXT NOT NULL DEFAULT 'uncategorized',
    price_cents BIGINT NOT NULL,
    cost_cents BIGINT NOT NULL DEFAULT 0,
    tax_code VARCHAR(32) NOT NULL DEFAULT 'standard',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes JSON NOT NULL DEFAULT json_build_object(
        'dimensions', json_build_object('w', 0, 'h', 0, 'd', 0, 'uom', 'cm'),
        'weight', json_build_object('value', 0, 'uom', 'kg'),
        'tags', json_build_array()
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, sku),
    CHECK (price_cents >= 0),
    CHECK (cost_cents >= 0),
    CHECK (json_typeof(attributes) = 'object')
);

CREATE TABLE app.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(32) NOT NULL,
    warehouse_name VARCHAR(200) NOT NULL,
    address_json JSON NOT NULL DEFAULT json_build_object(
        'line1', '',
        'line2', '',
        'city', '',
        'state', '',
        'postal_code', '',
        'country_code', ''
    ),
    contact_json JSON NOT NULL DEFAULT json_build_object(
        'name', '',
        'email', '',
        'phone', ''
    ),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, warehouse_code),
    CHECK (json_typeof(address_json) = 'object'),
    CHECK (json_typeof(contact_json) = 'object')
);

CREATE TABLE app.inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app.products(product_id) ON DELETE RESTRICT,
    warehouse_id BIGINT NOT NULL REFERENCES app.warehouses(warehouse_id) ON DELETE RESTRICT,
    movement_type VARCHAR(32) NOT NULL,
    quantity_delta BIGINT NOT NULL,
    unit_cost_cents BIGINT NOT NULL DEFAULT 0,
    reason_code VARCHAR(64) NOT NULL DEFAULT 'unspecified',
    source_document_type VARCHAR(64),
    source_document_id VARCHAR(128),
    notes TEXT,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_by_account_id BIGINT REFERENCES app.accounts(account_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (quantity_delta <> 0),
    CHECK (unit_cost_cents >= 0),
    CHECK (json_typeof(metadata) = 'object')
);

CREATE TABLE app.sales_orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    account_id BIGINT REFERENCES app.accounts(account_id) ON DELETE RESTRICT,
    order_number VARCHAR(40) NOT NULL,
    order_status app.order_status NOT NULL DEFAULT 'draft',
    customer_reference VARCHAR(100),
    billing_address JSON NOT NULL DEFAULT '{}'::json,
    shipping_address JSON NOT NULL DEFAULT '{}'::json,
    subtotal_cents BIGINT NOT NULL DEFAULT 0,
    discount_cents BIGINT NOT NULL DEFAULT 0,
    shipping_cents BIGINT NOT NULL DEFAULT 0,
    tax_cents BIGINT NOT NULL DEFAULT 0,
    total_cents BIGINT NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    requested_ship_at TIMESTAMPTZ,
    approved_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    cancellation_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, order_number),
    CHECK (subtotal_cents >= 0),
    CHECK (discount_cents >= 0),
    CHECK (shipping_cents >= 0),
    CHECK (tax_cents >= 0),
    CHECK (total_cents >= 0),
    CHECK (json_typeof(billing_address) = 'object'),
    CHECK (json_typeof(shipping_address) = 'object')
);

CREATE TABLE app.sales_order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app.sales_orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app.products(product_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity BIGINT NOT NULL,
    unit_price_cents BIGINT NOT NULL,
    unit_discount_cents BIGINT NOT NULL DEFAULT 0,
    line_tax_cents BIGINT NOT NULL DEFAULT 0,
    line_total_cents BIGINT NOT NULL,
    line_metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (order_id, line_number),
    CHECK (quantity > 0),
    CHECK (unit_price_cents >= 0),
    CHECK (unit_discount_cents >= 0),
    CHECK (line_tax_cents >= 0),
    CHECK (line_total_cents >= 0),
    CHECK (json_typeof(line_metadata) = 'object')
);

CREATE TABLE app.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    order_id BIGINT REFERENCES app.sales_orders(order_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(40) NOT NULL,
    invoice_status VARCHAR(32) NOT NULL DEFAULT 'open',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_cents BIGINT NOT NULL DEFAULT 0,
    tax_cents BIGINT NOT NULL DEFAULT 0,
    total_cents BIGINT NOT NULL DEFAULT 0,
    balance_cents BIGINT NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, invoice_number),
    CHECK (subtotal_cents >= 0),
    CHECK (tax_cents >= 0),
    CHECK (total_cents >= 0),
    CHECK (balance_cents >= 0)
);

CREATE TABLE app.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    invoice_id BIGINT NOT NULL REFERENCES app.invoices(invoice_id) ON DELETE CASCADE,
    payment_reference VARCHAR(80) NOT NULL,
    payment_status app.payment_status NOT NULL DEFAULT 'pending',
    provider_name VARCHAR(80) NOT NULL,
    provider_transaction_id VARCHAR(120),
    amount_cents BIGINT NOT NULL,
    fee_cents BIGINT NOT NULL DEFAULT 0,
    net_cents BIGINT NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    paid_at TIMESTAMPTZ,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, payment_reference),
    CHECK (amount_cents >= 0),
    CHECK (fee_cents >= 0),
    CHECK (net_cents >= 0),
    CHECK (json_typeof(metadata) = 'object')
);

CREATE TABLE app.api_clients (
    client_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    client_key VARCHAR(80) NOT NULL UNIQUE,
    client_name VARCHAR(200) NOT NULL,
    client_description TEXT,
    allowed_scopes TEXT NOT NULL DEFAULT '',
    rate_limit_per_minute INTEGER NOT NULL DEFAULT 120,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by_account_id BIGINT REFERENCES app.accounts(account_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (rate_limit_per_minute > 0)
);

CREATE TABLE app.api_tokens (
    token_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT NOT NULL REFERENCES app.api_clients(client_id) ON DELETE CASCADE,
    token_hash TEXT NOT NULL UNIQUE,
    issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    last_used_at TIMESTAMPTZ,
    ip_allowlist TEXT,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CHECK (expires_at > issued_at),
    CHECK (json_typeof(metadata) = 'object')
);

CREATE TABLE app.background_jobs (
    job_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    job_type VARCHAR(80) NOT NULL,
    job_key VARCHAR(128),
    payload JSON NOT NULL DEFAULT '{}'::json,
    priority INTEGER NOT NULL DEFAULT 100,
    max_attempts INTEGER NOT NULL DEFAULT 5,
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    status app.job_status NOT NULL DEFAULT 'queued',
    locked_by VARCHAR(120),
    locked_at TIMESTAMPTZ,
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    last_error TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (priority >= 1),
    CHECK (max_attempts >= 1),
    CHECK (json_typeof(payload) = 'object')
);

CREATE TABLE app.job_runs (
    run_id BIGSERIAL PRIMARY KEY,
    job_id BIGINT NOT NULL REFERENCES app.background_jobs(job_id) ON DELETE CASCADE,
    attempt_number INTEGER NOT NULL,
    run_status app.job_status NOT NULL,
    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    finished_at TIMESTAMPTZ,
    duration_ms BIGINT,
    worker_id VARCHAR(120),
    error_message TEXT,
    output JSON NOT NULL DEFAULT '{}'::json,
    CHECK (attempt_number >= 1),
    CHECK (duration_ms IS NULL OR duration_ms >= 0),
    CHECK (json_typeof(output) = 'object')
);

CREATE TABLE app.audit_events (
    event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app.tenants(tenant_id) ON DELETE CASCADE,
    actor_account_id BIGINT REFERENCES app.accounts(account_id) ON DELETE RESTRICT,
    event_category VARCHAR(80) NOT NULL,
    event_action VARCHAR(120) NOT NULL,
    object_type VARCHAR(80),
    object_id VARCHAR(120),
    request_id VARCHAR(120),
    source_ip INET,
    user_agent TEXT,
    event_data JSON NOT NULL DEFAULT '{}'::json,
    event_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (json_typeof(event_data) = 'object')
);

CREATE INDEX idx_tenants_region_id ON app.tenants(region_id);
CREATE INDEX idx_accounts_tenant_state ON app.accounts(tenant_id, account_state);
CREATE INDEX idx_products_tenant_active ON app.products(tenant_id, is_active);
CREATE INDEX idx_inventory_movements_tenant_product_created ON app.inventory_movements(tenant_id, product_id, created_at DESC);
CREATE INDEX idx_sales_orders_tenant_status_created ON app.sales_orders(tenant_id, order_status, created_at DESC);
CREATE INDEX idx_sales_order_items_order_id ON app.sales_order_items(order_id);
CREATE INDEX idx_invoices_tenant_due_date ON app.invoices(tenant_id, due_date);
CREATE INDEX idx_payments_invoice_status ON app.payments(invoice_id, payment_status);
CREATE INDEX idx_api_tokens_client_expires ON app.api_tokens(client_id, expires_at);
CREATE INDEX idx_background_jobs_status_scheduled ON app.background_jobs(status, scheduled_at);
CREATE INDEX idx_job_runs_job_id_attempt ON app.job_runs(job_id, attempt_number);
CREATE INDEX idx_audit_events_tenant_event_at ON app.audit_events(tenant_id, event_at DESC);
CREATE INDEX idx_audit_events_actor_event_at ON app.audit_events(actor_account_id, event_at DESC);

REVOKE ALL ON SCHEMA app FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app FROM PUBLIC;

GRANT USAGE ON SCHEMA app TO app_readwrite;
GRANT USAGE ON SCHEMA app TO app_readonly;
GRANT USAGE ON SCHEMA app TO app_analytics;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app TO app_readwrite;

GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app TO app_readonly;

GRANT SELECT ON app.regions TO app_analytics;
GRANT SELECT ON app.tenants TO app_analytics;
GRANT SELECT ON app.products TO app_analytics;
GRANT SELECT ON app.warehouses TO app_analytics;
GRANT SELECT ON app.inventory_movements TO app_analytics;
GRANT SELECT ON app.sales_orders TO app_analytics;
GRANT SELECT ON app.sales_order_items TO app_analytics;
GRANT SELECT ON app.invoices TO app_analytics;
GRANT SELECT ON app.payments TO app_analytics;
GRANT SELECT ON app.audit_events TO app_analytics;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app TO app_analytics;