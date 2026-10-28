DROP SCHEMA IF EXISTS app_data CASCADE;
DROP TABLE IF EXISTS public.notification_queue CASCADE;
DROP TABLE IF EXISTS public.audit_logs CASCADE;
DROP TABLE IF EXISTS public.task_events CASCADE;
DROP TABLE IF EXISTS public.project_tags CASCADE;
DROP TABLE IF EXISTS public.tags CASCADE;
DROP TABLE IF EXISTS public.attachments CASCADE;
DROP TABLE IF EXISTS public.task_comments CASCADE;
DROP TABLE IF EXISTS public.task_dependencies CASCADE;
DROP TABLE IF EXISTS public.tasks CASCADE;
DROP TABLE IF EXISTS public.project_members CASCADE;
DROP TABLE IF EXISTS public.projects CASCADE;
DROP TABLE IF EXISTS public.team_members CASCADE;
DROP TABLE IF EXISTS public.teams CASCADE;
DROP TABLE IF EXISTS public.api_tokens CASCADE;
DROP TABLE IF EXISTS public.app_user_accounts CASCADE;
DROP TABLE IF EXISTS public.tenants CASCADE;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_service_user;
DROP ROLE IF EXISTS app_analytics_user;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_readwrite LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_service_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;
CREATE ROLE app_analytics_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;

GRANT app_readwrite TO app_admin;
GRANT app_readonly TO app_readwrite;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_admin;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_readwrite;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_readonly;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_service_user;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_analytics_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_admin;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readwrite;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_service_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_analytics_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_admin;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_readwrite;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_readonly;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_service_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_analytics_user;

CREATE SCHEMA IF NOT EXISTS app_data;

CREATE TABLE app_data.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    tenant_name VARCHAR(200) NOT NULL,
    tenant_status VARCHAR(30) NOT NULL DEFAULT 'active',
    billing_email VARCHAR(320) NOT NULL,
    metadata JSON NOT NULL DEFAULT json_build_object(
        'plan', 'standard',
        'region', 'global',
        'features', json_build_array('projects', 'tasks', 'audit'),
        'created_from', 'migration_seed'
    ),
    external_reference TEXT NOT NULL DEFAULT concat(
        'TEN-',
        to_char(clock_timestamp(), 'YYYYMMDDHH24MISSMS'),
        '-',
        substr(md5(random()::text || clock_timestamp()::text || pg_backend_pid()::text), 1, 12)
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted_at TIMESTAMPTZ
);

CREATE TABLE app_data.app_user_accounts (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    username VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    password_hash TEXT NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    profile JSON NOT NULL DEFAULT json_build_object(
        'timezone', 'UTC',
        'locale', 'en-US',
        'notifications', json_build_object('email', true, 'push', false)
    ),
    account_reference TEXT NOT NULL DEFAULT concat(
        'USR-',
        lpad((floor(random() * 1000000000))::bigint::text, 10, '0'),
        '-',
        substr(md5(random()::text || clock_timestamp()::text), 1, 10)
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, username),
    UNIQUE (tenant_id, email)
);

CREATE TABLE app_data.api_tokens (
    token_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE CASCADE,
    token_name VARCHAR(200) NOT NULL,
    token_hash TEXT NOT NULL UNIQUE,
    scopes TEXT[] NOT NULL DEFAULT ARRAY['read']::TEXT[],
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_data.teams (
    team_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    team_key VARCHAR(64) NOT NULL,
    team_name VARCHAR(200) NOT NULL,
    team_description TEXT,
    is_archived BOOLEAN NOT NULL DEFAULT FALSE,
    created_by BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, team_key)
);

CREATE TABLE app_data.team_members (
    team_member_id BIGSERIAL PRIMARY KEY,
    team_id BIGINT NOT NULL REFERENCES app_data.teams(team_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE CASCADE,
    role_name VARCHAR(40) NOT NULL DEFAULT 'member',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    invited_by BIGINT REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    UNIQUE (team_id, user_id)
);

CREATE TABLE app_data.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    owner_user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    project_code VARCHAR(64) NOT NULL,
    project_name VARCHAR(220) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(40) NOT NULL DEFAULT 'draft',
    priority_level INTEGER NOT NULL DEFAULT 3,
    budget_cents BIGINT NOT NULL DEFAULT 0,
    starts_on DATE,
    due_on DATE,
    settings JSON NOT NULL DEFAULT json_build_object(
        'allow_external_comments', false,
        'time_tracking', true,
        'workflows', json_build_array('backlog', 'in_progress', 'review', 'done')
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    archived_at TIMESTAMPTZ,
    UNIQUE (tenant_id, project_code)
);

CREATE TABLE app_data.project_members (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_data.projects(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE CASCADE,
    membership_role VARCHAR(40) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    added_by BIGINT REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    added_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (project_id, user_id)
);

CREATE TABLE app_data.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_data.projects(project_id) ON DELETE CASCADE,
    parent_task_id BIGINT REFERENCES app_data.tasks(task_id) ON DELETE CASCADE,
    assignee_user_id BIGINT REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    reporter_user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    task_key VARCHAR(80) NOT NULL,
    title VARCHAR(300) NOT NULL,
    description TEXT,
    task_type VARCHAR(40) NOT NULL DEFAULT 'task',
    task_status VARCHAR(40) NOT NULL DEFAULT 'open',
    severity VARCHAR(20) NOT NULL DEFAULT 'medium',
    estimate_minutes INTEGER,
    spent_minutes INTEGER NOT NULL DEFAULT 0,
    rank_value NUMERIC(20,10) NOT NULL DEFAULT 0,
    due_at TIMESTAMPTZ,
    labels TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    custom_fields JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    closed_at TIMESTAMPTZ,
    UNIQUE (project_id, task_key)
);

CREATE TABLE app_data.task_dependencies (
    dependency_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_data.tasks(task_id) ON DELETE CASCADE,
    depends_on_task_id BIGINT NOT NULL REFERENCES app_data.tasks(task_id) ON DELETE CASCADE,
    dependency_type VARCHAR(30) NOT NULL DEFAULT 'blocks',
    created_by BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (task_id, depends_on_task_id)
);

CREATE TABLE app_data.task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_data.tasks(task_id) ON DELETE CASCADE,
    author_user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    reactions JSON NOT NULL DEFAULT json_build_object(
        'like', 0,
        'celebrate', 0,
        'insightful', 0,
        'question', 0
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    edited_at TIMESTAMPTZ
);

CREATE TABLE app_data.attachments (
    attachment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_data.tasks(task_id) ON DELETE CASCADE,
    uploaded_by BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    file_name VARCHAR(512) NOT NULL,
    mime_type VARCHAR(200) NOT NULL,
    byte_size BIGINT NOT NULL,
    storage_provider VARCHAR(60) NOT NULL DEFAULT 's3',
    storage_path TEXT NOT NULL,
    checksum_sha256 CHAR(64) NOT NULL,
    extra JSON NOT NULL DEFAULT json_build_object(
        'encrypted', true,
        'retention', 'standard',
        'virus_scan', json_build_object('status', 'pending', 'engine', 'n/a')
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_data.tags (
    tag_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    tag_key VARCHAR(80) NOT NULL,
    tag_label VARCHAR(120) NOT NULL,
    color_hex CHAR(7) NOT NULL DEFAULT '#808080',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, tag_key)
);

CREATE TABLE app_data.project_tags (
    project_tag_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_data.projects(project_id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES app_data.tags(tag_id) ON DELETE CASCADE,
    added_by BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    added_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (project_id, tag_id)
);

CREATE TABLE app_data.task_events (
    event_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app_data.tasks(task_id) ON DELETE CASCADE,
    actor_user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    event_type VARCHAR(80) NOT NULL,
    old_values JSON NOT NULL DEFAULT '{}'::JSON,
    new_values JSON NOT NULL DEFAULT '{}'::JSON,
    event_metadata JSON NOT NULL DEFAULT json_build_object(
        'source', 'application',
        'ip', '0.0.0.0',
        'user_agent', 'unknown'
    ),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_data.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_data.app_user_accounts(user_id) ON DELETE RESTRICT,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT NOT NULL,
    action VARCHAR(60) NOT NULL,
    before_state JSON NOT NULL DEFAULT '{}'::JSON,
    after_state JSON NOT NULL DEFAULT '{}'::JSON,
    request_context JSON NOT NULL DEFAULT json_build_object(
        'trace_id', substr(md5(random()::text || clock_timestamp()::text), 1, 16),
        'request_origin', 'migration_seed'
    ),
    happened_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_data.notification_queue (
    notification_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_data.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_data.app_user_accounts(user_id) ON DELETE CASCADE,
    project_id BIGINT REFERENCES app_data.projects(project_id) ON DELETE CASCADE,
    task_id BIGINT REFERENCES app_data.tasks(task_id) ON DELETE CASCADE,
    channel VARCHAR(40) NOT NULL DEFAULT 'email',
    template_key VARCHAR(100) NOT NULL,
    payload JSON NOT NULL DEFAULT '{}'::JSON,
    attempts INTEGER NOT NULL DEFAULT 0,
    max_attempts INTEGER NOT NULL DEFAULT 10,
    next_attempt_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    sent_at TIMESTAMPTZ,
    failed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_app_user_accounts_tenant_active ON app_data.app_user_accounts (tenant_id, is_active, user_id);
CREATE INDEX idx_api_tokens_lookup ON app_data.api_tokens (tenant_id, user_id, revoked_at, expires_at);
CREATE INDEX idx_teams_tenant_archived ON app_data.teams (tenant_id, is_archived, team_id);
CREATE INDEX idx_projects_tenant_status_due ON app_data.projects (tenant_id, project_status, due_on);
CREATE INDEX idx_project_members_project_role ON app_data.project_members (project_id, membership_role);
CREATE INDEX idx_tasks_project_status_assignee ON app_data.tasks (project_id, task_status, assignee_user_id);
CREATE INDEX idx_tasks_due_rank ON app_data.tasks (due_at, rank_value);
CREATE INDEX idx_task_dependencies_pair ON app_data.task_dependencies (task_id, depends_on_task_id);
CREATE INDEX idx_task_comments_task_created ON app_data.task_comments (task_id, created_at DESC);
CREATE INDEX idx_attachments_task_uploaded ON app_data.attachments (task_id, uploaded_by, created_at DESC);
CREATE INDEX idx_project_tags_project_tag ON app_data.project_tags (project_id, tag_id);
CREATE INDEX idx_task_events_task_type_time ON app_data.task_events (task_id, event_type, created_at DESC);
CREATE INDEX idx_audit_logs_tenant_entity_time ON app_data.audit_logs (tenant_id, entity_type, entity_id, happened_at DESC);
CREATE INDEX idx_notification_queue_due ON app_data.notification_queue (tenant_id, next_attempt_at, attempts, max_attempts);

INSERT INTO app_data.tenants (tenant_code, tenant_name, billing_email, metadata)
VALUES (
    'acme',
    'Acme Corporation',
    'billing@acme.example',
    json_build_object(
        'plan', 'enterprise',
        'region', 'us-east-1',
        'features', json_build_array('projects', 'tasks', 'api_tokens', 'advanced_reporting'),
        'limits', json_build_object('users', 1000, 'projects', 500, 'storage_gb', 2000)
    )
);

INSERT INTO app_data.app_user_accounts (tenant_id, username, email, password_hash, display_name, profile)
SELECT
    t.tenant_id,
    'owner',
    'owner@acme.example',
    md5('owner@acme.example' || ':' || clock_timestamp()::text || ':' || random()::text),
    'Acme Owner',
    json_build_object(
        'timezone', 'UTC',
        'locale', 'en-US',
        'title', 'Platform Owner',
        'preferences', json_build_object(
            'daily_summary', true,
            'digest_frequency', 'hourly',
            'experimental_ui', false
        )
    )
FROM app_data.tenants t
WHERE t.tenant_code = 'acme';

INSERT INTO app_data.projects (tenant_id, owner_user_id, project_code, project_name, project_description, project_status, settings)
SELECT
    t.tenant_id,
    u.user_id,
    'CORE',
    'Core Platform Rollout',
    'End-to-end rollout for the next-generation platform with staged migration, security hardening, and observability upgrades.',
    'active',
    json_build_object(
        'allow_external_comments', false,
        'time_tracking', true,
        'workflows', json_build_array('backlog', 'selected', 'in_progress', 'qa', 'done'),
        'sla', json_build_object('p1_hours', 4, 'p2_hours', 12, 'p3_hours', 48)
    )
FROM app_data.tenants t
JOIN app_data.app_user_accounts u ON u.tenant_id = t.tenant_id
WHERE t.tenant_code = 'acme'
  AND u.username = 'owner';

GRANT USAGE ON SCHEMA app_data TO app_readonly;
GRANT USAGE ON SCHEMA app_data TO app_readwrite;
GRANT USAGE ON SCHEMA app_data TO app_service_user;
GRANT USAGE ON SCHEMA app_data TO app_analytics_user;
GRANT USAGE ON SCHEMA app_data TO app_admin;

GRANT SELECT ON TABLE app_data.tenants TO app_readonly;
GRANT SELECT ON TABLE app_data.app_user_accounts TO app_readonly;
GRANT SELECT ON TABLE app_data.teams TO app_readonly;
GRANT SELECT ON TABLE app_data.team_members TO app_readonly;
GRANT SELECT ON TABLE app_data.projects TO app_readonly;
GRANT SELECT ON TABLE app_data.project_members TO app_readonly;
GRANT SELECT ON TABLE app_data.tasks TO app_readonly;
GRANT SELECT ON TABLE app_data.task_dependencies TO app_readonly;
GRANT SELECT ON TABLE app_data.task_comments TO app_readonly;
GRANT SELECT ON TABLE app_data.attachments TO app_readonly;
GRANT SELECT ON TABLE app_data.tags TO app_readonly;
GRANT SELECT ON TABLE app_data.project_tags TO app_readonly;
GRANT SELECT ON TABLE app_data.task_events TO app_readonly;
GRANT SELECT ON TABLE app_data.audit_logs TO app_readonly;
GRANT SELECT ON TABLE app_data.notification_queue TO app_readonly;
GRANT SELECT ON TABLE app_data.api_tokens TO app_readonly;

GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.tenants TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.app_user_accounts TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.teams TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.team_members TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.projects TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.project_members TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.tasks TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.task_dependencies TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.task_comments TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.attachments TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.tags TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.project_tags TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.task_events TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.audit_logs TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.notification_queue TO app_readwrite;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.api_tokens TO app_readwrite;

GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.notification_queue TO app_service_user;
GRANT INSERT, SELECT, UPDATE ON TABLE app_data.audit_logs TO app_service_user;
GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE app_data.api_tokens TO app_service_user;

GRANT SELECT ON TABLE app_data.audit_logs TO app_analytics_user;
GRANT SELECT ON TABLE app_data.notification_queue TO app_analytics_user;
GRANT SELECT ON TABLE app_data.api_tokens TO app_analytics_user;
GRANT SELECT ON TABLE app_data.audit_logs TO app_admin;
GRANT SELECT ON TABLE app_data.notification_queue TO app_admin;
GRANT SELECT ON TABLE app_data.api_tokens TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_data TO app_readonly;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_data TO app_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_data TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_data TO app_analytics_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_data TO app_admin;

REVOKE INSERT, UPDATE, DELETE ON TABLE app_data.audit_logs FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON TABLE app_data.api_tokens FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON TABLE app_data.notification_queue FROM app_readonly;