DROP SCHEMA IF EXISTS core_ops CASCADE;
DROP ROLE IF EXISTS ops_admin_user;
DROP ROLE IF EXISTS ops_writer_user;
DROP ROLE IF EXISTS ops_reader_user;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_admin NOLOGIN;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_admin;

CREATE ROLE ops_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ops_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ops_reader_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin TO ops_admin_user;
GRANT app_writer TO ops_writer_user;
GRANT app_reader TO ops_reader_user;

CREATE SCHEMA core_ops;

CREATE TABLE core_ops.tenant (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    country_code CHAR(2) NOT NULL,
    default_currency CHAR(3) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenant_country_code_chk CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT tenant_currency_code_chk CHECK (default_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT tenant_billing_email_chk CHECK (position('@' in billing_email) > 1)
);

CREATE TABLE core_ops.account_user (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_ops.tenant(tenant_id) ON DELETE CASCADE,
    username VARCHAR(80) NOT NULL,
    email VARCHAR(320) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(40),
    locale VARCHAR(16) NOT NULL DEFAULT 'en_US',
    timezone_name VARCHAR(120) NOT NULL DEFAULT 'UTC',
    status VARCHAR(24) NOT NULL DEFAULT 'PENDING',
    mfa_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_user_status_chk CHECK (status IN ('PENDING', 'ACTIVE', 'LOCKED', 'DISABLED')),
    CONSTRAINT account_user_email_chk CHECK (position('@' in email) > 1),
    CONSTRAINT account_user_failed_login_attempts_chk CHECK (failed_login_attempts >= 0),
    CONSTRAINT account_user_tenant_username_uk UNIQUE (tenant_id, username),
    CONSTRAINT account_user_tenant_email_uk UNIQUE (tenant_id, email)
);

CREATE TABLE core_ops.user_credential (
    credential_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES core_ops.account_user(user_id) ON DELETE CASCADE,
    password_hash VARCHAR(512) NOT NULL,
    password_algo VARCHAR(60) NOT NULL,
    password_salt VARCHAR(256) NOT NULL,
    password_version INTEGER NOT NULL DEFAULT 1,
    password_expires_at TIMESTAMPTZ,
    must_rotate BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT user_credential_algo_chk CHECK (password_algo IN ('BCRYPT', 'ARGON2ID', 'SCRYPT')),
    CONSTRAINT user_credential_version_chk CHECK (password_version > 0),
    CONSTRAINT user_credential_user_uk UNIQUE (user_id)
);

CREATE TABLE core_ops.project (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_ops.tenant(tenant_id) ON DELETE CASCADE,
    project_key VARCHAR(50) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    lifecycle_state VARCHAR(24) NOT NULL DEFAULT 'PLANNING',
    data_retention_days INTEGER NOT NULL DEFAULT 365,
    owner_user_id BIGINT REFERENCES core_ops.account_user(user_id),
    started_on DATE,
    target_end_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_lifecycle_state_chk CHECK (lifecycle_state IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'ARCHIVED')),
    CONSTRAINT project_retention_chk CHECK (data_retention_days >= 30 AND data_retention_days <= 3650),
    CONSTRAINT project_date_window_chk CHECK (target_end_on IS NULL OR started_on IS NULL OR target_end_on >= started_on),
    CONSTRAINT project_tenant_key_uk UNIQUE (tenant_id, project_key)
);

CREATE TABLE core_ops.project_membership (
    membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES core_ops.project(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES core_ops.account_user(user_id) ON DELETE CASCADE,
    role_name VARCHAR(30) NOT NULL,
    granted_by_user_id BIGINT REFERENCES core_ops.account_user(user_id),
    granted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT project_membership_role_chk CHECK (role_name IN ('OWNER', 'MAINTAINER', 'DEVELOPER', 'VIEWER')),
    CONSTRAINT project_membership_expiry_chk CHECK (expires_at IS NULL OR expires_at > granted_at),
    CONSTRAINT project_membership_unique_active_uk UNIQUE (project_id, user_id, role_name)
);

CREATE TABLE core_ops.environment (
    environment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES core_ops.project(project_id) ON DELETE CASCADE,
    env_name VARCHAR(80) NOT NULL,
    env_tier VARCHAR(20) NOT NULL,
    region_code VARCHAR(30) NOT NULL,
    is_production BOOLEAN NOT NULL DEFAULT FALSE,
    freeze_window_start TIMESTAMPTZ,
    freeze_window_end TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT environment_tier_chk CHECK (env_tier IN ('DEV', 'TEST', 'STAGE', 'PROD')),
    CONSTRAINT environment_freeze_window_chk CHECK (freeze_window_end IS NULL OR freeze_window_start IS NULL OR freeze_window_end > freeze_window_start),
    CONSTRAINT environment_project_name_uk UNIQUE (project_id, env_name)
);

CREATE TABLE core_ops.service (
    service_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES core_ops.project(project_id) ON DELETE CASCADE,
    service_name VARCHAR(160) NOT NULL,
    service_type VARCHAR(40) NOT NULL,
    repository_url VARCHAR(500),
    runtime_name VARCHAR(80) NOT NULL,
    runtime_version VARCHAR(40) NOT NULL,
    health_endpoint VARCHAR(300),
    is_public BOOLEAN NOT NULL DEFAULT FALSE,
    criticality VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    slo_target_percent NUMERIC(5,2) NOT NULL DEFAULT 99.50,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT service_type_chk CHECK (service_type IN ('API', 'WORKER', 'BATCH', 'WEB', 'STREAM')),
    CONSTRAINT service_criticality_chk CHECK (criticality IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    CONSTRAINT service_slo_target_chk CHECK (slo_target_percent >= 90.00 AND slo_target_percent <= 99.99),
    CONSTRAINT service_project_name_uk UNIQUE (project_id, service_name)
);

CREATE TABLE core_ops.service_version (
    version_id BIGSERIAL PRIMARY KEY,
    service_id BIGINT NOT NULL REFERENCES core_ops.service(service_id) ON DELETE CASCADE,
    version_label VARCHAR(80) NOT NULL,
    git_commit_sha CHAR(40) NOT NULL,
    artifact_uri VARCHAR(600) NOT NULL,
    release_notes TEXT,
    build_duration_seconds INTEGER NOT NULL,
    build_succeeded BOOLEAN NOT NULL DEFAULT TRUE,
    created_by_user_id BIGINT REFERENCES core_ops.account_user(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT service_version_commit_chk CHECK (git_commit_sha ~ '^[a-f0-9]{40}$'),
    CONSTRAINT service_version_build_duration_chk CHECK (build_duration_seconds > 0),
    CONSTRAINT service_version_service_label_uk UNIQUE (service_id, version_label)
);

CREATE TABLE core_ops.deployment (
    deployment_id BIGSERIAL PRIMARY KEY,
    version_id BIGINT NOT NULL REFERENCES core_ops.service_version(version_id) ON DELETE CASCADE,
    environment_id BIGINT NOT NULL REFERENCES core_ops.environment(environment_id) ON DELETE CASCADE,
    requested_by_user_id BIGINT NOT NULL REFERENCES core_ops.account_user(user_id),
    approved_by_user_id BIGINT REFERENCES core_ops.account_user(user_id),
    deployment_status VARCHAR(24) NOT NULL DEFAULT 'REQUESTED',
    strategy VARCHAR(24) NOT NULL DEFAULT 'ROLLING',
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    rollback_of_deployment_id BIGINT REFERENCES core_ops.deployment(deployment_id),
    risk_score NUMERIC(6,3) NOT NULL DEFAULT 0.000,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT deployment_status_chk CHECK (deployment_status IN ('REQUESTED', 'APPROVED', 'RUNNING', 'SUCCEEDED', 'FAILED', 'ROLLED_BACK', 'CANCELLED')),
    CONSTRAINT deployment_strategy_chk CHECK (strategy IN ('ROLLING', 'BLUE_GREEN', 'CANARY', 'RECREATE')),
    CONSTRAINT deployment_time_window_chk CHECK (completed_at IS NULL OR started_at IS NULL OR completed_at >= started_at),
    CONSTRAINT deployment_risk_score_chk CHECK (risk_score >= 0.000 AND risk_score <= 100.000)
);

CREATE TABLE core_ops.deployment_step (
    step_id BIGSERIAL PRIMARY KEY,
    deployment_id BIGINT NOT NULL REFERENCES core_ops.deployment(deployment_id) ON DELETE CASCADE,
    step_order INTEGER NOT NULL,
    step_name VARCHAR(150) NOT NULL,
    step_status VARCHAR(24) NOT NULL DEFAULT 'PENDING',
    started_at TIMESTAMPTZ,
    ended_at TIMESTAMPTZ,
    log_excerpt TEXT,
    retry_count INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT deployment_step_order_chk CHECK (step_order > 0),
    CONSTRAINT deployment_step_status_chk CHECK (step_status IN ('PENDING', 'RUNNING', 'SUCCEEDED', 'FAILED', 'SKIPPED')),
    CONSTRAINT deployment_step_time_window_chk CHECK (ended_at IS NULL OR started_at IS NULL OR ended_at >= started_at),
    CONSTRAINT deployment_step_retry_chk CHECK (retry_count >= 0),
    CONSTRAINT deployment_step_unique_order_uk UNIQUE (deployment_id, step_order)
);

CREATE TABLE core_ops.audit_event (
    event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_ops.tenant(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES core_ops.account_user(user_id),
    event_type VARCHAR(80) NOT NULL,
    event_category VARCHAR(40) NOT NULL,
    target_table VARCHAR(120),
    target_id BIGINT,
    ip_address_text VARCHAR(80),
    user_agent TEXT,
    payload_text TEXT NOT NULL,
    severity VARCHAR(20) NOT NULL DEFAULT 'INFO',
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_category_chk CHECK (event_category IN ('AUTH', 'ACCESS', 'CONFIG', 'DEPLOYMENT', 'BILLING', 'SYSTEM')),
    CONSTRAINT audit_event_severity_chk CHECK (severity IN ('DEBUG', 'INFO', 'WARN', 'ERROR', 'CRITICAL'))
);

CREATE TABLE core_ops.api_token (
    token_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_ops.tenant(tenant_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES core_ops.account_user(user_id) ON DELETE CASCADE,
    token_name VARCHAR(120) NOT NULL,
    token_hash VARCHAR(512) NOT NULL,
    scope_list TEXT NOT NULL,
    is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
    last_used_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_token_expiry_chk CHECK (expires_at IS NULL OR expires_at > created_at),
    CONSTRAINT api_token_tenant_name_uk UNIQUE (tenant_id, token_name)
);

CREATE TABLE core_ops.billing_account (
    billing_account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_ops.tenant(tenant_id) ON DELETE CASCADE,
    provider_name VARCHAR(100) NOT NULL,
    provider_customer_ref VARCHAR(180) NOT NULL,
    billing_contact_name VARCHAR(200) NOT NULL,
    billing_contact_email VARCHAR(320) NOT NULL,
    current_plan VARCHAR(60) NOT NULL,
    status VARCHAR(24) NOT NULL DEFAULT 'ACTIVE',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    balance_due NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    next_billing_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT billing_account_status_chk CHECK (status IN ('ACTIVE', 'PAST_DUE', 'SUSPENDED', 'CLOSED')),
    CONSTRAINT billing_account_credit_limit_chk CHECK (credit_limit >= 0.00),
    CONSTRAINT billing_account_balance_due_chk CHECK (balance_due >= 0.00),
    CONSTRAINT billing_account_email_chk CHECK (position('@' in billing_contact_email) > 1),
    CONSTRAINT billing_account_tenant_uk UNIQUE (tenant_id)
);

CREATE TABLE core_ops.invoice (
    invoice_id BIGSERIAL PRIMARY KEY,
    billing_account_id BIGINT NOT NULL REFERENCES core_ops.billing_account(billing_account_id) ON DELETE CASCADE,
    invoice_number VARCHAR(80) NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    issued_on DATE NOT NULL,
    due_on DATE NOT NULL,
    subtotal_amount NUMERIC(14,2) NOT NULL,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL,
    invoice_status VARCHAR(24) NOT NULL DEFAULT 'ISSUED',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_period_chk CHECK (period_end >= period_start),
    CONSTRAINT invoice_due_on_chk CHECK (due_on >= issued_on),
    CONSTRAINT invoice_amounts_chk CHECK (subtotal_amount >= 0.00 AND tax_amount >= 0.00 AND discount_amount >= 0.00 AND total_amount >= 0.00),
    CONSTRAINT invoice_status_chk CHECK (invoice_status IN ('ISSUED', 'PAID', 'VOID', 'OVERDUE', 'PARTIALLY_PAID')),
    CONSTRAINT invoice_account_number_uk UNIQUE (billing_account_id, invoice_number)
);

CREATE TABLE core_ops.payment_transaction (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES core_ops.invoice(invoice_id) ON DELETE CASCADE,
    provider_txn_ref VARCHAR(160) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(24) NOT NULL DEFAULT 'PENDING',
    amount NUMERIC(14,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_method_chk CHECK (payment_method IN ('CARD', 'BANK_TRANSFER', 'WALLET', 'CREDIT_NOTE')),
    CONSTRAINT payment_transaction_status_chk CHECK (payment_status IN ('PENDING', 'AUTHORIZED', 'CAPTURED', 'FAILED', 'REFUNDED', 'VOIDED')),
    CONSTRAINT payment_transaction_amount_chk CHECK (amount >= 0.00),
    CONSTRAINT payment_transaction_currency_chk CHECK (currency ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_transaction_provider_ref_uk UNIQUE (provider_txn_ref)
);

CREATE TABLE core_ops.feature_flag (
    feature_flag_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_ops.tenant(tenant_id) ON DELETE CASCADE,
    flag_key VARCHAR(100) NOT NULL,
    flag_description TEXT,
    enabled BOOLEAN NOT NULL DEFAULT FALSE,
    rollout_percent NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    audience_rule_text TEXT NOT NULL DEFAULT 'all_users',
    starts_at TIMESTAMPTZ,
    ends_at TIMESTAMPTZ,
    created_by_user_id BIGINT REFERENCES core_ops.account_user(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT feature_flag_rollout_chk CHECK (rollout_percent >= 0.00 AND rollout_percent <= 100.00),
    CONSTRAINT feature_flag_window_chk CHECK (ends_at IS NULL OR starts_at IS NULL OR ends_at > starts_at),
    CONSTRAINT feature_flag_tenant_key_uk UNIQUE (tenant_id, flag_key)
);

CREATE TABLE core_ops.notification_endpoint (
    endpoint_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_ops.tenant(tenant_id) ON DELETE CASCADE,
    endpoint_name VARCHAR(120) NOT NULL,
    channel_type VARCHAR(30) NOT NULL,
    destination VARCHAR(400) NOT NULL,
    secret_hint VARCHAR(200),
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    max_retries INTEGER NOT NULL DEFAULT 5,
    timeout_millis INTEGER NOT NULL DEFAULT 8000,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_endpoint_channel_chk CHECK (channel_type IN ('EMAIL', 'WEBHOOK', 'SMS', 'QUEUE')),
    CONSTRAINT notification_endpoint_retries_chk CHECK (max_retries >= 0 AND max_retries <= 20),
    CONSTRAINT notification_endpoint_timeout_chk CHECK (timeout_millis >= 100 AND timeout_millis <= 120000),
    CONSTRAINT notification_endpoint_tenant_name_uk UNIQUE (tenant_id, endpoint_name)
);

CREATE TABLE core_ops.notification_delivery (
    delivery_id BIGSERIAL PRIMARY KEY,
    endpoint_id BIGINT NOT NULL REFERENCES core_ops.notification_endpoint(endpoint_id) ON DELETE CASCADE,
    event_id BIGINT REFERENCES core_ops.audit_event(event_id) ON DELETE CASCADE,
    delivery_status VARCHAR(24) NOT NULL DEFAULT 'QUEUED',
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    attempted_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    attempt_count INTEGER NOT NULL DEFAULT 0,
    response_code VARCHAR(20),
    response_body_excerpt TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_delivery_status_chk CHECK (delivery_status IN ('QUEUED', 'SENT', 'FAILED', 'RETRYING', 'CANCELLED')),
    CONSTRAINT notification_delivery_attempt_count_chk CHECK (attempt_count >= 0),
    CONSTRAINT notification_delivery_time_window_chk CHECK (completed_at IS NULL OR attempted_at IS NULL OR completed_at >= attempted_at)
);

CREATE INDEX idx_account_user_tenant_status ON core_ops.account_user (tenant_id, status);
CREATE INDEX idx_project_tenant_state ON core_ops.project (tenant_id, lifecycle_state);
CREATE INDEX idx_service_project_criticality ON core_ops.service (project_id, criticality);
CREATE INDEX idx_deployment_environment_status ON core_ops.deployment (environment_id, deployment_status);
CREATE INDEX idx_deployment_requested_by_created ON core_ops.deployment (requested_by_user_id, created_at);
CREATE INDEX idx_audit_event_tenant_occurred ON core_ops.audit_event (tenant_id, occurred_at);
CREATE INDEX idx_invoice_account_status_due ON core_ops.invoice (billing_account_id, invoice_status, due_on);
CREATE INDEX idx_payment_invoice_status_processed ON core_ops.payment_transaction (invoice_id, payment_status, processed_at);
CREATE INDEX idx_feature_flag_tenant_enabled ON core_ops.feature_flag (tenant_id, enabled);
CREATE INDEX idx_notification_delivery_endpoint_status ON core_ops.notification_delivery (endpoint_id, delivery_status);

REVOKE ALL ON SCHEMA core_ops FROM PUBLIC;
GRANT USAGE ON SCHEMA core_ops TO app_reader;
GRANT USAGE ON SCHEMA core_ops TO app_writer;
GRANT USAGE ON SCHEMA core_ops TO app_admin;

REVOKE ALL ON ALL TABLES IN SCHEMA core_ops FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA core_ops TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA core_ops TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA core_ops TO app_admin;

REVOKE ALL ON ALL SEQUENCES IN SCHEMA core_ops FROM PUBLIC;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA core_ops TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA core_ops TO app_admin;

INSERT INTO core_ops.tenant (
    tenant_code,
    legal_name,
    display_name,
    country_code,
    default_currency,
    billing_email,
    is_active
) VALUES (
    upper(substr(md5('acme-enterprise-seed-tenant'), 1, 8)),
    'Acme Enterprise Holdings Incorporated',
    'Acme Enterprise',
    'US',
    'USD',
    'billing@acme-enterprise.example',
    TRUE
);

INSERT INTO core_ops.account_user (
    tenant_id,
    username,
    email,
    first_name,
    last_name,
    phone_number,
    locale,
    timezone_name,
    status,
    mfa_enabled,
    failed_login_attempts
)
SELECT
    t.tenant_id,
    'platform_admin',
    'platform_admin@acme-enterprise.example',
    'Platform',
    'Administrator',
    '+1-555-0100',
    'en_US',
    'UTC',
    'ACTIVE',
    TRUE,
    0
FROM core_ops.tenant t
WHERE t.tenant_code = upper(substr(md5('acme-enterprise-seed-tenant'), 1, 8));

INSERT INTO core_ops.billing_account (
    tenant_id,
    provider_name,
    provider_customer_ref,
    billing_contact_name,
    billing_contact_email,
    current_plan,
    status,
    credit_limit,
    balance_due,
    next_billing_date
)
SELECT
    t.tenant_id,
    'UniversalBillingGateway',
    'UBG-' || lpad(t.tenant_id::text, 10, '0') || '-' || to_char(CURRENT_DATE, 'YYYYMM'),
    'Platform Finance Team',
    'finance@acme-enterprise.example',
    'ENTERPRISE_ANNUAL',
    'ACTIVE',
    250000.00,
    0.00,
    CURRENT_DATE + INTERVAL '30 days'
FROM core_ops.tenant t
WHERE t.tenant_code = upper(substr(md5('acme-enterprise-seed-tenant'), 1, 8));