DROP VIEW IF EXISTS project_progress_report;
DROP VIEW IF EXISTS organization_activity_report;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE organizations
(
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(160) NOT NULL,
    industry VARCHAR(120),
    headquarters_country CHAR(2),
    annual_budget NUMERIC(18,2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_budget_nonnegative
        CHECK (annual_budget >= 0),
    CONSTRAINT organizations_country_format
        CHECK (
            headquarters_country IS NULL
            OR headquarters_country ~ '^[A-Z]{2}$'
        )
);

CREATE TABLE app_users
(
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(120) NOT NULL,
    username VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    job_title VARCHAR(160),
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT app_users_email_format
        CHECK (
            email_address ~* '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'
        ),
    CONSTRAINT app_users_username_format
        CHECK (
            username ~ '^[A-Za-z0-9_.-]{3,120}$'
        ),
    CONSTRAINT app_users_unique_external_reference
        UNIQUE (organization_id, external_reference),
    CONSTRAINT app_users_unique_username
        UNIQUE (organization_id, username),
    CONSTRAINT app_users_unique_email
        UNIQUE (email_address)
);

CREATE TABLE projects
(
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_code VARCHAR(60) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(24) NOT NULL DEFAULT 'planned',
    priority SMALLINT NOT NULL DEFAULT 3,
    budget NUMERIC(18,2) NOT NULL DEFAULT 0,
    start_date DATE,
    target_date DATE,
    completed_at TIMESTAMPTZ,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_status_valid
        CHECK (
            status IN (
                'planned',
                'active',
                'paused',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT projects_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget >= 0),
    CONSTRAINT projects_dates_valid
        CHECK (
            target_date IS NULL
            OR start_date IS NULL
            OR target_date >= start_date
        ),
    CONSTRAINT projects_unique_code
        UNIQUE (organization_id, project_code)
);

CREATE TABLE tasks
(
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_user_id BIGINT,
    task_key VARCHAR(80) NOT NULL,
    title VARCHAR(240) NOT NULL,
    details TEXT,
    status VARCHAR(24) NOT NULL DEFAULT 'open',
    priority SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    due_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_status_valid
        CHECK (
            status IN (
                'open',
                'in_progress',
                'blocked',
                'review',
                'done',
                'cancelled'
            )
        ),
    CONSTRAINT tasks_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_valid
        CHECK (
            estimated_hours IS NULL
            OR estimated_hours >= 0
        ),
    CONSTRAINT tasks_actual_hours_valid
        CHECK (
            actual_hours IS NULL
            OR actual_hours >= 0
        ),
    CONSTRAINT tasks_unique_key
        UNIQUE (project_id, task_key)
);

CREATE TABLE task_assignments
(
    task_assignment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    assignment_role VARCHAR(80) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    released_at TIMESTAMPTZ,
    CONSTRAINT task_assignments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT task_assignments_user_fk
        FOREIGN KEY (user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT task_assignments_allocation_valid
        CHECK (
            allocation_percent > 0
            AND allocation_percent <= 100
        ),
    CONSTRAINT task_assignments_release_valid
        CHECK (
            released_at IS NULL
            OR released_at >= assigned_at
        ),
    CONSTRAINT task_assignments_unique_active_pair
        UNIQUE (task_id, user_id, assigned_at)
);

CREATE TABLE task_comments
(
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_user_id BIGINT NOT NULL,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at TIMESTAMPTZ,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT task_comments_body_not_blank
        CHECK (length(btrim(comment_body)) > 0),
    CONSTRAINT task_comments_edit_time_valid
        CHECK (
            edited_at IS NULL
            OR edited_at >= created_at
        )
);

CREATE TABLE audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_user_id BIGINT,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    action_name VARCHAR(80) NOT NULL,
    event_description TEXT,
    request_identifier UUID,
    source_ip_address VARCHAR(45),
    event_payload JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_entity_type_not_blank
        CHECK (length(btrim(entity_type)) > 0),
    CONSTRAINT audit_events_action_name_not_blank
        CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, display_name);

CREATE INDEX app_users_organization_active_idx
    ON app_users (organization_id, is_active, full_name);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, status, priority);

CREATE INDEX projects_target_date_idx
    ON projects (target_date)
    WHERE target_date IS NOT NULL;

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, status, priority, due_at);

CREATE INDEX tasks_assigned_user_status_idx
    ON tasks (assigned_user_id, status)
    WHERE assigned_user_id IS NOT NULL;

CREATE INDEX task_assignments_user_active_idx
    ON task_assignments (user_id, released_at)
    WHERE released_at IS NULL;

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at DESC);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON audit_events (entity_type, entity_id, occurred_at DESC);

CREATE VIEW project_progress_report AS
SELECT
    p.project_id,
    p.organization_id,
    o.organization_code,
    o.display_name AS organization_name,
    p.project_code,
    p.project_name,
    p.status AS project_status,
    p.priority AS project_priority,
    p.budget,
    p.start_date,
    p.target_date,
    COUNT(t.task_id) AS total_task_count,
    COUNT(t.task_id) FILTER (
        WHERE t.status = 'done'
    ) AS completed_task_count,
    COUNT(t.task_id) FILTER (
        WHERE t.status IN ('blocked', 'cancelled')
    ) AS exception_task_count,
    COALESCE(SUM(t.estimated_hours), 0) AS estimated_hours,
    COALESCE(SUM(t.actual_hours), 0) AS actual_hours,
    ROUND(
        CASE
            WHEN COUNT(t.task_id) = 0 THEN 0
            ELSE
                COUNT(t.task_id) FILTER (
                    WHERE t.status = 'done'
                )::NUMERIC
                / COUNT(t.task_id)::NUMERIC
                * 100
        END,
        2
    ) AS completion_percentage,
    MAX(t.updated_at) AS latest_task_update
FROM projects AS p
JOIN organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN tasks AS t
    ON t.project_id = p.project_id
GROUP BY
    p.project_id,
    p.organization_id,
    o.organization_code,
    o.display_name,
    p.project_code,
    p.project_name,
    p.status,
    p.priority,
    p.budget,
    p.start_date,
    p.target_date;

CREATE VIEW organization_activity_report AS
SELECT
    o.organization_id,
    o.organization_code,
    o.display_name,
    COUNT(DISTINCT u.user_id) AS user_count,
    COUNT(DISTINCT p.project_id) AS project_count,
    COUNT(DISTINCT t.task_id) AS task_count,
    COUNT(DISTINCT ae.audit_event_id) AS audit_event_count,
    COUNT(DISTINCT t.task_id) FILTER (
        WHERE t.status = 'done'
    ) AS completed_task_count,
    COALESCE(SUM(DISTINCT p.budget), 0) AS total_project_budget,
    MAX(ae.occurred_at) AS latest_audit_event_at
FROM organizations AS o
LEFT JOIN app_users AS u
    ON u.organization_id = o.organization_id
LEFT JOIN projects AS p
    ON p.organization_id = o.organization_id
LEFT JOIN tasks AS t
    ON t.project_id = p.project_id
LEFT JOIN audit_events AS ae
    ON ae.organization_id = o.organization_id
GROUP BY
    o.organization_id,
    o.organization_code,
    o.display_name;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_auditor;

GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON app_users TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON tasks TO app_reader;
GRANT SELECT ON task_assignments TO app_reader;
GRANT SELECT ON task_comments TO app_reader;
GRANT SELECT ON audit_events TO app_reader;
GRANT SELECT ON project_progress_report TO app_reader;
GRANT SELECT ON organization_activity_report TO app_reader;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;
GRANT SELECT ON project_progress_report TO app_writer;
GRANT SELECT ON organization_activity_report TO app_writer;

GRANT SELECT ON organizations TO app_auditor;
GRANT SELECT ON app_users TO app_auditor;
GRANT SELECT ON projects TO app_auditor;
GRANT SELECT ON tasks TO app_auditor;
GRANT SELECT ON task_assignments TO app_auditor;
GRANT SELECT ON task_comments TO app_auditor;
GRANT SELECT ON audit_events TO app_auditor;
GRANT SELECT ON project_progress_report TO app_auditor;
GRANT SELECT ON organization_activity_report TO app_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT app_reader TO app_writer;
GRANT app_auditor TO app_writer;

REVOKE INSERT, UPDATE, DELETE ON audit_events FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON audit_events FROM app_auditor;
REVOKE DELETE ON organizations FROM app_writer;
REVOKE DELETE ON app_users FROM app_writer;
REVOKE DELETE ON projects FROM app_writer;
REVOKE DELETE ON tasks FROM app_writer;