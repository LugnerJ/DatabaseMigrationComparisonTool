DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_owner;

CREATE ROLE application_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE application_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(250),
    billing_email VARCHAR(320),
    contact_phone VARCHAR(40),
    industry VARCHAR(120),
    employee_count INTEGER,
    annual_revenue NUMERIC(18,2),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_employee_count_positive
        CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT organizations_annual_revenue_nonnegative
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0),
    CONSTRAINT organizations_name_not_blank
        CHECK (length(btrim(organization_name)) > 0)
);

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_identifier VARCHAR(160) NOT NULL,
    username VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    department VARCHAR(120),
    job_title VARCHAR(160),
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT app_users_external_identifier_unique
        UNIQUE (organization_id, external_identifier),
    CONSTRAINT app_users_username_unique
        UNIQUE (organization_id, username),
    CONSTRAINT app_users_email_unique
        UNIQUE (organization_id, email),
    CONSTRAINT app_users_email_format
        CHECK (position('@' IN email) > 1),
    CONSTRAINT app_users_display_name_not_blank
        CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_key VARCHAR(30) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(30) NOT NULL DEFAULT 'planned',
    priority SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18,2),
    start_date DATE,
    target_date DATE,
    completed_date DATE,
    owner_user_id BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_owner_fk
        FOREIGN KEY (owner_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_allowed
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_priority_allowed
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_dates_valid
        CHECK (
            target_date IS NULL
            OR start_date IS NULL
            OR target_date >= start_date
        ),
    CONSTRAINT projects_completion_date_valid
        CHECK (
            completed_date IS NULL
            OR start_date IS NULL
            OR completed_date >= start_date
        )
);

CREATE TABLE project_members (
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    membership_role VARCHAR(40) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT project_members_role_allowed
        CHECK (membership_role IN ('sponsor', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_user_id BIGINT,
    created_by_user_id BIGINT NOT NULL,
    task_key VARCHAR(40) NOT NULL,
    title VARCHAR(240) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(30) NOT NULL DEFAULT 'open',
    priority SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    due_date DATE,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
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
        ON DELETE SET NULL,
    CONSTRAINT tasks_assigned_user_fk
        FOREIGN KEY (assigned_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT tasks_created_by_user_fk
        FOREIGN KEY (created_by_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT tasks_project_key_unique
        UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_allowed
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'review', 'completed', 'cancelled')),
    CONSTRAINT tasks_priority_allowed
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_valid
        CHECK (estimated_hours IS NULL OR estimated_hours >= 0),
    CONSTRAINT tasks_actual_hours_valid
        CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT tasks_completion_timestamp_valid
        CHECK (completed_at IS NULL OR started_at IS NULL OR completed_at >= started_at)
);

CREATE TABLE task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_user_id BIGINT NOT NULL,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at TIMESTAMPTZ,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT task_comments_body_not_blank
        CHECK (length(btrim(comment_body)) > 0),
    CONSTRAINT task_comments_edit_timestamp_valid
        CHECK (edited_at IS NULL OR edited_at >= created_at)
);

CREATE TABLE tags (
    tag_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    tag_name VARCHAR(80) NOT NULL,
    tag_color VARCHAR(12),
    description VARCHAR(300),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT tags_name_unique
        UNIQUE (organization_id, tag_name),
    CONSTRAINT tags_name_not_blank
        CHECK (length(btrim(tag_name)) > 0)
);

CREATE TABLE task_tags (
    task_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    applied_by_user_id BIGINT NOT NULL,
    applied_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, tag_id),
    CONSTRAINT task_tags_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES tags (tag_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT task_tags_applied_by_fk
        FOREIGN KEY (applied_by_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    actor_user_id BIGINT,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    action_name VARCHAR(80) NOT NULL,
    event_summary VARCHAR(500) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    source_ip VARCHAR(64),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT audit_events_summary_not_blank
        CHECK (length(btrim(event_summary)) > 0)
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    invoice_number VARCHAR(60) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_allowed
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_dates_valid
        CHECK (due_date >= issue_date),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoices_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoices_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT invoices_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE payment_transactions (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    organization_id BIGINT NOT NULL,
    received_by_user_id BIGINT,
    payment_reference VARCHAR(100) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    received_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    processed_at TIMESTAMPTZ,
    failure_reason VARCHAR(500),
    CONSTRAINT payments_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payments_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payments_received_by_fk
        FOREIGN KEY (received_by_user_id)
        REFERENCES app_users (user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT payments_reference_unique
        UNIQUE (organization_id, payment_reference),
    CONSTRAINT payments_method_allowed
        CHECK (payment_method IN ('bank_transfer', 'credit_card', 'debit_card', 'cash', 'wire', 'other')),
    CONSTRAINT payments_status_allowed
        CHECK (payment_status IN ('pending', 'settled', 'failed', 'refunded', 'cancelled')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payments_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payments_processing_timestamp_valid
        CHECK (processed_at IS NULL OR processed_at >= received_at)
);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, organization_name);

CREATE INDEX app_users_organization_enabled_idx
    ON app_users (organization_id, is_enabled, display_name);

CREATE INDEX projects_status_target_date_idx
    ON projects (organization_id, project_status, target_date);

CREATE INDEX project_members_user_idx
    ON project_members (user_id, project_id);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, priority, due_date);

CREATE INDEX tasks_assigned_user_status_idx
    ON tasks (assigned_user_id, task_status, due_date);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at DESC);

CREATE INDEX tags_organization_name_idx
    ON tags (organization_id, tag_name);

CREATE INDEX audit_events_organization_occurred_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_id, occurred_at DESC);

CREATE INDEX invoices_organization_status_due_idx
    ON invoices (organization_id, invoice_status, due_date);

CREATE INDEX payments_invoice_status_idx
    ON payment_transactions (invoice_id, payment_status, received_at DESC);

REVOKE ALL ON TABLE organizations FROM PUBLIC;
REVOKE ALL ON TABLE app_users FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE project_members FROM PUBLIC;
REVOKE ALL ON TABLE tasks FROM PUBLIC;
REVOKE ALL ON TABLE task_comments FROM PUBLIC;
REVOKE ALL ON TABLE tags FROM PUBLIC;
REVOKE ALL ON TABLE task_tags FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;

GRANT USAGE ON SCHEMA public
    TO application_owner,
       application_writer,
       application_reader,
       reporting_user;

GRANT ALL PRIVILEGES ON TABLE organizations,
    app_users,
    projects,
    project_members,
    tasks,
    task_comments,
    tags,
    task_tags,
    audit_events,
    invoices,
    payment_transactions
    TO application_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations,
    app_users,
    projects,
    project_members,
    tasks,
    task_comments,
    tags,
    task_tags,
    audit_events,
    invoices,
    payment_transactions
    TO application_writer;

GRANT SELECT ON TABLE organizations,
    app_users,
    projects,
    project_members,
    tasks,
    task_comments,
    tags,
    task_tags,
    audit_events,
    invoices,
    payment_transactions
    TO application_reader;

GRANT SELECT ON TABLE organizations,
    projects,
    tasks,
    invoices,
    payment_transactions,
    audit_events
    TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public
    TO application_owner;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq,
    app_users_user_id_seq,
    projects_project_id_seq,
    tasks_task_id_seq,
    task_comments_comment_id_seq,
    tags_tag_id_seq,
    audit_events_audit_event_id_seq,
    invoices_invoice_id_seq,
    payment_transactions_payment_id_seq
    TO application_writer;

GRANT application_reader TO application_writer;
GRANT application_reader TO reporting_user;
GRANT application_writer TO application_owner;

ALTER TABLE organizations OWNER TO application_owner;
ALTER TABLE app_users OWNER TO application_owner;
ALTER TABLE projects OWNER TO application_owner;
ALTER TABLE project_members OWNER TO application_owner;
ALTER TABLE tasks OWNER TO application_owner;
ALTER TABLE task_comments OWNER TO application_owner;
ALTER TABLE tags OWNER TO application_owner;
ALTER TABLE task_tags OWNER TO application_owner;
ALTER TABLE audit_events OWNER TO application_owner;
ALTER TABLE invoices OWNER TO application_owner;
ALTER TABLE payment_transactions OWNER TO application_owner;