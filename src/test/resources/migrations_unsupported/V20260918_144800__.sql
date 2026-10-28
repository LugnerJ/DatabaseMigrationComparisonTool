DROP VIEW IF EXISTS payment;
DROP VIEW IF EXISTS invoice;
DROP VIEW IF EXISTS audit_event;
DROP VIEW IF EXISTS task_comment;
DROP VIEW IF EXISTS task;
DROP VIEW IF EXISTS project;
DROP VIEW IF EXISTS app_user;
DROP VIEW IF EXISTS organization;
DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS task_comment;
DROP TABLE IF EXISTS task;
DROP TABLE IF EXISTS project;
DROP TABLE IF EXISTS app_user;
DROP TABLE IF EXISTS organization;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organization (
    organization_id bigserial PRIMARY KEY,
    organization_code varchar(40) NOT NULL UNIQUE,
    organization_name varchar(200) NOT NULL,
    legal_name varchar(250),
    industry varchar(120),
    country_code char(2) NOT NULL,
    billing_email varchar(320),
    active boolean NOT NULL DEFAULT true,
    metadata text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organization_code_format CHECK (organization_code ~ '^[A-Z0-9_-]{3,40}$'),
    CONSTRAINT organization_country_format CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT organization_name_length CHECK (length(btrim(organization_name)) BETWEEN 2 AND 200),
    CONSTRAINT organization_email_format CHECK (
        billing_email IS NULL
        OR billing_email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'
    )
);
CREATE TABLE app_user (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    external_identifier varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(180) NOT NULL,
    user_status varchar(20) NOT NULL DEFAULT 'active',
    locale varchar(20) NOT NULL DEFAULT 'en-US',
    time_zone varchar(80) NOT NULL DEFAULT 'UTC',
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_user_external_unique UNIQUE (organization_id, external_identifier),
    CONSTRAINT app_user_email_unique UNIQUE (organization_id, email),
    CONSTRAINT app_user_status_valid CHECK (user_status IN ('active', 'invited', 'suspended', 'disabled')),
    CONSTRAINT app_user_email_format CHECK (
        email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'
    ),
    CONSTRAINT app_user_display_name_length CHECK (length(btrim(display_name)) BETWEEN 1 AND 180)
);
CREATE TABLE project (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    owner_user_id bigint NOT NULL REFERENCES app_user (user_id),
    project_key varchar(30) NOT NULL,
    project_name varchar(200) NOT NULL,
    description text,
    lifecycle_status varchar(20) NOT NULL DEFAULT 'planning',
    priority smallint NOT NULL DEFAULT 3,
    budget_amount numeric(14,2),
    budget_currency char(3) NOT NULL DEFAULT 'USD',
    start_date date,
    target_date date,
    archived_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_key_unique UNIQUE (organization_id, project_key),
    CONSTRAINT project_status_valid CHECK (lifecycle_status IN ('planning', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT project_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT project_budget_valid CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT project_dates_valid CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT project_currency_format CHECK (budget_currency ~ '^[A-Z]{3}$')
);
CREATE TABLE task (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES project (project_id),
    assigned_user_id bigint REFERENCES app_user (user_id),
    parent_task_id bigint REFERENCES task (task_id),
    task_code varchar(40) NOT NULL,
    title varchar(240) NOT NULL,
    details text,
    task_status varchar(20) NOT NULL DEFAULT 'open',
    priority smallint NOT NULL DEFAULT 3,
    estimated_minutes integer,
    actual_minutes integer,
    due_at timestamptz,
    completed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_code_unique UNIQUE (project_id, task_code),
    CONSTRAINT task_status_valid CHECK (task_status IN ('open', 'in_progress', 'blocked', 'completed', 'cancelled')),
    CONSTRAINT task_priority_valid CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT task_estimate_valid CHECK (estimated_minutes IS NULL OR estimated_minutes >= 0),
    CONSTRAINT task_actual_valid CHECK (actual_minutes IS NULL OR actual_minutes >= 0),
    CONSTRAINT task_completion_valid CHECK (
        (task_status = 'completed' AND completed_at IS NOT NULL)
        OR (task_status <> 'completed')
    ),
    CONSTRAINT task_title_length CHECK (length(btrim(title)) BETWEEN 1 AND 240)
);
CREATE TABLE task_comment (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES task (task_id),
    author_user_id bigint NOT NULL REFERENCES app_user (user_id),
    comment_body text NOT NULL,
    internal_only boolean NOT NULL DEFAULT false,
    edited_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT task_comment_body_length CHECK (length(btrim(comment_body)) BETWEEN 1 AND 20000)
);
CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organization (organization_id),
    actor_user_id bigint REFERENCES app_user (user_id),
    event_type varchar(80) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    request_identifier varchar(120),
    event_payload text,
    source_ip_text varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_type_length CHECK (length(btrim(event_type)) BETWEEN 1 AND 80),
    CONSTRAINT audit_entity_type_length CHECK (length(btrim(entity_type)) BETWEEN 1 AND 80),
    CONSTRAINT audit_source_ip_length CHECK (source_ip_text IS NULL OR length(source_ip_text) BETWEEN 3 AND 64)
);
CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    project_id bigint REFERENCES project (project_id),
    invoice_number varchar(50) NOT NULL,
    invoice_status varchar(20) NOT NULL DEFAULT 'draft',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    issued_on date,
    due_on date,
    paid_on date,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_number_unique UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoice_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_amounts_valid CHECK (
        subtotal >= 0
        AND tax_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal + tax_amount
    ),
    CONSTRAINT invoice_currency_format CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoice_dates_valid CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on),
    CONSTRAINT invoice_paid_date_valid CHECK (invoice_status <> 'paid' OR paid_on IS NOT NULL)
);
CREATE TABLE payment (
    payment_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoice (invoice_id),
    organization_id bigint NOT NULL REFERENCES organization (organization_id),
    payment_reference varchar(120) NOT NULL,
    payment_status varchar(20) NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_name varchar(100),
    provider_transaction_id varchar(180),
    received_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_reference_unique UNIQUE (organization_id, payment_reference),
    CONSTRAINT payment_status_valid CHECK (payment_status IN ('pending', 'authorized', 'settled', 'failed', 'refunded')),
    CONSTRAINT payment_amount_valid CHECK (amount > 0),
    CONSTRAINT payment_currency_format CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_received_valid CHECK (
        payment_status NOT IN ('settled', 'refunded')
        OR received_at IS NOT NULL
    )
);
CREATE INDEX organization_active_name_idx
    ON organization (active, organization_name);
CREATE INDEX app_user_organization_status_idx
    ON app_user (organization_id, user_status);
CREATE INDEX project_owner_status_idx
    ON project (owner_user_id, lifecycle_status);
CREATE INDEX project_target_date_idx
    ON project (target_date)
    WHERE lifecycle_status IN ('planning', 'active');
CREATE INDEX task_project_status_priority_idx
    ON task (project_id, task_status, priority);
CREATE INDEX task_assignee_due_at_idx
    ON task (assigned_user_id, due_at)
    WHERE task_status NOT IN ('completed', 'cancelled');
CREATE INDEX task_comment_task_created_idx
    ON task_comment (task_id, created_at);
CREATE INDEX audit_event_organization_occurred_idx
    ON audit_event (organization_id, occurred_at DESC);
CREATE INDEX audit_event_entity_lookup_idx
    ON audit_event (entity_type, entity_id, occurred_at DESC);
CREATE INDEX invoice_organization_status_idx
    ON invoice (organization_id, invoice_status);
CREATE INDEX invoice_due_date_idx
    ON invoice (due_on)
    WHERE invoice_status IN ('issued', 'partially_paid');
CREATE INDEX payment_invoice_status_idx
    ON payment (invoice_id, payment_status);
CREATE INDEX payment_provider_transaction_idx
    ON payment (provider_name, provider_transaction_id)
    WHERE provider_transaction_id IS NOT NULL;
REVOKE ALL PRIVILEGES ON TABLE organization FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE app_user FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE task FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE task_comment FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE invoice FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment FROM PUBLIC;
GRANT SELECT ON TABLE organization TO app_reader;
GRANT SELECT ON TABLE app_user TO app_reader;
GRANT SELECT ON TABLE project TO app_reader;
GRANT SELECT ON TABLE task TO app_reader;
GRANT SELECT ON TABLE task_comment TO app_reader;
GRANT SELECT ON TABLE audit_event TO app_reader;
GRANT SELECT ON TABLE invoice TO app_reader;
GRANT SELECT ON TABLE payment TO app_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE organization TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE app_user TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE project TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE task TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comment TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_event TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE organization TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE app_user TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE project TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE task TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comment TO app_service;
GRANT SELECT, INSERT ON TABLE audit_event TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice TO app_service;
GRANT SELECT, INSERT, UPDATE ON TABLE payment TO app_service;
GRANT USAGE, SELECT ON SEQUENCE organization_organization_id_seq TO app_writer, app_service;
GRANT USAGE, SELECT ON SEQUENCE app_user_user_id_seq TO app_writer, app_service;
GRANT USAGE, SELECT ON SEQUENCE project_project_id_seq TO app_writer, app_service;
GRANT USAGE, SELECT ON SEQUENCE task_task_id_seq TO app_writer, app_service;
GRANT USAGE, SELECT ON SEQUENCE task_comment_comment_id_seq TO app_writer, app_service;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_writer, app_service;
GRANT USAGE, SELECT ON SEQUENCE invoice_invoice_id_seq TO app_writer, app_service;
GRANT USAGE, SELECT ON SEQUENCE payment_payment_id_seq TO app_writer, app_service;
GRANT app_reader TO app_service;
GRANT app_reader TO app_writer;