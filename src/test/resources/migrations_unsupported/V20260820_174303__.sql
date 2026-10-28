DROP VIEW IF EXISTS active_project_summary;
DROP VIEW IF EXISTS tenant_billing_summary;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS tenants;

DROP ROLE IF EXISTS migration_owner;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_reader;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT;

CREATE ROLE migration_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

GRANT migration_reader TO migration_writer;
GRANT migration_writer TO migration_owner;

CREATE TABLE tenants (
    tenant_id bigserial PRIMARY KEY,
    tenant_code varchar(64) NOT NULL UNIQUE,
    legal_name varchar(255) NOT NULL,
    billing_email varchar(320) NOT NULL,
    active boolean NOT NULL DEFAULT true,
    plan_code varchar(32) NOT NULL DEFAULT 'standard',
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenants_code_normalized
        CHECK (tenant_code = lower(tenant_code)),
    CONSTRAINT tenants_email_nonempty
        CHECK (length(trim(billing_email)) > 3)
);

CREATE TABLE app_users (
    user_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    external_identifier varchar(128) NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    preferences json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_status_allowed
        CHECK (account_status IN ('active', 'invited', 'suspended', 'archived')),
    CONSTRAINT app_users_email_nonempty
        CHECK (length(trim(email)) > 3),
    CONSTRAINT app_users_tenant_external_unique
        UNIQUE (tenant_id, external_identifier),
    CONSTRAINT app_users_tenant_email_unique
        UNIQUE (tenant_id, email)
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    owner_user_id bigint NOT NULL REFERENCES app_users (user_id),
    project_key varchar(48) NOT NULL,
    project_name varchar(255) NOT NULL,
    project_description text,
    project_status varchar(24) NOT NULL DEFAULT 'planning',
    priority smallint NOT NULL DEFAULT 3,
    budget_amount numeric(18, 2) NOT NULL DEFAULT 0.00,
    budget_currency char(3) NOT NULL DEFAULT 'USD',
    starts_on date,
    ends_on date,
    settings json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_status_allowed
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_allowed
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget_amount >= 0),
    CONSTRAINT projects_dates_valid
        CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT projects_tenant_key_unique
        UNIQUE (tenant_id, project_key)
);

CREATE TABLE project_memberships (
    project_id bigint NOT NULL REFERENCES projects (project_id),
    user_id bigint NOT NULL REFERENCES app_users (user_id),
    membership_role varchar(32) NOT NULL DEFAULT 'member',
    allocation_percent numeric(5, 2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT memberships_role_allowed
        CHECK (membership_role IN ('owner', 'manager', 'member', 'observer')),
    CONSTRAINT memberships_allocation_valid
        CHECK (allocation_percent >= 0 AND allocation_percent <= 100),
    CONSTRAINT memberships_dates_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects (project_id),
    assigned_user_id bigint REFERENCES app_users (user_id),
    parent_task_id bigint REFERENCES tasks (task_id),
    task_key varchar(64) NOT NULL,
    title varchar(255) NOT NULL,
    details text,
    task_status varchar(24) NOT NULL DEFAULT 'open',
    task_type varchar(24) NOT NULL DEFAULT 'work',
    priority smallint NOT NULL DEFAULT 3,
    estimate_hours numeric(10, 2) NOT NULL DEFAULT 0.00,
    actual_hours numeric(10, 2) NOT NULL DEFAULT 0.00,
    due_at timestamptz,
    completed_at timestamptz,
    labels json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_key_unique
        UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_allowed
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'done', 'cancelled')),
    CONSTRAINT tasks_type_allowed
        CHECK (task_type IN ('work', 'bug', 'review', 'research', 'milestone')),
    CONSTRAINT tasks_priority_allowed
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimate_nonnegative
        CHECK (estimate_hours >= 0),
    CONSTRAINT tasks_actual_nonnegative
        CHECK (actual_hours >= 0)
);

CREATE TABLE task_comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks (task_id),
    author_user_id bigint NOT NULL REFERENCES app_users (user_id),
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    edited_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_body_nonempty
        CHECK (length(trim(comment_body)) > 0)
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    invoice_number varchar(64) NOT NULL,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date,
    subtotal_amount numeric(18, 2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18, 2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18, 2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_number_unique
        UNIQUE (tenant_id, invoice_number),
    CONSTRAINT invoices_status_allowed
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_dates_valid
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoices_total_consistent
        CHECK (total_amount = subtotal_amount + tax_amount)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices (invoice_id),
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(18, 4) NOT NULL DEFAULT 1.0000,
    unit_price numeric(18, 4) NOT NULL DEFAULT 0.0000,
    line_amount numeric(18, 2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7, 4) NOT NULL DEFAULT 0.0000,
    service_period_start date,
    service_period_end date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_number_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_amount_nonnegative
        CHECK (line_amount >= 0),
    CONSTRAINT invoice_lines_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_lines_period_valid
        CHECK (
            service_period_end IS NULL
            OR service_period_start IS NULL
            OR service_period_end >= service_period_start
        )
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    tenant_id bigint REFERENCES tenants (tenant_id),
    actor_user_id bigint REFERENCES app_users (user_id),
    event_type varchar(64) NOT NULL,
    entity_type varchar(64) NOT NULL,
    entity_identifier varchar(128) NOT NULL,
    operation varchar(16) NOT NULL,
    event_payload json,
    request_identifier uuid,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_operation_allowed
        CHECK (operation IN ('create', 'read', 'update', 'delete', 'login', 'export')),
    CONSTRAINT audit_events_type_nonempty
        CHECK (length(trim(event_type)) > 0),
    CONSTRAINT audit_events_entity_nonempty
        CHECK (length(trim(entity_identifier)) > 0)
);

CREATE INDEX tenants_active_idx
    ON tenants (active, tenant_code);

CREATE INDEX app_users_tenant_status_idx
    ON app_users (tenant_id, account_status, email);

CREATE INDEX projects_tenant_status_priority_idx
    ON projects (tenant_id, project_status, priority DESC, updated_at DESC);

CREATE INDEX project_memberships_user_idx
    ON project_memberships (user_id, membership_role);

CREATE INDEX tasks_project_status_due_idx
    ON tasks (project_id, task_status, due_at, priority DESC)
    WHERE task_status NOT IN ('done', 'cancelled');

CREATE INDEX tasks_assigned_user_idx
    ON tasks (assigned_user_id, task_status, due_at);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at DESC);

CREATE INDEX invoices_tenant_status_due_idx
    ON invoices (tenant_id, invoice_status, due_date);

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id, line_number);

CREATE INDEX audit_events_tenant_occurred_idx
    ON audit_events (tenant_id, occurred_at DESC);

CREATE VIEW active_project_summary AS
SELECT
    p.project_id,
    p.tenant_id,
    t.tenant_code,
    t.legal_name,
    p.project_key,
    p.project_name,
    p.project_status,
    p.priority,
    p.budget_amount,
    p.budget_currency,
    p.starts_on,
    p.ends_on,
    COUNT(DISTINCT pm.user_id) AS member_count,
    COUNT(DISTINCT CASE
        WHEN tk.task_status NOT IN ('done', 'cancelled')
        THEN tk.task_id
    END) AS outstanding_task_count,
    COALESCE(
        SUM(
            CASE
                WHEN tk.task_status NOT IN ('done', 'cancelled')
                THEN tk.estimate_hours
                ELSE 0
            END
        ),
        0.00
    ) AS outstanding_estimate_hours,
    MAX(tk.updated_at) AS latest_task_update
FROM projects AS p
INNER JOIN tenants AS t
    ON t.tenant_id = p.tenant_id
LEFT JOIN project_memberships AS pm
    ON pm.project_id = p.project_id
    AND pm.left_at IS NULL
LEFT JOIN tasks AS tk
    ON tk.project_id = p.project_id
WHERE p.project_status IN ('planning', 'active', 'paused')
GROUP BY
    p.project_id,
    p.tenant_id,
    t.tenant_code,
    t.legal_name,
    p.project_key,
    p.project_name,
    p.project_status,
    p.priority,
    p.budget_amount,
    p.budget_currency,
    p.starts_on,
    p.ends_on;

CREATE VIEW tenant_billing_summary AS
SELECT
    t.tenant_id,
    t.tenant_code,
    t.legal_name,
    COUNT(i.invoice_id) AS invoice_count,
    COUNT(i.invoice_id) FILTER (
        WHERE i.invoice_status IN ('issued', 'partially_paid')
    ) AS open_invoice_count,
    COALESCE(SUM(i.total_amount), 0.00) AS invoiced_amount,
    COALESCE(
        SUM(i.total_amount) FILTER (
            WHERE i.invoice_status IN ('issued', 'partially_paid')
        ),
        0.00
    ) AS open_invoice_amount,
    MAX(i.due_date) AS latest_due_date
FROM tenants AS t
LEFT JOIN invoices AS i
    ON i.tenant_id = t.tenant_id
GROUP BY
    t.tenant_id,
    t.tenant_code,
    t.legal_name;

REVOKE ALL ON TABLE tenants FROM PUBLIC;
REVOKE ALL ON TABLE app_users FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE project_memberships FROM PUBLIC;
REVOKE ALL ON TABLE tasks FROM PUBLIC;
REVOKE ALL ON TABLE task_comments FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;
REVOKE ALL ON TABLE active_project_summary FROM PUBLIC;
REVOKE ALL ON TABLE tenant_billing_summary FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_owner;

GRANT SELECT ON TABLE active_project_summary TO migration_reader;
GRANT SELECT ON TABLE tenant_billing_summary TO migration_reader;
GRANT SELECT ON TABLE tenants TO migration_reader;
GRANT SELECT ON TABLE app_users TO migration_reader;
GRANT SELECT ON TABLE projects TO migration_reader;
GRANT SELECT ON TABLE project_memberships TO migration_reader;
GRANT SELECT ON TABLE tasks TO migration_reader;
GRANT SELECT ON TABLE task_comments TO migration_reader;
GRANT SELECT ON TABLE invoices TO migration_reader;
GRANT SELECT ON TABLE invoice_lines TO migration_reader;
GRANT SELECT ON TABLE audit_events TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE tenants TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE app_users TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_memberships TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_lines TO migration_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO migration_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tenants TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_memberships TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoices TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_lines TO migration_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_events TO migration_owner;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_writer;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_owner;