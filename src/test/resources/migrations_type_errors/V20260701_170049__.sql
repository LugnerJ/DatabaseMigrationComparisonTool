DROP SCHEMA IF EXISTS app_core CASCADE;
DROP SCHEMA IF EXISTS app_data CASCADE;

DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS svc_worker;
DROP ROLE IF EXISTS svc_api;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE SCHEMA app_core;

CREATE TABLE app_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(64) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    support_email VARCHAR(320),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT tenants_tenant_code_chk CHECK (
        char_length(trim(tenant_code)) >= 3
        AND tenant_code ~ '^[a-z0-9_]+$'
    ),
    CONSTRAINT tenants_billing_email_chk CHECK (
        position('@' in billing_email) > 1
        AND position('.' in billing_email) > position('@' in billing_email) + 1
    )
);

CREATE TABLE app_core.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    email VARCHAR(320) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL,
    phone_number VARCHAR(32),
    locale VARCHAR(16) NOT NULL DEFAULT 'en-US',
    timezone VARCHAR(64) NOT NULL DEFAULT 'UTC',
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    is_locked BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMPTZ,
    preferences JSON NOT NULL DEFAULT '{"theme":"system","notifications":{"email":true,"sms":false}}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT app_users_email_chk CHECK (
        position('@' in email) > 1
        AND position('.' in email) > position('@' in email) + 1
    ),
    CONSTRAINT app_users_failed_login_count_chk CHECK (failed_login_count >= 0),
    CONSTRAINT app_users_tenant_email_unq UNIQUE (tenant_id, email)
);

CREATE TABLE app_core.user_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    session_token CHAR(64) NOT NULL UNIQUE,
    ip_address INET NOT NULL,
    user_agent TEXT NOT NULL,
    device_fingerprint VARCHAR(256),
    issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    CONSTRAINT user_sessions_expiry_chk CHECK (expires_at > issued_at)
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_path TEXT NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    weight_grams NUMERIC(12,3) NOT NULL DEFAULT 0,
    dimensions_cm JSON NOT NULL DEFAULT '{"length":0,"width":0,"height":0}'::json,
    attributes JSON NOT NULL DEFAULT '{}'::json,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT products_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT products_weight_grams_chk CHECK (weight_grams >= 0),
    CONSTRAINT products_sku_unq UNIQUE (tenant_id, sku)
);

CREATE TABLE app_core.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(32) NOT NULL,
    warehouse_name VARCHAR(255) NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(32),
    country_code CHAR(2) NOT NULL,
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    geolocation POINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT warehouses_code_unq UNIQUE (tenant_id, warehouse_code)
);

CREATE TABLE app_core.inventory_batches (
    batch_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES app_core.warehouses(warehouse_id) ON DELETE CASCADE,
    lot_number VARCHAR(128) NOT NULL,
    quantity_on_hand NUMERIC(14,3) NOT NULL,
    quantity_reserved NUMERIC(14,3) NOT NULL DEFAULT 0,
    unit_cost NUMERIC(14,4) NOT NULL DEFAULT 0,
    received_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    status VARCHAR(32) NOT NULL DEFAULT 'available',
    CONSTRAINT inventory_batches_quantities_chk CHECK (
        quantity_on_hand >= 0
        AND quantity_reserved >= 0
        AND quantity_reserved <= quantity_on_hand
    ),
    CONSTRAINT inventory_batches_unit_cost_chk CHECK (unit_cost >= 0),
    CONSTRAINT inventory_batches_unq UNIQUE (product_id, warehouse_id, lot_number)
);

CREATE TABLE app_core.orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    customer_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    external_order_ref VARCHAR(128),
    status VARCHAR(32) NOT NULL DEFAULT 'pending',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    shipping_address JSON NOT NULL DEFAULT '{}'::json,
    billing_address JSON NOT NULL DEFAULT '{}'::json,
    placed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT orders_amounts_chk CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount
    )
);

CREATE TABLE app_core.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    quantity NUMERIC(12,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT order_items_values_chk CHECK (
        quantity > 0
        AND unit_price >= 0
        AND discount_amount >= 0
        AND tax_amount >= 0
        AND line_total = (quantity * unit_price) - discount_amount + tax_amount
    )
);

CREATE TABLE app_core.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(32) NOT NULL,
    provider_name VARCHAR(64) NOT NULL,
    provider_txn_id VARCHAR(128),
    status VARCHAR(32) NOT NULL DEFAULT 'initiated',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    authorized_at TIMESTAMPTZ,
    captured_at TIMESTAMPTZ,
    failed_at TIMESTAMPTZ,
    failure_reason TEXT,
    raw_response JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT payments_amount_chk CHECK (amount >= 0)
);

CREATE TABLE app_core.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES app_core.warehouses(warehouse_id) ON DELETE RESTRICT,
    carrier_name VARCHAR(128),
    service_level VARCHAR(128),
    tracking_number VARCHAR(128),
    status VARCHAR(32) NOT NULL DEFAULT 'queued',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipping_cost NUMERIC(14,2) NOT NULL DEFAULT 0,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT shipments_shipping_cost_chk CHECK (shipping_cost >= 0)
);

CREATE TABLE app_core.shipment_events (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES app_core.shipments(shipment_id) ON DELETE CASCADE,
    event_code VARCHAR(64) NOT NULL,
    event_description TEXT NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL,
    event_location VARCHAR(255),
    event_payload JSON NOT NULL DEFAULT '{}'::json
);

CREATE TABLE app_core.support_tickets (
    ticket_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    opened_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    related_order_id BIGINT REFERENCES app_core.orders(order_id) ON DELETE RESTRICT,
    subject VARCHAR(255) NOT NULL,
    priority VARCHAR(16) NOT NULL DEFAULT 'normal',
    status VARCHAR(32) NOT NULL DEFAULT 'open',
    assigned_to_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    tags TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    opened_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    closed_at TIMESTAMPTZ,
    CONSTRAINT support_tickets_time_chk CHECK (closed_at IS NULL OR closed_at >= opened_at)
);

CREATE TABLE app_core.ticket_messages (
    ticket_message_id BIGSERIAL PRIMARY KEY,
    ticket_id BIGINT NOT NULL REFERENCES app_core.support_tickets(ticket_id) ON DELETE CASCADE,
    author_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    message_body TEXT NOT NULL,
    visibility VARCHAR(16) NOT NULL DEFAULT 'internal',
    attachments JSON NOT NULL DEFAULT '[]'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT ticket_messages_body_chk CHECK (char_length(trim(message_body)) > 0)
);

CREATE TABLE app_core.audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    action_name VARCHAR(128) NOT NULL,
    entity_type VARCHAR(128) NOT NULL,
    entity_id VARCHAR(128) NOT NULL,
    request_id VARCHAR(128),
    ip_address INET,
    user_agent TEXT,
    before_state JSON,
    after_state JSON,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.api_keys (
    api_key_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    created_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    key_identifier VARCHAR(48) NOT NULL UNIQUE,
    key_hash TEXT NOT NULL,
    scopes TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    expires_at TIMESTAMPTZ,
    last_used_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.feature_flags (
    feature_flag_id BIGSERIAL PRIMARY KEY,
    flag_key VARCHAR(128) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    rollout_strategy JSON NOT NULL DEFAULT '{"type":"gradual","percentage":0}'::json,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.tenant_feature_flags (
    tenant_feature_flag_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    feature_flag_id BIGINT NOT NULL REFERENCES app_core.feature_flags(feature_flag_id) ON DELETE CASCADE,
    is_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    config JSON NOT NULL DEFAULT '{}'::json,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT tenant_feature_flags_unq UNIQUE (tenant_id, feature_flag_id)
);

CREATE TABLE app_core.webhooks (
    webhook_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    target_url TEXT NOT NULL,
    secret_hash TEXT NOT NULL,
    subscribed_events TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    retry_policy JSON NOT NULL DEFAULT '{"max_retries":5,"backoff_seconds":[30,60,120,300,600]}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT webhooks_target_url_chk CHECK (
        target_url ~ '^https?://'
        AND char_length(target_url) >= 12
    )
);

CREATE TABLE app_core.webhook_deliveries (
    webhook_delivery_id BIGSERIAL PRIMARY KEY,
    webhook_id BIGINT NOT NULL REFERENCES app_core.webhooks(webhook_id) ON DELETE CASCADE,
    event_name VARCHAR(128) NOT NULL,
    payload JSON NOT NULL,
    attempt_count INTEGER NOT NULL DEFAULT 0,
    last_http_status INTEGER,
    next_retry_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT webhook_deliveries_attempt_count_chk CHECK (attempt_count >= 0)
);

CREATE INDEX idx_app_users_tenant_id ON app_core.app_users (tenant_id);
CREATE INDEX idx_app_users_email_lower ON app_core.app_users ((lower(email)));
CREATE INDEX idx_user_sessions_user_expires ON app_core.user_sessions (user_id, expires_at);
CREATE INDEX idx_products_tenant_category ON app_core.products (tenant_id, category_path);
CREATE INDEX idx_inventory_batches_product_warehouse ON app_core.inventory_batches (product_id, warehouse_id);
CREATE INDEX idx_orders_tenant_status_placed ON app_core.orders (tenant_id, status, placed_at);
CREATE INDEX idx_orders_customer_user_id ON app_core.orders (customer_user_id);
CREATE INDEX idx_order_items_order_id ON app_core.order_items (order_id);
CREATE INDEX idx_payments_order_status ON app_core.payments (order_id, status);
CREATE INDEX idx_shipments_order_status ON app_core.shipments (order_id, status);
CREATE INDEX idx_shipment_events_shipment_time ON app_core.shipment_events (shipment_id, event_timestamp);
CREATE INDEX idx_support_tickets_tenant_status ON app_core.support_tickets (tenant_id, status, priority);
CREATE INDEX idx_ticket_messages_ticket_created ON app_core.ticket_messages (ticket_id, created_at);
CREATE INDEX idx_audit_logs_tenant_recorded ON app_core.audit_logs (tenant_id, recorded_at);
CREATE INDEX idx_api_keys_tenant_active ON app_core.api_keys (tenant_id, is_active);
CREATE INDEX idx_webhooks_tenant_enabled ON app_core.webhooks (tenant_id, is_enabled);
CREATE INDEX idx_webhook_deliveries_webhook_created ON app_core.webhook_deliveries (webhook_id, created_at);

CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;

CREATE ROLE svc_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE svc_worker LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_writer TO svc_api;
GRANT app_writer TO svc_worker;
GRANT app_admin TO svc_worker;
GRANT app_readonly TO analyst_user;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_readonly;
GRANT USAGE ON SCHEMA app_core TO app_writer;
GRANT USAGE ON SCHEMA app_core TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readonly;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_admin;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;