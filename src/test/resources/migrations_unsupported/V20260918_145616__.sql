DROP VIEW IF EXISTS v_project_activity;
DROP VIEW IF EXISTS v_customer_account_summary;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS project_member;
DROP TABLE IF EXISTS project_task;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS account_contact;
DROP TABLE IF EXISTS contact;
DROP TABLE IF EXISTS account;
DROP TABLE IF EXISTS application_setting;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE application_setting (
    setting_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    setting_key varchar(160) NOT NULL,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT application_setting_key_unique UNIQUE (setting_key),
    CONSTRAINT application_setting_key_nonempty CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_setting_value_nonempty CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE account (
    account_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    external_reference varchar(120),
    legal_name varchar(240) NOT NULL,
    display_name varchar(240) NOT NULL,
    account_status varchar(32) NOT NULL DEFAULT 'active',
    industry_code varchar(32),
    annual_revenue numeric(18,2),
    employee_count integer,
    opened_on date NOT NULL DEFAULT current_date,
    closed_on date,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT account_external_reference_unique UNIQUE (external_reference),
    CONSTRAINT account_status_valid CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT account_name_nonempty CHECK (length(btrim(legal_name)) > 0),
    CONSTRAINT account_display_name_nonempty CHECK (length(btrim(display_name)) > 0),
    CONSTRAINT account_revenue_nonnegative CHECK (annual_revenue IS NULL OR annual_revenue >= 0),
    CONSTRAINT account_employee_count_valid CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT account_dates_valid CHECK (closed_on IS NULL OR closed_on >= opened_on)
);

CREATE TABLE contact (
    contact_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES account(account_id) ON DELETE CASCADE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(64),
    job_title varchar(160),
    is_primary boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    preferred_channel varchar(24) NOT NULL DEFAULT 'email',
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT contact_email_format CHECK (position('@' IN email) > 1),
    CONSTRAINT contact_preferred_channel_valid CHECK (preferred_channel IN ('email', 'phone', 'sms', 'mail')),
    CONSTRAINT contact_name_nonempty CHECK (length(btrim(first_name)) > 0 AND length(btrim(last_name)) > 0),
    CONSTRAINT contact_email_unique_per_account UNIQUE (account_id, email)
);

CREATE TABLE account_contact (
    account_contact_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES account(account_id) ON DELETE CASCADE,
    contact_id bigint NOT NULL REFERENCES contact(contact_id) ON DELETE CASCADE,
    relationship_type varchar(64) NOT NULL DEFAULT 'stakeholder',
    relationship_notes text,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    assigned_by varchar(160),
    CONSTRAINT account_contact_unique UNIQUE (account_id, contact_id),
    CONSTRAINT account_contact_relationship_nonempty CHECK (length(btrim(relationship_type)) > 0)
);

CREATE TABLE project (
    project_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint NOT NULL REFERENCES account(account_id) ON DELETE CASCADE,
    project_code varchar(64) NOT NULL,
    project_name varchar(240) NOT NULL,
    project_status varchar(32) NOT NULL DEFAULT 'planned',
    priority smallint NOT NULL DEFAULT 3,
    start_date date,
    target_date date,
    completed_date date,
    budget numeric(18,2),
    project_description text,
    created_by varchar(160) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT project_code_unique_per_account UNIQUE (account_id, project_code),
    CONSTRAINT project_status_valid CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT project_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT project_budget_valid CHECK (budget IS NULL OR budget >= 0),
    CONSTRAINT project_dates_valid CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT project_completion_valid CHECK (completed_date IS NULL OR completed_date >= start_date)
);

CREATE TABLE project_task (
    task_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES project(project_id) ON DELETE CASCADE,
    parent_task_id bigint REFERENCES project_task(task_id) ON DELETE SET NULL,
    task_code varchar(64) NOT NULL,
    task_title varchar(240) NOT NULL,
    task_description text,
    task_status varchar(32) NOT NULL DEFAULT 'open',
    priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(10,2),
    actual_hours numeric(10,2),
    assigned_to varchar(160),
    due_date date,
    completed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT project_task_code_unique UNIQUE (project_id, task_code),
    CONSTRAINT project_task_status_valid CHECK (task_status IN ('open', 'in_progress', 'blocked', 'done', 'cancelled')),
    CONSTRAINT project_task_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT project_task_estimated_hours_valid CHECK (estimated_hours IS NULL OR estimated_hours >= 0),
    CONSTRAINT project_task_actual_hours_valid CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT project_task_completion_valid CHECK (completed_at IS NULL OR task_status IN ('done', 'cancelled'))
);

CREATE TABLE project_member (
    project_member_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES project(project_id) ON DELETE CASCADE,
    member_email varchar(320) NOT NULL,
    member_name varchar(240) NOT NULL,
    member_role varchar(48) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at date NOT NULL DEFAULT current_date,
    left_at date,
    is_active boolean NOT NULL DEFAULT true,
    CONSTRAINT project_member_unique UNIQUE (project_id, member_email),
    CONSTRAINT project_member_email_format CHECK (position('@' IN member_email) > 1),
    CONSTRAINT project_member_role_valid CHECK (member_role IN ('owner', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_member_allocation_valid CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_member_dates_valid CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE audit_event (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint REFERENCES account(account_id) ON DELETE SET NULL,
    project_id bigint REFERENCES project(project_id) ON DELETE SET NULL,
    event_type varchar(80) NOT NULL,
    event_source varchar(120) NOT NULL,
    actor_identifier varchar(240),
    event_message text NOT NULL,
    event_payload json,
    severity varchar(16) NOT NULL DEFAULT 'info',
    occurred_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT audit_event_type_nonempty CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_source_nonempty CHECK (length(btrim(event_source)) > 0),
    CONSTRAINT audit_event_severity_valid CHECK (severity IN ('debug', 'info', 'notice', 'warning', 'error', 'critical'))
);

CREATE INDEX account_status_idx
    ON account (account_status, updated_at DESC);

CREATE INDEX contact_account_active_idx
    ON contact (account_id, is_active, last_name, first_name);

CREATE INDEX project_account_status_idx
    ON project (account_id, project_status, target_date);

CREATE INDEX project_task_project_status_idx
    ON project_task (project_id, task_status, due_date);

CREATE INDEX project_member_email_idx
    ON project_member (lower(member_email));

CREATE INDEX audit_event_account_time_idx
    ON audit_event (account_id, occurred_at DESC);

CREATE INDEX audit_event_project_time_idx
    ON audit_event (project_id, occurred_at DESC);

CREATE VIEW v_customer_account_summary AS
SELECT
    a.account_id,
    a.external_reference,
    a.legal_name,
    a.display_name,
    a.account_status,
    a.industry_code,
    a.annual_revenue,
    a.employee_count,
    count(DISTINCT c.contact_id) AS contact_count,
    count(DISTINCT p.project_id) AS project_count,
    count(DISTINCT CASE WHEN p.project_status = 'active' THEN p.project_id END) AS active_project_count,
    count(DISTINCT CASE WHEN t.task_status IN ('open', 'in_progress', 'blocked') THEN t.task_id END) AS outstanding_task_count,
    coalesce(sum(CASE WHEN p.project_status IN ('planned', 'active', 'paused') THEN p.budget ELSE 0 END), 0)::numeric(18,2) AS open_project_budget,
    max(p.updated_at) AS most_recent_project_update,
    CASE
        WHEN a.account_status = 'closed' THEN 'inactive'
        WHEN count(DISTINCT CASE WHEN p.project_status = 'active' THEN p.project_id END) > 0 THEN 'engaged'
        WHEN count(DISTINCT p.project_id) > 0 THEN 'existing'
        ELSE 'new'
    END AS engagement_segment
FROM account a
LEFT JOIN contact c
    ON c.account_id = a.account_id
   AND c.is_active = true
LEFT JOIN project p
    ON p.account_id = a.account_id
LEFT JOIN project_task t
    ON t.project_id = p.project_id
GROUP BY
    a.account_id,
    a.external_reference,
    a.legal_name,
    a.display_name,
    a.account_status,
    a.industry_code,
    a.annual_revenue,
    a.employee_count;

CREATE VIEW v_project_activity AS
SELECT
    p.project_id,
    p.account_id,
    a.display_name AS account_name,
    p.project_code,
    p.project_name,
    p.project_status,
    p.priority,
    p.start_date,
    p.target_date,
    p.budget,
    count(t.task_id) AS total_task_count,
    count(t.task_id) FILTER (WHERE t.task_status = 'done') AS completed_task_count,
    count(t.task_id) FILTER (WHERE t.task_status IN ('open', 'in_progress', 'blocked')) AS pending_task_count,
    count(t.task_id) FILTER (WHERE t.task_status = 'blocked') AS blocked_task_count,
    coalesce(sum(t.estimated_hours), 0)::numeric(10,2) AS estimated_hours,
    coalesce(sum(t.actual_hours), 0)::numeric(10,2) AS actual_hours,
    round(
        CASE
            WHEN coalesce(sum(t.estimated_hours), 0) = 0 THEN 0
            ELSE coalesce(sum(t.actual_hours), 0) / sum(t.estimated_hours) * 100
        END,
        2
    ) AS effort_consumption_percent,
    CASE
        WHEN p.project_status IN ('completed', 'cancelled') THEN 'closed'
        WHEN p.target_date IS NOT NULL AND p.target_date < current_date THEN 'overdue'
        WHEN count(t.task_id) FILTER (WHERE t.task_status = 'blocked') > 0 THEN 'at_risk'
        WHEN count(t.task_id) FILTER (WHERE t.task_status IN ('open', 'in_progress')) = 0 THEN 'ready_for_review'
        ELSE 'on_track'
    END AS delivery_health
FROM project p
JOIN account a
    ON a.account_id = p.account_id
LEFT JOIN project_task t
    ON t.project_id = p.project_id
GROUP BY
    p.project_id,
    p.account_id,
    a.display_name,
    p.project_code,
    p.project_name,
    p.project_status,
    p.priority,
    p.start_date,
    p.target_date,
    p.budget;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON application_setting TO app_reader;
GRANT SELECT ON account TO app_reader;
GRANT SELECT ON contact TO app_reader;
GRANT SELECT ON account_contact TO app_reader;
GRANT SELECT ON project TO app_reader;
GRANT SELECT ON project_task TO app_reader;
GRANT SELECT ON project_member TO app_reader;
GRANT SELECT ON audit_event TO app_reader;
GRANT SELECT ON v_customer_account_summary TO app_reader;
GRANT SELECT ON v_project_activity TO app_reader;

GRANT SELECT, INSERT, UPDATE ON application_setting TO app_writer;
GRANT SELECT, INSERT, UPDATE ON account TO app_writer;
GRANT SELECT, INSERT, UPDATE ON contact TO app_writer;
GRANT SELECT, INSERT, UPDATE ON account_contact TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project_task TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project_member TO app_writer;
GRANT SELECT, INSERT ON audit_event TO app_writer;
GRANT SELECT ON v_customer_account_summary TO app_writer;
GRANT SELECT ON v_project_activity TO app_writer;

GRANT ALL PRIVILEGES ON application_setting TO app_admin;
GRANT ALL PRIVILEGES ON account TO app_admin;
GRANT ALL PRIVILEGES ON contact TO app_admin;
GRANT ALL PRIVILEGES ON account_contact TO app_admin;
GRANT ALL PRIVILEGES ON project TO app_admin;
GRANT ALL PRIVILEGES ON project_task TO app_admin;
GRANT ALL PRIVILEGES ON project_member TO app_admin;
GRANT ALL PRIVILEGES ON audit_event TO app_admin;
GRANT SELECT ON v_customer_account_summary TO app_admin;
GRANT SELECT ON v_project_activity TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;