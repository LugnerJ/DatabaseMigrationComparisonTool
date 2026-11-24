DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS customer_contacts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly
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

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(200) NOT NULL,
    organization_slug VARCHAR(160) NOT NULL UNIQUE,
    legal_name VARCHAR(240),
    industry VARCHAR(120),
    country_code CHAR(2),
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    billing_email VARCHAR(320),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations (organization_id)
        ON DELETE RESTRICT,
    external_reference VARCHAR(180),
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    display_name VARCHAR(250) NOT NULL,
    email_address VARCHAR(320) NOT NULL,
    phone_number VARCHAR(60),
    customer_status VARCHAR(40) NOT NULL DEFAULT 'active',
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    lifetime_value NUMERIC(18,2) NOT NULL DEFAULT 0,
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, external_reference),
    UNIQUE (organization_id, email_address)
);

CREATE TABLE customer_contacts (
    contact_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT,
    contact_type VARCHAR(40) NOT NULL,
    contact_value VARCHAR(320) NOT NULL,
    contact_label VARCHAR(120),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    verified_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, contact_type, contact_value)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations (organization_id)
        ON DELETE RESTRICT,
    customer_id BIGINT
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT,
    project_code VARCHAR(80) NOT NULL,
    project_name VARCHAR(220) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(40) NOT NULL DEFAULT 'planning',
    priority_level SMALLINT NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    start_date DATE,
    target_date DATE,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_code)
);

CREATE TABLE project_members (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL
        REFERENCES projects (project_id)
        ON DELETE RESTRICT,
    member_name VARCHAR(180) NOT NULL,
    member_email VARCHAR(320) NOT NULL,
    member_role VARCHAR(100) NOT NULL,
    allocation_percent NUMERIC(6,2) NOT NULL DEFAULT 100,
    hourly_rate NUMERIC(12,2) NOT NULL DEFAULT 0,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, member_email)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL
        REFERENCES projects (project_id)
        ON DELETE RESTRICT,
    customer_id BIGINT
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT,
    parent_task_id BIGINT
        REFERENCES tasks (task_id)
        ON DELETE RESTRICT,
    task_key VARCHAR(100) NOT NULL,
    task_title VARCHAR(240) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(40) NOT NULL DEFAULT 'open',
    task_priority SMALLINT NOT NULL DEFAULT 3,
    assigned_to VARCHAR(320),
    estimated_minutes INTEGER NOT NULL DEFAULT 0,
    actual_minutes INTEGER NOT NULL DEFAULT 0,
    due_at TIMESTAMPTZ,
    started_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, task_key)
);

CREATE TABLE task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL
        REFERENCES tasks (task_id)
        ON DELETE RESTRICT,
    author_name VARCHAR(180) NOT NULL,
    author_email VARCHAR(320) NOT NULL,
    comment_body TEXT NOT NULL,
    visibility_level VARCHAR(40) NOT NULL DEFAULT 'internal',
    reply_to_comment_id BIGINT
        REFERENCES task_comments (comment_id)
        ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations (organization_id)
        ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT,
    project_id BIGINT
        REFERENCES projects (project_id)
        ON DELETE RESTRICT,
    invoice_number VARCHAR(100) NOT NULL,
    invoice_status VARCHAR(40) NOT NULL DEFAULT 'draft',
    issued_on DATE,
    due_on DATE,
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(18,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    billing_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number)
);

CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL
        REFERENCES invoices (invoice_id)
        ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT,
    payment_reference VARCHAR(180) NOT NULL,
    payment_method VARCHAR(60) NOT NULL,
    payment_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    payment_amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    processed_at TIMESTAMPTZ,
    failure_reason TEXT,
    processor_metadata TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (payment_reference)
);

CREATE TABLE api_keys (
    api_key_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations (organization_id)
        ON DELETE RESTRICT,
    key_name VARCHAR(160) NOT NULL,
    key_hash VARCHAR(240) NOT NULL,
    key_prefix VARCHAR(40) NOT NULL,
    environment_name VARCHAR(40) NOT NULL DEFAULT 'production',
    scopes_text TEXT NOT NULL DEFAULT '',
    last_used_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_by VARCHAR(320) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, key_name),
    UNIQUE (key_hash)
);

CREATE TABLE notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL
        REFERENCES organizations (organization_id)
        ON DELETE RESTRICT,
    customer_id BIGINT
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT,
    notification_type VARCHAR(80) NOT NULL,
    delivery_channel VARCHAR(40) NOT NULL,
    recipient_address VARCHAR(320) NOT NULL,
    subject_line VARCHAR(300),
    message_body TEXT NOT NULL,
    notification_status VARCHAR(40) NOT NULL DEFAULT 'queued',
    attempt_count INTEGER NOT NULL DEFAULT 0,
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at TIMESTAMPTZ,
    failed_at TIMESTAMPTZ,
    failure_details TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT
        REFERENCES organizations (organization_id)
        ON DELETE RESTRICT,
    actor_name VARCHAR(180),
    actor_email VARCHAR(320),
    event_type VARCHAR(120) NOT NULL,
    entity_type VARCHAR(120) NOT NULL,
    entity_id BIGINT,
    event_summary VARCHAR(500) NOT NULL,
    event_details TEXT,
    request_identifier VARCHAR(180),
    source_ip_text VARCHAR(80),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, organization_name);

CREATE INDEX customers_organization_status_idx
    ON customers (organization_id, customer_status, last_name, first_name);

CREATE INDEX customer_contacts_customer_type_idx
    ON customer_contacts (customer_id, contact_type, is_primary);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status, target_date);

CREATE INDEX project_members_project_active_idx
    ON project_members (project_id, is_active, member_role);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, task_status, task_priority, due_at);

CREATE INDEX tasks_assignee_status_idx
    ON tasks (assigned_to, task_status, due_at);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX invoices_customer_status_due_idx
    ON invoices (customer_id, invoice_status, due_on);

CREATE INDEX invoices_organization_issued_idx
    ON invoices (organization_id, issued_on, invoice_status);

CREATE INDEX payments_invoice_status_processed_idx
    ON payments (invoice_id, payment_status, processed_at);

CREATE INDEX api_keys_organization_environment_idx
    ON api_keys (organization_id, environment_name, revoked_at);

CREATE INDEX notifications_delivery_status_schedule_idx
    ON notifications (delivery_channel, notification_status, scheduled_at);

CREATE INDEX audit_events_organization_occurred_idx
    ON audit_events (organization_id, occurred_at);

CREATE INDEX audit_events_entity_lookup_idx
    ON audit_events (entity_type, entity_id, occurred_at);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE, CREATE ON SCHEMA public TO app_admin;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON customer_contacts TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_members TO app_readonly;
GRANT SELECT ON tasks TO app_readonly;
GRANT SELECT ON task_comments TO app_readonly;
GRANT SELECT ON invoices TO app_readonly;
GRANT SELECT ON payments TO app_readonly;
GRANT SELECT ON api_keys TO app_readonly;
GRANT SELECT ON notifications TO app_readonly;
GRANT SELECT ON audit_events TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer_contacts TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON payments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON api_keys TO app_writer;
GRANT SELECT, INSERT, UPDATE ON notifications TO app_writer;
GRANT SELECT, INSERT, UPDATE ON audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON organizations, customers, customer_contacts, projects,
       project_members, tasks, task_comments, invoices, payments,
       api_keys, notifications, audit_events
    TO app_admin;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO app_writer;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA public
    TO app_admin;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_admin;