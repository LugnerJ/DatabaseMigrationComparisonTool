DROP INDEX IF EXISTS idx_audit_events_actor_created_at;
DROP INDEX IF EXISTS idx_audit_events_entity_created_at;
DROP INDEX IF EXISTS idx_invoice_items_invoice_id;
DROP INDEX IF EXISTS idx_invoices_customer_status;
DROP INDEX IF EXISTS idx_payments_invoice_id;
DROP INDEX IF EXISTS idx_projects_customer_id;
DROP INDEX IF EXISTS idx_project_members_user_id;
DROP INDEX IF EXISTS idx_tasks_project_status;
DROP INDEX IF EXISTS idx_tasks_assignee_id;
DROP INDEX IF EXISTS idx_comments_task_id;
DROP INDEX IF EXISTS idx_api_keys_user_id;
DROP INDEX IF EXISTS idx_user_sessions_user_id;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS application_reader;
DROP ROLE IF EXISTS application_owner;

CREATE ROLE application_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE application_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    legal_name varchar(240) NOT NULL,
    display_name varchar(180) NOT NULL,
    billing_email varchar(320) NOT NULL,
    billing_country varchar(2) NOT NULL,
    tax_identifier varchar(80),
    account_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_check
        CHECK (account_status IN ('prospect', 'active', 'suspended', 'closed')),
    CONSTRAINT customers_credit_limit_check
        CHECK (credit_limit >= 0),
    CONSTRAINT customers_country_check
        CHECK (length(billing_country) = 2)
);

CREATE TABLE application_users (
    user_id bigint PRIMARY KEY,
    customer_id bigint REFERENCES customers(customer_id) ON DELETE CASCADE,
    username varchar(120) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    full_name varchar(240) NOT NULL,
    password_digest varchar(512) NOT NULL,
    user_status varchar(24) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_users_status_check
        CHECK (user_status IN ('invited', 'active', 'locked', 'disabled')),
    CONSTRAINT application_users_email_check
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE user_sessions (
    session_id varchar(160) PRIMARY KEY,
    user_id bigint NOT NULL REFERENCES application_users(user_id) ON DELETE CASCADE,
    issued_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at timestamptz NOT NULL,
    revoked_at timestamptz,
    client_ip_text varchar(64),
    client_description varchar(500),
    refresh_count integer NOT NULL DEFAULT 0,
    CONSTRAINT user_sessions_expiration_check
        CHECK (expires_at > issued_at),
    CONSTRAINT user_sessions_refresh_count_check
        CHECK (refresh_count >= 0)
);

CREATE TABLE api_keys (
    api_key_id bigint PRIMARY KEY,
    user_id bigint NOT NULL REFERENCES application_users(user_id) ON DELETE CASCADE,
    key_name varchar(120) NOT NULL,
    key_digest varchar(512) NOT NULL UNIQUE,
    key_prefix varchar(24) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_used_at timestamptz,
    expires_at timestamptz,
    revoked_at timestamptz,
    CONSTRAINT api_keys_name_check
        CHECK (length(trim(key_name)) >= 2),
    CONSTRAINT api_keys_expiration_check
        CHECK (expires_at IS NULL OR expires_at > created_at)
);

CREATE TABLE projects (
    project_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    project_code varchar(60) NOT NULL,
    project_name varchar(240) NOT NULL,
    project_description text,
    project_status varchar(24) NOT NULL DEFAULT 'planning',
    budget_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    start_date date,
    target_date date,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_customer_code_unique
        UNIQUE (customer_id, project_code),
    CONSTRAINT projects_status_check
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_budget_check
        CHECK (budget_amount >= 0),
    CONSTRAINT projects_dates_check
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date)
);

CREATE TABLE project_members (
    project_id bigint NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES application_users(user_id) ON DELETE CASCADE,
    member_role varchar(32) NOT NULL DEFAULT 'member',
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    joined_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_role_check
        CHECK (member_role IN ('owner', 'manager', 'member', 'observer')),
    CONSTRAINT project_members_allocation_check
        CHECK (allocation_percent > 0 AND allocation_percent <= 100)
);

CREATE TABLE tasks (
    task_id bigint PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assignee_id bigint REFERENCES application_users(user_id) ON DELETE SET NULL,
    parent_task_id bigint REFERENCES tasks(task_id) ON DELETE CASCADE,
    task_key varchar(80) NOT NULL UNIQUE,
    task_title varchar(300) NOT NULL,
    task_description text,
    task_status varchar(24) NOT NULL DEFAULT 'open',
    priority smallint NOT NULL DEFAULT 3,
    estimated_hours numeric(10,2) NOT NULL DEFAULT 0.00,
    actual_hours numeric(10,2) NOT NULL DEFAULT 0.00,
    due_at timestamptz,
    completed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_status_check
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'done', 'cancelled')),
    CONSTRAINT tasks_priority_check
        CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_hours_check
        CHECK (estimated_hours >= 0),
    CONSTRAINT tasks_actual_hours_check
        CHECK (actual_hours >= 0),
    CONSTRAINT tasks_completion_check
        CHECK ((task_status = 'done' AND completed_at IS NOT NULL) OR task_status <> 'done')
);

CREATE TABLE comments (
    comment_id bigint PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    author_user_id bigint NOT NULL REFERENCES application_users(user_id),
    comment_body text NOT NULL,
    is_internal boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    edited_at timestamptz,
    CONSTRAINT comments_body_check
        CHECK (length(trim(comment_body)) > 0),
    CONSTRAINT comments_edit_check
        CHECK (edited_at IS NULL OR edited_at >= created_at)
);

CREATE TABLE invoices (
    invoice_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    paid_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_status_check
        CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT invoices_date_check
        CHECK (due_date >= issue_date),
    CONSTRAINT invoices_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
            AND paid_amount >= 0
            AND total_amount = subtotal_amount + tax_amount - discount_amount
        ),
    CONSTRAINT invoices_paid_total_check
        CHECK (paid_amount <= total_amount),
    CONSTRAINT invoices_currency_check
        CHECK (length(currency_code) = 3)
);

CREATE TABLE invoice_items (
    invoice_item_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id) ON DELETE CASCADE,
    item_position integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_discount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    CONSTRAINT invoice_items_position_unique
        UNIQUE (invoice_id, item_position),
    CONSTRAINT invoice_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT invoice_items_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_items_tax_check
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_items_discount_check
        CHECK (line_discount >= 0),
    CONSTRAINT invoice_items_total_check
        CHECK (line_total >= 0)
);

CREATE TABLE payments (
    payment_id bigint PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_status varchar(24) NOT NULL DEFAULT 'pending',
    payment_method varchar(32) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    received_at timestamptz,
    processed_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_status_check
        CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT payments_method_check
        CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'credit', 'other')),
    CONSTRAINT payments_amount_check
        CHECK (amount > 0),
    CONSTRAINT payments_currency_check
        CHECK (length(currency_code) = 3),
    CONSTRAINT payments_processing_check
        CHECK (processed_at IS NULL OR processed_at >= created_at)
);

CREATE TABLE audit_events (
    audit_event_id bigint PRIMARY KEY,
    actor_user_id bigint REFERENCES application_users(user_id) ON DELETE SET NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint NOT NULL,
    event_action varchar(80) NOT NULL,
    event_summary varchar(500) NOT NULL,
    previous_values text,
    new_values text,
    request_identifier varchar(160),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_check
        CHECK (length(trim(entity_type)) > 0 AND length(trim(event_action)) > 0),
    CONSTRAINT audit_events_entity_id_check
        CHECK (entity_id > 0)
);

CREATE INDEX idx_audit_events_actor_created_at
    ON audit_events (actor_user_id, created_at DESC);

CREATE INDEX idx_audit_events_entity_created_at
    ON audit_events (entity_type, entity_id, created_at DESC);

CREATE INDEX idx_invoice_items_invoice_id
    ON invoice_items (invoice_id, item_position);

CREATE INDEX idx_invoices_customer_status
    ON invoices (customer_id, invoice_status, due_date);

CREATE INDEX idx_payments_invoice_id
    ON payments (invoice_id, payment_status, created_at DESC);

CREATE INDEX idx_projects_customer_id
    ON projects (customer_id, project_status, updated_at DESC);

CREATE INDEX idx_project_members_user_id
    ON project_members (user_id, project_id);

CREATE INDEX idx_tasks_project_status
    ON tasks (project_id, task_status, priority, due_at);

CREATE INDEX idx_tasks_assignee_id
    ON tasks (assignee_id, task_status, due_at);

CREATE INDEX idx_comments_task_id
    ON comments (task_id, created_at DESC);

CREATE INDEX idx_api_keys_user_id
    ON api_keys (user_id, revoked_at, expires_at);

CREATE INDEX idx_user_sessions_user_id
    ON user_sessions (user_id, expires_at);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE application_users FROM PUBLIC;
REVOKE ALL ON TABLE user_sessions FROM PUBLIC;
REVOKE ALL ON TABLE api_keys FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE project_members FROM PUBLIC;
REVOKE ALL ON TABLE tasks FROM PUBLIC;
REVOKE ALL ON TABLE comments FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_items FROM PUBLIC;
REVOKE ALL ON TABLE payments FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_reader;
GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT ALL PRIVILEGES ON TABLE customers TO application_owner;
GRANT ALL PRIVILEGES ON TABLE application_users TO application_owner;
GRANT ALL PRIVILEGES ON TABLE user_sessions TO application_owner;
GRANT ALL PRIVILEGES ON TABLE api_keys TO application_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO application_owner;
GRANT ALL PRIVILEGES ON TABLE project_members TO application_owner;
GRANT ALL PRIVILEGES ON TABLE tasks TO application_owner;
GRANT ALL PRIVILEGES ON TABLE comments TO application_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO application_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_items TO application_owner;
GRANT ALL PRIVILEGES ON TABLE payments TO application_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO application_owner;

GRANT SELECT ON TABLE customers TO application_reader;
GRANT SELECT ON TABLE application_users TO application_reader;
GRANT SELECT ON TABLE projects TO application_reader;
GRANT SELECT ON TABLE project_members TO application_reader;
GRANT SELECT ON TABLE tasks TO application_reader;
GRANT SELECT ON TABLE comments TO application_reader;
GRANT SELECT ON TABLE invoices TO application_reader;
GRANT SELECT ON TABLE invoice_items TO application_reader;
GRANT SELECT ON TABLE payments TO application_reader;
GRANT SELECT ON TABLE audit_events TO application_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE application_users TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_sessions TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE api_keys TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE comments TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO application_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_items TO application_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payments TO application_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO application_writer;

GRANT application_reader TO reporting_user;
GRANT application_reader TO application_writer;
GRANT application_owner TO application_writer;