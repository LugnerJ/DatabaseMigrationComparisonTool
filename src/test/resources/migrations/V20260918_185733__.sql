DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS accounts;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE USER app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(120) NOT NULL UNIQUE,
    account_name VARCHAR(200) NOT NULL,
    account_type VARCHAR(40) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    telephone_number VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT accounts_account_type_valid
        CHECK (account_type IN ('individual', 'business', 'nonprofit')),
    CONSTRAINT accounts_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    first_name VARCHAR(120),
    last_name VARCHAR(120),
    email_address VARCHAR(320) NOT NULL UNIQUE,
    job_title VARCHAR(160),
    preferred_language VARCHAR(12) NOT NULL DEFAULT 'en',
    profile_status VARCHAR(30) NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT profiles_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE,
    CONSTRAINT profiles_status_valid
        CHECK (profile_status IN ('active', 'suspended', 'pending', 'archived'))
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    project_code VARCHAR(60) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(30) NOT NULL DEFAULT 'planning',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18, 2),
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    planned_start_date DATE,
    planned_end_date DATE,
    actual_start_date DATE,
    actual_end_date DATE,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE,
    CONSTRAINT projects_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES profiles (profile_id),
    CONSTRAINT projects_code_per_account_unique
        UNIQUE (account_id, project_code),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'cancelled')),
    CONSTRAINT projects_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_dates_valid
        CHECK (
            planned_end_date IS NULL
            OR planned_start_date IS NULL
            OR planned_end_date >= planned_start_date
        )
);

CREATE TABLE project_members (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    profile_id BIGINT NOT NULL,
    member_role VARCHAR(40) NOT NULL,
    allocation_percent NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT project_members_profile_fk
        FOREIGN KEY (profile_id)
        REFERENCES profiles (profile_id)
        ON DELETE CASCADE,
    CONSTRAINT project_members_unique
        UNIQUE (project_id, profile_id),
    CONSTRAINT project_members_role_valid
        CHECK (member_role IN ('owner', 'manager', 'contributor', 'reviewer', 'observer')),
    CONSTRAINT project_members_allocation_valid
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_valid
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    assigned_profile_id BIGINT,
    task_key VARCHAR(80) NOT NULL,
    task_title VARCHAR(300) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(30) NOT NULL DEFAULT 'open',
    task_type VARCHAR(30) NOT NULL DEFAULT 'work',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES tasks (task_id),
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_profile_id)
        REFERENCES profiles (profile_id),
    CONSTRAINT tasks_key_per_project_unique
        UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_valid
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'completed', 'cancelled')),
    CONSTRAINT tasks_type_valid
        CHECK (task_type IN ('work', 'bug', 'feature', 'research', 'maintenance')),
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
    author_profile_id BIGINT NOT NULL,
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    edited_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON DELETE CASCADE,
    CONSTRAINT task_comments_author_fk
        FOREIGN KEY (author_profile_id)
        REFERENCES profiles (profile_id),
    CONSTRAINT task_comments_body_valid
        CHECK (length(btrim(comment_body)) > 0)
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    paid_date DATE,
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id)
        ON DELETE CASCADE,
    CONSTRAINT invoices_creator_fk
        FOREIGN KEY (created_by)
        REFERENCES profiles (profile_id),
    CONSTRAINT invoices_number_unique
        UNIQUE (account_id, invoice_number),
    CONSTRAINT invoices_status_valid
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_due_date_valid
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    project_id BIGINT,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(14, 3) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    sort_order INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_items_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices (invoice_id)
        ON DELETE CASCADE,
    CONSTRAINT invoice_items_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT invoice_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_total_valid
        CHECK (line_total >= 0),
    CONSTRAINT invoice_items_sort_valid
        CHECK (sort_order > 0)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT,
    actor_profile_id BIGINT,
    entity_name VARCHAR(120) NOT NULL,
    entity_id VARCHAR(120) NOT NULL,
    event_action VARCHAR(40) NOT NULL,
    event_summary TEXT NOT NULL,
    event_details JSON,
    source_ip_address VARCHAR(45),
    request_identifier UUID,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_account_fk
        FOREIGN KEY (account_id)
        REFERENCES accounts (account_id),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_profile_id)
        REFERENCES profiles (profile_id),
    CONSTRAINT audit_events_action_valid
        CHECK (event_action IN ('create', 'read', 'update', 'delete', 'login', 'logout', 'export')),
    CONSTRAINT audit_events_entity_valid
        CHECK (
            length(btrim(entity_name)) > 0
            AND length(btrim(entity_id)) > 0
        )
);

CREATE INDEX accounts_active_idx
    ON accounts (is_active, created_at);

CREATE INDEX profiles_account_status_idx
    ON profiles (account_id, profile_status);

CREATE INDEX projects_account_status_idx
    ON projects (account_id, project_status);

CREATE INDEX project_members_profile_active_idx
    ON project_members (profile_id, is_active);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, priority_level);

CREATE INDEX tasks_assignee_due_idx
    ON tasks (assigned_profile_id, due_at);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX invoices_account_status_date_idx
    ON invoices (account_id, invoice_status, issue_date);

CREATE INDEX invoice_items_invoice_order_idx
    ON invoice_items (invoice_id, sort_order);

CREATE INDEX audit_events_account_occurred_idx
    ON audit_events (account_id, occurred_at);

CREATE INDEX audit_events_entity_lookup_idx
    ON audit_events (entity_name, entity_id, occurred_at);

REVOKE ALL ON accounts FROM PUBLIC;
REVOKE ALL ON profiles FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_members FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON task_comments FROM PUBLIC;
REVOKE ALL ON invoices FROM PUBLIC;
REVOKE ALL ON invoice_items FROM PUBLIC;
REVOKE ALL ON audit_events FROM PUBLIC;

GRANT ALL PRIVILEGES ON accounts TO app_owner;
GRANT ALL PRIVILEGES ON profiles TO app_owner;
GRANT ALL PRIVILEGES ON projects TO app_owner;
GRANT ALL PRIVILEGES ON project_members TO app_owner;
GRANT ALL PRIVILEGES ON tasks TO app_owner;
GRANT ALL PRIVILEGES ON task_comments TO app_owner;
GRANT ALL PRIVILEGES ON invoices TO app_owner;
GRANT ALL PRIVILEGES ON invoice_items TO app_owner;
GRANT ALL PRIVILEGES ON audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON accounts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON profiles TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_items TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT SELECT ON accounts TO app_reader;
GRANT SELECT ON profiles TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON project_members TO app_reader;
GRANT SELECT ON tasks TO app_reader;
GRANT SELECT ON task_comments TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON invoice_items TO app_reader;
GRANT SELECT ON audit_events TO app_reader;

GRANT USAGE, SELECT ON SEQUENCE accounts_account_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE profiles_profile_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE project_members_project_member_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_invoice_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_items_invoice_item_id_seq TO app_owner, app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_owner, app_writer;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;