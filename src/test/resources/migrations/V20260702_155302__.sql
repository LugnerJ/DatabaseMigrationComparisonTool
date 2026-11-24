DROP SCHEMA IF EXISTS enterprise CASCADE;
DROP USER IF EXISTS app_admin_u;
DROP USER IF EXISTS app_writer_u;
DROP USER IF EXISTS app_reader_u;
DROP ROLE IF EXISTS app_analytics_r;
DROP ROLE IF EXISTS app_support_r;

CREATE ROLE app_analytics_r NOLOGIN;
CREATE ROLE app_support_r NOLOGIN;

CREATE USER app_admin_u WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer_u WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader_u WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_analytics_r TO app_reader_u;
GRANT app_support_r TO app_writer_u;

CREATE SCHEMA enterprise;

REVOKE ALL ON SCHEMA enterprise FROM PUBLIC;
GRANT USAGE ON SCHEMA enterprise TO app_admin_u;
GRANT USAGE ON SCHEMA enterprise TO app_writer_u;
GRANT USAGE ON SCHEMA enterprise TO app_reader_u;
GRANT CREATE ON SCHEMA enterprise TO app_admin_u;

CREATE TABLE enterprise.tenant (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    tenant_name VARCHAR(200) NOT NULL,
    slug VARCHAR(260) NOT NULL UNIQUE,
    billing_email VARCHAR(320) NOT NULL,
    status VARCHAR(24) NOT NULL DEFAULT 'active',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE enterprise.office (
    office_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise.tenant(tenant_id) ON DELETE CASCADE,
    office_code VARCHAR(40) NOT NULL,
    office_name VARCHAR(200) NOT NULL,
    country_code CHAR(2) NOT NULL,
    city_name VARCHAR(120) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    opened_on DATE,
    closed_on DATE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, office_code)
);

CREATE TABLE enterprise.department (
    department_id BIGSERIAL PRIMARY KEY,
    office_id BIGINT NOT NULL REFERENCES enterprise.office(office_id) ON DELETE CASCADE,
    department_code VARCHAR(40) NOT NULL,
    department_name VARCHAR(200) NOT NULL,
    cost_center VARCHAR(60) NOT NULL,
    is_billable BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (office_id, department_code)
);

CREATE TABLE enterprise.app_user (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise.tenant(tenant_id) ON DELETE CASCADE,
    department_id BIGINT REFERENCES enterprise.department(department_id) ON DELETE RESTRICT,
    username VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    password_hash VARCHAR(256) NOT NULL,
    display_key VARCHAR(80) NOT NULL DEFAULT (UPPER(SUBSTRING(MD5(RANDOM()::TEXT || CLOCK_TIMESTAMP()::TEXT) FROM 1 FOR 12)) || '_' || TO_CHAR(CLOCK_TIMESTAMP(), 'YYYYMMDDHH24MISSMS')),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, username),
    UNIQUE (tenant_id, email)
);

CREATE TABLE enterprise.user_profile (
    profile_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE REFERENCES enterprise.app_user(user_id) ON DELETE CASCADE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    phone_number VARCHAR(40),
    locale_code VARCHAR(16) NOT NULL DEFAULT 'en_US',
    time_format_24h BOOLEAN NOT NULL DEFAULT TRUE,
    avatar_url TEXT,
    biography TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE enterprise.project (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise.tenant(tenant_id) ON DELETE CASCADE,
    owning_department_id BIGINT REFERENCES enterprise.department(department_id) ON DELETE RESTRICT,
    project_code VARCHAR(50) NOT NULL,
    project_name VARCHAR(220) NOT NULL,
    project_description TEXT,
    start_date DATE,
    target_end_date DATE,
    actual_end_date DATE,
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    priority_rank INTEGER NOT NULL DEFAULT 100,
    project_status VARCHAR(24) NOT NULL DEFAULT 'planned',
    created_by BIGINT NOT NULL REFERENCES enterprise.app_user(user_id) ON DELETE RESTRICT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_code)
);

CREATE TABLE enterprise.project_member (
    project_id BIGINT NOT NULL REFERENCES enterprise.project(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES enterprise.app_user(user_id) ON DELETE CASCADE,
    member_role VARCHAR(40) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMP NOT NULL DEFAULT NOW(),
    invited_by BIGINT REFERENCES enterprise.app_user(user_id) ON DELETE RESTRICT,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE enterprise.task (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES enterprise.project(project_id) ON DELETE CASCADE,
    reporter_user_id BIGINT NOT NULL REFERENCES enterprise.app_user(user_id) ON DELETE RESTRICT,
    assignee_user_id BIGINT REFERENCES enterprise.app_user(user_id) ON DELETE RESTRICT,
    task_code VARCHAR(70) NOT NULL,
    title VARCHAR(240) NOT NULL,
    details TEXT,
    severity VARCHAR(24) NOT NULL DEFAULT 'normal',
    workflow_state VARCHAR(24) NOT NULL DEFAULT 'open',
    estimate_hours NUMERIC(8,2) NOT NULL DEFAULT 0,
    spent_hours NUMERIC(8,2) NOT NULL DEFAULT 0,
    due_at TIMESTAMP,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, task_code)
);

CREATE TABLE enterprise.task_dependency (
    task_id BIGINT NOT NULL REFERENCES enterprise.task(task_id) ON DELETE CASCADE,
    depends_on_task_id BIGINT NOT NULL REFERENCES enterprise.task(task_id) ON DELETE CASCADE,
    dependency_type VARCHAR(24) NOT NULL DEFAULT 'blocks',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY (task_id, depends_on_task_id)
);

CREATE TABLE enterprise.task_comment (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES enterprise.task(task_id) ON DELETE CASCADE,
    author_user_id BIGINT NOT NULL REFERENCES enterprise.app_user(user_id) ON DELETE RESTRICT,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE enterprise.access_policy (
    policy_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise.tenant(tenant_id) ON DELETE CASCADE,
    policy_name VARCHAR(120) NOT NULL,
    role_name VARCHAR(80) NOT NULL,
    resource_name VARCHAR(120) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    effect_name VARCHAR(16) NOT NULL DEFAULT 'allow',
    condition_expression TEXT NOT NULL DEFAULT 'COALESCE(NULLIF(TRIM(current_setting(''application_name'', true)), ''''), ''unknown'') <> ''forbidden_client'' AND POSITION(''readonly'' IN LOWER(COALESCE(current_setting(''application_name'', true), ''''))) = 0',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, policy_name, role_name, resource_name, action_name)
);

CREATE TABLE enterprise.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise.tenant(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES enterprise.app_user(user_id) ON DELETE RESTRICT,
    event_type VARCHAR(120) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_key VARCHAR(120) NOT NULL,
    event_message TEXT NOT NULL,
    event_payload TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE enterprise.notification_queue (
    notification_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise.tenant(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES enterprise.app_user(user_id) ON DELETE CASCADE,
    channel_name VARCHAR(40) NOT NULL,
    subject_text VARCHAR(250) NOT NULL,
    body_text TEXT NOT NULL,
    scheduled_at TIMESTAMP NOT NULL DEFAULT NOW(),
    sent_at TIMESTAMP,
    attempts INTEGER NOT NULL DEFAULT 0,
    delivery_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    error_details TEXT
);

CREATE INDEX idx_office_tenant_id ON enterprise.office (tenant_id);
CREATE INDEX idx_department_office_id ON enterprise.department (office_id);
CREATE INDEX idx_app_user_tenant_id ON enterprise.app_user (tenant_id);
CREATE INDEX idx_project_tenant_id ON enterprise.project (tenant_id);
CREATE INDEX idx_project_created_by ON enterprise.project (created_by);
CREATE INDEX idx_task_project_id ON enterprise.task (project_id);
CREATE INDEX idx_task_assignee_user_id ON enterprise.task (assignee_user_id);
CREATE INDEX idx_task_workflow_state ON enterprise.task (workflow_state);
CREATE INDEX idx_task_comment_task_id ON enterprise.task_comment (task_id);
CREATE INDEX idx_audit_log_tenant_created_at ON enterprise.audit_log (tenant_id, created_at);
CREATE INDEX idx_notification_queue_user_status ON enterprise.notification_queue (user_id, delivery_status, scheduled_at);

INSERT INTO enterprise.tenant (
    tenant_code,
    tenant_name,
    slug,
    billing_email,
    status
) VALUES
(
    'NA_MAIN',
    'North America Main Holdings',
    LOWER(REGEXP_REPLACE('North America Main Holdings' || '_' || TO_CHAR(CLOCK_TIMESTAMP(), 'YYYY_MM_DD_HH24_MI_SS_MS'), '[^a-zA-Z0-9]+', '_', 'g')),
    'billing-na-main@example.com',
    'active'
),
(
    'EU_MAIN',
    'Europe Main Operations',
    LOWER(REGEXP_REPLACE('Europe Main Operations' || '_' || TO_CHAR(CLOCK_TIMESTAMP(), 'YYYY_MM_DD_HH24_MI_SS_MS'), '[^a-zA-Z0-9]+', '_', 'g')),
    'billing-eu-main@example.com',
    'active'
);

INSERT INTO enterprise.office (
    tenant_id,
    office_code,
    office_name,
    country_code,
    city_name,
    timezone_name,
    opened_on
)
SELECT
    t.tenant_id,
    CASE WHEN t.tenant_code = 'NA_MAIN' THEN 'NA_NYC_HQ' ELSE 'EU_BER_HQ' END,
    CASE WHEN t.tenant_code = 'NA_MAIN' THEN 'New York Headquarters' ELSE 'Berlin Headquarters' END,
    CASE WHEN t.tenant_code = 'NA_MAIN' THEN 'US' ELSE 'DE' END,
    CASE WHEN t.tenant_code = 'NA_MAIN' THEN 'New York' ELSE 'Berlin' END,
    CASE WHEN t.tenant_code = 'NA_MAIN' THEN 'America/New_York' ELSE 'Europe/Berlin' END,
    CURRENT_DATE - (CASE WHEN t.tenant_code = 'NA_MAIN' THEN 3650 ELSE 2400 END)
FROM enterprise.tenant t;

INSERT INTO enterprise.department (
    office_id,
    department_code,
    department_name,
    cost_center,
    is_billable
)
SELECT
    o.office_id,
    'ENG_' || LPAD((ROW_NUMBER() OVER (PARTITION BY o.office_id ORDER BY o.office_id))::TEXT, 3, '0'),
    'Engineering ' || o.city_name,
    'CC_' || UPPER(SUBSTRING(MD5(o.office_code || o.city_name || CLOCK_TIMESTAMP()::TEXT) FROM 1 FOR 10)),
    TRUE
FROM enterprise.office o;

INSERT INTO enterprise.app_user (
    tenant_id,
    department_id,
    username,
    email,
    password_hash,
    is_active
)
SELECT
    t.tenant_id,
    d.department_id,
    LOWER(REPLACE(t.tenant_code, '_', '')) || '_admin',
    LOWER(REPLACE(t.tenant_code, '_', '')) || '_admin@example.com',
    MD5('static_seed_' || t.tenant_code || '_' || CLOCK_TIMESTAMP()::TEXT || '_' || RANDOM()::TEXT),
    TRUE
FROM enterprise.tenant t
JOIN enterprise.office o
    ON o.tenant_id = t.tenant_id
JOIN enterprise.department d
    ON d.office_id = o.office_id;

INSERT INTO enterprise.user_profile (
    user_id,
    first_name,
    last_name,
    phone_number,
    locale_code,
    biography
)
SELECT
    u.user_id,
    'Primary',
    'Administrator',
    '+1-555-' || LPAD(((u.user_id * 97) % 10000)::TEXT, 4, '0'),
    CASE WHEN POSITION('na_' IN LOWER(u.username)) > 0 THEN 'en_US' ELSE 'de_DE' END,
    'This profile was created through a migration expression that concatenates username=' || u.username || ', email=' || u.email || ', tenant_id=' || u.tenant_id::TEXT || ', created_at=' || TO_CHAR(u.created_at, 'YYYY-MM-DD HH24:MI:SS')
FROM enterprise.app_user u;

INSERT INTO enterprise.project (
    tenant_id,
    owning_department_id,
    project_code,
    project_name,
    project_description,
    start_date,
    target_end_date,
    budget_amount,
    priority_rank,
    project_status,
    created_by
)
SELECT
    u.tenant_id,
    u.department_id,
    'PRJ_' || UPPER(SUBSTRING(MD5(u.username || '_' || u.email || '_' || CLOCK_TIMESTAMP()::TEXT) FROM 1 FOR 10)),
    'Enterprise Rollout for ' || u.username,
    'Program initialized with deterministic but long textual expression: '
        || 'tenant=' || u.tenant_id::TEXT
        || ';user=' || u.username
        || ';email=' || u.email
        || ';fingerprint=' || MD5(u.username || ':' || u.email || ':' || COALESCE(u.last_login_at::TEXT, 'never')),
    CURRENT_DATE - 30,
    CURRENT_DATE + 180,
    250000.00 + (u.user_id * 1000.00),
    10,
    'active',
    u.user_id
FROM enterprise.app_user u;

INSERT INTO enterprise.project_member (
    project_id,
    user_id,
    member_role,
    allocation_percent,
    invited_by
)
SELECT
    p.project_id,
    p.created_by,
    'owner',
    100.00,
    p.created_by
FROM enterprise.project p;

INSERT INTO enterprise.task (
    project_id,
    reporter_user_id,
    assignee_user_id,
    task_code,
    title,
    details,
    severity,
    workflow_state,
    estimate_hours,
    due_at
)
SELECT
    p.project_id,
    p.created_by,
    p.created_by,
    'TASK_' || LPAD(gs.n::TEXT, 4, '0'),
    'Bootstrap task #' || gs.n::TEXT || ' for project ' || p.project_code,
    'Autogenerated task detail with trace='
        || MD5(p.project_code || '_' || gs.n::TEXT || '_' || CLOCK_TIMESTAMP()::TEXT)
        || ';project_name=' || p.project_name
        || ';owner=' || p.created_by::TEXT,
    CASE WHEN gs.n % 3 = 0 THEN 'high' WHEN gs.n % 2 = 0 THEN 'normal' ELSE 'low' END,
    CASE WHEN gs.n = 1 THEN 'open' ELSE 'backlog' END,
    (gs.n * 2.50)::NUMERIC(8,2),
    NOW() + ((gs.n * 3) || ' days')::INTERVAL
FROM enterprise.project p
CROSS JOIN LATERAL (
    SELECT generate_series(1, 5) AS n
) gs;

INSERT INTO enterprise.task_comment (
    task_id,
    author_user_id,
    comment_body,
    is_internal
)
SELECT
    t.task_id,
    t.reporter_user_id,
    'Initial comment for task=' || t.task_code || ';state=' || t.workflow_state || ';created_at=' || TO_CHAR(t.created_at, 'YYYY-MM-DD HH24:MI:SS') || ';hash=' || MD5(t.title || COALESCE(t.details, '') || t.task_id::TEXT),
    FALSE
FROM enterprise.task t;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise TO app_admin_u;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA enterprise TO app_admin_u;

GRANT SELECT, INSERT, UPDATE ON enterprise.project TO app_writer_u;
GRANT SELECT, INSERT, UPDATE ON enterprise.task TO app_writer_u;
GRANT SELECT, INSERT ON enterprise.task_comment TO app_writer_u;
GRANT SELECT ON enterprise.tenant TO app_writer_u;
GRANT SELECT ON enterprise.office TO app_writer_u;
GRANT SELECT ON enterprise.department TO app_writer_u;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO app_writer_u;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise TO app_reader_u;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO app_reader_u;

REVOKE INSERT, UPDATE, DELETE ON enterprise.audit_log FROM app_writer_u;
REVOKE INSERT, UPDATE, DELETE ON enterprise.audit_log FROM app_reader_u;
REVOKE INSERT, UPDATE, DELETE ON enterprise.access_policy FROM app_writer_u;
REVOKE INSERT, UPDATE, DELETE ON enterprise.access_policy FROM app_reader_u;

GRANT SELECT ON enterprise.audit_log TO app_analytics_r;
GRANT SELECT ON enterprise.task TO app_analytics_r;
GRANT SELECT ON enterprise.project TO app_analytics_r;
GRANT SELECT ON enterprise.notification_queue TO app_support_r;
GRANT INSERT, UPDATE ON enterprise.notification_queue TO app_support_r;