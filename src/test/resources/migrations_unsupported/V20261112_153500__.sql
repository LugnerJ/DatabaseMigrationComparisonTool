DROP VIEW IF EXISTS v_project_task_summary;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;
CREATE TABLE organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    slug VARCHAR(80) NOT NULL UNIQUE,
    country_code CHAR(2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_organizations_slug CHECK (slug ~ '^[a-z0-9-]+$'),
    CONSTRAINT chk_organizations_country CHECK (country_code ~ '^[A-Z]{2}$')
);
CREATE TABLE app_users (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL,
    display_name VARCHAR(120) NOT NULL,
    password_hash TEXT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_app_users_org_email UNIQUE (organization_id, email),
    CONSTRAINT chk_app_users_email CHECK (position('@' IN email) > 1)
);
CREATE TABLE teams (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    name VARCHAR(120) NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_teams_org_name UNIQUE (organization_id, name)
);
CREATE TABLE team_members (
    team_id BIGINT NOT NULL REFERENCES teams (id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_users (id) ON DELETE CASCADE,
    role VARCHAR(20) NOT NULL DEFAULT 'member',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (team_id, user_id),
    CONSTRAINT chk_team_members_role CHECK (role IN ('owner', 'maintainer', 'member'))
);
CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    team_id BIGINT REFERENCES teams (id) ON DELETE CASCADE,
    created_by BIGINT REFERENCES app_users (id) ON DELETE CASCADE,
    code VARCHAR(20) NOT NULL,
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'planned',
    budget_cents BIGINT NOT NULL DEFAULT 0,
    starts_on DATE,
    due_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_projects_org_code UNIQUE (organization_id, code),
    CONSTRAINT chk_projects_status CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'archived')),
    CONSTRAINT chk_projects_budget CHECK (budget_cents >= 0),
    CONSTRAINT chk_projects_dates CHECK (due_on IS NULL OR starts_on IS NULL OR due_on >= starts_on)
);
CREATE TABLE project_members (
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES app_users (id) ON DELETE CASCADE,
    added_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    assignee_id BIGINT REFERENCES app_users (id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority SMALLINT NOT NULL DEFAULT 3,
    estimate_hours NUMERIC(6, 2),
    status VARCHAR(20) NOT NULL DEFAULT 'todo',
    tags TEXT[] NOT NULL DEFAULT '{}',
    due_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    completed_at TIMESTAMPTZ,
    CONSTRAINT chk_tasks_priority CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT chk_tasks_estimate CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    CONSTRAINT chk_tasks_status CHECK (status IN ('todo', 'in_progress', 'review', 'done')),
    CONSTRAINT chk_tasks_completed CHECK (status <> 'done' OR completed_at IS NOT NULL)
);
CREATE TABLE task_comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES tasks (id) ON DELETE CASCADE,
    author_id BIGINT NOT NULL REFERENCES app_users (id) ON DELETE CASCADE,
    body TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    edited_at TIMESTAMPTZ,
    CONSTRAINT chk_task_comments_body CHECK (length(body) BETWEEN 1 AND 5000)
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations (id) ON DELETE CASCADE,
    actor_id BIGINT REFERENCES app_users (id),
    entity_name VARCHAR(40) NOT NULL,
    entity_id BIGINT NOT NULL,
    action VARCHAR(20) NOT NULL,
    details TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_audit_log_action CHECK (action IN ('insert', 'update', 'delete', 'login', 'export'))
);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS locale VARCHAR(10) NOT NULL DEFAULT 'en-US';
CREATE INDEX idx_app_users_org ON app_users (organization_id);
CREATE INDEX idx_teams_org ON teams (organization_id);
CREATE INDEX idx_team_members_user ON team_members (user_id);
CREATE INDEX idx_projects_team ON projects (team_id);
CREATE INDEX idx_projects_org_status ON projects (organization_id, status);
CREATE INDEX idx_project_members_user ON project_members (user_id);
CREATE INDEX idx_tasks_project_status ON tasks (project_id, status);
CREATE INDEX idx_tasks_assignee_open ON tasks (assignee_id) WHERE status <> 'done';
CREATE INDEX idx_tasks_tags_gin ON tasks USING GIN (tags);
CREATE INDEX idx_task_comments_task_time ON task_comments (task_id, created_at);
CREATE INDEX idx_audit_log_org_time ON audit_log (organization_id, occurred_at DESC);
INSERT INTO organizations (name, slug, country_code)
VALUES
    ('Acme GmbH', 'acme-gmbh', 'DE'),
    ('Globex Ltd', 'globex-ltd', 'GB');
INSERT INTO app_users (organization_id, email, display_name, password_hash, locale)
VALUES
    ((SELECT id FROM organizations WHERE slug = 'acme-gmbh'), 'alice@acme.example', 'Alice Hoffmann', 'sha256$placeholder$alice', 'de-DE'),
    ((SELECT id FROM organizations WHERE slug = 'acme-gmbh'), 'bob@acme.example', 'Bob Keller', 'sha256$placeholder$bob', 'de-DE'),
    ((SELECT id FROM organizations WHERE slug = 'globex-ltd'), 'carol@globex.example', 'Carol Reed', 'sha256$placeholder$carol', 'en-GB');
INSERT INTO teams (organization_id, name, description)
VALUES
    ((SELECT id FROM organizations WHERE slug = 'acme-gmbh'), 'Platform', 'Core platform engineering team'),
    ((SELECT id FROM organizations WHERE slug = 'globex-ltd'), 'Operations', 'Operations and support team');
INSERT INTO team_members (team_id, user_id, role)
VALUES
    ((SELECT id FROM teams WHERE name = 'Platform'), (SELECT id FROM app_users WHERE email = 'alice@acme.example'), 'owner'),
    ((SELECT id FROM teams WHERE name = 'Platform'), (SELECT id FROM app_users WHERE email = 'bob@acme.example'), 'member'),
    ((SELECT id FROM teams WHERE name = 'Operations'), (SELECT id FROM app_users WHERE email = 'carol@globex.example'), 'owner');
INSERT INTO projects (organization_id, team_id, created_by, code, title, status, budget_cents, starts_on, due_on)
VALUES
    ((SELECT id FROM organizations WHERE slug = 'acme-gmbh'), (SELECT id FROM teams WHERE name = 'Platform'), (SELECT id FROM app_users WHERE email = 'alice@acme.example'), 'PLAT-01', 'Migrate billing service', 'active', 2500000, DATE '2026-01-15', DATE '2026-12-31'),
    ((SELECT id FROM organizations WHERE slug = 'globex-ltd'), (SELECT id FROM teams WHERE name = 'Operations'), (SELECT id FROM app_users WHERE email = 'carol@globex.example'), 'OPS-01', 'Support desk rollout', 'planned', 800000, DATE '2026-03-01', DATE '2027-02-28');
INSERT INTO project_members (project_id, user_id)
VALUES
    ((SELECT id FROM projects WHERE code = 'PLAT-01'), (SELECT id FROM app_users WHERE email = 'alice@acme.example')),
    ((SELECT id FROM projects WHERE code = 'PLAT-01'), (SELECT id FROM app_users WHERE email = 'bob@acme.example'));
INSERT INTO tasks (project_id, assignee_id, title, description, priority, estimate_hours, status, tags, due_at)
VALUES
    ((SELECT id FROM projects WHERE code = 'PLAT-01'), (SELECT id FROM app_users WHERE email = 'bob@acme.example'), 'Export legacy invoices', 'Export all invoices from the legacy schema', 2, 12.50, 'in_progress', ARRAY['migration', 'billing'], TIMESTAMPTZ '2026-11-30 17:00:00+00'),
    ((SELECT id FROM projects WHERE code = 'PLAT-01'), (SELECT id FROM app_users WHERE email = 'alice@acme.example'), 'Define API contract', 'Agree on REST contract for the new billing API', 1, 6.00, 'review', ARRAY['api', 'design'], TIMESTAMPTZ '2026-11-20 12:00:00+00');
INSERT INTO task_comments (task_id, author_id, body)
VALUES
    ((SELECT id FROM tasks WHERE title = 'Define API contract'), (SELECT id FROM app_users WHERE email = 'bob@acme.example'), 'Please review the pagination section before Friday.');
CREATE VIEW v_project_task_summary AS
SELECT
    p.id AS project_id,
    p.code AS project_code,
    p.title AS project_title,
    p.status AS project_status,
    COUNT(t.id) AS total_tasks,
    COUNT(t.id) FILTER (WHERE t.status = 'done') AS done_tasks,
    COALESCE(SUM(t.estimate_hours), 0) AS total_estimate_hours
FROM projects p
LEFT JOIN tasks t ON t.project_id = p.id
GROUP BY p.id, p.code, p.title, p.status;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
GRANT ALL PRIVILEGES ON TABLE organizations, app_users, teams, team_members, projects, project_members, tasks, task_comments, audit_log TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects, project_members, tasks, task_comments, teams, team_members TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_log TO app_writer;
GRANT SELECT ON TABLE organizations, app_users, teams, team_members, projects, project_members, tasks, task_comments, audit_log TO app_reader;
GRANT SELECT ON TABLE v_project_task_summary TO app_admin, app_writer, app_reader;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE ON TABLE audit_log FROM app_writer;
GRANT INSERT ON TABLE audit_log TO app_writer;