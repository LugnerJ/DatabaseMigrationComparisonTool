DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS api_tokens;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_labels;
DROP TABLE IF EXISTS labels;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id bigint NOT NULL,
    organization_code varchar(40) NOT NULL,
    legal_name varchar(255) NOT NULL,
    display_name varchar(255) NOT NULL,
    billing_email varchar(320) NOT NULL,
    support_email varchar(320),
    industry varchar(120),
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    is_active boolean NOT NULL DEFAULT true,
    settings json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_pkey PRIMARY KEY (organization_id),
    CONSTRAINT organizations_code_key UNIQUE (organization_code),
    CONSTRAINT organizations_billing_email_key UNIQUE (billing_email),
    CONSTRAINT organizations_country_code_check CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT organizations_name_length_check CHECK (length(trim(legal_name)) >= 2),
    CONSTRAINT organizations_timezone_check CHECK (length(trim(timezone_name)) > 0)
);

CREATE TABLE app_users (
    user_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    external_reference varchar(150),
    username varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    job_title varchar(160),
    locale_code varchar(20) NOT NULL DEFAULT 'en-US',
    is_enabled boolean NOT NULL DEFAULT true,
    is_verified boolean NOT NULL DEFAULT false,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_pkey PRIMARY KEY (user_id),
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT app_users_username_key UNIQUE (username),
    CONSTRAINT app_users_email_key UNIQUE (email),
    CONSTRAINT app_users_email_check CHECK (position('@' IN email) > 1),
    CONSTRAINT app_users_name_check CHECK (
        length(trim(first_name)) > 0
        AND length(trim(last_name)) > 0
    )
);

CREATE TABLE projects (
    project_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    project_key varchar(30) NOT NULL,
    project_name varchar(200) NOT NULL,
    project_description text,
    project_status varchar(30) NOT NULL DEFAULT 'planned',
    priority_level smallint NOT NULL DEFAULT 3,
    start_date date,
    target_date date,
    budget_amount numeric(16,2),
    budget_currency char(3),
    archived_at timestamptz,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_pkey PRIMARY KEY (project_id),
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT projects_created_by_fk
        FOREIGN KEY (created_by) REFERENCES app_users (user_id),
    CONSTRAINT projects_organization_key UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_check CHECK (
        project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')
    ),
    CONSTRAINT projects_priority_check CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT projects_dates_check CHECK (
        target_date IS NULL OR start_date IS NULL OR target_date >= start_date
    ),
    CONSTRAINT projects_budget_check CHECK (
        budget_amount IS NULL OR budget_amount >= 0
    )
);

CREATE TABLE project_members (
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    membership_role varchar(40) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    CONSTRAINT project_members_pkey PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT project_members_role_check CHECK (
        membership_role IN ('owner', 'manager', 'contributor', 'reviewer', 'observer')
    ),
    CONSTRAINT project_members_allocation_check CHECK (
        allocation_percent > 0 AND allocation_percent <= 100
    ),
    CONSTRAINT project_members_dates_check CHECK (
        left_at IS NULL OR left_at >= joined_at
    )
);

CREATE TABLE tasks (
    task_id bigint NOT NULL,
    project_id bigint NOT NULL,
    parent_task_id bigint,
    assigned_user_id bigint,
    task_key varchar(40) NOT NULL,
    title varchar(300) NOT NULL,
    details text,
    task_status varchar(30) NOT NULL DEFAULT 'open',
    priority_level smallint NOT NULL DEFAULT 3,
    estimate_hours numeric(10,2),
    actual_hours numeric(10,2),
    due_at timestamptz,
    completed_at timestamptz,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_pkey PRIMARY KEY (task_id),
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id) REFERENCES tasks (task_id),
    CONSTRAINT tasks_assigned_user_fk
        FOREIGN KEY (assigned_user_id) REFERENCES app_users (user_id),
    CONSTRAINT tasks_created_by_fk
        FOREIGN KEY (created_by) REFERENCES app_users (user_id),
    CONSTRAINT tasks_project_key UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_check CHECK (
        task_status IN ('open', 'in_progress', 'blocked', 'review', 'done', 'cancelled')
    ),
    CONSTRAINT tasks_priority_check CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimate_check CHECK (
        estimate_hours IS NULL OR estimate_hours >= 0
    ),
    CONSTRAINT tasks_actual_check CHECK (
        actual_hours IS NULL OR actual_hours >= 0
    ),
    CONSTRAINT tasks_completion_check CHECK (
        completed_at IS NULL OR task_status IN ('done', 'cancelled')
    )
);

CREATE TABLE labels (
    label_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    label_name varchar(80) NOT NULL,
    label_color char(7) NOT NULL DEFAULT '#64748B',
    description varchar(300),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT labels_pkey PRIMARY KEY (label_id),
    CONSTRAINT labels_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT labels_organization_name_key UNIQUE (organization_id, label_name),
    CONSTRAINT labels_color_check CHECK (label_color ~ '^#[0-9A-Fa-f]{6}$')
);

CREATE TABLE task_labels (
    task_id bigint NOT NULL,
    label_id bigint NOT NULL,
    applied_by bigint NOT NULL,
    applied_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_labels_pkey PRIMARY KEY (task_id, label_id),
    CONSTRAINT task_labels_task_fk
        FOREIGN KEY (task_id) REFERENCES tasks (task_id),
    CONSTRAINT task_labels_label_fk
        FOREIGN KEY (label_id) REFERENCES labels (label_id),
    CONSTRAINT task_labels_applied_by_fk
        FOREIGN KEY (applied_by) REFERENCES app_users (user_id)
);

CREATE TABLE task_comments (
    comment_id bigint NOT NULL,
    task_id bigint NOT NULL,
    author_user_id bigint NOT NULL,
    parent_comment_id bigint,
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    edited_at timestamptz,
    deleted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_pkey PRIMARY KEY (comment_id),
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id) REFERENCES tasks (task_id),
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_user_id) REFERENCES app_users (user_id),
    CONSTRAINT task_comments_parent_fk
        FOREIGN KEY (parent_comment_id) REFERENCES task_comments (comment_id),
    CONSTRAINT task_comments_body_check CHECK (length(trim(comment_body)) > 0)
);

CREATE TABLE time_entries (
    time_entry_id bigint NOT NULL,
    task_id bigint NOT NULL,
    user_id bigint NOT NULL,
    work_date date NOT NULL,
    minutes_worked integer NOT NULL,
    hourly_rate numeric(12,2),
    notes text,
    billable boolean NOT NULL DEFAULT true,
    approved_by bigint,
    approved_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT time_entries_pkey PRIMARY KEY (time_entry_id),
    CONSTRAINT time_entries_task_fk
        FOREIGN KEY (task_id) REFERENCES tasks (task_id),
    CONSTRAINT time_entries_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT time_entries_approved_by_fk
        FOREIGN KEY (approved_by) REFERENCES app_users (user_id),
    CONSTRAINT time_entries_minutes_check CHECK (
        minutes_worked > 0 AND minutes_worked <= 1440
    ),
    CONSTRAINT time_entries_rate_check CHECK (
        hourly_rate IS NULL OR hourly_rate >= 0
    ),
    CONSTRAINT time_entries_approval_check CHECK (
        approved_at IS NULL OR approved_by IS NOT NULL
    )
);

CREATE TABLE invoices (
    invoice_id bigint NOT NULL,
    organization_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL,
    due_date date NOT NULL,
    subtotal numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    total_amount numeric(16,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL,
    billing_contact_email varchar(320) NOT NULL,
    paid_at timestamptz,
    created_by bigint NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_pkey PRIMARY KEY (invoice_id),
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT invoices_created_by_fk
        FOREIGN KEY (created_by) REFERENCES app_users (user_id),
    CONSTRAINT invoices_organization_number_key UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_check CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')
    ),
    CONSTRAINT invoices_dates_check CHECK (due_date >= issue_date),
    CONSTRAINT invoices_amounts_check CHECK (
        subtotal >= 0
        AND tax_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal + tax_amount
    ),
    CONSTRAINT invoices_currency_check CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_email_check CHECK (position('@' IN billing_contact_email) > 1)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigint NOT NULL,
    invoice_id bigint NOT NULL,
    project_id bigint,
    description varchar(500) NOT NULL,
    quantity numeric(12,3) NOT NULL DEFAULT 1,
    unit_price numeric(16,2) NOT NULL DEFAULT 0,
    line_total numeric(16,2) NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_pkey PRIMARY KEY (invoice_line_id),
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_lines_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT invoice_lines_quantity_check CHECK (quantity > 0),
    CONSTRAINT invoice_lines_price_check CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_total_check CHECK (line_total = quantity * unit_price)
);

CREATE TABLE api_tokens (
    token_id bigint NOT NULL,
    user_id bigint NOT NULL,
    token_digest bytea NOT NULL,
    token_name varchar(120) NOT NULL,
    scopes text[] NOT NULL DEFAULT ARRAY['read']::text[],
    expires_at timestamptz,
    last_used_at timestamptz,
    revoked_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_tokens_pkey PRIMARY KEY (token_id),
    CONSTRAINT api_tokens_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT api_tokens_digest_key UNIQUE (token_digest),
    CONSTRAINT api_tokens_name_key UNIQUE (user_id, token_name),
    CONSTRAINT api_tokens_digest_check CHECK (octet_length(token_digest) >= 16),
    CONSTRAINT api_tokens_expiration_check CHECK (
        expires_at IS NULL OR expires_at > created_at
    ),
    CONSTRAINT api_tokens_revocation_check CHECK (
        revoked_at IS NULL OR revoked_at >= created_at
    )
);

CREATE TABLE notifications (
    notification_id bigint NOT NULL,
    user_id bigint NOT NULL,
    notification_type varchar(50) NOT NULL,
    subject varchar(250) NOT NULL,
    message text NOT NULL,
    reference_table varchar(100),
    reference_id bigint,
    is_read boolean NOT NULL DEFAULT false,
    read_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notifications_pkey PRIMARY KEY (notification_id),
    CONSTRAINT notifications_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT notifications_read_check CHECK (
        (is_read = false AND read_at IS NULL)
        OR (is_read = true AND read_at IS NOT NULL)
    ),
    CONSTRAINT notifications_subject_check CHECK (length(trim(subject)) > 0),
    CONSTRAINT notifications_message_check CHECK (length(trim(message)) > 0)
);

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL,
    organization_id bigint,
    actor_user_id bigint,
    event_type varchar(80) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_id bigint,
    request_id varchar(120),
    event_payload json,
    source_ip_hash bytea,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id) REFERENCES app_users (user_id),
    CONSTRAINT audit_events_type_check CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_entity_check CHECK (length(trim(entity_name)) > 0)
);

CREATE INDEX app_users_organization_idx
    ON app_users (organization_id, is_enabled, last_name, first_name);

CREATE INDEX projects_status_idx
    ON projects (organization_id, project_status, target_date);

CREATE INDEX project_members_user_idx
    ON project_members (user_id, left_at);

CREATE INDEX tasks_assignee_status_idx
    ON tasks (assigned_user_id, task_status, due_at);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, priority_level, due_at);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX time_entries_user_date_idx
    ON time_entries (user_id, work_date);

CREATE INDEX time_entries_task_date_idx
    ON time_entries (task_id, work_date);

CREATE INDEX invoices_organization_status_idx
    ON invoices (organization_id, invoice_status, due_date);

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id, project_id);

CREATE INDEX api_tokens_active_idx
    ON api_tokens (user_id, revoked_at, expires_at);

CREATE INDEX notifications_unread_idx
    ON notifications (user_id, is_read, created_at);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_service;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON app_users TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_members TO app_readonly;
GRANT SELECT ON tasks TO app_readonly;
GRANT SELECT ON labels TO app_readonly;
GRANT SELECT ON task_labels TO app_readonly;
GRANT SELECT ON task_comments TO app_readonly;
GRANT SELECT ON time_entries TO app_readonly;
GRANT SELECT ON invoices TO app_readonly;
GRANT SELECT ON invoice_lines TO app_readonly;
GRANT SELECT ON api_tokens TO app_readonly;
GRANT SELECT ON notifications TO app_readonly;
GRANT SELECT ON audit_events TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON labels TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_labels TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_lines TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON api_tokens TO app_writer;
GRANT SELECT, INSERT, UPDATE ON notifications TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT app_readonly TO app_service;
GRANT app_writer TO app_service;

REVOKE UPDATE, DELETE ON organizations FROM app_service;
REVOKE UPDATE, DELETE ON app_users FROM app_service;
REVOKE UPDATE, DELETE ON projects FROM app_service;
REVOKE DELETE ON tasks FROM app_service;
REVOKE DELETE ON invoices FROM app_service;
REVOKE UPDATE, DELETE ON audit_events FROM app_service;