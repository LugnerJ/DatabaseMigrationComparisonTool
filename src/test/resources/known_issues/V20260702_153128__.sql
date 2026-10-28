DROP SCHEMA IF EXISTS app_reporting CASCADE;
DROP SCHEMA IF EXISTS app_audit CASCADE;
DROP SCHEMA IF EXISTS app_core CASCADE;
DROP SCHEMA IF EXISTS reporting CASCADE;
DROP SCHEMA IF EXISTS platform CASCADE;
DROP SCHEMA IF EXISTS commerce CASCADE;

DROP ROLE IF EXISTS svc_reporting;
DROP ROLE IF EXISTS svc_ingest;
DROP ROLE IF EXISTS svc_backend;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reader NOLOGIN;

CREATE ROLE svc_backend LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE svc_ingest LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE svc_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin TO svc_backend;
GRANT app_writer TO svc_backend;
GRANT app_writer TO svc_ingest;
GRANT app_reader TO svc_reporting;

CREATE SCHEMA platform;
CREATE SCHEMA reporting;

CREATE TABLE platform.tenants (
    tenant_id bigserial PRIMARY KEY,
    tenant_key varchar(80) NOT NULL UNIQUE,
    tenant_name varchar(200) NOT NULL,
    lifecycle_state varchar(32) NOT NULL DEFAULT 'active',
    billing_email varchar(240) NOT NULL,
    metadata json,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    created_by varchar(120) NOT NULL DEFAULT current_user
);

CREATE TABLE platform.app_users (
    user_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES platform.tenants(tenant_id) ON DELETE CASCADE,
    email varchar(240) NOT NULL,
    given_name varchar(120) NOT NULL,
    family_name varchar(120) NOT NULL,
    display_name varchar(250) NOT NULL,
    locale varchar(16) NOT NULL DEFAULT 'en_US',
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    last_seen_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, email)
);

CREATE TABLE platform.user_credentials (
    credential_id bigserial PRIMARY KEY,
    user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE CASCADE,
    auth_provider varchar(40) NOT NULL,
    provider_subject varchar(180) NOT NULL,
    password_hash varchar(200),
    password_salt varchar(120),
    mfa_enabled boolean NOT NULL DEFAULT false,
    mfa_secret varchar(180),
    expires_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (auth_provider, provider_subject),
    UNIQUE (user_id, auth_provider)
);

CREATE TABLE platform.teams (
    team_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES platform.tenants(tenant_id) ON DELETE CASCADE,
    team_code varchar(80) NOT NULL,
    team_name varchar(200) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    description text,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, team_code)
);

CREATE TABLE platform.team_memberships (
    team_membership_id bigserial PRIMARY KEY,
    team_id bigint NOT NULL REFERENCES platform.teams(team_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE CASCADE,
    role_name varchar(60) NOT NULL DEFAULT 'member',
    joined_at timestamp without time zone NOT NULL DEFAULT now(),
    removed_at timestamp without time zone,
    UNIQUE (team_id, user_id)
);

CREATE TABLE platform.projects (
    project_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES platform.tenants(tenant_id) ON DELETE CASCADE,
    owner_user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    project_code varchar(80) NOT NULL,
    project_name varchar(240) NOT NULL,
    status varchar(40) NOT NULL DEFAULT 'planned',
    budget_amount numeric(14,2) NOT NULL DEFAULT 0,
    starts_on date,
    ends_on date,
    external_ref varchar(220) NOT NULL DEFAULT (
        'prj_' ||
        to_char(clock_timestamp(), 'YYYYMMDDHH24MISSMS') ||
        '_' ||
        substr(md5(random()::text || clock_timestamp()::text || pg_backend_pid()::text), 1, 16)
    ),
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, project_code),
    UNIQUE (external_ref)
);

CREATE TABLE platform.project_memberships (
    project_membership_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES platform.projects(project_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE CASCADE,
    permission_level varchar(40) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamp without time zone NOT NULL DEFAULT now(),
    left_at timestamp without time zone,
    UNIQUE (project_id, user_id)
);

CREATE TABLE platform.tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES platform.projects(project_id) ON DELETE CASCADE,
    creator_user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    assignee_user_id bigint REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    parent_task_id bigint REFERENCES platform.tasks(task_id) ON DELETE CASCADE,
    task_number bigint NOT NULL,
    title varchar(280) NOT NULL,
    details text,
    priority smallint NOT NULL DEFAULT 3,
    status varchar(40) NOT NULL DEFAULT 'open',
    estimate_hours numeric(8,2) NOT NULL DEFAULT 0,
    spent_hours numeric(8,2) NOT NULL DEFAULT 0,
    due_at timestamp without time zone,
    closed_at timestamp without time zone,
    sort_key varchar(64) NOT NULL DEFAULT (
        lpad((floor(random() * 1000000000))::bigint::text, 10, '0') ||
        '_' ||
        to_char(clock_timestamp(), 'YYYYMMDDHH24MISSMS') ||
        '_' ||
        substr(md5(random()::text || clock_timestamp()::text), 1, 8)
    ),
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (project_id, task_number)
);

CREATE TABLE platform.task_comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES platform.tasks(task_id) ON DELETE CASCADE,
    author_user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    body text NOT NULL,
    visibility varchar(20) NOT NULL DEFAULT 'team',
    edited_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE platform.task_labels (
    label_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES platform.tenants(tenant_id) ON DELETE CASCADE,
    label_key varchar(60) NOT NULL,
    label_name varchar(120) NOT NULL,
    color_hex varchar(7) NOT NULL DEFAULT '#808080',
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (tenant_id, label_key)
);

CREATE TABLE platform.task_label_links (
    task_id bigint NOT NULL REFERENCES platform.tasks(task_id) ON DELETE CASCADE,
    label_id bigint NOT NULL REFERENCES platform.task_labels(label_id) ON DELETE CASCADE,
    linked_at timestamp without time zone NOT NULL DEFAULT now(),
    PRIMARY KEY (task_id, label_id)
);

CREATE TABLE platform.time_entries (
    time_entry_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES platform.tasks(task_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    started_at timestamp without time zone NOT NULL,
    ended_at timestamp without time zone NOT NULL,
    hours_logged numeric(8,2) NOT NULL,
    entry_note text,
    source_system varchar(60) NOT NULL DEFAULT 'manual',
    created_at timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE platform.attachments (
    attachment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES platform.tasks(task_id) ON DELETE CASCADE,
    uploaded_by_user_id bigint NOT NULL REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    storage_provider varchar(40) NOT NULL DEFAULT 's3',
    storage_bucket varchar(160) NOT NULL,
    storage_key varchar(400) NOT NULL,
    file_name varchar(260) NOT NULL,
    content_type varchar(120) NOT NULL,
    file_size_bytes bigint NOT NULL,
    checksum_sha256 varchar(128) NOT NULL,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (storage_provider, storage_bucket, storage_key)
);

CREATE TABLE platform.api_clients (
    client_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES platform.tenants(tenant_id) ON DELETE CASCADE,
    client_name varchar(200) NOT NULL,
    client_public_id varchar(140) NOT NULL DEFAULT (
        'cid_' ||
        to_char(clock_timestamp(), 'YYYYMMDDHH24MISSMS') ||
        '_' ||
        substr(md5(random()::text || clock_timestamp()::text || current_user), 1, 20)
    ),
    is_enabled boolean NOT NULL DEFAULT true,
    allowed_scopes text NOT NULL,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (client_public_id)
);

CREATE TABLE platform.api_tokens (
    token_id bigserial PRIMARY KEY,
    client_id bigint NOT NULL REFERENCES platform.api_clients(client_id) ON DELETE CASCADE,
    issued_to_user_id bigint REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    token_hash varchar(200) NOT NULL,
    token_prefix varchar(20) NOT NULL,
    scopes text NOT NULL,
    expires_at timestamp without time zone NOT NULL,
    revoked_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    UNIQUE (token_hash)
);

CREATE TABLE platform.audit_log (
    audit_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES platform.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id bigint REFERENCES platform.app_users(user_id) ON DELETE RESTRICT,
    entity_type varchar(80) NOT NULL,
    entity_id varchar(120) NOT NULL,
    action_name varchar(80) NOT NULL,
    previous_state json,
    current_state json,
    origin varchar(80) NOT NULL DEFAULT 'application',
    request_id varchar(120) NOT NULL DEFAULT (
        'req_' ||
        to_char(clock_timestamp(), 'YYYYMMDDHH24MISSMS') ||
        '_' ||
        substr(md5(random()::text || clock_timestamp()::text || pg_backend_pid()::text), 1, 24)
    ),
    created_at timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE reporting.daily_task_metrics (
    metric_day date NOT NULL,
    tenant_id bigint NOT NULL REFERENCES platform.tenants(tenant_id) ON DELETE CASCADE,
    project_id bigint NOT NULL REFERENCES platform.projects(project_id) ON DELETE CASCADE,
    open_task_count integer NOT NULL DEFAULT 0,
    closed_task_count integer NOT NULL DEFAULT 0,
    new_comment_count integer NOT NULL DEFAULT 0,
    tracked_hours numeric(12,2) NOT NULL DEFAULT 0,
    imported_at timestamp without time zone NOT NULL DEFAULT now(),
    source_fingerprint varchar(128) NOT NULL DEFAULT (
        substr(md5(random()::text || clock_timestamp()::text || current_user || coalesce(current_setting('application_name', true), 'app')), 1, 32)
    ),
    PRIMARY KEY (metric_day, tenant_id, project_id)
);

CREATE VIEW reporting.v_project_task_status AS
SELECT
    p.tenant_id,
    p.project_id,
    p.project_code,
    p.project_name,
    t.status AS task_status,
    count(*)::bigint AS task_count,
    sum(coalesce(t.estimate_hours, 0))::numeric(18,2) AS total_estimate_hours,
    sum(coalesce(t.spent_hours, 0))::numeric(18,2) AS total_spent_hours,
    min(t.created_at) AS first_task_created_at,
    max(t.updated_at) AS last_task_updated_at
FROM platform.projects p
JOIN platform.tasks t
    ON t.project_id = p.project_id
GROUP BY
    p.tenant_id,
    p.project_id,
    p.project_code,
    p.project_name,
    t.status;

CREATE INDEX idx_app_users_tenant_active ON platform.app_users (tenant_id, is_active, user_id);
CREATE INDEX idx_projects_tenant_status ON platform.projects (tenant_id, status, project_id);
CREATE INDEX idx_tasks_project_status_priority ON platform.tasks (project_id, status, priority, task_id);
CREATE INDEX idx_task_comments_task_created_at ON platform.task_comments (task_id, created_at);
CREATE INDEX idx_time_entries_user_started_at ON platform.time_entries (user_id, started_at);
CREATE INDEX idx_audit_log_tenant_created_at ON platform.audit_log (tenant_id, created_at);
CREATE INDEX idx_daily_task_metrics_tenant_day ON reporting.daily_task_metrics (tenant_id, metric_day);

REVOKE ALL ON SCHEMA platform FROM PUBLIC;
REVOKE ALL ON SCHEMA reporting FROM PUBLIC;

GRANT USAGE ON SCHEMA platform TO app_reader;
GRANT USAGE ON SCHEMA platform TO app_writer;
GRANT USAGE ON SCHEMA platform TO app_admin;
GRANT USAGE ON SCHEMA reporting TO app_reader;
GRANT USAGE ON SCHEMA reporting TO app_writer;
GRANT USAGE ON SCHEMA reporting TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA platform TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA platform TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA platform TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA reporting TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO svc_reporting;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA platform TO app_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA platform TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA platform TO app_admin;