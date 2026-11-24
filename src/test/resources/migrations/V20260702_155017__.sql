DROP SCHEMA IF EXISTS ops_platform CASCADE;
DROP ROLE IF EXISTS app_service_writer;
DROP ROLE IF EXISTS app_service_reader;
DROP ROLE IF EXISTS app_service_admin;

CREATE ROLE app_service_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA ops_platform;

CREATE TABLE ops_platform.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(50) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    timezone_name VARCHAR(100) NOT NULL DEFAULT 'UTC',
    primary_email VARCHAR(320) NOT NULL,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT tenants_tenant_code_format_chk CHECK (
        tenant_code = LOWER(tenant_code)
        AND tenant_code ~ '^[a-z0-9][a-z0-9_-]{2,49}$'
    ),
    CONSTRAINT tenants_display_name_chk CHECK (
        CHAR_LENGTH(BTRIM(display_name)) >= 3
        AND CHAR_LENGTH(BTRIM(display_name)) <= 200
    ),
    CONSTRAINT tenants_legal_name_chk CHECK (
        CHAR_LENGTH(BTRIM(legal_name)) >= 3
        AND CHAR_LENGTH(BTRIM(legal_name)) <= 300
    ),
    CONSTRAINT tenants_status_chk CHECK (
        status IN ('active', 'suspended', 'archived')
    ),
    CONSTRAINT tenants_primary_email_format_chk CHECK (
        primary_email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'
    )
);

CREATE TABLE ops_platform.billing_accounts (
    billing_account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    external_billing_ref VARCHAR(120) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    billing_cycle_day INTEGER NOT NULL DEFAULT 1,
    auto_pay_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    contact_email VARCHAR(320) NOT NULL,
    address_line_1 VARCHAR(200) NOT NULL,
    address_line_2 VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30),
    country_code CHAR(2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id),
    UNIQUE (external_billing_ref),
    CONSTRAINT billing_accounts_currency_chk CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT billing_accounts_billing_cycle_day_chk CHECK (billing_cycle_day BETWEEN 1 AND 28),
    CONSTRAINT billing_accounts_status_chk CHECK (status IN ('active', 'past_due', 'cancelled')),
    CONSTRAINT billing_accounts_country_code_chk CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE ops_platform.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    username VARCHAR(80) NOT NULL,
    email VARCHAR(320) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    phone_number VARCHAR(30),
    locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_mfa_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, username),
    UNIQUE (tenant_id, email),
    CONSTRAINT app_users_username_chk CHECK (
        username = LOWER(username)
        AND username ~ '^[a-z0-9][a-z0-9._-]{2,79}$'
    ),
    CONSTRAINT app_users_email_chk CHECK (
        email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'
    ),
    CONSTRAINT app_users_failed_login_count_chk CHECK (failed_login_count >= 0),
    CONSTRAINT app_users_full_name_chk CHECK (CHAR_LENGTH(BTRIM(full_name)) BETWEEN 3 AND 200)
);

CREATE TABLE ops_platform.teams (
    team_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    team_key VARCHAR(60) NOT NULL,
    team_name VARCHAR(200) NOT NULL,
    description TEXT,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_by_user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, team_key),
    CONSTRAINT teams_team_key_chk CHECK (
        team_key = LOWER(team_key)
        AND team_key ~ '^[a-z0-9][a-z0-9_-]{2,59}$'
    ),
    CONSTRAINT teams_team_name_chk CHECK (
        CHAR_LENGTH(BTRIM(team_name)) BETWEEN 3 AND 200
    )
);

CREATE TABLE ops_platform.team_memberships (
    team_membership_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    team_id BIGINT NOT NULL REFERENCES ops_platform.teams(team_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE CASCADE,
    role_name VARCHAR(40) NOT NULL DEFAULT 'member',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    invited_by_user_id BIGINT REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    UNIQUE (team_id, user_id),
    CONSTRAINT team_memberships_role_name_chk CHECK (
        role_name IN ('owner', 'maintainer', 'member', 'observer')
    )
);

CREATE TABLE ops_platform.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    owning_team_id BIGINT REFERENCES ops_platform.teams(team_id) ON DELETE RESTRICT,
    project_key VARCHAR(70) NOT NULL,
    project_name VARCHAR(220) NOT NULL,
    project_description TEXT,
    visibility VARCHAR(30) NOT NULL DEFAULT 'private',
    lifecycle_state VARCHAR(30) NOT NULL DEFAULT 'active',
    created_by_user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    archived_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_key),
    CONSTRAINT projects_project_key_chk CHECK (
        project_key = LOWER(project_key)
        AND project_key ~ '^[a-z0-9][a-z0-9._-]{2,69}$'
    ),
    CONSTRAINT projects_visibility_chk CHECK (
        visibility IN ('private', 'internal', 'public')
    ),
    CONSTRAINT projects_lifecycle_state_chk CHECK (
        lifecycle_state IN ('active', 'read_only', 'archived')
    ),
    CONSTRAINT projects_archive_consistency_chk CHECK (
        (lifecycle_state = 'archived' AND archived_at IS NOT NULL)
        OR (lifecycle_state <> 'archived')
    )
);

CREATE TABLE ops_platform.project_memberships (
    project_membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES ops_platform.projects(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE CASCADE,
    access_level VARCHAR(40) NOT NULL DEFAULT 'contributor',
    granted_by_user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    UNIQUE (project_id, user_id),
    CONSTRAINT project_memberships_access_level_chk CHECK (
        access_level IN ('owner', 'maintainer', 'contributor', 'viewer', 'auditor')
    ),
    CONSTRAINT project_memberships_expiry_chk CHECK (
        expires_at IS NULL OR expires_at > granted_at
    )
);

CREATE TABLE ops_platform.environments (
    environment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES ops_platform.projects(project_id) ON DELETE CASCADE,
    environment_key VARCHAR(50) NOT NULL,
    environment_name VARCHAR(120) NOT NULL,
    tier VARCHAR(30) NOT NULL,
    is_protected BOOLEAN NOT NULL DEFAULT FALSE,
    deployment_window VARCHAR(100),
    secrets_rotation_days INTEGER NOT NULL DEFAULT 90,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, environment_key),
    CONSTRAINT environments_environment_key_chk CHECK (
        environment_key = LOWER(environment_key)
        AND environment_key ~ '^[a-z0-9][a-z0-9_-]{1,49}$'
    ),
    CONSTRAINT environments_tier_chk CHECK (
        tier IN ('development', 'test', 'staging', 'production')
    ),
    CONSTRAINT environments_secrets_rotation_days_chk CHECK (
        secrets_rotation_days BETWEEN 1 AND 3650
    )
);

CREATE TABLE ops_platform.api_keys (
    api_key_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES ops_platform.app_users(user_id) ON DELETE CASCADE,
    project_id BIGINT REFERENCES ops_platform.projects(project_id) ON DELETE CASCADE,
    key_identifier VARCHAR(80) NOT NULL,
    key_hash VARCHAR(255) NOT NULL,
    key_scope VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    expires_at TIMESTAMPTZ,
    last_used_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    revoked_at TIMESTAMPTZ,
    UNIQUE (tenant_id, key_identifier),
    CONSTRAINT api_keys_scope_chk CHECK (
        key_scope IN ('tenant', 'project', 'deployment', 'read_only')
    ),
    CONSTRAINT api_keys_status_chk CHECK (
        status IN ('active', 'revoked', 'expired')
    ),
    CONSTRAINT api_keys_target_chk CHECK (
        (key_scope = 'tenant' AND project_id IS NULL)
        OR (key_scope IN ('project', 'deployment', 'read_only'))
    )
);

CREATE TABLE ops_platform.deployments (
    deployment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES ops_platform.projects(project_id) ON DELETE CASCADE,
    environment_id BIGINT NOT NULL REFERENCES ops_platform.environments(environment_id) ON DELETE CASCADE,
    requested_by_user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    release_version VARCHAR(120) NOT NULL,
    commit_sha VARCHAR(64) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'queued',
    strategy VARCHAR(30) NOT NULL DEFAULT 'rolling',
    scheduled_for TIMESTAMPTZ,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    rollback_of_deployment_id BIGINT REFERENCES ops_platform.deployments(deployment_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (environment_id, release_version),
    CONSTRAINT deployments_status_chk CHECK (
        status IN ('queued', 'running', 'succeeded', 'failed', 'cancelled')
    ),
    CONSTRAINT deployments_strategy_chk CHECK (
        strategy IN ('rolling', 'blue_green', 'canary', 'recreate')
    ),
    CONSTRAINT deployments_commit_sha_chk CHECK (
        commit_sha ~ '^[0-9a-f]{7,64}$'
    ),
    CONSTRAINT deployments_time_consistency_chk CHECK (
        (started_at IS NULL OR started_at >= created_at)
        AND (completed_at IS NULL OR started_at IS NOT NULL)
        AND (completed_at IS NULL OR completed_at >= started_at)
    ),
    CONSTRAINT deployments_schedule_consistency_chk CHECK (
        (scheduled_for IS NULL AND status IN ('queued', 'cancelled'))
        OR (scheduled_for IS NOT NULL AND status IN ('queued', 'running', 'succeeded', 'failed', 'cancelled'))
    )
);

CREATE TABLE ops_platform.deployment_steps (
    deployment_step_id BIGSERIAL PRIMARY KEY,
    deployment_id BIGINT NOT NULL REFERENCES ops_platform.deployments(deployment_id) ON DELETE CASCADE,
    step_order INTEGER NOT NULL,
    step_name VARCHAR(160) NOT NULL,
    executor_type VARCHAR(40) NOT NULL DEFAULT 'system',
    status VARCHAR(30) NOT NULL DEFAULT 'pending',
    output_log TEXT,
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (deployment_id, step_order),
    CONSTRAINT deployment_steps_step_order_chk CHECK (step_order >= 1),
    CONSTRAINT deployment_steps_executor_type_chk CHECK (
        executor_type IN ('system', 'human_approval', 'automation')
    ),
    CONSTRAINT deployment_steps_status_chk CHECK (
        status IN ('pending', 'running', 'succeeded', 'failed', 'skipped', 'cancelled')
    ),
    CONSTRAINT deployment_steps_time_consistency_chk CHECK (
        (finished_at IS NULL OR started_at IS NOT NULL)
        AND (finished_at IS NULL OR finished_at >= started_at)
    )
);

CREATE TABLE ops_platform.feature_flags (
    feature_flag_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES ops_platform.projects(project_id) ON DELETE CASCADE,
    environment_id BIGINT REFERENCES ops_platform.environments(environment_id) ON DELETE CASCADE,
    flag_key VARCHAR(100) NOT NULL,
    flag_name VARCHAR(220) NOT NULL,
    is_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    rollout_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    targeting_rules JSON NOT NULL DEFAULT '[]'::json,
    created_by_user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, environment_id, flag_key),
    CONSTRAINT feature_flags_flag_key_chk CHECK (
        flag_key = LOWER(flag_key)
        AND flag_key ~ '^[a-z0-9][a-z0-9._-]{2,99}$'
    ),
    CONSTRAINT feature_flags_rollout_percentage_chk CHECK (
        rollout_percentage >= 0.00 AND rollout_percentage <= 100.00
    ),
    CONSTRAINT feature_flags_flag_name_chk CHECK (
        CHAR_LENGTH(BTRIM(flag_name)) BETWEEN 3 AND 220
    )
);

CREATE TABLE ops_platform.notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE CASCADE,
    notification_type VARCHAR(60) NOT NULL,
    channel VARCHAR(30) NOT NULL,
    subject VARCHAR(250) NOT NULL,
    body TEXT NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'queued',
    priority INTEGER NOT NULL DEFAULT 5,
    scheduled_for TIMESTAMPTZ,
    sent_at TIMESTAMPTZ,
    read_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT notifications_notification_type_chk CHECK (
        notification_type IN ('deployment', 'billing', 'security', 'system', 'team_invite')
    ),
    CONSTRAINT notifications_channel_chk CHECK (
        channel IN ('email', 'sms', 'in_app', 'webhook')
    ),
    CONSTRAINT notifications_status_chk CHECK (
        status IN ('queued', 'sent', 'failed', 'read', 'cancelled')
    ),
    CONSTRAINT notifications_priority_chk CHECK (priority BETWEEN 1 AND 10),
    CONSTRAINT notifications_timeline_chk CHECK (
        (sent_at IS NULL OR sent_at >= created_at)
        AND (read_at IS NULL OR sent_at IS NOT NULL)
        AND (read_at IS NULL OR read_at >= sent_at)
    )
);

CREATE TABLE ops_platform.notification_deliveries (
    notification_delivery_id BIGSERIAL PRIMARY KEY,
    notification_id BIGINT NOT NULL REFERENCES ops_platform.notifications(notification_id) ON DELETE CASCADE,
    delivery_attempt INTEGER NOT NULL DEFAULT 1,
    provider_name VARCHAR(120) NOT NULL,
    provider_reference VARCHAR(160),
    status VARCHAR(30) NOT NULL,
    response_code VARCHAR(30),
    response_payload TEXT,
    attempted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (notification_id, delivery_attempt),
    CONSTRAINT notification_deliveries_delivery_attempt_chk CHECK (delivery_attempt >= 1),
    CONSTRAINT notification_deliveries_status_chk CHECK (
        status IN ('accepted', 'delivered', 'bounced', 'failed', 'throttled')
    )
);

CREATE TABLE ops_platform.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    billing_account_id BIGINT NOT NULL REFERENCES ops_platform.billing_accounts(billing_account_id) ON DELETE CASCADE,
    invoice_number VARCHAR(60) NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    issued_on DATE NOT NULL,
    due_on DATE NOT NULL,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    status VARCHAR(30) NOT NULL DEFAULT 'draft',
    paid_on DATE,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (invoice_number),
    CONSTRAINT invoices_period_chk CHECK (period_end >= period_start),
    CONSTRAINT invoices_due_chk CHECK (due_on >= issued_on),
    CONSTRAINT invoices_amounts_chk CHECK (
        subtotal_amount >= 0.00
        AND tax_amount >= 0.00
        AND total_amount >= 0.00
        AND total_amount = ROUND(subtotal_amount + tax_amount, 2)
    ),
    CONSTRAINT invoices_status_chk CHECK (
        status IN ('draft', 'issued', 'paid', 'void', 'overdue')
    )
);

CREATE TABLE ops_platform.invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES ops_platform.invoices(invoice_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    item_type VARCHAR(40) NOT NULL,
    description TEXT NOT NULL,
    quantity NUMERIC(12,2) NOT NULL DEFAULT 1.00,
    unit_price NUMERIC(14,4) NOT NULL DEFAULT 0.0000,
    line_subtotal NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(6,4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_line_number_chk CHECK (line_number >= 1),
    CONSTRAINT invoice_items_item_type_chk CHECK (
        item_type IN ('subscription', 'usage', 'credit', 'discount', 'one_time')
    ),
    CONSTRAINT invoice_items_quantity_chk CHECK (quantity > 0.00),
    CONSTRAINT invoice_items_unit_price_chk CHECK (unit_price >= 0.0000),
    CONSTRAINT invoice_items_totals_chk CHECK (
        line_subtotal = ROUND(quantity * unit_price, 2)
        AND tax_rate >= 0.0000
        AND tax_rate <= 1.0000
        AND tax_amount = ROUND(line_subtotal * tax_rate, 2)
        AND line_total = ROUND(line_subtotal + tax_amount, 2)
    )
);

CREATE TABLE ops_platform.user_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES ops_platform.app_users(user_id) ON DELETE CASCADE,
    session_token_hash VARCHAR(255) NOT NULL,
    ip_address_text VARCHAR(64),
    user_agent TEXT,
    is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_seen_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    UNIQUE (session_token_hash),
    CONSTRAINT user_sessions_expiry_chk CHECK (expires_at > created_at),
    CONSTRAINT user_sessions_revoked_consistency_chk CHECK (
        (is_revoked = FALSE AND revoked_at IS NULL)
        OR (is_revoked = TRUE AND revoked_at IS NOT NULL)
    ),
    CONSTRAINT user_sessions_last_seen_chk CHECK (
        last_seen_at >= created_at
    )
);

CREATE TABLE ops_platform.audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES ops_platform.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    target_user_id BIGINT REFERENCES ops_platform.app_users(user_id) ON DELETE RESTRICT,
    project_id BIGINT REFERENCES ops_platform.projects(project_id) ON DELETE CASCADE,
    event_category VARCHAR(60) NOT NULL,
    event_action VARCHAR(100) NOT NULL,
    event_result VARCHAR(30) NOT NULL,
    request_id VARCHAR(120),
    source_service VARCHAR(80) NOT NULL,
    source_ip_text VARCHAR(64),
    details JSON NOT NULL DEFAULT '{}'::json,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT audit_logs_event_category_chk CHECK (
        event_category IN ('authentication', 'authorization', 'deployment', 'billing', 'configuration', 'data_access')
    ),
    CONSTRAINT audit_logs_event_result_chk CHECK (
        event_result IN ('success', 'failure', 'denied', 'error')
    ),
    CONSTRAINT audit_logs_event_action_chk CHECK (
        CHAR_LENGTH(BTRIM(event_action)) BETWEEN 2 AND 100
    )
);

CREATE INDEX idx_tenants_status_created_at
    ON ops_platform.tenants (status, created_at);

CREATE INDEX idx_app_users_tenant_active
    ON ops_platform.app_users (tenant_id, is_active, created_at);

CREATE INDEX idx_team_memberships_user_id
    ON ops_platform.team_memberships (user_id);

CREATE INDEX idx_projects_tenant_lifecycle
    ON ops_platform.projects (tenant_id, lifecycle_state, created_at);

CREATE INDEX idx_project_memberships_user_access
    ON ops_platform.project_memberships (user_id, access_level);

CREATE INDEX idx_environments_project_tier
    ON ops_platform.environments (project_id, tier);

CREATE INDEX idx_api_keys_tenant_status_expires
    ON ops_platform.api_keys (tenant_id, status, expires_at);

CREATE INDEX idx_deployments_project_environment_status
    ON ops_platform.deployments (project_id, environment_id, status, created_at);

CREATE INDEX idx_deployment_steps_deployment_status
    ON ops_platform.deployment_steps (deployment_id, status, step_order);

CREATE INDEX idx_feature_flags_project_enabled
    ON ops_platform.feature_flags (project_id, is_enabled);

CREATE INDEX idx_notifications_user_status
    ON ops_platform.notifications (user_id, status, created_at);

CREATE INDEX idx_notification_deliveries_notification_status
    ON ops_platform.notification_deliveries (notification_id, status, attempted_at);

CREATE INDEX idx_invoices_billing_status_due
    ON ops_platform.invoices (billing_account_id, status, due_on);

CREATE INDEX idx_invoice_items_invoice_line
    ON ops_platform.invoice_items (invoice_id, line_number);

CREATE INDEX idx_user_sessions_user_revoked_expiry
    ON ops_platform.user_sessions (user_id, is_revoked, expires_at);

CREATE INDEX idx_audit_logs_tenant_occurred_category
    ON ops_platform.audit_logs (tenant_id, occurred_at, event_category);

REVOKE ALL ON SCHEMA ops_platform FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA ops_platform FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA ops_platform FROM PUBLIC;

GRANT USAGE ON SCHEMA ops_platform TO app_service_admin;
GRANT USAGE ON SCHEMA ops_platform TO app_service_writer;
GRANT USAGE ON SCHEMA ops_platform TO app_service_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA ops_platform TO app_service_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA ops_platform TO app_service_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    ops_platform.app_users,
    ops_platform.teams,
    ops_platform.team_memberships,
    ops_platform.projects,
    ops_platform.project_memberships,
    ops_platform.environments,
    ops_platform.api_keys,
    ops_platform.deployments,
    ops_platform.deployment_steps,
    ops_platform.feature_flags,
    ops_platform.notifications,
    ops_platform.notification_deliveries,
    ops_platform.user_sessions,
    ops_platform.audit_logs
TO app_service_writer;

GRANT SELECT, INSERT, UPDATE ON TABLE
    ops_platform.billing_accounts,
    ops_platform.invoices,
    ops_platform.invoice_items
TO app_service_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA ops_platform TO app_service_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA ops_platform TO app_service_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA ops_platform TO app_service_reader;

REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA ops_platform FROM app_service_reader;