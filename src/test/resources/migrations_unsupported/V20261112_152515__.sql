DROP VIEW IF EXISTS user_project_summary;
DROP VIEW IF EXISTS active_task_overview;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TYPE IF EXISTS member_role;
DROP TYPE IF EXISTS task_priority;
DROP TYPE IF EXISTS task_status;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_readonly TO reporting_user;
CREATE TYPE task_status AS ENUM ('backlog', 'todo', 'in_progress', 'review', 'done', 'archived');
CREATE TYPE task_priority AS ENUM ('low', 'medium', 'high', 'critical');
CREATE TYPE member_role AS ENUM ('owner', 'maintainer', 'contributor', 'viewer');
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(64) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    display_name VARCHAR(128) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_username_format CHECK (username ~ '^[a-z0-9_.-]{3,64}$'),
    CONSTRAINT users_email_format CHECK (email LIKE '%@%.%')
);
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_login_at TIMESTAMPTZ;
CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    owner_id BIGINT NOT NULL REFERENCES users (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    slug VARCHAR(80) NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    is_public BOOLEAN NOT NULL DEFAULT FALSE,
    budget_cents BIGINT NOT NULL DEFAULT 0 CHECK (budget_cents >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    role member_role NOT NULL DEFAULT 'contributor',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    reporter_id BIGINT NOT NULL REFERENCES users (id) ON DELETE RESTRICT,
    assignee_id BIGINT REFERENCES users (id) ON DELETE RESTRICT,
    parent_task_id BIGINT REFERENCES tasks (id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    body TEXT,
    status task_status NOT NULL DEFAULT 'backlog',
    priority task_priority NOT NULL DEFAULT 'medium',
    estimate_hours NUMERIC(6,2) CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    due_on DATE,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_completed_consistency CHECK ((status = 'done' AND completed_at IS NOT NULL) OR status <> 'done'),
    CONSTRAINT tasks_no_self_parent CHECK (parent_task_id IS NULL OR parent_task_id <> id)
);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS archived_at TIMESTAMPTZ;
CREATE TABLE tags (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects (id) ON DELETE CASCADE,
    name VARCHAR(50) NOT NULL,
    color_hex CHAR(7) NOT NULL DEFAULT '#808080' CHECK (color_hex ~ '^#[0-9A-Fa-f]{6}$'),
    CONSTRAINT tags_project_name_unique UNIQUE (project_id, name)
);
CREATE TABLE task_tags (
    task_id BIGINT NOT NULL REFERENCES tasks (id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES tags (id) ON DELETE CASCADE,
    attached_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, tag_id)
);
CREATE TABLE task_comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES tasks (id) ON DELETE CASCADE,
    author_id BIGINT NOT NULL REFERENCES users (id) ON DELETE RESTRICT,
    body TEXT NOT NULL CHECK (char_length(body) BETWEEN 1 AND 10000),
    edited BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    actor_id BIGINT REFERENCES users (id) ON DELETE RESTRICT,
    entity_name VARCHAR(64) NOT NULL,
    entity_id BIGINT NOT NULL,
    action VARCHAR(16) NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    change_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_projects_owner ON projects (owner_id);
CREATE INDEX idx_members_user ON project_members (user_id);
CREATE INDEX idx_tasks_project_status ON tasks (project_id, status) WHERE archived_at IS NULL;
CREATE INDEX idx_tasks_assignee ON tasks (assignee_id) WHERE assignee_id IS NOT NULL;
CREATE INDEX idx_tasks_due ON tasks (due_on, priority);
CREATE INDEX idx_tasks_metadata ON tasks USING GIN (metadata);
CREATE INDEX idx_comments_task_created ON task_comments (task_id, created_at DESC);
CREATE INDEX idx_audit_entity ON audit_log (entity_name, entity_id, occurred_at DESC);
INSERT INTO users (username, email, display_name, password_hash) VALUES
    ('alice_admin', 'alice@example.com', 'Alice Admin', '$2b$12$exampleexampleexampleexampleexampleexampleexample01'),
    ('bob_dev', 'bob@example.com', 'Bob Developer', '$2b$12$exampleexampleexampleexampleexampleexampleexample02'),
    ('carol_pm', 'carol@example.com', 'Carol Manager', '$2b$12$exampleexampleexampleexampleexampleexampleexample03');
INSERT INTO projects (owner_id, slug, title, description, is_public, budget_cents) VALUES
    ((SELECT id FROM users WHERE username = 'alice_admin'), 'platform-core', 'Platform Core', 'Core services and infrastructure', TRUE, 150000),
    ((SELECT id FROM users WHERE username = 'carol_pm'), 'mobile-app', 'Mobile Application', 'Cross-platform mobile client', FALSE, 80000);
INSERT INTO project_members (project_id, user_id, role) VALUES
    ((SELECT id FROM projects WHERE slug = 'platform-core'), (SELECT id FROM users WHERE username = 'alice_admin'), 'owner'),
    ((SELECT id FROM projects WHERE slug = 'platform-core'), (SELECT id FROM users WHERE username = 'bob_dev'), 'contributor'),
    ((SELECT id FROM projects WHERE slug = 'mobile-app'), (SELECT id FROM users WHERE username = 'carol_pm'), 'owner'),
    ((SELECT id FROM projects WHERE slug = 'mobile-app'), (SELECT id FROM users WHERE username = 'bob_dev'), 'viewer');
INSERT INTO tasks (project_id, reporter_id, assignee_id, title, body, status, priority, estimate_hours, metadata, due_on) VALUES
    ((SELECT id FROM projects WHERE slug = 'platform-core'), (SELECT id FROM users WHERE username = 'alice_admin'), (SELECT id FROM users WHERE username = 'bob_dev'), 'Set up CI pipeline', 'Configure build and test stages', 'in_progress', 'high', 8.50, '{"labels": ["devops"], "sprint": 4}'::jsonb, '2026-12-01'),
    ((SELECT id FROM projects WHERE slug = 'platform-core'), (SELECT id FROM users WHERE username = 'bob_dev'), NULL, 'Add rate limiting', 'Protect public endpoints', 'backlog', 'critical', 13.00, '{"labels": ["security"], "sprint": 5}'::jsonb, '2026-12-15'),
    ((SELECT id FROM projects WHERE slug = 'mobile-app'), (SELECT id FROM users WHERE username = 'carol_pm'), (SELECT id FROM users WHERE username = 'carol_pm'), 'Design onboarding flow', 'Define screens and transitions', 'todo', 'medium', 5.25, '{"labels": ["ux"], "sprint": 2}'::jsonb, '2026-11-30');
INSERT INTO tags (project_id, name, color_hex) VALUES
    ((SELECT id FROM projects WHERE slug = 'platform-core'), 'devops', '#2E86AB'),
    ((SELECT id FROM projects WHERE slug = 'platform-core'), 'security', '#C73E1D'),
    ((SELECT id FROM projects WHERE slug = 'mobile-app'), 'ux', '#6A4C93');
INSERT INTO task_tags (task_id, tag_id) VALUES
    ((SELECT id FROM tasks WHERE title = 'Set up CI pipeline'), (SELECT id FROM tags WHERE name = 'devops' AND project_id = (SELECT id FROM projects WHERE slug = 'platform-core'))),
    ((SELECT id FROM tasks WHERE title = 'Add rate limiting'), (SELECT id FROM tags WHERE name = 'security' AND project_id = (SELECT id FROM projects WHERE slug = 'platform-core'))),
    ((SELECT id FROM tasks WHERE title = 'Design onboarding flow'), (SELECT id FROM tags WHERE name = 'ux' AND project_id = (SELECT id FROM projects WHERE slug = 'mobile-app')));
INSERT INTO task_comments (task_id, author_id, body) VALUES
    ((SELECT id FROM tasks WHERE title = 'Set up CI pipeline'), (SELECT id FROM users WHERE username = 'alice_admin'), 'Please prioritize the test stage.'),
    ((SELECT id FROM tasks WHERE title = 'Set up CI pipeline'), (SELECT id FROM users WHERE username = 'bob_dev'), 'Working on the build cache configuration now.');
CREATE VIEW user_project_summary AS
SELECT
    u.id AS user_id,
    u.username AS username,
    p.id AS project_id,
    p.slug AS project_slug,
    pm.role AS member_role,
    COUNT(t.id) FILTER (WHERE t.status <> 'archived' AND t.archived_at IS NULL) AS open_task_count,
    COALESCE(SUM(t.estimate_hours) FILTER (WHERE t.archived_at IS NULL), 0) AS total_estimate_hours
FROM users u
JOIN project_members pm ON pm.user_id = u.id
JOIN projects p ON p.id = pm.project_id
LEFT JOIN tasks t ON t.project_id = p.id
GROUP BY u.id, u.username, p.id, p.slug, pm.role;
CREATE VIEW active_task_overview AS
SELECT
    t.id AS task_id,
    p.slug AS project_slug,
    t.title AS title,
    t.status AS status,
    t.priority AS priority,
    r.username AS reporter,
    a.username AS assignee,
    COUNT(DISTINCT c.id) AS comment_count,
    STRING_AGG(DISTINCT tg.name, ', ' ORDER BY tg.name) AS tag_list
FROM tasks t
JOIN projects p ON p.id = t.project_id
JOIN users r ON r.id = t.reporter_id
LEFT JOIN users a ON a.id = t.assignee_id
LEFT JOIN task_comments c ON c.task_id = t.id
LEFT JOIN task_tags tt ON tt.task_id = t.id
LEFT JOIN tags tg ON tg.id = tt.tag_id
WHERE t.archived_at IS NULL
GROUP BY t.id, p.slug, t.title, t.status, t.priority, r.username, a.username;
GRANT SELECT ON users, projects, project_members, tasks, tags, task_tags, task_comments, audit_log, user_project_summary, active_task_overview TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON users, projects, project_members, tasks, tags, task_tags, task_comments TO app_writer;
GRANT INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE users_id_seq, projects_id_seq, tasks_id_seq, tags_id_seq, task_comments_id_seq, audit_log_id_seq TO app_writer;