DROP VIEW IF EXISTS project_activity_summary;
DROP VIEW IF EXISTS organization_financial_summary;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_owner_user;
DROP ROLE IF EXISTS app_writer_user;
DROP ROLE IF EXISTS app_reader_user;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reader NOLOGIN;

CREATE ROLE app_owner_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE app_admin;

CREATE ROLE app_writer_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE app_writer;

CREATE ROLE app_reader_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    IN ROLE app_reader;

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300),
    industry VARCHAR(120),
    billing_email VARCHAR(320),
    headquarters_country CHAR(2),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT organizations_code_format
        CHECK (organization_code ~ '^[A-Z0-9][A-Z0-9_-]{2,39}$'),
    CONSTRAINT organizations_name_not_blank
        CHECK (length(btrim(organization_name)) > 0),
    CONSTRAINT organizations_country_format
        CHECK (headquarters_country IS NULL OR headquarters_country ~ '^[A-Z]{2}$')
);

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    external_reference VARCHAR(120),
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(180) NOT NULL,
    job_title VARCHAR(160),
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    profile JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT app_users_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT app_users_email_unique
        UNIQUE (organization_id, email),
    CONSTRAINT app_users_external_reference_unique
        UNIQUE (organization_id, external_reference),
    CONSTRAINT app_users_email_format
        CHECK (email ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'),
    CONSTRAINT app_users_display_name_not_blank
        CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_key VARCHAR(30) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    description TEXT,
    project_status VARCHAR(30) NOT NULL DEFAULT 'planning',
    priority SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18,2),
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    planned_start_date DATE,
    planned_end_date DATE,
    actual_start_date DATE,
    actual_end_date DATE,
    owner_user_id BIGINT,
    created_by_user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    settings JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT projects_owner_fk
        FOREIGN KEY (owner_user_id) REFERENCES app_users (user_id),
    CONSTRAINT projects_created_by_fk
        FOREIGN KEY (created_by_user_id) REFERENCES app_users (user_id),
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_date_order_valid
        CHECK (planned_end_date IS NULL OR planned_start_date IS NULL OR planned_end_date >= planned_start_date),
    CONSTRAINT projects_actual_date_order_valid
        CHECK (actual_end_date IS NULL OR actual_start_date IS NULL OR actual_end_date >= actual_start_date)
);

CREATE TABLE project_members (
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    member_role VARCHAR(40) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    member_notes TEXT,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT project_members_role_valid
        CHECK (member_role IN ('sponsor', 'manager', 'contributor', 'observer')),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_date_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_user_id BIGINT,
    created_by_user_id BIGINT NOT NULL,
    task_code VARCHAR(40) NOT NULL,
    title VARCHAR(300) NOT NULL,
    details TEXT,
    task_status VARCHAR(30) NOT NULL DEFAULT 'open',
    priority SMALLINT NOT NULL DEFAULT 3,
    estimate_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    due_date DATE,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    labels TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    custom_fields JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id) REFERENCES tasks (task_id),
    CONSTRAINT tasks_assigned_user_fk
        FOREIGN KEY (assigned_user_id) REFERENCES app_users (user_id),
    CONSTRAINT tasks_created_by_fk
        FOREIGN KEY (created_by_user_id) REFERENCES app_users (user_id),
    CONSTRAINT tasks_code_unique
        UNIQUE (project_id, task_code),
    CONSTRAINT tasks_title_not_blank
        CHECK (length(btrim(title)) > 0),
    CONSTRAINT tasks_status_valid
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'review', 'completed', 'cancelled')),
    CONSTRAINT tasks_priority_valid
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimate_valid
        CHECK (estimate_hours IS NULL OR estimate_hours >= 0),
    CONSTRAINT tasks_actual_valid
        CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT tasks_completion_valid
        CHECK ((task_status = 'completed' AND completed_at IS NOT NULL) OR task_status <> 'completed')
);

CREATE TABLE task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_user_id BIGINT NOT NULL,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at TIMESTAMPTZ,
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id) REFERENCES tasks (task_id),
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_user_id) REFERENCES app_users (user_id),
    CONSTRAINT task_comments_body_not_blank
        CHECK (length(btrim(comment_body)) > 0),
    CONSTRAINT task_comments_edit_date_valid
        CHECK (edited_at IS NULL OR edited_at >= created_at)
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_id BIGINT,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id) REFERENCES projects (project_id),
    CONSTRAINT invoices_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_amounts_valid
        CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount - discount_amount)
);

CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    organization_id BIGINT NOT NULL,
    payment_reference VARCHAR(120) NOT NULL,
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    payment_method VARCHAR(40) NOT NULL,
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    received_at TIMESTAMPTZ,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    processor_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT payments_invoice_fk
        FOREIGN KEY (invoice_id) REFERENCES invoices (invoice_id),
    CONSTRAINT payments_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT payments_reference_unique
        UNIQUE (organization_id, payment_reference),
    CONSTRAINT payments_status_valid
        CHECK (payment_status IN ('pending', 'settled', 'failed', 'refunded')),
    CONSTRAINT payments_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')),
    CONSTRAINT payments_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payments_received_date_valid
        CHECK (received_at IS NULL OR received_at >= recorded_at)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    actor_user_id BIGINT,
    event_type VARCHAR(80) NOT NULL,
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    event_summary VARCHAR(500) NOT NULL,
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    request_id UUID,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id) REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id) REFERENCES app_users (user_id),
    CONSTRAINT audit_events_summary_not_blank
        CHECK (length(btrim(event_summary)) > 0)
);

CREATE INDEX organizations_active_name_idx
    ON organizations (is_active, organization_name);

CREATE INDEX app_users_organization_enabled_idx
    ON app_users (organization_id, is_enabled);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status, priority);

CREATE INDEX projects_owner_idx
    ON projects (owner_user_id)
    WHERE owner_user_id IS NOT NULL;

CREATE INDEX project_members_user_idx
    ON project_members (user_id, member_role);

CREATE INDEX tasks_project_status_due_idx
    ON tasks (project_id, task_status, due_date);

CREATE INDEX tasks_assigned_status_idx
    ON tasks (assigned_user_id, task_status)
    WHERE assigned_user_id IS NOT NULL;

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at DESC);

CREATE INDEX invoices_organization_status_date_idx
    ON invoices (organization_id, invoice_status, issue_date DESC);

CREATE INDEX payments_invoice_status_idx
    ON payments (invoice_id, payment_status);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_payload_gin_idx
    ON audit_events USING GIN (event_payload);

CREATE VIEW project_activity_summary AS
SELECT
    p.project_id,
    p.organization_id,
    p.project_key,
    p.project_name,
    p.project_status,
    COUNT(DISTINCT t.task_id) AS total_tasks,
    COUNT(DISTINCT t.task_id) FILTER (WHERE t.task_status = 'completed') AS completed_tasks,
    COUNT(DISTINCT t.task_id) FILTER (WHERE t.task_status = 'blocked') AS blocked_tasks,
    COUNT(DISTINCT pm.user_id) AS member_count,
    MAX(t.updated_at) AS latest_task_update,
    COALESCE(SUM(t.estimate_hours), 0)::NUMERIC(14,2) AS estimated_hours,
    COALESCE(SUM(t.actual_hours), 0)::NUMERIC(14,2) AS actual_hours
FROM projects AS p
LEFT JOIN tasks AS t
    ON t.project_id = p.project_id
LEFT JOIN project_members AS pm
    ON pm.project_id = p.project_id
GROUP BY
    p.project_id,
    p.organization_id,
    p.project_key,
    p.project_name,
    p.project_status;

CREATE VIEW organization_financial_summary AS
SELECT
    o.organization_id,
    o.organization_code,
    o.organization_name,
    COUNT(DISTINCT i.invoice_id) AS invoice_count,
    COUNT(DISTINCT pay.payment_id) FILTER (WHERE pay.payment_status = 'settled') AS settled_payment_count,
    COALESCE(SUM(i.total_amount), 0)::NUMERIC(18,2) AS invoiced_amount,
    COALESCE(SUM(pay.amount) FILTER (WHERE pay.payment_status = 'settled'), 0)::NUMERIC(18,2) AS settled_amount,
    COALESCE(SUM(i.total_amount), 0)::NUMERIC(18,2)
        - COALESCE(SUM(pay.amount) FILTER (WHERE pay.payment_status = 'settled'), 0)::NUMERIC(18,2)
        AS outstanding_amount
FROM organizations AS o
LEFT JOIN invoices AS i
    ON i.organization_id = o.organization_id
LEFT JOIN payments AS pay
    ON pay.invoice_id = i.invoice_id
GROUP BY
    o.organization_id,
    o.organization_code,
    o.organization_name;

REVOKE ALL ON organizations FROM PUBLIC;
REVOKE ALL ON app_users FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_members FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON task_comments FROM PUBLIC;
REVOKE ALL ON invoices FROM PUBLIC;
REVOKE ALL ON payments FROM PUBLIC;
REVOKE ALL ON audit_events FROM PUBLIC;
REVOKE ALL ON project_activity_summary FROM PUBLIC;
REVOKE ALL ON organization_financial_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON organizations TO app_admin;
GRANT ALL PRIVILEGES ON app_users TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON project_members TO app_admin;
GRANT ALL PRIVILEGES ON tasks TO app_admin;
GRANT ALL PRIVILEGES ON task_comments TO app_admin;
GRANT ALL PRIVILEGES ON invoices TO app_admin;
GRANT ALL PRIVILEGES ON payments TO app_admin;
GRANT ALL PRIVILEGES ON audit_events TO app_admin;
GRANT SELECT ON project_activity_summary TO app_admin;
GRANT SELECT ON organization_financial_summary TO app_admin;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payments TO app_writer;
GRANT INSERT ON audit_events TO app_writer;
GRANT SELECT ON audit_events TO app_writer;
GRANT SELECT ON project_activity_summary TO app_writer;
GRANT SELECT ON organization_financial_summary TO app_writer;

GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON app_users TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON project_members TO app_reader;
GRANT SELECT ON tasks TO app_reader;
GRANT SELECT ON task_comments TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON payments TO app_reader;
GRANT SELECT ON audit_events TO app_reader;
GRANT SELECT ON project_activity_summary TO app_reader;
GRANT SELECT ON organization_financial_summary TO app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT, UPDATE ON organizations_organization_id_seq TO app_writer;
GRANT SELECT, UPDATE ON app_users_user_id_seq TO app_writer;
GRANT SELECT, UPDATE ON projects_project_id_seq TO app_writer;
GRANT SELECT, UPDATE ON tasks_task_id_seq TO app_writer;
GRANT SELECT, UPDATE ON task_comments_comment_id_seq TO app_writer;
GRANT SELECT, UPDATE ON invoices_invoice_id_seq TO app_writer;
GRANT SELECT, UPDATE ON payments_payment_id_seq TO app_writer;
GRANT SELECT, UPDATE ON audit_events_audit_event_id_seq TO app_writer;