DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS billing_records;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_runtime;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_runtime LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id bigint PRIMARY KEY,
    organization_code varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    industry varchar(120),
    country_code varchar(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    billing_email varchar(320),
    support_email varchar(320),
    is_active boolean NOT NULL DEFAULT true,
    settings json,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT organizations_code_format
        CHECK (organization_code ~ '^[A-Z0-9][A-Z0-9_-]{2,79}$'),
    CONSTRAINT organizations_country_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT organizations_email_length
        CHECK (billing_email IS NULL OR length(billing_email) BETWEEN 6 AND 320),
    CONSTRAINT organizations_dates_valid
        CHECK (updated_at >= created_at)
);

CREATE TABLE accounts (
    account_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_reference varchar(140),
    email varchar(320) NOT NULL,
    full_name varchar(220) NOT NULL,
    preferred_name varchar(120),
    password_digest varchar(255),
    account_status varchar(24) NOT NULL DEFAULT 'pending',
    account_type varchar(24) NOT NULL DEFAULT 'member',
    last_login_at timestamptz,
    email_verified_at timestamptz,
    password_changed_at timestamptz,
    profile_data json,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT accounts_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT accounts_status_valid
        CHECK (account_status IN ('pending', 'active', 'suspended', 'disabled')),
    CONSTRAINT accounts_type_valid
        CHECK (account_type IN ('member', 'manager', 'administrator', 'service')),
    CONSTRAINT accounts_email_valid
        CHECK (position('@' IN email) > 1),
    CONSTRAINT accounts_name_valid
        CHECK (length(btrim(full_name)) >= 2),
    CONSTRAINT accounts_dates_valid
        CHECK (updated_at >= created_at)
);

CREATE TABLE projects (
    project_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_key varchar(32) NOT NULL,
    project_name varchar(180) NOT NULL,
    project_description text,
    project_status varchar(24) NOT NULL DEFAULT 'planned',
    priority smallint NOT NULL DEFAULT 3,
    budget_amount numeric(18,2),
    budget_currency varchar(3) NOT NULL DEFAULT 'USD',
    start_date date,
    target_date date,
    completed_at timestamptz,
    metadata json,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by) REFERENCES accounts (account_id),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_currency_valid
        CHECK (budget_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT projects_dates_valid
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT projects_completion_valid
        CHECK (completed_at IS NULL OR project_status = 'completed')
);

CREATE TABLE project_members (
    project_member_id bigint PRIMARY KEY,
    project_id bigint NOT NULL,
    account_id bigint NOT NULL,
    membership_role varchar(32) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT current_timestamp,
    left_at timestamptz,
    notes text,
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT project_members_account_fk
        FOREIGN KEY (account_id) REFERENCES accounts (account_id),
    CONSTRAINT project_members_role_valid
        CHECK (membership_role IN ('viewer', 'contributor', 'manager', 'owner')),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_valid
        CHECK (left_at IS NULL OR left_at >= joined_at),
    CONSTRAINT project_members_unique_assignment
        UNIQUE (project_id, account_id)
);

CREATE TABLE tasks (
    task_id bigint PRIMARY KEY,
    project_id bigint NOT NULL,
    parent_task_id bigint,
    assigned_account_id bigint,
    task_key varchar(40) NOT NULL,
    title varchar(240) NOT NULL,
    description text,
    task_status varchar(24) NOT NULL DEFAULT 'open',
    task_type varchar(24) NOT NULL DEFAULT 'work',
    priority smallint NOT NULL DEFAULT 3,
    estimate_hours numeric(10,2),
    actual_hours numeric(10,2),
    due_date date,
    started_at timestamptz,
    completed_at timestamptz,
    labels json,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    updated_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id) REFERENCES tasks (task_id),
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_account_id) REFERENCES accounts (account_id),
    CONSTRAINT tasks_status_valid
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'review', 'done', 'cancelled')),
    CONSTRAINT tasks_type_valid
        CHECK (task_type IN ('work', 'bug', 'feature', 'research', 'maintenance')),
    CONSTRAINT tasks_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimate_valid
        CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    CONSTRAINT tasks_actual_valid
        CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT tasks_completion_valid
        CHECK (completed_at IS NULL OR task_status IN ('done', 'cancelled')),
    CONSTRAINT tasks_title_valid
        CHECK (length(btrim(title)) BETWEEN 1 AND 240),
    CONSTRAINT tasks_unique_key
        UNIQUE (project_id, task_key)
);

CREATE TABLE task_comments (
    comment_id bigint PRIMARY KEY,
    task_id bigint NOT NULL,
    author_account_id bigint NOT NULL,
    parent_comment_id bigint,
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    edited_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id) REFERENCES tasks (task_id),
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_account_id) REFERENCES accounts (account_id),
    CONSTRAINT task_comments_parent_fk
        FOREIGN KEY (parent_comment_id) REFERENCES task_comments (comment_id),
    CONSTRAINT task_comments_body_valid
        CHECK (length(btrim(comment_body)) > 0),
    CONSTRAINT task_comments_edit_valid
        CHECK (edited_at IS NULL OR edited_at >= created_at)
);

CREATE TABLE billing_records (
    billing_record_id bigint PRIMARY KEY,
    organization_id bigint NOT NULL,
    project_id bigint,
    invoice_reference varchar(80) NOT NULL,
    billing_period_start date NOT NULL,
    billing_period_end date NOT NULL,
    subtotal numeric(18,2) NOT NULL,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    payment_status varchar(24) NOT NULL DEFAULT 'unpaid',
    issued_at timestamptz,
    due_at timestamptz,
    paid_at timestamptz,
    line_items json,
    created_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT billing_records_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT billing_records_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT billing_records_period_valid
        CHECK (billing_period_end >= billing_period_start),
    CONSTRAINT billing_records_amounts_valid
        CHECK (subtotal >= 0 AND tax_amount >= 0 AND total_amount = subtotal + tax_amount),
    CONSTRAINT billing_records_currency_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT billing_records_status_valid
        CHECK (payment_status IN ('draft', 'unpaid', 'partially_paid', 'paid', 'void')),
    CONSTRAINT billing_records_dates_valid
        CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at),
    CONSTRAINT billing_records_paid_valid
        CHECK (paid_at IS NULL OR payment_status = 'paid'),
    CONSTRAINT billing_records_invoice_unique
        UNIQUE (organization_id, invoice_reference)
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    organization_id bigint,
    account_id bigint,
    project_id bigint,
    event_type varchar(80) NOT NULL,
    event_source varchar(80) NOT NULL,
    entity_type varchar(80),
    entity_id bigint,
    request_id varchar(120),
    ip_address text,
    user_agent text,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT current_timestamp,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_account_fk
        FOREIGN KEY (account_id) REFERENCES accounts (account_id),
    CONSTRAINT audit_events_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT audit_events_type_valid
        CHECK (length(btrim(event_type)) BETWEEN 1 AND 80),
    CONSTRAINT audit_events_source_valid
        CHECK (length(btrim(event_source)) BETWEEN 1 AND 80),
    CONSTRAINT audit_events_entity_valid
        CHECK ((entity_type IS NULL AND entity_id IS NULL) OR
               (entity_type IS NOT NULL AND entity_id IS NOT NULL)),
    CONSTRAINT audit_events_request_valid
        CHECK (request_id IS NULL OR length(request_id) BETWEEN 1 AND 120)
);

CREATE UNIQUE INDEX organizations_display_name_unique
    ON organizations (lower(display_name));

CREATE UNIQUE INDEX accounts_organization_email_unique
    ON accounts (organization_id, lower(email));

CREATE INDEX accounts_status_index
    ON accounts (organization_id, account_status, updated_at);

CREATE INDEX projects_organization_status_index
    ON projects (organization_id, project_status, priority);

CREATE INDEX project_members_account_index
    ON project_members (account_id, membership_role);

CREATE INDEX tasks_project_status_due_index
    ON tasks (project_id, task_status, due_date);

CREATE INDEX tasks_assignee_status_index
    ON tasks (assigned_account_id, task_status);

CREATE INDEX task_comments_task_created_index
    ON task_comments (task_id, created_at);

CREATE INDEX billing_records_organization_period_index
    ON billing_records (organization_id, billing_period_start, billing_period_end);

CREATE INDEX audit_events_organization_occurred_index
    ON audit_events (organization_id, occurred_at);

REVOKE ALL PRIVILEGES ON TABLE organizations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE accounts FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_members FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE billing_records FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON accounts TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON billing_records TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON billing_records TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON accounts TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON project_members TO app_reader;
GRANT SELECT ON tasks TO app_reader;
GRANT SELECT ON task_comments TO app_reader;
GRANT SELECT ON billing_records TO app_reader;
GRANT SELECT ON audit_events TO app_reader;

GRANT app_reader TO app_runtime;
GRANT app_writer TO app_runtime;
GRANT USAGE ON SCHEMA public TO app_runtime;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;