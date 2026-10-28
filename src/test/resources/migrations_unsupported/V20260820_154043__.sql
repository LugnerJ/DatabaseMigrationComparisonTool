DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS app_users;
DROP TYPE IF EXISTS invoice_status;
DROP TYPE IF EXISTS project_status;
DROP ROLE IF EXISTS reporting_reader;
DROP ROLE IF EXISTS application_writer;
DROP ROLE IF EXISTS migration_operator;
COMMIT;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;
COMMIT;

CREATE TYPE project_status AS ENUM (
    'planned',
    'active',
    'paused',
    'completed',
    'archived'
);

CREATE TYPE invoice_status AS ENUM (
    'draft',
    'issued',
    'partially_paid',
    'paid',
    'voided'
);

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(160) NOT NULL UNIQUE,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    display_name VARCHAR(240) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile_data JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMPTZ,
    CONSTRAINT app_users_email_nonempty
        CHECK (length(btrim(email_address)) > 3),
    CONSTRAINT app_users_display_name_nonempty
        CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_code VARCHAR(80) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    billing_email VARCHAR(320),
    tax_identifier VARCHAR(120),
    settings JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archived_at TIMESTAMPTZ,
    CONSTRAINT organizations_name_nonempty
        CHECK (length(btrim(legal_name)) > 0),
    CONSTRAINT organizations_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES app_users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_code VARCHAR(100) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    description TEXT,
    status project_status NOT NULL DEFAULT 'planned',
    budget_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    start_date DATE,
    target_date DATE,
    completed_at TIMESTAMPTZ,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_code_unique
        UNIQUE (organization_id, project_code),
    CONSTRAINT projects_name_nonempty
        CHECK (length(btrim(project_name)) > 0),
    CONSTRAINT projects_budget_nonnegative
        CHECK (budget_amount >= 0),
    CONSTRAINT projects_dates_ordered
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date),
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations(organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT projects_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES app_users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE project_members (
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    member_role VARCHAR(100) NOT NULL,
    allocation_percent NUMERIC(6,3) NOT NULL DEFAULT 100,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    permissions JSONB NOT NULL DEFAULT '{}'::jsonb,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_role_nonempty
        CHECK (length(btrim(member_role)) > 0),
    CONSTRAINT project_members_allocation_range
        CHECK (allocation_percent >= 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_dates_ordered
        CHECK (left_at IS NULL OR left_at >= joined_at),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id)
        REFERENCES app_users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    project_id BIGINT,
    invoice_number VARCHAR(120) NOT NULL,
    status invoice_status NOT NULL DEFAULT 'draft',
    issued_on DATE,
    due_on DATE,
    subtotal NUMERIC(19,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(19,4) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(19,4) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    invoice_data JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_organization_number_unique
        UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_subtotal_nonnegative
        CHECK (subtotal >= 0),
    CONSTRAINT invoices_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT invoices_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT invoices_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT invoices_amount_paid_nonnegative
        CHECK (amount_paid >= 0),
    CONSTRAINT invoices_due_after_issue
        CHECK (due_on IS NULL OR issued_on IS NULL OR due_on >= issued_on),
    CONSTRAINT invoices_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations(organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT invoices_created_by_fk
        FOREIGN KEY (created_by)
        REFERENCES app_users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(18,6) NOT NULL DEFAULT 1,
    unit_price NUMERIC(19,4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(8,5) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(19,4) NOT NULL DEFAULT 0,
    line_tax NUMERIC(19,4) NOT NULL DEFAULT 0,
    line_total NUMERIC(19,4) NOT NULL DEFAULT 0,
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT invoice_lines_invoice_line_unique
        UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_description_nonempty
        CHECK (length(btrim(description)) > 0),
    CONSTRAINT invoice_lines_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT invoice_lines_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT invoice_lines_tax_rate_range
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT invoice_lines_subtotal_nonnegative
        CHECK (line_subtotal >= 0),
    CONSTRAINT invoice_lines_tax_nonnegative
        CHECK (line_tax >= 0),
    CONSTRAINT invoice_lines_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT invoice_lines_invoice_fk
        FOREIGN KEY (invoice_id)
        REFERENCES invoices(invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_user_id BIGINT,
    organization_id BIGINT,
    event_type VARCHAR(160) NOT NULL,
    entity_type VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(200),
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    request_identifier UUID,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_events_entity_type_nonempty
        CHECK (length(btrim(entity_type)) > 0),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES app_users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations(organization_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX app_users_active_created_idx
    ON app_users (is_active, created_at DESC);

CREATE INDEX organizations_created_by_idx
    ON organizations (created_by);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, status, updated_at DESC);

CREATE INDEX projects_target_date_idx
    ON projects (target_date)
    WHERE target_date IS NOT NULL;

CREATE INDEX project_members_user_project_idx
    ON project_members (user_id, project_id);

CREATE INDEX invoices_organization_status_date_idx
    ON invoices (organization_id, status, issued_on DESC);

CREATE INDEX invoices_project_idx
    ON invoices (project_id)
    WHERE project_id IS NOT NULL;

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id, line_number);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at DESC);

CREATE INDEX audit_events_payload_gin_idx
    ON audit_events
    USING GIN (event_payload);

GRANT USAGE ON TYPE project_status TO application_writer;
GRANT USAGE ON TYPE invoice_status TO application_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_writer;

GRANT SELECT, INSERT, UPDATE
    ON app_users,
       organizations,
       projects,
       project_members,
       invoices,
       invoice_lines,
       audit_events
    TO application_writer;

GRANT SELECT
    ON organizations,
       projects,
       project_members,
       invoices,
       invoice_lines,
       audit_events
    TO reporting_reader;

GRANT SELECT
    ON app_users
    TO reporting_reader;

GRANT INSERT
    ON audit_events
    TO application_writer;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_operator;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON app_users,
       organizations,
       projects,
       project_members,
       invoices,
       invoice_lines,
       audit_events
    TO migration_operator;

GRANT USAGE ON SCHEMA public TO application_writer;
GRANT USAGE ON SCHEMA public TO reporting_reader;
GRANT USAGE ON SCHEMA public TO migration_operator;
COMMIT;