DROP SCHEMA IF EXISTS app_core CASCADE;
DROP SCHEMA IF EXISTS app_audit CASCADE;
DROP SCHEMA IF EXISTS reporting CASCADE;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_admin
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
INHERIT
NOCREATEDB
NOCREATEROLE
NOREPLICATION;

CREATE ROLE app_writer
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
INHERIT
NOCREATEDB
NOCREATEROLE
NOREPLICATION;

CREATE ROLE app_reader
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
INHERIT
NOCREATEDB
NOCREATEROLE
NOREPLICATION;

CREATE SCHEMA app_core;

CREATE TABLE app_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_key VARCHAR(64) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'active',
    timezone_name VARCHAR(64) NOT NULL DEFAULT 'UTC',
    locale_code VARCHAR(16) NOT NULL DEFAULT 'en_US',
    metadata_text TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    archived_at TIMESTAMPTZ
);

CREATE TABLE app_core.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    email VARCHAR(320) NOT NULL,
    email_normalized VARCHAR(320) NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    preferred_name VARCHAR(120),
    role_name VARCHAR(40) NOT NULL DEFAULT 'member',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMPTZ,
    profile_text TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_app_users_tenant_email_normalized UNIQUE (tenant_id, email_normalized),
    CONSTRAINT uq_app_users_tenant_full_name UNIQUE (tenant_id, full_name)
);

CREATE TABLE app_core.tenant_domains (
    domain_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    domain_name VARCHAR(255) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    verification_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    verification_token VARCHAR(128) NOT NULL DEFAULT upper(substr(md5(random()::text || clock_timestamp()::text || coalesce(current_user, 'unknown')), 1, 24)),
    verified_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_tenant_domains_domain_name UNIQUE (domain_name),
    CONSTRAINT uq_tenant_domains_tenant_primary UNIQUE (tenant_id, is_primary)
);

CREATE TABLE app_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    owner_user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    project_key VARCHAR(80) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    visibility VARCHAR(24) NOT NULL DEFAULT 'private',
    lifecycle_state VARCHAR(24) NOT NULL DEFAULT 'active',
    starts_on DATE,
    ends_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_projects_tenant_project_key UNIQUE (tenant_id, project_key),
    CONSTRAINT uq_projects_tenant_project_name UNIQUE (tenant_id, project_name)
);

CREATE TABLE app_core.project_memberships (
    membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    membership_role VARCHAR(32) NOT NULL DEFAULT 'contributor',
    invitation_status VARCHAR(24) NOT NULL DEFAULT 'accepted',
    invited_by_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    invited_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    accepted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_project_memberships_project_user UNIQUE (project_id, user_id)
);

CREATE TABLE app_core.environments (
    environment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    environment_name VARCHAR(80) NOT NULL,
    environment_tier VARCHAR(24) NOT NULL DEFAULT 'development',
    region_code VARCHAR(24) NOT NULL DEFAULT 'global',
    endpoint_url VARCHAR(1000),
    is_protected BOOLEAN NOT NULL DEFAULT FALSE,
    deployment_strategy VARCHAR(40) NOT NULL DEFAULT 'rolling',
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_environments_project_name UNIQUE (project_id, environment_name)
);

CREATE TABLE app_core.api_credentials (
    credential_id BIGSERIAL PRIMARY KEY,
    environment_id BIGINT NOT NULL REFERENCES app_core.environments(environment_id) ON DELETE CASCADE,
    created_by_user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    credential_name VARCHAR(120) NOT NULL,
    key_id VARCHAR(60) NOT NULL DEFAULT upper(substr(md5(random()::text || clock_timestamp()::text || coalesce(current_setting('application_name', true), 'app')), 1, 20)),
    key_secret_hash VARCHAR(256) NOT NULL,
    key_prefix VARCHAR(20) NOT NULL DEFAULT upper(substr(md5(random()::text || txid_current()::text || clock_timestamp()::text), 1, 8)),
    last_used_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ,
    is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_api_credentials_environment_name UNIQUE (environment_id, credential_name),
    CONSTRAINT uq_api_credentials_key_id UNIQUE (key_id)
);

CREATE TABLE app_core.deployments (
    deployment_id BIGSERIAL PRIMARY KEY,
    environment_id BIGINT NOT NULL REFERENCES app_core.environments(environment_id) ON DELETE CASCADE,
    initiated_by_user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    credential_id BIGINT REFERENCES app_core.api_credentials(credential_id) ON DELETE RESTRICT,
    deployment_number BIGINT NOT NULL,
    source_revision VARCHAR(80) NOT NULL,
    deployment_status VARCHAR(24) NOT NULL DEFAULT 'queued',
    requested_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    log_excerpt TEXT NOT NULL DEFAULT '',
    checksum_text VARCHAR(128) NOT NULL DEFAULT md5(random()::text || clock_timestamp()::text || coalesce(current_user, 'unknown')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_deployments_environment_number UNIQUE (environment_id, deployment_number)
);

CREATE TABLE app_core.billing_accounts (
    billing_account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    external_reference VARCHAR(120) NOT NULL,
    account_currency CHAR(3) NOT NULL DEFAULT 'USD',
    billing_cycle VARCHAR(24) NOT NULL DEFAULT 'monthly',
    tax_identifier VARCHAR(80),
    address_line1 VARCHAR(200) NOT NULL,
    address_line2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(32),
    country_code CHAR(2) NOT NULL,
    contact_name VARCHAR(160) NOT NULL,
    contact_email VARCHAR(320) NOT NULL,
    contact_phone VARCHAR(64),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_billing_accounts_tenant UNIQUE (tenant_id),
    CONSTRAINT uq_billing_accounts_external_reference UNIQUE (external_reference)
);

CREATE TABLE app_core.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    billing_account_id BIGINT NOT NULL REFERENCES app_core.billing_accounts(billing_account_id) ON DELETE CASCADE,
    invoice_number VARCHAR(60) NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    issued_on DATE NOT NULL,
    due_on DATE NOT NULL,
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    grand_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    amount_outstanding NUMERIC(14,2) NOT NULL DEFAULT 0,
    invoice_status VARCHAR(24) NOT NULL DEFAULT 'open',
    notes TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_invoices_billing_account_number UNIQUE (billing_account_id, invoice_number)
);

CREATE TABLE app_core.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    payment_reference VARCHAR(120) NOT NULL,
    payment_provider VARCHAR(80) NOT NULL,
    payment_method VARCHAR(80) NOT NULL,
    paid_amount NUMERIC(14,2) NOT NULL,
    paid_currency CHAR(3) NOT NULL DEFAULT 'USD',
    paid_at TIMESTAMPTZ NOT NULL,
    provider_status VARCHAR(40) NOT NULL DEFAULT 'processed',
    provider_payload_text TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_payments_reference UNIQUE (payment_reference)
);

CREATE TABLE app_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    project_id BIGINT REFERENCES app_core.projects(project_id) ON DELETE RESTRICT,
    event_category VARCHAR(64) NOT NULL,
    event_action VARCHAR(64) NOT NULL,
    event_result VARCHAR(24) NOT NULL DEFAULT 'success',
    ip_address_text VARCHAR(64),
    user_agent_text TEXT,
    correlation_id VARCHAR(120) NOT NULL DEFAULT upper(substr(md5(random()::text || clock_timestamp()::text || coalesce(current_setting('application_name', true), 'app')), 1, 30)),
    event_fingerprint VARCHAR(128) NOT NULL DEFAULT md5(coalesce(current_setting('application_name', true), 'app') || ':' || txid_current()::text || ':' || clock_timestamp()::text || ':' || random()::text),
    event_payload_text TEXT NOT NULL DEFAULT '',
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE TABLE app_core.notification_templates (
    template_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    template_code VARCHAR(80) NOT NULL,
    channel VARCHAR(24) NOT NULL DEFAULT 'email',
    subject_template TEXT NOT NULL,
    body_template TEXT NOT NULL,
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_notification_templates_tenant_code_channel UNIQUE (tenant_id, template_code, channel)
);

CREATE TABLE app_core.notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    template_id BIGINT NOT NULL REFERENCES app_core.notification_templates(template_id) ON DELETE RESTRICT,
    recipient_user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    channel VARCHAR(24) NOT NULL,
    recipient_address VARCHAR(320) NOT NULL,
    notification_subject TEXT NOT NULL,
    notification_body TEXT NOT NULL,
    delivery_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    provider_message_id VARCHAR(160),
    provider_response_text TEXT NOT NULL DEFAULT '',
    scheduled_for TIMESTAMPTZ,
    sent_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now())
);

CREATE TABLE app_core.background_jobs (
    job_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    project_id BIGINT REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    queue_name VARCHAR(80) NOT NULL,
    job_type VARCHAR(120) NOT NULL,
    priority INTEGER NOT NULL DEFAULT 100,
    attempt_count INTEGER NOT NULL DEFAULT 0,
    max_attempts INTEGER NOT NULL DEFAULT 10,
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    job_status VARCHAR(24) NOT NULL DEFAULT 'queued',
    payload_text TEXT NOT NULL DEFAULT '',
    result_text TEXT NOT NULL DEFAULT '',
    deduplication_key VARCHAR(120),
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_background_jobs_deduplication UNIQUE (tenant_id, queue_name, deduplication_key)
);

CREATE TABLE app_core.feature_flags (
    feature_flag_id BIGSERIAL PRIMARY KEY,
    environment_id BIGINT NOT NULL REFERENCES app_core.environments(environment_id) ON DELETE CASCADE,
    flag_key VARCHAR(120) NOT NULL,
    flag_name VARCHAR(200) NOT NULL,
    flag_description TEXT NOT NULL DEFAULT '',
    is_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    rollout_percentage NUMERIC(5,2) NOT NULL DEFAULT 0,
    targeting_mode VARCHAR(24) NOT NULL DEFAULT 'all',
    created_by_user_id BIGINT NOT NULL REFERENCES app_core.app_users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_feature_flags_environment_key UNIQUE (environment_id, flag_key)
);

CREATE TABLE app_core.feature_flag_rules (
    feature_flag_rule_id BIGSERIAL PRIMARY KEY,
    feature_flag_id BIGINT NOT NULL REFERENCES app_core.feature_flags(feature_flag_id) ON DELETE CASCADE,
    rule_order INTEGER NOT NULL,
    attribute_name VARCHAR(120) NOT NULL,
    operator_name VARCHAR(40) NOT NULL,
    comparison_value TEXT NOT NULL,
    match_type VARCHAR(24) NOT NULL DEFAULT 'include',
    is_case_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc', now()),
    CONSTRAINT uq_feature_flag_rules_order UNIQUE (feature_flag_id, rule_order)
);

CREATE INDEX idx_app_users_tenant_id ON app_core.app_users (tenant_id);
CREATE INDEX idx_projects_tenant_id ON app_core.projects (tenant_id);
CREATE INDEX idx_projects_owner_user_id ON app_core.projects (owner_user_id);
CREATE INDEX idx_project_memberships_project_id ON app_core.project_memberships (project_id);
CREATE INDEX idx_project_memberships_user_id ON app_core.project_memberships (user_id);
CREATE INDEX idx_environments_project_id ON app_core.environments (project_id);
CREATE INDEX idx_api_credentials_environment_id ON app_core.api_credentials (environment_id);
CREATE INDEX idx_deployments_environment_id ON app_core.deployments (environment_id);
CREATE INDEX idx_invoices_billing_account_id ON app_core.invoices (billing_account_id);
CREATE INDEX idx_payments_invoice_id ON app_core.payments (invoice_id);
CREATE INDEX idx_audit_events_tenant_id_occurred_at ON app_core.audit_events (tenant_id, occurred_at);
CREATE INDEX idx_notifications_recipient_user_id ON app_core.notifications (recipient_user_id);
CREATE INDEX idx_background_jobs_tenant_queue_status ON app_core.background_jobs (tenant_id, queue_name, job_status);
CREATE INDEX idx_feature_flags_environment_id ON app_core.feature_flags (environment_id);
CREATE INDEX idx_feature_flag_rules_feature_flag_id ON app_core.feature_flag_rules (feature_flag_id);

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_admin;
GRANT USAGE ON SCHEMA app_core TO app_writer;
GRANT USAGE ON SCHEMA app_core TO app_reader;
GRANT CREATE ON SCHEMA app_core TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.tenants TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.tenant_domains TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.project_memberships TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.environments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.api_credentials TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.deployments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.billing_accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.payments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.audit_events TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.notification_templates TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.notifications TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.background_jobs TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.feature_flags TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_core.feature_flag_rules TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_reader;