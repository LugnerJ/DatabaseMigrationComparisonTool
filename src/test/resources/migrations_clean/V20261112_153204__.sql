DROP VIEW IF EXISTS app.v_project_task_summary;
DROP TABLE IF EXISTS app.audit_log;
DROP TABLE IF EXISTS app.task_tags;
DROP TABLE IF EXISTS app.task_comments;
DROP TABLE IF EXISTS app.tasks;
DROP TABLE IF EXISTS app.tags;
DROP TABLE IF EXISTS app.projects;
DROP TABLE IF EXISTS app.users;
DROP TABLE IF EXISTS app.departments;
DROP SCHEMA IF EXISTS app;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_readonly;
CREATE SCHEMA app;
CREATE TABLE app.departments (
    id bigserial PRIMARY KEY,
    name varchar(120) NOT NULL UNIQUE,
    cost_center varchar(32) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app.users (
    id bigserial PRIMARY KEY,
    email varchar(255) NOT NULL UNIQUE,
    full_name varchar(200) NOT NULL,
    department_id bigint NOT NULL REFERENCES app.departments (id),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT users_email_format CHECK (position('@' IN email) > 1)
);
CREATE TABLE app.projects (
    id bigserial PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES app.departments (id),
    owner_id bigint REFERENCES app.users (id),
    code varchar(32) NOT NULL UNIQUE,
    title varchar(200) NOT NULL,
    status varchar(20) NOT NULL DEFAULT 'planned',
    budget numeric(12,2) NOT NULL DEFAULT 0,
    starts_on date NOT NULL,
    ends_on date,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT projects_status_valid CHECK (status IN ('planned', 'active', 'on_hold', 'done', 'cancelled')),
    CONSTRAINT projects_budget_non_negative CHECK (budget >= 0),
    CONSTRAINT projects_dates_order CHECK (ends_on IS NULL OR ends_on >= starts_on)
);
CREATE TABLE app.tags (
    id bigserial PRIMARY KEY,
    name varchar(60) NOT NULL UNIQUE
);
CREATE TABLE app.tasks (
    id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES app.projects (id) ON DELETE CASCADE,
    assignee_id bigint REFERENCES app.users (id),
    title varchar(255) NOT NULL,
    description text,
    priority smallint NOT NULL DEFAULT 3,
    state varchar(20) NOT NULL DEFAULT 'open',
    estimate interval,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT tasks_priority_range CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_state_valid CHECK (state IN ('open', 'in_progress', 'review', 'closed'))
);
CREATE TABLE app.task_comments (
    id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES app.tasks (id) ON DELETE CASCADE,
    author_id bigint NOT NULL REFERENCES app.users (id),
    body text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT task_comments_body_not_empty CHECK (length(btrim(body)) > 0)
);
CREATE TABLE app.task_tags (
    task_id bigint NOT NULL REFERENCES app.tasks (id) ON DELETE CASCADE,
    tag_id bigint NOT NULL REFERENCES app.tags (id) ON DELETE CASCADE,
    PRIMARY KEY (task_id, tag_id)
);
CREATE TABLE app.audit_log (
    id bigserial PRIMARY KEY,
    table_name varchar(63) NOT NULL,
    row_id bigint NOT NULL,
    action varchar(10) NOT NULL,
    changed_by varchar(120) NOT NULL DEFAULT current_user,
    changed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT audit_log_action_valid CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);
CREATE INDEX IF NOT EXISTS idx_users_department ON app.users (department_id);
CREATE INDEX IF NOT EXISTS idx_projects_department ON app.projects (department_id);
CREATE INDEX IF NOT EXISTS idx_projects_status ON app.projects (status);
CREATE INDEX IF NOT EXISTS idx_tasks_project ON app.tasks (project_id);
CREATE INDEX IF NOT EXISTS idx_tasks_assignee ON app.tasks (assignee_id) WHERE assignee_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_tasks_metadata ON app.tasks USING gin (metadata);
CREATE INDEX IF NOT EXISTS idx_task_comments_task ON app.task_comments (task_id, created_at);
CREATE INDEX IF NOT EXISTS idx_task_tags_tag ON app.task_tags (tag_id);
CREATE INDEX IF NOT EXISTS idx_audit_log_table_row ON app.audit_log (table_name, row_id);
ALTER TABLE app.tasks ADD COLUMN IF NOT EXISTS archived boolean NOT NULL DEFAULT false;
ALTER TABLE app.projects ADD COLUMN IF NOT EXISTS priority_rank integer NOT NULL DEFAULT 0;
INSERT INTO app.departments (name, cost_center) VALUES ('Engineering', 'CC-100'), ('Finance', 'CC-200'), ('Operations', 'CC-300');
INSERT INTO app.users (email, full_name, department_id) VALUES ('alice@example.com', 'Alice Example', 1), ('bob@example.com', 'Bob Example', 2), ('carol@example.com', 'Carol Example', 1);
INSERT INTO app.projects (department_id, owner_id, code, title, status, budget, starts_on, ends_on) VALUES (1, 1, 'PRJ-001', 'Platform Migration', 'active', 125000.00, '2026-01-15', '2026-12-31'), (2, 2, 'PRJ-002', 'Q4 Close Automation', 'planned', 48000.50, '2026-10-01', NULL);
INSERT INTO app.tags (name) VALUES ('backend'), ('urgent'), ('reporting');
INSERT INTO app.tasks (project_id, assignee_id, title, priority, state, estimate, metadata) VALUES (1, 1, 'Set up database cluster', 1, 'in_progress', '3 days', '{"env": "prod", "sprint": 4}'), (1, 3, 'Write migration scripts', 2, 'open', '2 days', '{"env": "staging"}'), (2, 2, 'Automate ledger reconciliation', 3, 'review', '5 days', '{}');
INSERT INTO app.task_tags (task_id, tag_id) VALUES (1, 1), (1, 2), (2, 1), (3, 3);
INSERT INTO app.task_comments (task_id, author_id, body) VALUES (1, 3, 'Cluster sizing approved.'), (3, 2, 'Reconciliation rules drafted.');
INSERT INTO app.audit_log (table_name, row_id, action, payload) VALUES ('app.tasks', 1, 'INSERT', '{"seeded": true}');
CREATE OR REPLACE VIEW app.v_project_task_summary AS
SELECT
    p.id AS project_id,
    p.code AS project_code,
    p.title AS project_title,
    p.status AS project_status,
    COUNT(t.id) AS task_count,
    COUNT(t.id) FILTER (WHERE t.state = 'closed') AS closed_task_count,
    COALESCE(SUM(EXTRACT(EPOCH FROM t.estimate) / 3600), 0) AS estimated_hours,
    MAX(t.updated_at) AS last_task_update
FROM app.projects p
LEFT JOIN app.tasks t ON t.project_id = p.id
GROUP BY p.id, p.code, p.title, p.status;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_readonly;
GRANT USAGE ON SCHEMA app TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.departments, app.users, app.projects, app.tags, app.tasks, app.task_comments, app.task_tags TO app_writer;
GRANT SELECT, INSERT ON app.audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;
REVOKE ALL ON app.audit_log FROM app_readonly;
GRANT SELECT ON app.audit_log TO app_readonly;