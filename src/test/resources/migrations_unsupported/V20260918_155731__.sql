DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner;
CREATE USER app_writer PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(40) NOT NULL UNIQUE,
    organization_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(250),
    description TEXT,
    industry VARCHAR(120),
    employee_count INTEGER,
    annual_revenue NUMERIC(18,2),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_employee_count_positive
        CHECK (employee_count IS NULL OR employee_count >= 0),
    CONSTRAINT organizations_annual_revenue_nonnegative
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0)
);

CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    account_code VARCHAR(50) NOT NULL,
    email VARCHAR(320) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    job_title VARCHAR(160),
    phone_number VARCHAR(40),
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    locale_name VARCHAR(20) NOT NULL DEFAULT 'en-US',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT accounts_organization_code_unique
        UNIQUE (organization_id, account_code),
    CONSTRAINT accounts_organization_email_unique
        UNIQUE (organization_id, email)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_code VARCHAR(50) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(30) NOT NULL DEFAULT 'planned',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18,2),
    start_date DATE,
    target_date DATE,
    completed_date DATE,
    created_by_account_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by_account_id)
        REFERENCES accounts (account_id),
    CONSTRAINT projects_organization_code_unique
        UNIQUE (organization_id, project_code),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planned', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_date_order_valid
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
    account_id BIGINT NOT NULL,
    member_role VARCHAR(40) NOT NULL DEFAULT 'contributor',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (project_id, account_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT project_members_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_date_order_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_account_id BIGINT,
    task_key VARCHAR(60) NOT NULL,
    task_title VARCHAR(300) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(30) NOT NULL DEFAULT 'open',
    task_type VARCHAR(30) NOT NULL DEFAULT 'work',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    due_date DATE,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES tasks (task_id),
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_account_id)
        REFERENCES accounts (account_id),
    CONSTRAINT tasks_project_key_unique
        UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_valid
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'review', 'completed', 'cancelled')),
    CONSTRAINT tasks_type_valid
        CHECK (task_type IN ('work', 'bug', 'feature', 'risk', 'milestone')),
    CONSTRAINT tasks_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_valid
        CHECK (estimated_hours IS NULL OR estimated_hours >= 0),
    CONSTRAINT tasks_actual_hours_valid
        CHECK (actual_hours IS NULL OR actual_hours >= 0)
);

CREATE TABLE task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_account_id BIGINT NOT NULL,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at TIMESTAMPTZ,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id),
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_account_id)
        REFERENCES accounts (account_id),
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
    created_by_account_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT invoices_creator_fk
        FOREIGN KEY (created_by_account_id)
        REFERENCES accounts (account_id),
    CONSTRAINT invoices_organization_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'overdue', 'void')),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoices_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoices_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_total_consistent
        CHECK (
            total_amount = subtotal_amount + tax_amount - discount_amount
            AND total_amount >= 0
        )
);

CREATE TABLE invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    item_sequence INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(14,3) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id),
    CONSTRAINT invoice_items_sequence_unique
        UNIQUE (invoice_id, item_sequence),
    CONSTRAINT invoice_items_sequence_positive
        CHECK (item_sequence > 0),
    CONSTRAINT invoice_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_line_total_nonnegative
        CHECK (line_total >= 0)
);

CREATE TABLE api_keys (
    api_key_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    account_id BIGINT NOT NULL,
    key_name VARCHAR(120) NOT NULL,
    key_fingerprint VARCHAR(128) NOT NULL,
    key_state VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    last_used_at TIMESTAMPTZ,
    CONSTRAINT api_keys_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT api_keys_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id),
    CONSTRAINT api_keys_fingerprint_unique
        UNIQUE (key_fingerprint),
    CONSTRAINT api_keys_organization_name_unique
        UNIQUE (organization_id, key_name),
    CONSTRAINT api_keys_state_valid
        CHECK (key_state IN ('active', 'expired', 'revoked')),
    CONSTRAINT api_keys_expiration_valid
        CHECK (expires_at IS NULL OR expires_at > created_at),
    CONSTRAINT api_keys_revocation_valid
        CHECK (revoked_at IS NULL OR revoked_at >= created_at)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT,
    account_id BIGINT,
    event_name VARCHAR(120) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_id BIGINT,
    event_description TEXT,
    source_ip_address VARCHAR(64),
    request_identifier VARCHAR(120),
    event_payload TEXT,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
);

CREATE INDEX organizations_active_name_idx
    ON organizations (is_active, organization_name);

CREATE INDEX accounts_organization_active_idx
    ON accounts (organization_id, is_active);

CREATE INDEX accounts_email_idx
    ON accounts (lower(email));

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status, priority_level);

CREATE INDEX projects_target_date_idx
    ON projects (target_date);

CREATE INDEX project_members_account_active_idx
    ON project_members (account_id, is_active);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, priority_level);

CREATE INDEX tasks_assignee_status_idx
    ON tasks (assigned_account_id, task_status);

CREATE INDEX tasks_due_date_idx
    ON tasks (due_date);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX invoices_organization_status_date_idx
    ON invoices (organization_id, invoice_status, issue_date);

CREATE INDEX invoices_due_date_idx
    ON invoices (due_date);

CREATE INDEX invoice_items_invoice_sequence_idx
    ON invoice_items (invoice_id, item_sequence);

CREATE INDEX api_keys_account_state_idx
    ON api_keys (account_id, key_state);

CREATE INDEX audit_events_organization_occurred_idx
    ON audit_events (organization_id, occurred_at);

CREATE INDEX audit_events_entity_lookup_idx
    ON audit_events (entity_name, entity_id, occurred_at);

REVOKE ALL PRIVILEGES ON TABLE organizations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE accounts FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_members FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoices FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoice_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE api_keys FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;

REVOKE ALL PRIVILEGES ON SEQUENCE organizations_organization_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE accounts_account_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE projects_project_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE tasks_task_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE task_comments_comment_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE invoices_invoice_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE invoice_items_invoice_item_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE api_keys_api_key_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE audit_events_audit_event_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_owner;
GRANT ALL PRIVILEGES ON TABLE accounts TO app_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO app_owner;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_owner;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_owner;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE api_keys TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE api_keys TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE accounts TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_members TO app_readonly;
GRANT SELECT ON TABLE tasks TO app_readonly;
GRANT SELECT ON TABLE task_comments TO app_readonly;
GRANT SELECT ON TABLE invoices TO app_readonly;
GRANT SELECT ON TABLE invoice_items TO app_readonly;
GRANT SELECT ON TABLE api_keys TO app_readonly;
GRANT SELECT ON TABLE audit_events TO app_readonly;

GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE accounts_account_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_items_invoice_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE api_keys_api_key_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT app_owner TO app_writer;
GRANT app_readonly TO app_writer;