DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS task_events;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organizations;

DROP SEQUENCE IF EXISTS payment_transactions_id_seq;
DROP SEQUENCE IF EXISTS invoices_id_seq;
DROP SEQUENCE IF EXISTS audit_log_id_seq;
DROP SEQUENCE IF EXISTS task_events_id_seq;
DROP SEQUENCE IF EXISTS tasks_id_seq;
DROP SEQUENCE IF EXISTS project_members_id_seq;
DROP SEQUENCE IF EXISTS projects_id_seq;
DROP SEQUENCE IF EXISTS user_profiles_id_seq;
DROP SEQUENCE IF EXISTS organizations_id_seq;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE organizations (
    id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    legal_name varchar(200) NOT NULL,
    display_name varchar(160) NOT NULL,
    billing_email varchar(320) NOT NULL,
    industry varchar(100),
    employee_count integer NOT NULL DEFAULT 0,
    annual_budget numeric(18,2) NOT NULL DEFAULT 0.00,
    settings jsonb NOT NULL DEFAULT '{}'::jsonb,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_employee_count_valid CHECK (employee_count >= 0),
    CONSTRAINT organizations_annual_budget_valid CHECK (annual_budget >= 0),
    CONSTRAINT organizations_email_valid CHECK (position('@' IN billing_email) > 1)
);

CREATE TABLE user_profiles (
    id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(id),
    external_identifier varchar(120) NOT NULL,
    username varchar(80) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    job_title varchar(160),
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    last_login_at timestamptz,
    is_enabled boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_identifier),
    UNIQUE (organization_id, username),
    UNIQUE (organization_id, email),
    CONSTRAINT user_profiles_email_valid CHECK (position('@' IN email) > 1)
);

CREATE TABLE projects (
    id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(id),
    project_code varchar(50) NOT NULL,
    project_name varchar(180) NOT NULL,
    description text,
    status varchar(30) NOT NULL DEFAULT 'planned',
    priority smallint NOT NULL DEFAULT 3,
    start_date date,
    target_date date,
    completed_date date,
    budget numeric(18,2) NOT NULL DEFAULT 0.00,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_by bigint NOT NULL REFERENCES user_profiles(id),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_code),
    CONSTRAINT projects_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT projects_status_valid CHECK (status IN ('planned', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_budget_valid CHECK (budget >= 0),
    CONSTRAINT projects_dates_valid CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT projects_completion_valid CHECK (completed_date IS NULL OR completed_date >= start_date)
);

CREATE TABLE project_members (
    id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(id),
    user_id bigint NOT NULL REFERENCES user_profiles(id),
    member_role varchar(40) NOT NULL DEFAULT 'contributor',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    hourly_rate numeric(12,2),
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at timestamptz,
    is_active boolean NOT NULL DEFAULT true,
    UNIQUE (project_id, user_id),
    CONSTRAINT project_members_allocation_valid CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_rate_valid CHECK (hourly_rate IS NULL OR hourly_rate >= 0),
    CONSTRAINT project_members_dates_valid CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE tasks (
    id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(id),
    parent_task_id bigint REFERENCES tasks(id),
    assigned_to bigint REFERENCES user_profiles(id),
    task_key varchar(60) NOT NULL,
    title varchar(240) NOT NULL,
    details text,
    status varchar(30) NOT NULL DEFAULT 'backlog',
    priority smallint NOT NULL DEFAULT 3,
    estimated_minutes integer NOT NULL DEFAULT 0,
    actual_minutes integer NOT NULL DEFAULT 0,
    due_at timestamptz,
    started_at timestamptz,
    completed_at timestamptz,
    labels text[] NOT NULL DEFAULT ARRAY[]::text[],
    custom_attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, task_key),
    CONSTRAINT tasks_status_valid CHECK (status IN ('backlog', 'ready', 'in_progress', 'blocked', 'review', 'done', 'cancelled')),
    CONSTRAINT tasks_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_minutes_valid CHECK (estimated_minutes >= 0),
    CONSTRAINT tasks_actual_minutes_valid CHECK (actual_minutes >= 0),
    CONSTRAINT tasks_completion_valid CHECK (completed_at IS NULL OR completed_at >= created_at)
);

CREATE TABLE task_events (
    id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks(id),
    actor_id bigint REFERENCES user_profiles(id),
    event_type varchar(50) NOT NULL,
    previous_status varchar(30),
    new_status varchar(30),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    event_message text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_system varchar(80) NOT NULL DEFAULT 'application',
    CONSTRAINT task_events_status_transition_valid CHECK (new_status IS NULL OR new_status IN ('backlog', 'ready', 'in_progress', 'blocked', 'review', 'done', 'cancelled'))
);

CREATE TABLE audit_log (
    id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organizations(id),
    actor_id bigint REFERENCES user_profiles(id),
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    action_name varchar(80) NOT NULL,
    request_identifier varchar(120),
    ip_address_text varchar(80),
    before_state jsonb,
    after_state jsonb,
    context_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(id),
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(30) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    issued_by bigint REFERENCES user_profiles(id),
    paid_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_due_date_valid CHECK (due_date >= issue_date),
    CONSTRAINT invoices_subtotal_valid CHECK (subtotal >= 0),
    CONSTRAINT invoices_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT invoices_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT invoices_total_valid CHECK (total_amount = subtotal + tax_amount - discount_amount),
    CONSTRAINT invoices_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE payment_transactions (
    id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(id),
    organization_id bigint NOT NULL REFERENCES organizations(id),
    transaction_reference varchar(120) NOT NULL UNIQUE,
    payment_provider varchar(60) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    failure_reason text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_status_valid CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transactions_amount_valid CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, updated_at DESC);

CREATE INDEX user_profiles_organization_idx
    ON user_profiles (organization_id, is_enabled, last_name, first_name);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, status, priority, target_date);

CREATE INDEX project_members_user_active_idx
    ON project_members (user_id, is_active, project_id);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, status, priority, due_at);

CREATE INDEX tasks_assigned_due_idx
    ON tasks (assigned_to, status, due_at);

CREATE INDEX task_events_task_occurred_idx
    ON task_events (task_id, occurred_at DESC);

CREATE INDEX audit_log_entity_idx
    ON audit_log (entity_type, entity_id, created_at DESC);

CREATE INDEX audit_log_organization_created_idx
    ON audit_log (organization_id, created_at DESC);

CREATE INDEX invoices_organization_status_idx
    ON invoices (organization_id, invoice_status, due_date);

CREATE INDEX payment_transactions_invoice_status_idx
    ON payment_transactions (invoice_id, payment_status, created_at DESC);

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_owner;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO app_owner;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_owner;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_owner;
GRANT ALL PRIVILEGES ON TABLE task_events TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_owner;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_events TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO app_writer;

GRANT SELECT ON organizations TO app_reader;
GRANT SELECT ON user_profiles TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON project_members TO app_reader;
GRANT SELECT ON tasks TO app_reader;
GRANT SELECT ON task_events TO app_reader;
GRANT SELECT ON audit_log TO app_reader;
GRANT SELECT ON invoices TO app_reader;
GRANT SELECT ON payment_transactions TO app_reader;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE organizations_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE user_profiles_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE project_members_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE tasks_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE task_events_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_log_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE invoices_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE payment_transactions_id_seq TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE organizations_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE user_profiles_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE project_members_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE tasks_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE task_events_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_log_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoices_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_id_seq TO app_writer;

REVOKE DELETE ON organizations FROM app_writer;
REVOKE DELETE ON user_profiles FROM app_writer;
REVOKE DELETE ON projects FROM app_writer;
REVOKE DELETE ON project_members FROM app_writer;
REVOKE DELETE ON tasks FROM app_writer;
REVOKE DELETE ON task_events FROM app_writer;
REVOKE DELETE ON audit_log FROM app_writer;
REVOKE DELETE ON invoices FROM app_writer;
REVOKE DELETE ON payment_transactions FROM app_writer;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_owner;