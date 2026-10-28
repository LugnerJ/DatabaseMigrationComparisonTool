DROP SCHEMA IF EXISTS app_data CASCADE;
DROP ROLE IF EXISTS app_reader_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_admin NOLOGIN;

CREATE ROLE app_reader_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly TO app_reader_user;
GRANT app_readwrite TO app_writer_user;
GRANT app_admin TO app_admin_user;
GRANT app_readonly TO app_readwrite;
GRANT app_readwrite TO app_admin;

CREATE SCHEMA app_data;

REVOKE ALL ON SCHEMA app_data FROM PUBLIC;
GRANT USAGE ON SCHEMA app_data TO app_readonly;
GRANT USAGE, CREATE ON SCHEMA app_data TO app_readwrite;
GRANT USAGE, CREATE ON SCHEMA app_data TO app_admin;

CREATE TABLE app_data.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    metadata JSON NOT NULL DEFAULT (
        json_build_object(
            'created_by', 'system',
            'profile', json_build_object('tier', 'standard', 'region', 'global')
        )
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_data.tenant_settings (
    tenant_setting_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    setting_key VARCHAR(120) NOT NULL,
    setting_value JSON NOT NULL DEFAULT (
        json_build_object(
            'value', NULL,
            'last_validated_at', NULL
        )
    ),
    is_encrypted BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, setting_key)
);

CREATE TABLE app_data.account_users (
    account_user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    email VARCHAR(320) NOT NULL,
    normalized_email VARCHAR(320) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    user_state VARCHAR(40) NOT NULL DEFAULT 'invited',
    password_hash TEXT NOT NULL,
    password_algo VARCHAR(50) NOT NULL DEFAULT 'argon2id',
    locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    timezone VARCHAR(50) NOT NULL DEFAULT 'UTC',
    preferences JSON NOT NULL DEFAULT (
        json_build_object(
            'theme', 'system',
            'notifications', json_build_object(
                'email', TRUE,
                'sms', FALSE,
                'digest_frequency', 'daily'
            ),
            'privacy', json_build_object('profile_visibility', 'organization')
        )
    ),
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, normalized_email)
);

CREATE TABLE app_data.user_sessions (
    user_session_id BIGSERIAL PRIMARY KEY,
    account_user_id BIGINT NOT NULL REFERENCES app_data.account_users(account_user_id) ON DELETE CASCADE,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    session_token VARCHAR(200) NOT NULL UNIQUE,
    refresh_token VARCHAR(200) NOT NULL UNIQUE,
    ip_address INET,
    user_agent TEXT,
    issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    revoke_reason VARCHAR(200),
    session_payload JSON NOT NULL DEFAULT (
        json_build_object(
            'auth_context', json_build_object('mfa', FALSE, 'method', 'password'),
            'device', json_build_object('trusted', FALSE, 'risk_level', 'unknown')
        )
    )
);

CREATE TABLE app_data.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    project_key VARCHAR(30) NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    lifecycle_state VARCHAR(40) NOT NULL DEFAULT 'planning',
    start_date DATE,
    target_end_date DATE,
    budget_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    settings JSON NOT NULL DEFAULT (
        json_build_object(
            'visibility', 'internal'
        )
    ),
    created_by BIGINT REFERENCES app_data.account_users(account_user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_key)
);



CREATE TABLE app_data.api_keys (
    api_key_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    account_user_id BIGINT NOT NULL REFERENCES app_data.account_users(account_user_id) ON DELETE CASCADE,
    key_label VARCHAR(120) NOT NULL,
    key_prefix VARCHAR(20) NOT NULL,
    key_hash TEXT NOT NULL,
    scopes JSON NOT NULL DEFAULT (
        json_build_array(
            'read:projects',
            'read:work_items'
        )
    ),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    expires_at TIMESTAMPTZ,
    last_used_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, key_prefix)
);

CREATE TABLE app_data.work_items (
    work_item_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_data.projects(project_id) ON DELETE CASCADE,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    external_ref VARCHAR(50),
    title VARCHAR(300) NOT NULL,
    details TEXT,
    item_type VARCHAR(40) NOT NULL DEFAULT 'task',
    priority VARCHAR(30) NOT NULL DEFAULT 'medium',
    state VARCHAR(30) NOT NULL DEFAULT 'open',
    estimate_points NUMERIC(8,2) NOT NULL DEFAULT 0.00,
    assignee_user_id BIGINT REFERENCES app_data.account_users(account_user_id) ON DELETE RESTRICT,
    reporter_user_id BIGINT REFERENCES app_data.account_users(account_user_id) ON DELETE RESTRICT,
    due_at TIMESTAMPTZ,
    labels JSON NOT NULL DEFAULT (
        json_build_array('untriaged')
    ),
    attributes JSON NOT NULL DEFAULT (
        json_build_object(
            'impact', 'unknown',
            'likelihood', 'unknown',
            'effort', 'unknown',
            'custom', json_build_object()
        )
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, external_ref)
);

CREATE TABLE app_data.work_item_events (
    work_item_event_id BIGSERIAL PRIMARY KEY,
    work_item_id BIGINT NOT NULL REFERENCES app_data.work_items(work_item_id) ON DELETE CASCADE,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_data.account_users(account_user_id) ON DELETE RESTRICT,
    event_type VARCHAR(60) NOT NULL,
    event_payload JSON NOT NULL DEFAULT (
        json_build_object(
            'before', json_build_object(),
            'after', json_build_object(),
            'context', json_build_object('source', 'application', 'trace_id', NULL)
        )
    ),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_data.billing_plans (
    billing_plan_id BIGSERIAL PRIMARY KEY,
    plan_code VARCHAR(40) NOT NULL UNIQUE,
    plan_name VARCHAR(150) NOT NULL,
    monthly_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    annual_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    feature_matrix JSON NOT NULL DEFAULT (
        json_build_object(
            'projects_limit', 10,
            'users_limit', 25,
            'api_rate_limit_per_minute', 120,
            'retention_days', 90,
            'addons', json_build_array('sso', 'audit-export')
        )
    ),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_data.subscriptions (
    subscription_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    billing_plan_id BIGINT NOT NULL REFERENCES app_data.billing_plans(billing_plan_id) ON DELETE RESTRICT,
    subscription_state VARCHAR(30) NOT NULL DEFAULT 'trialing',
    seat_count INTEGER NOT NULL DEFAULT 1,
    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    current_period_start TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    current_period_end TIMESTAMPTZ NOT NULL,
    canceled_at TIMESTAMPTZ,
    billing_profile JSON NOT NULL DEFAULT (
        json_build_object(
            'provider', 'manual',
            'provider_customer_id', NULL,
            'tax', json_build_object('mode', 'exclusive', 'country', NULL, 'id_number', NULL)
        )
    ),
    UNIQUE (tenant_id)
);

CREATE TABLE app_data.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    subscription_id BIGINT NOT NULL REFERENCES app_data.subscriptions(subscription_id) ON DELETE CASCADE,
    invoice_number VARCHAR(50) NOT NULL UNIQUE,
    invoice_state VARCHAR(30) NOT NULL DEFAULT 'draft',
    issued_at TIMESTAMPTZ,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    document_payload JSON NOT NULL DEFAULT (
        json_build_object(
            'line_items', json_build_array(),
            'totals', json_build_object('discount', 0, 'rounding', 0),
            'presentation', json_build_object('locale', 'en-US', 'timezone', 'UTC')
        )
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_data.invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_data.invoices(invoice_id) ON DELETE CASCADE,
    line_no INTEGER NOT NULL,
    line_type VARCHAR(30) NOT NULL DEFAULT 'recurring_fee',
    description TEXT NOT NULL,
    quantity NUMERIC(12,2) NOT NULL DEFAULT 1.00,
    unit_price NUMERIC(14,4) NOT NULL DEFAULT 0.0000,
    line_subtotal NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_tax NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    metadata JSON NOT NULL DEFAULT (
        json_build_object(
            'source', 'system',
            'dimensions', json_build_object('region', 'global', 'channel', 'self-service')
        )
    ),
    UNIQUE (invoice_id, line_no)
);

CREATE TABLE app_data.payment_transactions (
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_data.invoices(invoice_id) ON DELETE CASCADE,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    provider_name VARCHAR(80) NOT NULL,
    provider_txn_id VARCHAR(120) NOT NULL,
    payment_method VARCHAR(50) NOT NULL DEFAULT 'card',
    transaction_state VARCHAR(40) NOT NULL DEFAULT 'initiated',
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_code VARCHAR(80),
    failure_message TEXT,
    raw_response JSON NOT NULL DEFAULT (
        json_build_object(
            'request', json_build_object(),
            'response', json_build_object(),
            'reconciliation', json_build_object('status', 'pending', 'attempts', 0)
        )
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (provider_name, provider_txn_id)
);

CREATE TABLE app_data.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_data.account_users(account_user_id) ON DELETE RESTRICT,
    entity_name VARCHAR(120) NOT NULL,
    entity_id VARCHAR(120) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    action_result VARCHAR(30) NOT NULL DEFAULT 'success',
    correlation_id VARCHAR(120),
    request_fingerprint VARCHAR(200),
    ip_address INET,
    user_agent TEXT,
    change_set JSON NOT NULL DEFAULT (
        json_build_object(
            'before', json_build_object(),
            'after', json_build_object(),
            'fields', json_build_array()
        )
    ),
    happened_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_account_users_tenant_state ON app_data.account_users (tenant_id, user_state);
CREATE INDEX IF NOT EXISTS idx_user_sessions_account_user_id ON app_data.user_sessions (account_user_id);
CREATE INDEX IF NOT EXISTS idx_projects_tenant_state ON app_data.projects (tenant_id, lifecycle_state);
CREATE INDEX IF NOT EXISTS idx_work_items_project_state_priority ON app_data.work_items (project_id, state, priority);
CREATE INDEX IF NOT EXISTS idx_work_item_events_work_item_id ON app_data.work_item_events (work_item_id);
CREATE INDEX IF NOT EXISTS idx_subscriptions_tenant_state ON app_data.subscriptions (tenant_id, subscription_state);
CREATE INDEX IF NOT EXISTS idx_invoices_tenant_state_due ON app_data.invoices (tenant_id, invoice_state, due_at);
CREATE INDEX IF NOT EXISTS idx_payment_transactions_invoice_state ON app_data.payment_transactions (invoice_id, transaction_state);
CREATE INDEX IF NOT EXISTS idx_audit_events_tenant_happened_at ON app_data.audit_events (tenant_id, happened_at);

REVOKE ALL ON ALL TABLES IN SCHEMA app_data FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_data FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA app_data TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_data TO app_readwrite;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_data TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_data TO app_readonly;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_data TO app_readwrite;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_data TO app_admin;