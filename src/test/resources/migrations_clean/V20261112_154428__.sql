DROP VIEW IF EXISTS v_task_overview;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;
DROP ROLE IF EXISTS report_user;
DROP ROLE IF EXISTS app_service;

CREATE ROLE app_service LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_user LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(160) NOT NULL,
    slug VARCHAR(80) NOT NULL UNIQUE,
    plan VARCHAR(20) NOT NULL DEFAULT 'free',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_plan_chk CHECK (plan IN ('free', 'pro', 'enterprise')),
    CONSTRAINT organizations_slug_chk CHECK (slug ~ '^[a-z0-9-]+$')
);

CREATE TABLE app_users (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(120) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'member',
    password_hash VARCHAR(255),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_role_chk CHECK (role IN ('owner', 'admin', 'member', 'guest')),
    CONSTRAINT app_users_email_chk CHECK (email LIKE '%@%')
);

CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    owner_id BIGINT NOT NULL REFERENCES app_users (id),
    name VARCHAR(160) NOT NULL,
    description TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'planned',
    starts_on DATE,
    due_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_status_chk CHECK (status IN ('planned', 'active', 'on_hold', 'done', 'archived')),
    CONSTRAINT projects_dates_chk CHECK (due_on IS NULL OR starts_on IS NULL OR due_on >= starts_on)
);

CREATE TABLE tags (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    label VARCHAR(40) NOT NULL,
    color_hex CHAR(7) NOT NULL DEFAULT '#808080',
    CONSTRAINT tags_org_label_uq UNIQUE (organization_id, label),
    CONSTRAINT tags_color_chk CHECK (color_hex ~ '^#[0-9A-Fa-f]{6}$')
);

CREATE TABLE tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    assignee_id BIGINT REFERENCES app_users (id),
    title VARCHAR(200) NOT NULL,
    body TEXT,
    priority SMALLINT NOT NULL DEFAULT 3,
    estimate_hours NUMERIC(6, 2),
    state VARCHAR(20) NOT NULL DEFAULT 'open',
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_priority_chk CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimate_chk CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    CONSTRAINT tasks_state_chk CHECK (state IN ('open', 'in_progress', 'blocked', 'review', 'closed')),
    CONSTRAINT tasks_completed_chk CHECK ((state = 'closed') = (completed_at IS NOT NULL))
);

CREATE TABLE task_tags (
    task_id BIGINT NOT NULL REFERENCES tasks (id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES tags (id) ON DELETE CASCADE,
    tagged_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, tag_id)
);

CREATE TABLE task_comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES tasks (id) ON DELETE CASCADE,
    author_id BIGINT NOT NULL REFERENCES app_users (id),
    body TEXT NOT NULL,
    edited BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_body_chk CHECK (length(btrim(body)) > 0)
);

CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    actor_id BIGINT REFERENCES app_users (id),
    table_name VARCHAR(63) NOT NULL,
    row_key BIGINT NOT NULL,
    action VARCHAR(10) NOT NULL,
    payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_log_action_chk CHECK (action IN ('INSERT', 'UPDATE', 'DELETE'))
);

CREATE INDEX idx_app_users_org ON app_users (organization_id);
CREATE INDEX idx_projects_org_status ON projects (organization_id, status);
CREATE INDEX idx_projects_owner ON projects (owner_id);
CREATE INDEX idx_tasks_project_state ON tasks (project_id, state);
CREATE INDEX idx_tasks_assignee_open ON tasks (assignee_id) WHERE state <> 'closed';
CREATE INDEX idx_task_comments_task ON task_comments (task_id, created_at);
CREATE INDEX idx_task_tags_tag ON task_tags (tag_id);
CREATE INDEX idx_audit_log_table_row ON audit_log (table_name, row_key);
CREATE INDEX idx_audit_log_occurred ON audit_log (occurred_at);

CREATE VIEW v_task_overview AS
SELECT
    o.slug AS organization_slug,
    p.name AS project_name,
    t.id AS task_id,
    t.title AS title,
    t.state AS state,
    t.priority AS priority,
    t.estimate_hours AS estimate_hours,
    u.email AS assignee_email,
    COUNT(DISTINCT c.id) AS comment_count,
    COALESCE(STRING_AGG(DISTINCT g.label, ', ' ORDER BY g.label), '') AS tag_labels
FROM tasks t
JOIN projects p ON p.id = t.project_id
JOIN organizations o ON o.id = p.organization_id
LEFT JOIN app_users u ON u.id = t.assignee_id
LEFT JOIN task_comments c ON c.task_id = t.id
LEFT JOIN task_tags tt ON tt.task_id = t.id
LEFT JOIN tags g ON g.id = tt.tag_id
GROUP BY o.slug, p.name, t.id, t.title, t.state, t.priority, t.estimate_hours, u.email;

INSERT INTO organizations (name, slug, plan) VALUES
('Acme Corp', 'acme-corp', 'enterprise'),
('Globex', 'globex', 'pro');

INSERT INTO app_users (organization_id, email, full_name, role, is_active) VALUES
(1, 'owner@acme-corp.example', 'Alice Owner', 'owner', TRUE),
(1, 'dev@acme-corp.example', 'Bob Developer', 'member', TRUE),
(2, 'lead@globex.example', 'Carol Lead', 'admin', TRUE);

INSERT INTO projects (organization_id, owner_id, name, description, status, starts_on, due_on) VALUES
(1, 1, 'Platform Migration', 'Move legacy services to the new platform', 'active', '2026-01-15', '2026-12-31'),
(2, 3, 'Billing Revamp', 'Rewrite invoicing pipeline', 'planned', '2027-02-01', '2027-06-30');

INSERT INTO tags (organization_id, label, color_hex) VALUES
(1, 'backend', '#1F77B4'),
(1, 'urgent', '#D62728'),
(2, 'finance', '#2CA02C');

INSERT INTO tasks (project_id, assignee_id, title, body, priority, estimate_hours, state, completed_at) VALUES
(1, 2, 'Export legacy schema', 'Dump all tables with constraints', 2, 8.50, 'in_progress', NULL),
(1, 2, 'Set up CI pipeline', NULL, 3, 5.00, 'closed', '2026-03-10 12:00:00+00'),
(2, 3, 'Design invoice model', 'Draft ERD for invoices', 1, 13.00, 'open', NULL);

INSERT INTO task_tags (task_id, tag_id) VALUES (1, 1), (1, 2), (3, 3);

INSERT INTO task_comments (task_id, author_id, body) VALUES
(1, 1, 'Please include sequences in the dump.'),
(1, 2, 'Will do, starting tomorrow.'),
(3, 3, 'Finance review needed before coding.');

INSERT INTO audit_log (actor_id, table_name, row_key, action, payload) VALUES
(1, 'projects', 1, 'INSERT', 'seed data'),
(2, 'tasks', 2, 'UPDATE', 'state: review to closed');

REVOKE ALL ON organizations, app_users, projects, tags, tasks, task_tags, task_comments, audit_log FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations, app_users, projects, tags, tasks, task_tags, task_comments TO app_service;
GRANT SELECT, INSERT ON audit_log TO app_service;
GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq, app_users_id_seq, projects_id_seq, tags_id_seq, tasks_id_seq, task_comments_id_seq, audit_log_id_seq TO app_service;

GRANT SELECT ON organizations, app_users, projects, tags, tasks, task_tags, task_comments, audit_log, v_task_overview TO report_user;