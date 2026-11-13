DROP VIEW IF EXISTS app.v_open_tasks;
DROP TABLE IF EXISTS app.task_tags;
DROP TABLE IF EXISTS app.task_comments;
DROP TABLE IF EXISTS app.tasks;
DROP TABLE IF EXISTS app.tags;
DROP TABLE IF EXISTS app.projects;
DROP TABLE IF EXISTS app.audit_log;
DROP TABLE IF EXISTS app.accounts;
DROP TABLE IF EXISTS app.organizations;
DROP SCHEMA IF EXISTS app;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA app;
CREATE TABLE app.organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_organizations_name_not_empty CHECK (char_length(name) > 0),
    CONSTRAINT chk_organizations_slug_format CHECK (slug ~ '^[a-z0-9-]+$')
);
CREATE TABLE app.accounts (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app.organizations(id) ON DELETE CASCADE,
    email VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(120) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_accounts_email_format CHECK (email LIKE '%_@_%')
);
CREATE TABLE app.projects (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app.organizations(id) ON DELETE CASCADE,
    owner_id BIGINT NOT NULL REFERENCES app.accounts(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'draft',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_projects_status CHECK (status IN ('draft', 'active', 'archived'))
);
CREATE TABLE app.tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app.projects(id) ON DELETE CASCADE,
    assignee_id BIGINT REFERENCES app.accounts(id),
    title VARCHAR(255) NOT NULL,
    priority SMALLINT NOT NULL DEFAULT 3,
    due_date DATE,
    completed BOOLEAN NOT NULL DEFAULT FALSE,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_tasks_priority_range CHECK (priority BETWEEN 1 AND 5)
);
CREATE TABLE app.task_comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES app.tasks(id) ON DELETE CASCADE,
    author_id BIGINT NOT NULL REFERENCES app.accounts(id),
    body TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_task_comments_body_not_empty CHECK (char_length(body) > 0)
);
CREATE TABLE app.tags (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES app.organizations(id) ON DELETE CASCADE,
    name VARCHAR(60) NOT NULL,
    CONSTRAINT uq_tags_org_name UNIQUE (organization_id, name)
);
CREATE TABLE app.task_tags (
    task_id BIGINT NOT NULL REFERENCES app.tasks(id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL REFERENCES app.tags(id) ON DELETE CASCADE,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (task_id, tag_id)
);
CREATE TABLE app.audit_log (
    id BIGSERIAL PRIMARY KEY,
    account_id BIGINT REFERENCES app.accounts(id),
    action VARCHAR(50) NOT NULL,
    entity VARCHAR(50),
    entity_id BIGINT,
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp()
);
CREATE INDEX idx_accounts_organization ON app.accounts (organization_id);
CREATE INDEX idx_projects_organization ON app.projects (organization_id);
CREATE INDEX idx_projects_owner ON app.projects (owner_id);
CREATE INDEX idx_tasks_project ON app.tasks (project_id);
CREATE INDEX idx_tasks_assignee_open ON app.tasks (assignee_id) WHERE completed = FALSE;
CREATE INDEX idx_task_comments_task ON app.task_comments (task_id);
CREATE INDEX idx_task_comments_author ON app.task_comments (author_id);
CREATE INDEX idx_tags_organization ON app.tags (organization_id);
CREATE INDEX idx_task_tags_tag ON app.task_tags (tag_id);
CREATE INDEX idx_audit_log_occurred ON app.audit_log (occurred_at DESC);
CREATE INDEX idx_audit_log_entity ON app.audit_log (entity, entity_id);
ALTER TABLE app.tasks ADD COLUMN estimate_hours NUMERIC(6, 2);
ALTER TABLE app.accounts ADD COLUMN last_login_at TIMESTAMPTZ;
ALTER TABLE app.projects ADD COLUMN archived_at TIMESTAMPTZ;
INSERT INTO app.organizations (name, slug) VALUES
    ('Acme Corporation', 'acme-corporation'),
    ('Globex Industries', 'globex-industries');
INSERT INTO app.accounts (organization_id, email, display_name) VALUES
    (1, 'alice@acme.example', 'Alice Admin'),
    (1, 'bob@acme.example', 'Bob Builder'),
    (2, 'carol@globex.example', 'Carol Analyst');
INSERT INTO app.projects (organization_id, owner_id, title, description, status) VALUES
    (1, 1, 'Platform Migration', 'Move legacy services to the new platform', 'active'),
    (2, 3, 'Quarterly Reporting', 'Automate quarterly financial reports', 'draft');
INSERT INTO app.tasks (project_id, assignee_id, title, priority, due_date, estimate_hours) VALUES
    (1, 2, 'Inventory legacy endpoints', 2, CURRENT_DATE + 14, 8.50),
    (1, 1, 'Define migration milestones', 1, CURRENT_DATE + 7, 4.00),
    (2, 3, 'Collect source datasets', 3, CURRENT_DATE + 30, 12.25);
INSERT INTO app.task_comments (task_id, author_id, body) VALUES
    (1, 1, 'Start with the billing and authentication services.'),
    (3, 3, 'Finance has confirmed access to the ledger export.');
INSERT INTO app.tags (organization_id, name) VALUES
    (1, 'backend'),
    (1, 'urgent'),
    (2, 'reporting');
INSERT INTO app.task_tags (task_id, tag_id) VALUES
    (1, 1),
    (2, 2),
    (3, 3);
INSERT INTO app.audit_log (account_id, action, entity, entity_id, payload) VALUES
    (1, 'project.created', 'project', 1, '{"source": "migration"}'::jsonb),
    (3, 'project.created', 'project', 2, '{"source": "migration"}'::jsonb);
CREATE VIEW app.v_open_tasks AS
    SELECT t.id,
           t.title,
           p.title AS project_title,
           a.email AS assignee_email,
           t.priority,
           t.due_date
    FROM app.tasks t
    JOIN app.projects p ON p.id = t.project_id
    LEFT JOIN app.accounts a ON a.id = t.assignee_id
    WHERE t.completed = FALSE;
GRANT USAGE ON SCHEMA app TO app_reader;
GRANT USAGE ON SCHEMA app TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_writer;
GRANT app_reader TO app_writer;
GRANT app_writer TO app_user;