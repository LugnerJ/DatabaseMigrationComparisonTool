DROP VIEW IF EXISTS project_activity_summary;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS invoices;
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
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE organizations
(
    organization_id bigserial
        CONSTRAINT organizations_pkey PRIMARY KEY,
    organization_code varchar(40)
        CONSTRAINT organizations_code_not_blank
        CHECK (length(btrim(organization_code)) > 0),
    organization_name varchar(200)
        CONSTRAINT organizations_name_not_blank
        CHECK (length(btrim(organization_name)) > 0),
    legal_name varchar(300),
    billing_email varchar(320),
    active boolean NOT NULL DEFAULT true,
    metadata text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT organizations_code_unique UNIQUE (organization_code),
    CONSTRAINT organizations_email_shape
        CHECK
        (
            billing_email IS NULL
            OR billing_email ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'
        ),
    CONSTRAINT organizations_dates_consistent
        CHECK (updated_at >= created_at)
);

CREATE TABLE app_users
(
    user_id bigserial
        CONSTRAINT app_users_pkey PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_subject varchar(255),
    username varchar(120) NOT NULL,
    display_name varchar(200) NOT NULL,
    email varchar(320) NOT NULL,
    password_changed_at timestamptz,
    last_login_at timestamptz,
    is_active boolean NOT NULL DEFAULT true,
    preferences text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT app_users_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT app_users_username_unique
        UNIQUE (organization_id, username),
    CONSTRAINT app_users_email_unique
        UNIQUE (organization_id, email),
    CONSTRAINT app_users_subject_unique
        UNIQUE (external_subject),
    CONSTRAINT app_users_username_not_blank
        CHECK (length(btrim(username)) > 0),
    CONSTRAINT app_users_email_shape
        CHECK (email ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'),
    CONSTRAINT app_users_login_order
        CHECK (last_login_at IS NULL OR last_login_at >= created_at)
);

CREATE TABLE projects
(
    project_id bigserial
        CONSTRAINT projects_pkey PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_key varchar(32) NOT NULL,
    project_name varchar(200) NOT NULL,
    description text,
    status varchar(24) NOT NULL DEFAULT 'planned',
    priority smallint NOT NULL DEFAULT 3,
    budget numeric(18,2),
    start_date date,
    target_date date,
    archived_at timestamptz,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT projects_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT projects_creator_fkey
        FOREIGN KEY (created_by)
        REFERENCES app_users (user_id),
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_valid
        CHECK
        (
            status IN
            (
                'planned',
                'active',
                'paused',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT projects_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_valid
        CHECK (budget IS NULL OR budget >= 0),
    CONSTRAINT projects_date_order
        CHECK
        (
            target_date IS NULL
            OR start_date IS NULL
            OR target_date >= start_date
        ),
    CONSTRAINT projects_archived_status
        CHECK
        (
            archived_at IS NULL
            OR status IN ('completed', 'cancelled')
        )
);

CREATE TABLE tasks
(
    task_id bigserial
        CONSTRAINT tasks_pkey PRIMARY KEY,
    project_id bigint NOT NULL,
    assigned_user_id bigint,
    parent_task_id bigint,
    task_key varchar(40) NOT NULL,
    title varchar(300) NOT NULL,
    details text,
    status varchar(24) NOT NULL DEFAULT 'open',
    priority smallint NOT NULL DEFAULT 3,
    estimate_hours numeric(10,2),
    actual_hours numeric(10,2),
    due_at timestamptz,
    completed_at timestamptz,
    labels text[] NOT NULL DEFAULT '{}'::text[],
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT tasks_project_fkey
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT tasks_assignee_fkey
        FOREIGN KEY (assigned_user_id)
        REFERENCES app_users (user_id),
    CONSTRAINT tasks_parent_fkey
        FOREIGN KEY (parent_task_id)
        REFERENCES tasks (task_id),
    CONSTRAINT tasks_key_unique
        UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_valid
        CHECK
        (
            status IN
            (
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
    CONSTRAINT tasks_estimate_valid
        CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    CONSTRAINT tasks_actual_valid
        CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT tasks_completion_consistency
        CHECK
        (
            (
                status IN ('done', 'cancelled')
                AND completed_at IS NOT NULL
            )
            OR
            (
                status NOT IN ('done', 'cancelled')
                AND completed_at IS NULL
            )
        ),
    CONSTRAINT tasks_title_not_blank
        CHECK (length(btrim(title)) > 0)
);

CREATE TABLE task_comments
(
    comment_id bigserial
        CONSTRAINT task_comments_pkey PRIMARY KEY,
    task_id bigint NOT NULL,
    author_id bigint NOT NULL,
    parent_comment_id bigint,
    comment_body text NOT NULL,
    edited_at timestamptz,
    deleted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT task_comments_task_fkey
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id),
    CONSTRAINT task_comments_author_fkey
        FOREIGN KEY (author_id)
        REFERENCES app_users (user_id),
    CONSTRAINT task_comments_parent_fkey
        FOREIGN KEY (parent_comment_id)
        REFERENCES task_comments (comment_id),
    CONSTRAINT task_comments_body_not_blank
        CHECK (length(btrim(comment_body)) > 0),
    CONSTRAINT task_comments_edit_order
        CHECK (edited_at IS NULL OR edited_at >= created_at),
    CONSTRAINT task_comments_delete_order
        CHECK (deleted_at IS NULL OR deleted_at >= created_at)
);

CREATE TABLE invoices
(
    invoice_id bigserial
        CONSTRAINT invoices_pkey PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_id bigint,
    invoice_number varchar(64) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issued_on date,
    due_on date,
    paid_on date,
    notes text,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT invoices_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT invoices_project_fkey
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_currency_shape
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_amounts_nonnegative
        CHECK
        (
            subtotal >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT invoices_total_calculation
        CHECK (total_amount = subtotal + tax_amount - discount_amount),
    CONSTRAINT invoices_status_valid
        CHECK
        (
            invoice_status IN
            (
                'draft',
                'issued',
                'partially_paid',
                'paid',
                'void'
            )
        ),
    CONSTRAINT invoices_date_order
        CHECK
        (
            due_on IS NULL
            OR issued_on IS NULL
            OR due_on >= issued_on
        ),
    CONSTRAINT invoices_paid_order
        CHECK
        (
            paid_on IS NULL
            OR issued_on IS NULL
            OR paid_on >= issued_on
        )
);

CREATE TABLE audit_events
(
    audit_event_id bigserial
        CONSTRAINT audit_events_pkey PRIMARY KEY,
    organization_id bigint,
    actor_user_id bigint,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    event_action varchar(80) NOT NULL,
    request_id varchar(128),
    client_address text,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT audit_events_organization_fkey
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_actor_fkey
        FOREIGN KEY (actor_user_id)
        REFERENCES app_users (user_id),
    CONSTRAINT audit_events_entity_type_not_blank
        CHECK (length(btrim(entity_type)) > 0),
    CONSTRAINT audit_events_action_not_blank
        CHECK (length(btrim(event_action)) > 0),
    CONSTRAINT audit_events_entity_id_valid
        CHECK (entity_id IS NULL OR entity_id > 0)
);

CREATE INDEX organizations_active_name_idx
    ON organizations (active, organization_name);

CREATE INDEX app_users_organization_active_idx
    ON app_users (organization_id, is_active, username);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, status, priority DESC);

CREATE INDEX tasks_project_status_due_idx
    ON tasks (project_id, status, due_at);

CREATE INDEX tasks_assignee_status_idx
    ON tasks (assigned_user_id, status)
    WHERE assigned_user_id IS NOT NULL;

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at DESC);

CREATE INDEX invoices_organization_status_due_idx
    ON invoices (organization_id, invoice_status, due_on);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE VIEW project_activity_summary AS
SELECT
    p.project_id,
    p.organization_id,
    p.project_key,
    p.project_name,
    p.status AS project_status,
    count(DISTINCT t.task_id) AS task_count,
    count(DISTINCT t.task_id)
        FILTER (WHERE t.status = 'done') AS completed_task_count,
    count(DISTINCT tc.comment_id) AS comment_count,
    max(GREATEST(t.updated_at, tc.created_at)) AS last_activity_at
FROM projects AS p
LEFT JOIN tasks AS t
    ON t.project_id = p.project_id
LEFT JOIN task_comments AS tc
    ON tc.task_id = t.task_id
GROUP BY
    p.project_id,
    p.organization_id,
    p.project_key,
    p.project_name,
    p.status;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_auditor;

GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON app_users TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON tasks TO app_reader;
GRANT SELECT ON task_comments TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON project_activity_summary TO app_reader;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT ON project_activity_summary TO app_writer;

GRANT SELECT ON organizations TO app_auditor;
GRANT SELECT ON app_users TO app_auditor;
GRANT SELECT ON projects TO app_auditor;
GRANT SELECT ON tasks TO app_auditor;
GRANT SELECT ON task_comments TO app_auditor;
GRANT SELECT ON invoices TO app_auditor;
GRANT SELECT ON audit_events TO app_auditor;
GRANT SELECT ON project_activity_summary TO app_auditor;

GRANT INSERT ON audit_events TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_auditor;

REVOKE INSERT, UPDATE, DELETE ON audit_events FROM app_reader;
REVOKE INSERT, UPDATE, DELETE ON audit_events FROM app_auditor;
REVOKE DELETE ON organizations FROM app_writer;
REVOKE DELETE ON app_users FROM app_writer;
REVOKE DELETE ON projects FROM app_writer;
REVOKE DELETE ON tasks FROM app_writer;
REVOKE DELETE ON task_comments FROM app_writer;
REVOKE DELETE ON invoices FROM app_writer;