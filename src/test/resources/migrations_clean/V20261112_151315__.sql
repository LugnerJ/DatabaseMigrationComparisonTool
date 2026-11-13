BEGIN;
DROP VIEW IF EXISTS app_core.v_task_overview;
DROP TABLE IF EXISTS app_core.audit_log;
DROP TABLE IF EXISTS app_core.task_tags;
DROP TABLE IF EXISTS app_core.comments;
DROP TABLE IF EXISTS app_core.tasks;
DROP TABLE IF EXISTS app_core.tags;
DROP TABLE IF EXISTS app_core.projects;
DROP TABLE IF EXISTS app_core.members;
DROP TABLE IF EXISTS app_core.organizations;
DROP SCHEMA IF EXISTS app_core;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
CREATE SCHEMA app_core;
CREATE TABLE app_core.organizations (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL,
    slug varchar(64) NOT NULL UNIQUE,
    plan text NOT NULL DEFAULT 'free' CHECK (plan IN ('free', 'pro', 'enterprise')),
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT organizations_name_not_blank CHECK (length(btrim(name)) > 0),
    CONSTRAINT organizations_slug_format CHECK (slug ~ '^[a-z0-9-]+$')
);
CREATE TABLE app_core.members (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id uuid NOT NULL REFERENCES app_core.organizations (id) ON DELETE CASCADE,
    email varchar(255) NOT NULL,
    display_name text NOT NULL,
    role text NOT NULL DEFAULT 'member' CHECK (role IN ('owner', 'admin', 'member', 'guest')),
    is_active boolean NOT NULL DEFAULT true,
    joined_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT members_org_email_key UNIQUE (organization_id, email),
    CONSTRAINT members_email_format CHECK (email LIKE '%_@_%')
);
CREATE TABLE app_core.projects (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id uuid NOT NULL REFERENCES app_core.organizations (id) ON DELETE CASCADE,
    code varchar(16) NOT NULL,
    name text NOT NULL,
    description text,
    owner_id uuid REFERENCES app_core.members (id),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'archived', 'on_hold')),
    budget numeric(14, 2) CHECK (budget >= 0),
    starts_on date,
    ends_on date,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT projects_org_code_key UNIQUE (organization_id, code),
    CONSTRAINT projects_dates_chk CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on)
);
CREATE TABLE app_core.tasks (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id uuid NOT NULL REFERENCES app_core.projects (id) ON DELETE CASCADE,
    number integer NOT NULL CHECK (number > 0),
    title text NOT NULL,
    body text,
    priority smallint NOT NULL DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    state text NOT NULL DEFAULT 'todo' CHECK (state IN ('todo', 'in_progress', 'review', 'done', 'cancelled')),
    assignee_id uuid REFERENCES app_core.members (id),
    estimate_hours numeric(6, 2) CHECK (estimate_hours >= 0),
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_by uuid NOT NULL REFERENCES app_core.members (id),
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    completed_at timestamptz,
    CONSTRAINT tasks_project_number_key UNIQUE (project_id, number),
    CONSTRAINT tasks_done_requires_timestamp CHECK (state <> 'done' OR completed_at IS NOT NULL)
);
CREATE TABLE app_core.tags (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    organization_id uuid NOT NULL REFERENCES app_core.organizations (id) ON DELETE CASCADE,
    label varchar(40) NOT NULL,
    color_hex char(7) CHECK (color_hex ~ '^#[0-9A-Fa-f]{6}$'),
    CONSTRAINT tags_org_label_key UNIQUE (organization_id, label)
);
CREATE TABLE app_core.task_tags (
    task_id uuid NOT NULL REFERENCES app_core.tasks (id) ON DELETE CASCADE,
    tag_id uuid NOT NULL REFERENCES app_core.tags (id) ON DELETE CASCADE,
    tagged_by uuid REFERENCES app_core.members (id),
    tagged_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (task_id, tag_id)
);
CREATE TABLE app_core.comments (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id uuid NOT NULL REFERENCES app_core.tasks (id) ON DELETE CASCADE,
    parent_id uuid REFERENCES app_core.comments (id) ON DELETE CASCADE,
    author_id uuid NOT NULL REFERENCES app_core.members (id),
    body text NOT NULL CHECK (length(btrim(body)) > 0),
    is_edited boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE app_core.audit_log (
    id bigserial PRIMARY KEY,
    table_name text NOT NULL,
    row_id uuid NOT NULL,
    action text NOT NULL CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    actor text NOT NULL DEFAULT current_user,
    changed_at timestamptz NOT NULL DEFAULT now(),
    payload jsonb NOT NULL DEFAULT '{}'::jsonb
);
CREATE INDEX idx_members_org ON app_core.members (organization_id);
CREATE INDEX idx_projects_owner ON app_core.projects (owner_id);
CREATE INDEX idx_tasks_assignee_open ON app_core.tasks (assignee_id, state) WHERE state <> 'done';
CREATE INDEX idx_tasks_created_by ON app_core.tasks (created_by);
CREATE INDEX idx_tasks_metadata ON app_core.tasks USING gin (metadata jsonb_path_ops);
CREATE INDEX idx_tags_org_label_lower ON app_core.tags (organization_id, lower(label));
CREATE INDEX idx_task_tags_tag ON app_core.task_tags (tag_id);
CREATE INDEX idx_comments_task_created ON app_core.comments (task_id, created_at DESC);
CREATE INDEX idx_comments_author ON app_core.comments (author_id);
CREATE INDEX idx_audit_table_changed ON app_core.audit_log (table_name, changed_at DESC);
CREATE VIEW app_core.v_task_overview AS
SELECT
    t.id AS task_id,
    p.code || '-' || t.number::text AS task_key,
    o.slug AS org_slug,
    p.name AS project_name,
    t.title AS title,
    t.state AS state,
    t.priority AS priority,
    m.display_name AS assignee_name,
    COALESCE(
        (SELECT string_agg(tg.label, ', ' ORDER BY tg.label)
         FROM app_core.task_tags tt
         JOIN app_core.tags tg ON tg.id = tt.tag_id
         WHERE tt.task_id = t.id),
        ''
    ) AS tag_list,
    (SELECT COUNT(*) FROM app_core.comments c WHERE c.task_id = t.id) AS comment_count,
    t.created_at AS created_at
FROM app_core.tasks t
JOIN app_core.projects p ON p.id = t.project_id
JOIN app_core.organizations o ON o.id = p.organization_id
LEFT JOIN app_core.members m ON m.id = t.assignee_id;
INSERT INTO app_core.organizations (id, name, slug, plan) VALUES
    ('10000000-0000-0000-0000-000000000001', 'Acme Corporation', 'acme-corp', 'enterprise'),
    ('10000000-0000-0000-0000-000000000002', 'Globex Labs', 'globex-labs', 'pro'),
    ('10000000-0000-0000-0000-000000000003', 'Initech Studio', 'initech-studio', 'free');
INSERT INTO app_core.members (id, organization_id, email, display_name, role) VALUES
    ('20000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'alice@acme-corp.example', 'Alice Mercer', 'owner'),
    ('20000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000001', 'bob@acme-corp.example', 'Bob Tanaka', 'admin'),
    ('20000000-0000-0000-0000-000000000003', '10000000-0000-0000-0000-000000000002', 'carol@globex-labs.example', 'Carol Duarte', 'owner'),
    ('20000000-0000-0000-0000-000000000004', '10000000-0000-0000-0000-000000000003', 'dan@initech-studio.example', 'Dan Okafor', 'member');
INSERT INTO app_core.projects (id, organization_id, code, name, description, owner_id, status, budget, starts_on, ends_on) VALUES
    ('30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'PLAT', 'Platform Revamp', 'Core platform modernization', '20000000-0000-0000-0000-000000000001', 'active', 250000.00, DATE '2026-01-15', DATE '2027-06-30'),
    ('30000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000002', 'MOBL', 'Mobile App', 'Cross-platform mobile client', '20000000-0000-0000-0000-000000000003', 'on_hold', 90000.00, DATE '2026-03-01', NULL);
INSERT INTO app_core.tasks (id, project_id, number, title, body, priority, state, assignee_id, estimate_hours, metadata, created_by, completed_at) VALUES
    ('40000000-0000-0000-0000-000000000001', '30000000-0000-0000-0000-000000000001', 1, 'Design new auth flow', 'Replace legacy session tokens', 1, 'in_progress', '20000000-0000-0000-0000-000000000002', 16.50, '{"sprint": 4, "risk": "medium"}'::jsonb, '20000000-0000-0000-0000-000000000001', NULL),
    ('40000000-0000-0000-0000-000000000002', '30000000-0000-0000-0000-000000000001', 2, 'Migrate billing service', NULL, 2, 'done', '20000000-0000-0000-0000-000000000001', 40.00, '{"sprint": 3}'::jsonb, '20000000-0000-0000-0000-000000000001', now()),
    ('40000000-0000-0000-0000-000000000003', '30000000-0000-0000-0000-000000000002', 1, 'Set up CI pipeline', 'Build for iOS and Android', 3, 'todo', NULL, 8.00, '{}'::jsonb, '20000000-0000-0000-0000-000000000003', NULL);
INSERT INTO app_core.tags (id, organization_id, label, color_hex) VALUES
    ('50000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'security', '#E53935'),
    ('50000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000001', 'backend', '#1E88E5'),
    ('50000000-0000-0000-0000-000000000003', '10000000-0000-0000-0000-000000000002', 'mobile', '#43A047');
INSERT INTO app_core.task_tags (task_id, tag_id, tagged_by) VALUES
    ('40000000-0000-0000-0000-000000000001', '50000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001'),
    ('40000000-0000-0000-0000-000000000002', '50000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000001'),
    ('40000000-0000-0000-0000-000000000003', '50000000-0000-0000-0000-000000000003', '20000000-0000-0000-0000-000000000003');
INSERT INTO app_core.comments (id, task_id, parent_id, author_id, body, is_edited) VALUES
    ('60000000-0000-0000-0000-000000000001', '40000000-0000-0000-0000-000000000001', NULL, '20000000-0000-0000-0000-000000000002', 'Draft flow is ready for review.', false),
    ('60000000-0000-0000-0000-000000000002', '40000000-0000-0000-0000-000000000001', '60000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000001', 'Looks good, please add token rotation.', true);
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_readwrite NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readwrite;
GRANT USAGE ON SCHEMA app_core TO app_readonly;
GRANT USAGE ON SCHEMA app_core TO app_readwrite;
GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT ON app_core.v_task_overview TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readwrite;
REVOKE UPDATE, DELETE ON app_core.audit_log FROM app_readwrite;
GRANT INSERT ON app_core.audit_log TO app_readwrite;
COMMIT;