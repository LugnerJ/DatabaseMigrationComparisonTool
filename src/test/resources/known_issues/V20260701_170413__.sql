DROP SCHEMA IF EXISTS multi_tenant CASCADE;
DROP ROLE IF EXISTS mt_admin_user;
DROP ROLE IF EXISTS mt_writer_user;
DROP ROLE IF EXISTS mt_reader_user;
DROP ROLE IF EXISTS mt_auditor_user;
DROP ROLE IF EXISTS mt_app_admin;
DROP ROLE IF EXISTS mt_app_writer;
DROP ROLE IF EXISTS mt_app_reader;
DROP ROLE IF EXISTS mt_app_auditor;

CREATE ROLE mt_app_admin NOLOGIN;
CREATE ROLE mt_app_writer NOLOGIN;
CREATE ROLE mt_app_reader NOLOGIN;
CREATE ROLE mt_app_auditor NOLOGIN;

CREATE ROLE mt_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE mt_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE mt_reader_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE mt_auditor_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT mt_app_admin TO mt_admin_user;
GRANT mt_app_writer TO mt_writer_user;
GRANT mt_app_reader TO mt_reader_user;
GRANT mt_app_auditor TO mt_auditor_user;

CREATE SCHEMA multi_tenant;

CREATE TABLE multi_tenant.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(64) NOT NULL,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(64) NOT NULL,
    default_currency CHAR(3) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_code),
    UNIQUE (billing_email)
);

CREATE TABLE multi_tenant.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    external_subject VARCHAR(255) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    given_name VARCHAR(128) NOT NULL,
    family_name VARCHAR(128) NOT NULL,
    locale VARCHAR(16) NOT NULL DEFAULT 'en-US',
    preferred_timezone VARCHAR(64) NOT NULL DEFAULT 'UTC',
    user_status VARCHAR(32) NOT NULL DEFAULT 'active',
    is_service_account BOOLEAN NOT NULL DEFAULT FALSE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, external_subject),
    UNIQUE (tenant_id, email_address),
    CONSTRAINT fk_app_users_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES multi_tenant.tenants (tenant_id)
        ON DELETE CASCADE
);

CREATE TABLE multi_tenant.teams (
    team_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    team_code VARCHAR(64) NOT NULL,
    team_name VARCHAR(255) NOT NULL,
    description TEXT,
    visibility VARCHAR(32) NOT NULL DEFAULT 'private',
    is_archived BOOLEAN NOT NULL DEFAULT FALSE,
    created_by_user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, team_code),
    CONSTRAINT fk_teams_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES multi_tenant.tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_teams_creator
        FOREIGN KEY (created_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT
);

CREATE TABLE multi_tenant.team_members (
    team_member_id BIGSERIAL PRIMARY KEY,
    team_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    member_role VARCHAR(64) NOT NULL DEFAULT 'member',
    invited_by_user_id BIGINT,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    is_primary_team BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (team_id, user_id),
    CONSTRAINT fk_team_members_team
        FOREIGN KEY (team_id)
        REFERENCES multi_tenant.teams (team_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_team_members_user
        FOREIGN KEY (user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_team_members_inviter
        FOREIGN KEY (invited_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT
);

CREATE TABLE multi_tenant.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    team_id BIGINT NOT NULL,
    project_code VARCHAR(64) NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    lifecycle_state VARCHAR(32) NOT NULL DEFAULT 'planning',
    repository_url TEXT,
    created_by_user_id BIGINT NOT NULL,
    archived_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_code),
    CONSTRAINT fk_projects_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES multi_tenant.tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_projects_team
        FOREIGN KEY (team_id)
        REFERENCES multi_tenant.teams (team_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_projects_creator
        FOREIGN KEY (created_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT
);

CREATE TABLE multi_tenant.project_members (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    access_level VARCHAR(32) NOT NULL DEFAULT 'viewer',
    added_by_user_id BIGINT NOT NULL,
    added_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    UNIQUE (project_id, user_id),
    CONSTRAINT fk_project_members_project
        FOREIGN KEY (project_id)
        REFERENCES multi_tenant.projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_project_members_user
        FOREIGN KEY (user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_project_members_added_by
        FOREIGN KEY (added_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT
);

CREATE TABLE multi_tenant.environments (
    environment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    environment_key VARCHAR(64) NOT NULL,
    environment_name VARCHAR(128) NOT NULL,
    deployment_tier VARCHAR(32) NOT NULL DEFAULT 'dev',
    region_code VARCHAR(32) NOT NULL DEFAULT 'global',
    is_protected BOOLEAN NOT NULL DEFAULT FALSE,
    requires_approval BOOLEAN NOT NULL DEFAULT FALSE,
    created_by_user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, environment_key),
    CONSTRAINT fk_environments_project
        FOREIGN KEY (project_id)
        REFERENCES multi_tenant.projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_environments_creator
        FOREIGN KEY (created_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT
);

CREATE TABLE multi_tenant.deployments (
    deployment_id BIGSERIAL PRIMARY KEY,
    environment_id BIGINT NOT NULL,
    deployed_by_user_id BIGINT NOT NULL,
    release_version VARCHAR(128) NOT NULL,
    source_commit_sha VARCHAR(64) NOT NULL,
    deployment_status VARCHAR(32) NOT NULL,
    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    finished_at TIMESTAMPTZ,
    logs_location TEXT,
    rollback_of_deployment_id BIGINT,
    CONSTRAINT fk_deployments_environment
        FOREIGN KEY (environment_id)
        REFERENCES multi_tenant.environments (environment_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_deployments_user
        FOREIGN KEY (deployed_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_deployments_rollback
        FOREIGN KEY (rollback_of_deployment_id)
        REFERENCES multi_tenant.deployments (deployment_id)
        ON DELETE RESTRICT
);

CREATE TABLE multi_tenant.api_tokens (
    api_token_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    token_name VARCHAR(255) NOT NULL,
    token_hash VARCHAR(512) NOT NULL,
    scopes TEXT NOT NULL,
    issued_to_user_id BIGINT,
    created_by_user_id BIGINT NOT NULL,
    revoked_by_user_id BIGINT,
    is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, token_name),
    UNIQUE (token_hash),
    CONSTRAINT fk_api_tokens_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES multi_tenant.tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_api_tokens_issued_to
        FOREIGN KEY (issued_to_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_api_tokens_created_by
        FOREIGN KEY (created_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_api_tokens_revoked_by
        FOREIGN KEY (revoked_by_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT
);

CREATE TABLE multi_tenant.billing_accounts (
    billing_account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    provider_name VARCHAR(64) NOT NULL,
    provider_customer_ref VARCHAR(255) NOT NULL,
    billing_contact_name VARCHAR(255) NOT NULL,
    billing_contact_email VARCHAR(320) NOT NULL,
    billing_address_line_1 VARCHAR(255) NOT NULL,
    billing_address_line_2 VARCHAR(255),
    billing_city VARCHAR(128) NOT NULL,
    billing_state VARCHAR(128),
    billing_postal_code VARCHAR(32) NOT NULL,
    billing_country_code CHAR(2) NOT NULL,
    tax_identifier VARCHAR(64),
    is_primary BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, provider_name),
    UNIQUE (provider_name, provider_customer_ref),
    CONSTRAINT fk_billing_accounts_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES multi_tenant.tenants (tenant_id)
        ON DELETE CASCADE
);

CREATE TABLE multi_tenant.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    billing_account_id BIGINT NOT NULL,
    invoice_number VARCHAR(64) NOT NULL,
    billing_period_start DATE NOT NULL,
    billing_period_end DATE NOT NULL,
    currency_code CHAR(3) NOT NULL,
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    invoice_status VARCHAR(32) NOT NULL DEFAULT 'draft',
    issued_at TIMESTAMPTZ,
    due_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    external_invoice_ref VARCHAR(255),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (billing_account_id, invoice_number),
    CONSTRAINT fk_invoices_billing_account
        FOREIGN KEY (billing_account_id)
        REFERENCES multi_tenant.billing_accounts (billing_account_id)
        ON DELETE CASCADE
);

CREATE TABLE multi_tenant.invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    item_type VARCHAR(64) NOT NULL,
    item_description TEXT NOT NULL,
    quantity NUMERIC(18, 4) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18, 6) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(18, 2) NOT NULL DEFAULT 0,
    line_tax NUMERIC(18, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    service_period_start DATE,
    service_period_end DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (invoice_id, line_number),
    CONSTRAINT fk_invoice_items_invoice
        FOREIGN KEY (invoice_id)
        REFERENCES multi_tenant.invoices (invoice_id)
        ON DELETE CASCADE
);

CREATE TABLE multi_tenant.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    payment_reference VARCHAR(128) NOT NULL,
    payment_method VARCHAR(64) NOT NULL,
    payment_processor VARCHAR(64) NOT NULL,
    payment_status VARCHAR(32) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    processor_fee NUMERIC(18, 2) NOT NULL DEFAULT 0,
    net_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    initiated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    failure_reason TEXT,
    UNIQUE (payment_reference),
    CONSTRAINT fk_payments_invoice
        FOREIGN KEY (invoice_id)
        REFERENCES multi_tenant.invoices (invoice_id)
        ON DELETE CASCADE
);

CREATE TABLE multi_tenant.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    actor_user_id BIGINT,
    entity_type VARCHAR(128) NOT NULL,
    entity_id VARCHAR(128) NOT NULL,
    action_name VARCHAR(128) NOT NULL,
    action_result VARCHAR(32) NOT NULL,
    ip_address INET,
    user_agent TEXT,
    request_id VARCHAR(128),
    correlation_id VARCHAR(128),
    event_payload JSON NOT NULL DEFAULT '{}'::JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_audit_events_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES multi_tenant.tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_audit_events_actor
        FOREIGN KEY (actor_user_id)
        REFERENCES multi_tenant.app_users (user_id)
        ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_app_users_tenant_status ON multi_tenant.app_users (tenant_id, user_status);
CREATE INDEX IF NOT EXISTS idx_teams_tenant_archived ON multi_tenant.teams (tenant_id, is_archived);
CREATE INDEX IF NOT EXISTS idx_projects_tenant_state ON multi_tenant.projects (tenant_id, lifecycle_state);
CREATE INDEX IF NOT EXISTS idx_environments_project_tier ON multi_tenant.environments (project_id, deployment_tier);
CREATE INDEX IF NOT EXISTS idx_deployments_environment_started ON multi_tenant.deployments (environment_id, started_at DESC);
CREATE INDEX IF NOT EXISTS idx_api_tokens_tenant_revoked ON multi_tenant.api_tokens (tenant_id, is_revoked);
CREATE INDEX IF NOT EXISTS idx_invoices_account_status_due ON multi_tenant.invoices (billing_account_id, invoice_status, due_at);
CREATE INDEX IF NOT EXISTS idx_payments_invoice_status ON multi_tenant.payments (invoice_id, payment_status);
CREATE INDEX IF NOT EXISTS idx_audit_events_tenant_occurred ON multi_tenant.audit_events (tenant_id, occurred_at DESC);
CREATE INDEX IF NOT EXISTS idx_audit_events_entity_action ON multi_tenant.audit_events (entity_type, entity_id, action_name);

REVOKE ALL ON SCHEMA multi_tenant FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA multi_tenant FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA multi_tenant FROM PUBLIC;

GRANT USAGE ON SCHEMA multi_tenant TO mt_app_admin;
GRANT USAGE ON SCHEMA multi_tenant TO mt_app_writer;
GRANT USAGE ON SCHEMA multi_tenant TO mt_app_reader;
GRANT USAGE ON SCHEMA multi_tenant TO mt_app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA multi_tenant TO mt_app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA multi_tenant TO mt_app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.tenants TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.app_users TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.teams TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.team_members TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.projects TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.project_members TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.environments TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.deployments TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.api_tokens TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.billing_accounts TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.invoices TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.invoice_items TO mt_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE multi_tenant.payments TO mt_app_writer;
GRANT SELECT ON TABLE multi_tenant.audit_events TO mt_app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA multi_tenant TO mt_app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA multi_tenant TO mt_app_reader;
GRANT SELECT ON TABLE multi_tenant.audit_events TO mt_app_auditor;
GRANT SELECT ON TABLE multi_tenant.invoices TO mt_app_auditor;
GRANT SELECT ON TABLE multi_tenant.payments TO mt_app_auditor;
GRANT SELECT ON TABLE multi_tenant.billing_accounts TO mt_app_auditor;