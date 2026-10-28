DROP SCHEMA IF EXISTS app_core CASCADE;
DROP SCHEMA IF EXISTS app_audit CASCADE;

DROP USER IF EXISTS svc_ingest;
DROP USER IF EXISTS svc_reporter;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE SCHEMA app_core;

CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER svc_ingest WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER svc_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_writer TO app_admin;
GRANT app_readonly TO app_writer;
GRANT app_writer TO svc_ingest;
GRANT app_readonly TO svc_reporter;

CREATE TABLE app_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    support_email VARCHAR(320),
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(64) NOT NULL DEFAULT 'UTC',
    status VARCHAR(24) NOT NULL DEFAULT 'active',
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archived_at TIMESTAMPTZ,
    CONSTRAINT tenants_status_chk CHECK (status IN ('active', 'trial', 'suspended', 'archived'))
);

CREATE TABLE app_core.accounts (
    account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    external_ref VARCHAR(120),
    email VARCHAR(320) NOT NULL,
    username VARCHAR(120) NOT NULL,
    password_hash TEXT NOT NULL,
    mfa_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    is_locked BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMPTZ,
    profile JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT accounts_email_uq UNIQUE (tenant_id, email),
    CONSTRAINT accounts_username_uq UNIQUE (tenant_id, username)
);

CREATE TABLE app_core.account_security_events (
    event_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    tenant_id BIGINT NOT NULL,
    event_type VARCHAR(40) NOT NULL,
    event_severity VARCHAR(20) NOT NULL DEFAULT 'info',
    source_ip INET,
    user_agent TEXT,
    event_payload JSON NOT NULL DEFAULT '{}'::json,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT account_security_events_account_fk FOREIGN KEY (account_id) REFERENCES app_core.accounts(account_id) ON DELETE CASCADE,
    CONSTRAINT account_security_events_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    product_code VARCHAR(60) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    unit_price NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    attributes JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT products_code_uq UNIQUE (tenant_id, product_code),
    CONSTRAINT products_price_chk CHECK (unit_price >= 0.0000)
);

CREATE TABLE app_core.subscriptions (
    subscription_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    subscription_code VARCHAR(80) NOT NULL,
    plan_name VARCHAR(120) NOT NULL,
    status VARCHAR(24) NOT NULL DEFAULT 'pending',
    starts_at TIMESTAMPTZ NOT NULL,
    ends_at TIMESTAMPTZ,
    trial_ends_at TIMESTAMPTZ,
    cancel_requested_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    billing_cycle_months INTEGER NOT NULL DEFAULT 1,
    total_amount NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    terms JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscriptions_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT subscriptions_account_fk FOREIGN KEY (account_id) REFERENCES app_core.accounts(account_id) ON DELETE CASCADE,
    CONSTRAINT subscriptions_code_uq UNIQUE (tenant_id, subscription_code),
    CONSTRAINT subscriptions_status_chk CHECK (status IN ('pending', 'trialing', 'active', 'past_due', 'cancelled', 'expired')),
    CONSTRAINT subscriptions_amount_chk CHECK (total_amount >= 0.0000),
    CONSTRAINT subscriptions_cycle_chk CHECK (billing_cycle_months > 0)
);

CREATE TABLE app_core.subscription_items (
    subscription_item_id BIGSERIAL PRIMARY KEY,
    subscription_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    discount_percent NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_total NUMERIC(18,4) NOT NULL DEFAULT 0.0000,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT subscription_items_subscription_fk FOREIGN KEY (subscription_id) REFERENCES app_core.subscriptions(subscription_id) ON DELETE CASCADE,
    CONSTRAINT subscription_items_product_fk FOREIGN KEY (product_id) REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    CONSTRAINT subscription_items_qty_chk CHECK (quantity > 0),
    CONSTRAINT subscription_items_price_chk CHECK (unit_price >= 0.0000),
    CONSTRAINT subscription_items_discount_chk CHECK (discount_percent >= 0.0000 AND discount_percent <= 100.0000),
    CONSTRAINT subscription_items_total_chk CHECK (line_total >= 0.0000)
);

CREATE TABLE app_core.workspaces (
    workspace_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    workspace_key VARCHAR(80) NOT NULL,
    workspace_name VARCHAR(255) NOT NULL,
    visibility VARCHAR(20) NOT NULL DEFAULT 'private',
    region VARCHAR(40) NOT NULL DEFAULT 'us-east-1',
    storage_quota_mb BIGINT NOT NULL DEFAULT 10240,
    config JSON NOT NULL DEFAULT '{}'::json,
    created_by_account_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT workspaces_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT workspaces_creator_fk FOREIGN KEY (created_by_account_id) REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    CONSTRAINT workspaces_key_uq UNIQUE (tenant_id, workspace_key),
    CONSTRAINT workspaces_visibility_chk CHECK (visibility IN ('private', 'internal', 'public')),
    CONSTRAINT workspaces_quota_chk CHECK (storage_quota_mb >= 1024)
);

CREATE TABLE app_core.workspace_members (
    workspace_member_id BIGSERIAL PRIMARY KEY,
    workspace_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    role_name VARCHAR(40) NOT NULL DEFAULT 'member',
    invited_by_account_id BIGINT,
    invited_at TIMESTAMPTZ,
    accepted_at TIMESTAMPTZ,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    permissions JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT workspace_members_workspace_fk FOREIGN KEY (workspace_id) REFERENCES app_core.workspaces(workspace_id) ON DELETE CASCADE,
    CONSTRAINT workspace_members_account_fk FOREIGN KEY (account_id) REFERENCES app_core.accounts(account_id) ON DELETE CASCADE,
    CONSTRAINT workspace_members_inviter_fk FOREIGN KEY (invited_by_account_id) REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    CONSTRAINT workspace_members_unique_uq UNIQUE (workspace_id, account_id),
    CONSTRAINT workspace_members_status_chk CHECK (status IN ('invited', 'active', 'revoked')),
    CONSTRAINT workspace_members_role_chk CHECK (role_name IN ('owner', 'admin', 'editor', 'viewer', 'member'))
);

CREATE TABLE app_core.jobs (
    job_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    workspace_id BIGINT NOT NULL,
    job_name VARCHAR(255) NOT NULL,
    job_type VARCHAR(80) NOT NULL,
    schedule_expression VARCHAR(120),
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
    max_retries INTEGER NOT NULL DEFAULT 3,
    timeout_seconds INTEGER NOT NULL DEFAULT 3600,
    payload_template JSON NOT NULL DEFAULT '{}'::json,
    created_by_account_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT jobs_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT jobs_workspace_fk FOREIGN KEY (workspace_id) REFERENCES app_core.workspaces(workspace_id) ON DELETE CASCADE,
    CONSTRAINT jobs_creator_fk FOREIGN KEY (created_by_account_id) REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    CONSTRAINT jobs_name_uq UNIQUE (workspace_id, job_name),
    CONSTRAINT jobs_retries_chk CHECK (max_retries >= 0),
    CONSTRAINT jobs_timeout_chk CHECK (timeout_seconds BETWEEN 30 AND 86400)
);

CREATE TABLE app_core.job_runs (
    job_run_id BIGSERIAL PRIMARY KEY,
    job_id BIGINT NOT NULL,
    tenant_id BIGINT NOT NULL,
    workspace_id BIGINT NOT NULL,
    run_key VARCHAR(120) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'queued',
    queued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    attempt_number INTEGER NOT NULL DEFAULT 1,
    duration_ms BIGINT,
    output JSON NOT NULL DEFAULT '{}'::json,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT job_runs_job_fk FOREIGN KEY (job_id) REFERENCES app_core.jobs(job_id) ON DELETE CASCADE,
    CONSTRAINT job_runs_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT job_runs_workspace_fk FOREIGN KEY (workspace_id) REFERENCES app_core.workspaces(workspace_id) ON DELETE CASCADE,
    CONSTRAINT job_runs_run_key_uq UNIQUE (job_id, run_key),
    CONSTRAINT job_runs_status_chk CHECK (status IN ('queued', 'running', 'succeeded', 'failed', 'cancelled', 'timed_out')),
    CONSTRAINT job_runs_attempt_chk CHECK (attempt_number > 0),
    CONSTRAINT job_runs_duration_chk CHECK (duration_ms IS NULL OR duration_ms >= 0)
);

CREATE TABLE app_core.job_run_logs (
    job_run_log_id BIGSERIAL PRIMARY KEY,
    job_run_id BIGINT NOT NULL,
    log_level VARCHAR(10) NOT NULL DEFAULT 'INFO',
    message TEXT NOT NULL,
    context JSON NOT NULL DEFAULT '{}'::json,
    logged_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT job_run_logs_job_run_fk FOREIGN KEY (job_run_id) REFERENCES app_core.job_runs(job_run_id) ON DELETE CASCADE,
    CONSTRAINT job_run_logs_level_chk CHECK (log_level IN ('TRACE', 'DEBUG', 'INFO', 'WARN', 'ERROR', 'FATAL'))
);

CREATE TABLE app_core.webhook_endpoints (
    webhook_endpoint_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    workspace_id BIGINT NOT NULL,
    endpoint_name VARCHAR(255) NOT NULL,
    target_url TEXT NOT NULL,
    signing_secret TEXT NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    timeout_ms INTEGER NOT NULL DEFAULT 5000,
    retry_policy JSON NOT NULL DEFAULT '{"maxAttempts":5,"strategy":"exponential","baseDelayMs":500}'::json,
    event_filters JSON NOT NULL DEFAULT '[]'::json,
    created_by_account_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT webhook_endpoints_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT webhook_endpoints_workspace_fk FOREIGN KEY (workspace_id) REFERENCES app_core.workspaces(workspace_id) ON DELETE CASCADE,
    CONSTRAINT webhook_endpoints_creator_fk FOREIGN KEY (created_by_account_id) REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    CONSTRAINT webhook_endpoints_name_uq UNIQUE (workspace_id, endpoint_name),
    CONSTRAINT webhook_endpoints_timeout_chk CHECK (timeout_ms BETWEEN 1000 AND 30000)
);

CREATE TABLE app_core.webhook_deliveries (
    webhook_delivery_id BIGSERIAL PRIMARY KEY,
    webhook_endpoint_id BIGINT NOT NULL,
    event_name VARCHAR(120) NOT NULL,
    event_id VARCHAR(120) NOT NULL,
    request_headers JSON NOT NULL DEFAULT '{}'::json,
    request_body JSON NOT NULL DEFAULT '{}'::json,
    response_status INTEGER,
    response_headers JSON NOT NULL DEFAULT '{}'::json,
    response_body TEXT,
    attempt_number INTEGER NOT NULL DEFAULT 1,
    status VARCHAR(20) NOT NULL DEFAULT 'queued',
    queued_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    CONSTRAINT webhook_deliveries_endpoint_fk FOREIGN KEY (webhook_endpoint_id) REFERENCES app_core.webhook_endpoints(webhook_endpoint_id) ON DELETE CASCADE,
    CONSTRAINT webhook_deliveries_event_uq UNIQUE (webhook_endpoint_id, event_id, attempt_number),
    CONSTRAINT webhook_deliveries_status_chk CHECK (status IN ('queued', 'in_progress', 'delivered', 'failed', 'discarded')),
    CONSTRAINT webhook_deliveries_attempt_chk CHECK (attempt_number > 0),
    CONSTRAINT webhook_deliveries_response_chk CHECK (response_status IS NULL OR response_status BETWEEN 100 AND 599)
);

CREATE TABLE app_core.audit_entries (
    audit_entry_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    actor_account_id BIGINT,
    workspace_id BIGINT,
    action_name VARCHAR(120) NOT NULL,
    entity_type VARCHAR(120) NOT NULL,
    entity_id VARCHAR(120) NOT NULL,
    old_values JSON NOT NULL DEFAULT '{}'::json,
    new_values JSON NOT NULL DEFAULT '{}'::json,
    request_id VARCHAR(120),
    source_ip INET,
    user_agent TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_entries_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT audit_entries_actor_fk FOREIGN KEY (actor_account_id) REFERENCES app_core.accounts(account_id) ON DELETE RESTRICT,
    CONSTRAINT audit_entries_workspace_fk FOREIGN KEY (workspace_id) REFERENCES app_core.workspaces(workspace_id) ON DELETE RESTRICT
);

CREATE VIEW app_core.v_active_subscriptions AS
SELECT
    s.subscription_id,
    s.tenant_id,
    t.tenant_code,
    a.account_id,
    a.email,
    s.subscription_code,
    s.plan_name,
    s.status,
    s.starts_at,
    s.ends_at,
    s.total_amount,
    s.currency_code,
    (
        SELECT COALESCE(SUM(si.line_total), 0.0000)
        FROM app_core.subscription_items si
        WHERE si.subscription_id = s.subscription_id
    ) AS computed_line_total
FROM app_core.subscriptions s
INNER JOIN app_core.tenants t
    ON t.tenant_id = s.tenant_id
INNER JOIN app_core.accounts a
    ON a.account_id = s.account_id
WHERE s.status IN ('trialing', 'active', 'past_due');

CREATE INDEX idx_accounts_tenant_email ON app_core.accounts (tenant_id, email);
CREATE INDEX idx_accounts_tenant_username ON app_core.accounts (tenant_id, username);
CREATE INDEX idx_security_events_account_time ON app_core.account_security_events (account_id, occurred_at DESC);
CREATE INDEX idx_products_tenant_active ON app_core.products (tenant_id, active);
CREATE INDEX idx_subscriptions_tenant_status ON app_core.subscriptions (tenant_id, status);
CREATE INDEX idx_subscriptions_account_status ON app_core.subscriptions (account_id, status);
CREATE INDEX idx_subscription_items_subscription ON app_core.subscription_items (subscription_id);
CREATE INDEX idx_workspaces_tenant_visibility ON app_core.workspaces (tenant_id, visibility);
CREATE INDEX idx_workspace_members_workspace_status ON app_core.workspace_members (workspace_id, status);
CREATE INDEX idx_jobs_workspace_enabled ON app_core.jobs (workspace_id, enabled);
CREATE INDEX idx_job_runs_job_status ON app_core.job_runs (job_id, status);
CREATE INDEX idx_job_runs_tenant_queued_at ON app_core.job_runs (tenant_id, queued_at DESC);
CREATE INDEX idx_job_run_logs_job_run_logged_at ON app_core.job_run_logs (job_run_id, logged_at DESC);
CREATE INDEX idx_webhook_endpoints_workspace_active ON app_core.webhook_endpoints (workspace_id, active);
CREATE INDEX idx_webhook_deliveries_endpoint_status ON app_core.webhook_deliveries (webhook_endpoint_id, status);
CREATE INDEX idx_audit_entries_tenant_created_at ON app_core.audit_entries (tenant_id, created_at DESC);
CREATE INDEX idx_audit_entries_entity_lookup ON app_core.audit_entries (entity_type, entity_id, created_at DESC);

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
GRANT USAGE ON SCHEMA app_core TO app_readonly;
GRANT USAGE ON SCHEMA app_core TO app_writer;
GRANT USAGE ON SCHEMA app_core TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readonly;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_admin;

GRANT SELECT ON app_core.v_active_subscriptions TO app_readonly;
GRANT SELECT ON app_core.v_active_subscriptions TO app_writer;
GRANT SELECT ON app_core.v_active_subscriptions TO app_admin;