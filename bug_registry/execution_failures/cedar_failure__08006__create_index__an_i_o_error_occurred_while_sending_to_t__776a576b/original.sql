DROP SCHEMA IF EXISTS app_reporting CASCADE;
DROP SCHEMA IF EXISTS app_audit CASCADE;
DROP SCHEMA IF EXISTS app_core CASCADE;

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_reader_user;

CREATE ROLE app_reader_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA app_core;
CREATE SCHEMA app_audit;
CREATE SCHEMA app_reporting;

CREATE TABLE app_core.tenant (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    support_email VARCHAR(320),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    plan_name VARCHAR(60) NOT NULL DEFAULT 'standard',
    max_users INTEGER NOT NULL DEFAULT 25,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.account_user (
    account_user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    external_ref VARCHAR(120),
    email VARCHAR(320) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    given_name VARCHAR(120) NOT NULL,
    family_name VARCHAR(120) NOT NULL,
    locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    is_locked BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, email),
    UNIQUE (tenant_id, external_ref)
);

CREATE TABLE app_core.user_profile (
    user_profile_id BIGSERIAL PRIMARY KEY,
    account_user_id BIGINT NOT NULL UNIQUE REFERENCES app_core.account_user(account_user_id) ON DELETE CASCADE,
    job_title VARCHAR(120),
    department VARCHAR(120),
    phone_number VARCHAR(40),
    mobile_number VARCHAR(40),
    address_line_1 VARCHAR(180),
    address_line_2 VARCHAR(180),
    city VARCHAR(120),
    state_region VARCHAR(120),
    postal_code VARCHAR(30),
    country_code VARCHAR(3),
    avatar_url TEXT,
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    profile_completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.project (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    project_key VARCHAR(30) NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    visibility VARCHAR(20) NOT NULL DEFAULT 'private',
    lifecycle_state VARCHAR(20) NOT NULL DEFAULT 'active',
    starts_on DATE,
    due_on DATE,
    archived_at TIMESTAMP,
    created_by BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_key)
);

CREATE TABLE app_core.project_member (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.project(project_id) ON DELETE CASCADE,
    account_user_id BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id) ON DELETE CASCADE,
    membership_role VARCHAR(30) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMP NOT NULL DEFAULT NOW(),
    left_at TIMESTAMP,
    is_primary_contact BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (project_id, account_user_id)
);

CREATE TABLE app_core.task_status (
    task_status_id SMALLSERIAL PRIMARY KEY,
    status_code VARCHAR(30) NOT NULL UNIQUE,
    display_name VARCHAR(100) NOT NULL,
    sort_order INTEGER NOT NULL,
    is_terminal BOOLEAN NOT NULL DEFAULT FALSE,
    color_hex VARCHAR(7) NOT NULL DEFAULT '#888888'
);

CREATE TABLE app_core.task (
    task_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES app_core.project(project_id) ON DELETE CASCADE,
    task_number BIGINT NOT NULL,
    title VARCHAR(300) NOT NULL,
    description TEXT,
    task_status_id SMALLINT NOT NULL REFERENCES app_core.task_status(task_status_id),
    priority_level VARCHAR(20) NOT NULL DEFAULT 'medium',
    story_points NUMERIC(6,2),
    estimated_minutes INTEGER,
    spent_minutes INTEGER NOT NULL DEFAULT 0,
    reporter_user_id BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id),
    assignee_user_id BIGINT REFERENCES app_core.account_user(account_user_id),
    opened_at TIMESTAMP NOT NULL DEFAULT NOW(),
    started_at TIMESTAMP,
    completed_at TIMESTAMP,
    due_at TIMESTAMP,
    is_blocked BOOLEAN NOT NULL DEFAULT FALSE,
    blocked_reason TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, task_number)
);

CREATE TABLE app_core.task_comment (
    task_comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_core.task(task_id) ON DELETE CASCADE,
    author_user_id BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id),
    parent_comment_id BIGINT REFERENCES app_core.task_comment(task_comment_id) ON DELETE CASCADE,
    body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    edited_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.tag (
    tag_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    tag_key VARCHAR(60) NOT NULL,
    tag_name VARCHAR(120) NOT NULL,
    color_hex VARCHAR(7) NOT NULL DEFAULT '#5A67D8',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, tag_key)
);

CREATE TABLE app_core.task_tag (
    task_id BIGINT NOT NULL REFERENCES app_core.task(task_id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES app_core.tag(tag_id) ON DELETE CASCADE,
    added_by BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id),
    added_at TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY (task_id, tag_id)
);

CREATE TABLE app_core.file_attachment (
    file_attachment_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    task_id BIGINT REFERENCES app_core.task(task_id) ON DELETE CASCADE,
    uploaded_by BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id),
    storage_provider VARCHAR(40) NOT NULL DEFAULT 's3',
    storage_bucket VARCHAR(120) NOT NULL,
    storage_key TEXT NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    mime_type VARCHAR(120) NOT NULL,
    file_size_bytes BIGINT NOT NULL,
    sha256_hex CHAR(64),
    uploaded_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.api_client (
    api_client_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenant(tenant_id) ON DELETE CASCADE,
    client_identifier VARCHAR(100) NOT NULL,
    client_secret_hash VARCHAR(255) NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    redirect_uri TEXT,
    access_token_ttl_seconds INTEGER NOT NULL DEFAULT 3600,
    refresh_token_ttl_seconds INTEGER NOT NULL DEFAULT 2592000,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, client_identifier)
);

CREATE TABLE app_core.api_client_scope (
    api_client_scope_id BIGSERIAL PRIMARY KEY,
    api_client_id BIGINT NOT NULL REFERENCES app_core.api_client(api_client_id) ON DELETE CASCADE,
    scope_name VARCHAR(120) NOT NULL,
    granted_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (api_client_id, scope_name)
);

CREATE TABLE app_core.refresh_token (
    refresh_token_id BIGSERIAL PRIMARY KEY,
    api_client_id BIGINT NOT NULL REFERENCES app_core.api_client(api_client_id) ON DELETE CASCADE,
    account_user_id BIGINT NOT NULL REFERENCES app_core.account_user(account_user_id) ON DELETE CASCADE,
    token_hash VARCHAR(255) NOT NULL,
    issued_at TIMESTAMP NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMP NOT NULL,
    revoked_at TIMESTAMP,
    revoked_reason VARCHAR(200),
    ip_address_text VARCHAR(64),
    user_agent_text TEXT,
    UNIQUE (api_client_id, token_hash)
);

CREATE TABLE app_audit.audit_event (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    actor_user_id BIGINT,
    action_name VARCHAR(120) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_pk VARCHAR(120) NOT NULL,
    event_timestamp TIMESTAMP NOT NULL DEFAULT NOW(),
    source_channel VARCHAR(50) NOT NULL DEFAULT 'application',
    source_ip_text VARCHAR(64),
    request_id VARCHAR(100),
    old_values TEXT,
    new_values TEXT
);

CREATE TABLE app_audit.permission_change_log (
    permission_change_log_id BIGSERIAL PRIMARY KEY,
    changed_at TIMESTAMP NOT NULL DEFAULT NOW(),
    changed_by VARCHAR(120) NOT NULL,
    principal_name VARCHAR(120) NOT NULL,
    object_type VARCHAR(50) NOT NULL,
    object_name VARCHAR(240) NOT NULL,
    privilege_name VARCHAR(50) NOT NULL,
    change_type VARCHAR(20) NOT NULL,
    reason TEXT
);

CREATE TABLE app_audit.data_export_log (
    data_export_log_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    requested_by_user_id BIGINT,
    export_type VARCHAR(80) NOT NULL,
    export_filter_text TEXT,
    rows_exported BIGINT NOT NULL DEFAULT 0,
    started_at TIMESTAMP NOT NULL DEFAULT NOW(),
    finished_at TIMESTAMP,
    result_location TEXT,
    result_checksum CHAR(64),
    status_text VARCHAR(30) NOT NULL DEFAULT 'queued'
);

CREATE TABLE app_reporting.daily_task_summary (
    daily_task_summary_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    summary_date DATE NOT NULL,
    total_tasks INTEGER NOT NULL DEFAULT 0,
    opened_tasks INTEGER NOT NULL DEFAULT 0,
    in_progress_tasks INTEGER NOT NULL DEFAULT 0,
    completed_tasks INTEGER NOT NULL DEFAULT 0,
    blocked_tasks INTEGER NOT NULL DEFAULT 0,
    total_estimated_minutes INTEGER NOT NULL DEFAULT 0,
    total_spent_minutes INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_id, summary_date)
);

CREATE TABLE app_reporting.tenant_activity_snapshot (
    tenant_activity_snapshot_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    snapshot_date DATE NOT NULL,
    active_user_count INTEGER NOT NULL DEFAULT 0,
    login_count INTEGER NOT NULL DEFAULT 0,
    projects_created_count INTEGER NOT NULL DEFAULT 0,
    tasks_created_count INTEGER NOT NULL DEFAULT 0,
    comments_created_count INTEGER NOT NULL DEFAULT 0,
    files_uploaded_count INTEGER NOT NULL DEFAULT 0,
    api_calls_count BIGINT NOT NULL DEFAULT 0,
    storage_bytes_used BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, snapshot_date)
);

CREATE INDEX idx_account_user_tenant_enabled ON app_core.account_user (tenant_id, is_enabled);
CREATE INDEX idx_project_tenant_state ON app_core.project (tenant_id, lifecycle_state);
CREATE INDEX idx_project_member_user_role ON app_core.project_member (account_user_id, membership_role);
CREATE INDEX idx_task_project_status ON app_core.task (project_id, task_status_id);
CREATE INDEX idx_task_assignee_due_at ON app_core.task (assignee_user_id, due_at);
CREATE INDEX idx_task_tenant_created_at ON app_core.task (tenant_id, created_at);
CREATE INDEX idx_task_comment_task_created_at ON app_core.task_comment (task_id, created_at);
CREATE INDEX idx_tag_tenant_active ON app_core.tag (tenant_id, is_active);
CREATE INDEX idx_file_attachment_tenant_uploaded_at ON app_core.file_attachment (tenant_id, uploaded_at);
CREATE INDEX idx_refresh_token_user_expires ON app_core.refresh_token (account_user_id, expires_at);
CREATE INDEX idx_audit_event_tenant_timestamp ON app_audit.audit_event (tenant_id, event_timestamp);
CREATE INDEX idx_audit_event_entity_lookup ON app_audit.audit_event (entity_name, entity_pk);
CREATE INDEX idx_data_export_tenant_started_at ON app_audit.data_export_log (tenant_id, started_at);
CREATE INDEX idx_daily_task_summary_date ON app_reporting.daily_task_summary (summary_date);
CREATE INDEX idx_tenant_activity_snapshot_date ON app_reporting.tenant_activity_snapshot (snapshot_date);

INSERT INTO app_core.task_status (status_code, display_name, sort_order, is_terminal, color_hex) VALUES
('todo', 'To Do', 10, FALSE, '#6B7280'),
('in_progress', 'In Progress', 20, FALSE, '#2563EB'),
('in_review', 'In Review', 30, FALSE, '#D97706'),
('done', 'Done', 40, TRUE, '#059669'),
('cancelled', 'Cancelled', 50, TRUE, '#DC2626');

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON SCHEMA app_audit FROM PUBLIC;
REVOKE ALL ON SCHEMA app_reporting FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_reader_user;
GRANT USAGE ON SCHEMA app_core TO app_writer_user;
GRANT USAGE ON SCHEMA app_core TO app_admin_user;
GRANT USAGE ON SCHEMA app_audit TO app_admin_user;
GRANT USAGE ON SCHEMA app_reporting TO app_reader_user;
GRANT USAGE ON SCHEMA app_reporting TO app_writer_user;
GRANT USAGE ON SCHEMA app_reporting TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_reader_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA app_reporting TO app_reader_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_reporting TO app_writer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_reporting TO app_admin_user;

GRANT SELECT, INSERT ON app_audit.audit_event TO app_writer_user;
GRANT SELECT ON app_audit.audit_event TO app_reader_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_audit TO app_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_reader_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_reporting TO app_reader_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_reporting TO app_writer_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_reporting TO app_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_audit TO app_writer_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_audit TO app_admin_user;

GRANT app_reader_user TO app_writer_user;
GRANT app_writer_user TO app_admin_user;