DROP VIEW IF EXISTS project_financial_summary;
DROP VIEW IF EXISTS task_activity_summary;
DROP VIEW IF EXISTS organization_dashboard;

DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS account_profiles;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_auditor;

CREATE ROLE migration_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE organizations (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(240) NOT NULL,
    legal_name varchar(300),
    industry varchar(120),
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE account_profiles (
    account_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    external_reference varchar(160) NOT NULL,
    display_name varchar(180) NOT NULL,
    email_address varchar(320) NOT NULL,
    department_name varchar(160),
    job_title varchar(160),
    profile_status varchar(32) NOT NULL DEFAULT 'active',
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_reference),
    UNIQUE (organization_id, email_address)
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    project_key varchar(40) NOT NULL,
    project_name varchar(220) NOT NULL,
    project_description text,
    project_status varchar(32) NOT NULL DEFAULT 'planned',
    priority_level smallint NOT NULL DEFAULT 3,
    budget_amount numeric(18,2) NOT NULL DEFAULT 0,
    budget_currency char(3) NOT NULL DEFAULT 'USD',
    start_date date,
    target_date date,
    completed_at timestamptz,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_by bigint REFERENCES account_profiles (account_id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_key)
);

CREATE TABLE tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects (project_id),
    parent_task_id bigint REFERENCES tasks (task_id),
    assigned_account_id bigint REFERENCES account_profiles (account_id),
    task_key varchar(48) NOT NULL,
    task_title varchar(260) NOT NULL,
    task_description text,
    task_status varchar(32) NOT NULL DEFAULT 'open',
    priority_level smallint NOT NULL DEFAULT 3,
    estimated_minutes integer NOT NULL DEFAULT 0,
    actual_minutes integer NOT NULL DEFAULT 0,
    due_at timestamptz,
    started_at timestamptz,
    completed_at timestamptz,
    labels jsonb NOT NULL DEFAULT '[]'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, task_key)
);

CREATE TABLE task_comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks (task_id),
    author_account_id bigint REFERENCES account_profiles (account_id),
    comment_body text NOT NULL,
    visibility varchar(24) NOT NULL DEFAULT 'internal',
    edited_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organizations (organization_id),
    actor_account_id bigint REFERENCES account_profiles (account_id),
    event_type varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    request_identifier uuid,
    source_ip_text varchar(64),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tags (
    tag_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    tag_name varchar(80) NOT NULL,
    tag_color varchar(16),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, tag_name)
);

CREATE TABLE task_tags (
    task_id bigint NOT NULL REFERENCES tasks (task_id),
    tag_id bigint NOT NULL REFERENCES tags (tag_id),
    applied_by bigint REFERENCES account_profiles (account_id),
    applied_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, tag_id)
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations (organization_id),
    project_id bigint REFERENCES projects (project_id),
    invoice_number varchar(80) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    billing_period_start date NOT NULL,
    billing_period_end date NOT NULL,
    issued_on date,
    due_on date,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices (invoice_id),
    project_id bigint REFERENCES projects (project_id),
    description varchar(300) NOT NULL,
    quantity numeric(14,3) NOT NULL DEFAULT 1,
    unit_price numeric(18,2) NOT NULL DEFAULT 0,
    line_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX organizations_active_idx
    ON organizations (active, organization_name);

CREATE INDEX account_profiles_organization_status_idx
    ON account_profiles (organization_id, profile_status, display_name);

CREATE INDEX account_profiles_email_lower_idx
    ON account_profiles (lower(email_address));

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status, priority_level);

CREATE INDEX projects_target_date_idx
    ON projects (target_date, project_status);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, priority_level, due_at);

CREATE INDEX tasks_assignee_status_idx
    ON tasks (assigned_account_id, task_status, due_at);

CREATE INDEX tasks_parent_task_idx
    ON tasks (parent_task_id);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at DESC);

CREATE INDEX audit_events_organization_occurred_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_entity_lookup_idx
    ON audit_events (entity_type, entity_id, occurred_at DESC);

CREATE INDEX tags_organization_name_idx
    ON tags (organization_id, lower(tag_name));

CREATE INDEX invoices_organization_status_due_idx
    ON invoices (organization_id, invoice_status, due_on);

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id, project_id);

CREATE INDEX projects_attributes_gin_idx
    ON projects USING gin (attributes);

CREATE INDEX tasks_labels_gin_idx
    ON tasks USING gin (labels);

CREATE INDEX audit_events_payload_gin_idx
    ON audit_events USING gin (event_payload);

CREATE VIEW organization_dashboard AS
SELECT
    o.organization_id,
    o.organization_code,
    o.organization_name,
    o.country_code,
    o.active,
    count(DISTINCT ap.account_id) AS account_count,
    count(DISTINCT p.project_id) AS project_count,
    count(DISTINCT t.task_id) AS task_count,
    count(
        DISTINCT CASE
            WHEN t.task_status IN ('open', 'in_progress', 'blocked')
            THEN t.task_id
        END
    ) AS unresolved_task_count,
    coalesce(sum(i.total_amount), 0::numeric) AS invoiced_amount,
    max(t.updated_at) AS latest_task_change,
    max(i.updated_at) AS latest_invoice_change
FROM organizations AS o
LEFT JOIN account_profiles AS ap
    ON ap.organization_id = o.organization_id
LEFT JOIN projects AS p
    ON p.organization_id = o.organization_id
LEFT JOIN tasks AS t
    ON t.project_id = p.project_id
LEFT JOIN invoices AS i
    ON i.organization_id = o.organization_id
GROUP BY
    o.organization_id,
    o.organization_code,
    o.organization_name,
    o.country_code,
    o.active;

CREATE VIEW task_activity_summary AS
SELECT
    t.task_id,
    t.task_key,
    t.task_title,
    t.task_status,
    t.priority_level,
    p.project_id,
    p.project_key,
    p.project_name,
    o.organization_id,
    o.organization_code,
    assigned.display_name AS assigned_to,
    count(DISTINCT tc.comment_id) AS comment_count,
    count(DISTINCT tt.tag_id) AS tag_count,
    max(tc.created_at) AS latest_comment_at,
    greatest(
        t.updated_at,
        coalesce(max(tc.created_at), t.updated_at)
    ) AS latest_activity_at,
    CASE
        WHEN t.completed_at IS NOT NULL THEN
            extract(
                epoch FROM (t.completed_at - t.created_at)
            ) / 3600.0
        WHEN t.due_at IS NOT NULL
             AND t.due_at < CURRENT_TIMESTAMP THEN
            extract(
                epoch FROM (CURRENT_TIMESTAMP - t.due_at)
            ) / 3600.0
        ELSE 0.0
    END AS elapsed_or_overdue_hours
FROM tasks AS t
JOIN projects AS p
    ON p.project_id = t.project_id
JOIN organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN account_profiles AS assigned
    ON assigned.account_id = t.assigned_account_id
LEFT JOIN task_comments AS tc
    ON tc.task_id = t.task_id
LEFT JOIN task_tags AS tt
    ON tt.task_id = t.task_id
GROUP BY
    t.task_id,
    t.task_key,
    t.task_title,
    t.task_status,
    t.priority_level,
    t.created_at,
    t.updated_at,
    t.completed_at,
    t.due_at,
    p.project_id,
    p.project_key,
    p.project_name,
    o.organization_id,
    o.organization_code,
    assigned.display_name;

CREATE VIEW project_financial_summary AS
SELECT
    p.project_id,
    p.project_key,
    p.project_name,
    p.project_status,
    o.organization_id,
    o.organization_code,
    p.budget_amount,
    p.budget_currency,
    coalesce(sum(i.total_amount), 0::numeric) AS invoiced_amount,
    coalesce(sum(il.line_amount), 0::numeric) AS line_amount,
    p.budget_amount - coalesce(sum(i.total_amount), 0::numeric)
        AS remaining_budget,
    CASE
        WHEN p.budget_amount = 0 THEN 0::numeric
        ELSE round(
            coalesce(sum(i.total_amount), 0::numeric)
            / p.budget_amount * 100,
            2
        )
    END AS budget_utilization_percent,
    count(DISTINCT i.invoice_id) AS invoice_count,
    max(i.issued_on) AS latest_issue_date
FROM projects AS p
JOIN organizations AS o
    ON o.organization_id = p.organization_id
LEFT JOIN invoices AS i
    ON i.project_id = p.project_id
LEFT JOIN invoice_lines AS il
    ON il.invoice_id = i.invoice_id
GROUP BY
    p.project_id,
    p.project_key,
    p.project_name,
    p.project_status,
    o.organization_id,
    o.organization_code,
    p.budget_amount,
    p.budget_currency;

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_auditor;

GRANT SELECT ON organizations TO migration_reader;
GRANT SELECT ON account_profiles TO migration_reader;
GRANT SELECT ON projects TO migration_reader;
GRANT SELECT ON tasks TO migration_reader;
GRANT SELECT ON task_comments TO migration_reader;
GRANT SELECT ON audit_events TO migration_reader;
GRANT SELECT ON tags TO migration_reader;
GRANT SELECT ON task_tags TO migration_reader;
GRANT SELECT ON invoices TO migration_reader;
GRANT SELECT ON invoice_lines TO migration_reader;
GRANT SELECT ON organization_dashboard TO migration_reader;
GRANT SELECT ON task_activity_summary TO migration_reader;
GRANT SELECT ON project_financial_summary TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON organizations TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON account_profiles TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON audit_events TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON tags TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON task_tags TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_lines TO migration_writer;
GRANT SELECT ON organization_dashboard TO migration_writer;
GRANT SELECT ON task_activity_summary TO migration_writer;
GRANT SELECT ON project_financial_summary TO migration_writer;

GRANT SELECT ON organizations TO migration_auditor;
GRANT SELECT ON projects TO migration_auditor;
GRANT SELECT ON tasks TO migration_auditor;
GRANT SELECT ON task_comments TO migration_auditor;
GRANT SELECT ON audit_events TO migration_auditor;
GRANT SELECT ON invoices TO migration_auditor;
GRANT SELECT ON invoice_lines TO migration_auditor;
GRANT SELECT ON organization_dashboard TO migration_auditor;
GRANT SELECT ON task_activity_summary TO migration_auditor;
GRANT SELECT ON project_financial_summary TO migration_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reader;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_auditor;