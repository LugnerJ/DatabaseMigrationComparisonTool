DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_owner;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS task_labels;
DROP TABLE IF EXISTS labels;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_memberships;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS organizations;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(200) NOT NULL,
    organization_slug VARCHAR(120) NOT NULL,
    industry VARCHAR(120),
    billing_email VARCHAR(320),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_name_length CHECK (char_length(organization_name) >= 2),
    CONSTRAINT organizations_slug_format CHECK (organization_slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
    CONSTRAINT organizations_slug_unique UNIQUE (organization_slug)
);

CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(160),
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT accounts_email_unique UNIQUE (organization_id, email),
    CONSTRAINT accounts_status_valid
        CHECK (account_status IN ('pending', 'active', 'suspended', 'deactivated')),
    CONSTRAINT accounts_email_format
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_key VARCHAR(30) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(30) NOT NULL DEFAULT 'active',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    start_date DATE,
    target_date DATE,
    budget_amount NUMERIC(18, 2),
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    settings JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_key_unique UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_dates_valid
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date)
);

CREATE TABLE organization_memberships (
    membership_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    membership_role VARCHAR(40) NOT NULL DEFAULT 'member',
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    invited_by BIGINT,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT organization_memberships_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT organization_memberships_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT organization_memberships_inviter_fk
        FOREIGN KEY (invited_by)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT organization_memberships_unique
        UNIQUE (organization_id, account_id),
    CONSTRAINT organization_memberships_role_valid
        CHECK (membership_role IN ('owner', 'administrator', 'member', 'billing'))
);

CREATE TABLE project_memberships (
    project_membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    project_role VARCHAR(40) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT project_memberships_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_memberships_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_memberships_unique
        UNIQUE (project_id, account_id),
    CONSTRAINT project_memberships_role_valid
        CHECK (project_role IN ('manager', 'contributor', 'viewer')),
    CONSTRAINT project_memberships_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    task_number INTEGER NOT NULL,
    title VARCHAR(300) NOT NULL,
    description TEXT,
    task_status VARCHAR(30) NOT NULL DEFAULT 'backlog',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    story_points NUMERIC(6, 2),
    due_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    created_by BIGINT NOT NULL,
    updated_by BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT tasks_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_updater_fk
        FOREIGN KEY (updated_by)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_number_unique
        UNIQUE (project_id, task_number),
    CONSTRAINT tasks_title_valid
        CHECK (char_length(btrim(title)) >= 3),
    CONSTRAINT tasks_status_valid
        CHECK (task_status IN ('backlog', 'ready', 'in_progress', 'blocked', 'review', 'done', 'cancelled')),
    CONSTRAINT tasks_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT tasks_points_valid
        CHECK (story_points IS NULL OR story_points >= 0),
    CONSTRAINT tasks_completion_valid
        CHECK (completed_at IS NULL OR task_status IN ('done', 'cancelled'))
);

CREATE TABLE task_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    assignment_role VARCHAR(40) NOT NULL DEFAULT 'assignee',
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at TIMESTAMPTZ,
    CONSTRAINT task_assignments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_assignments_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_assignments_unique
        UNIQUE (task_id, account_id),
    CONSTRAINT task_assignments_role_valid
        CHECK (assignment_role IN ('assignee', 'reviewer', 'watcher')),
    CONSTRAINT task_assignments_dates_valid
        CHECK (unassigned_at IS NULL OR unassigned_at >= assigned_at)
);

CREATE TABLE comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_id BIGINT NOT NULL,
    parent_comment_id BIGINT,
    comment_body TEXT NOT NULL,
    edited_at TIMESTAMPTZ,
    deleted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT comments_author_fk
        FOREIGN KEY (author_id)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT comments_parent_fk
        FOREIGN KEY (parent_comment_id)
        REFERENCES comments (comment_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT comments_body_valid
        CHECK (char_length(btrim(comment_body)) >= 1)
);

CREATE TABLE labels (
    label_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    label_name VARCHAR(80) NOT NULL,
    label_color CHAR(7) NOT NULL DEFAULT '#64748B',
    description VARCHAR(300),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT labels_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT labels_unique
        UNIQUE (organization_id, label_name),
    CONSTRAINT labels_color_format
        CHECK (label_color ~ '^#[0-9A-Fa-f]{6}$')
);

CREATE TABLE task_labels (
    task_id BIGINT NOT NULL,
    label_id BIGINT NOT NULL,
    applied_by BIGINT NOT NULL,
    applied_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, label_id),
    CONSTRAINT task_labels_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_labels_label_fk
        FOREIGN KEY (label_id)
        REFERENCES labels (label_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_labels_applier_fk
        FOREIGN KEY (applied_by)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE task_dependencies (
    predecessor_task_id BIGINT NOT NULL,
    successor_task_id BIGINT NOT NULL,
    dependency_type VARCHAR(30) NOT NULL DEFAULT 'blocks',
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (predecessor_task_id, successor_task_id),
    CONSTRAINT task_dependencies_predecessor_fk
        FOREIGN KEY (predecessor_task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_dependencies_successor_fk
        FOREIGN KEY (successor_task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_dependencies_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT task_dependencies_type_valid
        CHECK (dependency_type IN ('blocks', 'relates_to', 'duplicates')),
    CONSTRAINT task_dependencies_not_self
        CHECK (predecessor_task_id <> successor_task_id)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    actor_account_id BIGINT,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT NOT NULL,
    event_action VARCHAR(80) NOT NULL,
    previous_values JSONB,
    new_values JSONB,
    request_identifier UUID,
    client_ip_address VARCHAR(45),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_account_id)
        REFERENCES accounts (account_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_entity_valid
        CHECK (entity_id > 0),
    CONSTRAINT audit_events_action_valid
        CHECK (char_length(btrim(event_action)) >= 2)
);

CREATE INDEX organizations_active_idx
    ON organizations (organization_id)
    WHERE active = TRUE;

CREATE INDEX accounts_organization_status_idx
    ON accounts (organization_id, account_status);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status);

CREATE INDEX projects_target_date_idx
    ON projects (target_date)
    WHERE project_status IN ('planned', 'active');

CREATE INDEX organization_memberships_account_idx
    ON organization_memberships (account_id, active);

CREATE INDEX project_memberships_account_idx
    ON project_memberships (account_id, active);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, priority_level);

CREATE INDEX tasks_due_at_idx
    ON tasks (due_at)
    WHERE due_at IS NOT NULL
      AND task_status NOT IN ('done', 'cancelled');

CREATE INDEX task_assignments_account_active_idx
    ON task_assignments (account_id, unassigned_at)
    WHERE unassigned_at IS NULL;

CREATE INDEX comments_task_created_idx
    ON comments (task_id, created_at);

CREATE INDEX labels_organization_name_idx
    ON labels (organization_id, label_name);

CREATE INDEX task_labels_label_idx
    ON task_labels (label_id, task_id);

CREATE INDEX task_dependencies_successor_idx
    ON task_dependencies (successor_task_id);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_owner;
GRANT ALL PRIVILEGES ON TABLE accounts TO app_owner;
GRANT ALL PRIVILEGES ON TABLE organization_memberships TO app_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO app_owner;
GRANT ALL PRIVILEGES ON TABLE project_memberships TO app_owner;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_owner;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE comments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE labels TO app_owner;
GRANT ALL PRIVILEGES ON TABLE task_labels TO app_owner;
GRANT ALL PRIVILEGES ON TABLE task_dependencies TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON accounts TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_memberships TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON labels TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_labels TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_dependencies TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO app_admin;

GRANT SELECT, INSERT, UPDATE ON accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON labels TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_labels TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_dependencies TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;
GRANT SELECT ON organizations TO app_writer;
GRANT SELECT ON organization_memberships TO app_writer;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON accounts TO app_readonly;
GRANT SELECT ON organization_memberships TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_memberships TO app_readonly;
GRANT SELECT ON tasks TO app_readonly;
GRANT SELECT ON task_assignments TO app_readonly;
GRANT SELECT ON comments TO app_readonly;
GRANT SELECT ON labels TO app_readonly;
GRANT SELECT ON task_labels TO app_readonly;
GRANT SELECT ON task_dependencies TO app_readonly;
GRANT SELECT ON audit_events TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_admin;
GRANT app_admin TO app_owner;