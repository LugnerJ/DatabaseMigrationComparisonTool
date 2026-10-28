DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS user_accounts;

DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_service;

CREATE ROLE migration_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    SUPERUSER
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

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE migration_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE user_accounts (
    user_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(160) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    password_digest VARCHAR(500),
    account_status VARCHAR(24) NOT NULL DEFAULT 'active',
    locale_code VARCHAR(16) NOT NULL DEFAULT 'en-US',
    time_zone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT user_accounts_status_check
        CHECK (account_status IN ('pending', 'active', 'suspended', 'closed')),
    CONSTRAINT user_accounts_email_check
        CHECK (POSITION('@' IN email) > 1)
);

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_key VARCHAR(80) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    billing_email VARCHAR(320),
    industry_code VARCHAR(32),
    annual_revenue NUMERIC(18,2),
    employee_count INTEGER,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_by BIGINT REFERENCES user_accounts(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_revenue_check
        CHECK (annual_revenue IS NULL OR annual_revenue >= 0),
    CONSTRAINT organizations_employee_check
        CHECK (employee_count IS NULL OR employee_count >= 0)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations(organization_id) ON DELETE CASCADE,
    project_key VARCHAR(80) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    project_description TEXT,
    lifecycle_status VARCHAR(24) NOT NULL DEFAULT 'planning',
    priority SMALLINT NOT NULL DEFAULT 3,
    start_date DATE,
    target_date DATE,
    budget_amount NUMERIC(18,2),
    settings JSONB NOT NULL DEFAULT '{}'::jsonb,
    owner_user_id BIGINT REFERENCES user_accounts(user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key),
    CONSTRAINT projects_status_check
        CHECK (lifecycle_status IN ('planning', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_priority_check
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_dates_check
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT projects_budget_check
        CHECK (budget_amount IS NULL OR budget_amount >= 0)
);

CREATE TABLE project_members (
    project_id BIGINT NOT NULL
        REFERENCES projects(project_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL
        REFERENCES user_accounts(user_id) ON DELETE CASCADE,
    membership_role VARCHAR(32) NOT NULL DEFAULT 'member',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_role_check
        CHECK (membership_role IN ('owner', 'manager', 'member', 'observer')),
    CONSTRAINT project_members_allocation_check
        CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_check
        CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tags (
    tag_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations(organization_id) ON DELETE CASCADE,
    tag_name VARCHAR(80) NOT NULL,
    color_code VARCHAR(12),
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_unique_name
        UNIQUE (organization_id, tag_name),
    CONSTRAINT tags_color_check
        CHECK (color_code IS NULL OR color_code ~ '^#[0-9A-Fa-f]{6}$')
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL
        REFERENCES projects(project_id) ON DELETE CASCADE,
    parent_task_id BIGINT
        REFERENCES tasks(task_id) ON DELETE CASCADE,
    assigned_user_id BIGINT
        REFERENCES user_accounts(user_id),
    task_key VARCHAR(80) NOT NULL,
    title VARCHAR(300) NOT NULL,
    details TEXT,
    task_status VARCHAR(24) NOT NULL DEFAULT 'open',
    priority SMALLINT NOT NULL DEFAULT 3,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    due_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    labels JSONB NOT NULL DEFAULT '[]'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_unique_key
        UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_check
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'completed', 'cancelled')),
    CONSTRAINT tasks_priority_check
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_check
        CHECK (estimated_hours IS NULL OR estimated_hours >= 0),
    CONSTRAINT tasks_actual_hours_check
        CHECK (actual_hours IS NULL OR actual_hours >= 0),
    CONSTRAINT tasks_completion_check
        CHECK (
            (task_status = 'completed' AND completed_at IS NOT NULL)
            OR
            (task_status <> 'completed')
        )
);

CREATE TABLE task_tags (
    task_id BIGINT NOT NULL
        REFERENCES tasks(task_id) ON DELETE CASCADE,
    tag_id BIGINT NOT NULL
        REFERENCES tags(tag_id) ON DELETE CASCADE,
    added_by BIGINT REFERENCES user_accounts(user_id),
    added_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, tag_id)
);

CREATE TABLE task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL
        REFERENCES tasks(task_id) ON DELETE CASCADE,
    author_user_id BIGINT
        REFERENCES user_accounts(user_id),
    comment_body TEXT NOT NULL,
    is_internal BOOLEAN NOT NULL DEFAULT FALSE,
    edited_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comments_body_check
        CHECK (LENGTH(BTRIM(comment_body)) > 0)
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations(organization_id) ON DELETE CASCADE,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_status VARCHAR(24) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    notes TEXT,
    external_data JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_unique_number
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_check
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_dates_check
        CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT invoices_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount = subtotal_amount + tax_amount
        )
);

CREATE TABLE invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL
        REFERENCES invoices(invoice_id) ON DELETE CASCADE,
    project_id BIGINT
        REFERENCES projects(project_id),
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(12,3) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,2) NOT NULL DEFAULT 0,
    service_period_start DATE,
    service_period_end DATE,
    CONSTRAINT invoice_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_total_check
        CHECK (line_total = ROUND(quantity * unit_price, 2)),
    CONSTRAINT invoice_items_period_check
        CHECK (
            service_period_end IS NULL
            OR service_period_start IS NULL
            OR service_period_end >= service_period_start
        )
);

CREATE TABLE payment_transactions (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL
        REFERENCES invoices(invoice_id) ON DELETE CASCADE,
    payment_reference VARCHAR(160) NOT NULL UNIQUE,
    payment_status VARCHAR(24) NOT NULL DEFAULT 'pending',
    payment_method VARCHAR(32) NOT NULL,
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processor_response JSONB NOT NULL DEFAULT '{}'::jsonb,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_status_check
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_method_check
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit')),
    CONSTRAINT payment_transactions_amount_check
        CHECK (amount > 0)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT
        REFERENCES organizations(organization_id),
    actor_user_id BIGINT
        REFERENCES user_accounts(user_id),
    entity_type VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    event_action VARCHAR(80) NOT NULL,
    event_summary TEXT,
    before_state JSONB,
    after_state JSONB,
    request_id VARCHAR(160),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_type_check
        CHECK (LENGTH(BTRIM(entity_type)) > 0),
    CONSTRAINT audit_events_action_check
        CHECK (LENGTH(BTRIM(event_action)) > 0)
);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, lifecycle_status);

CREATE INDEX projects_owner_idx
    ON projects (owner_user_id);

CREATE INDEX project_members_user_idx
    ON project_members (user_id);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, priority);

CREATE INDEX tasks_assigned_due_idx
    ON tasks (assigned_user_id, due_at);

CREATE INDEX tasks_parent_idx
    ON tasks (parent_task_id);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX invoices_organization_status_idx
    ON invoices (organization_id, invoice_status);

CREATE INDEX invoices_due_date_idx
    ON invoices (due_date)
    WHERE invoice_status IN ('issued', 'partially_paid');

CREATE INDEX payment_transactions_invoice_status_idx
    ON payment_transactions (invoice_id, payment_status);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_id);

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_writer;
GRANT USAGE ON SCHEMA public TO migration_service;

GRANT SELECT ON user_accounts TO migration_readonly;
GRANT SELECT ON organizations TO migration_readonly;
GRANT SELECT ON projects TO migration_readonly;
GRANT SELECT ON project_members TO migration_readonly;
GRANT SELECT ON tags TO migration_readonly;
GRANT SELECT ON tasks TO migration_readonly;
GRANT SELECT ON task_tags TO migration_readonly;
GRANT SELECT ON task_comments TO migration_readonly;
GRANT SELECT ON invoices TO migration_readonly;
GRANT SELECT ON invoice_items TO migration_readonly;
GRANT SELECT ON payment_transactions TO migration_readonly;
GRANT SELECT ON audit_events TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON user_accounts TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON organizations TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tags TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_tags TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_items TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO migration_writer;
GRANT SELECT, INSERT ON audit_events TO migration_writer;

GRANT SELECT, INSERT, UPDATE ON user_accounts TO migration_service;
GRANT SELECT, INSERT, UPDATE ON organizations TO migration_service;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON tags TO migration_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO migration_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_tags TO migration_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO migration_service;
GRANT SELECT, INSERT, UPDATE ON invoices TO migration_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON invoice_items TO migration_service;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO migration_service;
GRANT SELECT, INSERT ON audit_events TO migration_service;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_service;

GRANT migration_readonly TO migration_writer;
GRANT migration_readonly TO migration_service;
GRANT migration_writer TO migration_admin;