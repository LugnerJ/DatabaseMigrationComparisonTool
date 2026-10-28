DROP TABLE IF EXISTS migration_job_attempts;
DROP TABLE IF EXISTS migration_jobs;
DROP TABLE IF EXISTS migration_document_tags;
DROP TABLE IF EXISTS migration_documents;
DROP TABLE IF EXISTS migration_invoice_lines;
DROP TABLE IF EXISTS migration_invoices;
DROP TABLE IF EXISTS migration_audit_events;
DROP TABLE IF EXISTS migration_api_keys;
DROP TABLE IF EXISTS migration_project_members;
DROP TABLE IF EXISTS migration_projects;
DROP TABLE IF EXISTS migration_users;
DROP TABLE IF EXISTS migration_tenants;

DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_migration_user;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_migration_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_key TEXT NOT NULL UNIQUE,
    legal_name TEXT NOT NULL,
    display_name TEXT NOT NULL,
    billing_email TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active',
    timezone_name TEXT NOT NULL DEFAULT 'UTC',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_tenants_status_chk CHECK (status IN ('active', 'suspended', 'closed')),
    CONSTRAINT migration_tenants_key_length_chk CHECK (char_length(tenant_key) BETWEEN 3 AND 120),
    CONSTRAINT migration_tenants_email_length_chk CHECK (char_length(billing_email) BETWEEN 5 AND 320)
);

CREATE TABLE migration_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES migration_tenants (tenant_id),
    external_user_key TEXT NOT NULL,
    email_address TEXT NOT NULL,
    full_name TEXT NOT NULL,
    preferred_locale TEXT NOT NULL DEFAULT 'en-US',
    status TEXT NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_users_status_chk CHECK (status IN ('active', 'invited', 'disabled')),
    CONSTRAINT migration_users_email_chk CHECK (position('@' IN email_address) > 1),
    CONSTRAINT migration_users_tenant_external_key_uk UNIQUE (tenant_id, external_user_key),
    CONSTRAINT migration_users_tenant_email_uk UNIQUE (tenant_id, email_address)
);

CREATE TABLE migration_projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES migration_tenants (tenant_id),
    project_key TEXT NOT NULL,
    project_name TEXT NOT NULL,
    description TEXT,
    lifecycle_status TEXT NOT NULL DEFAULT 'planning',
    budget_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    budget_currency CHAR(3) NOT NULL DEFAULT 'USD',
    starts_on DATE,
    ends_on DATE,
    created_by BIGINT NOT NULL REFERENCES migration_users (user_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_projects_status_chk CHECK (lifecycle_status IN ('planning', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT migration_projects_budget_chk CHECK (budget_amount >= 0),
    CONSTRAINT migration_projects_date_chk CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT migration_projects_currency_chk CHECK (budget_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT migration_projects_tenant_key_uk UNIQUE (tenant_id, project_key)
);

CREATE TABLE migration_project_members (
    project_id BIGINT NOT NULL REFERENCES migration_projects (project_id),
    user_id BIGINT NOT NULL REFERENCES migration_users (user_id),
    membership_role TEXT NOT NULL DEFAULT 'member',
    allocation_percent NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMPTZ,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT migration_project_members_role_chk CHECK (membership_role IN ('owner', 'manager', 'member', 'viewer')),
    CONSTRAINT migration_project_members_allocation_chk CHECK (allocation_percent >= 0 AND allocation_percent <= 100),
    CONSTRAINT migration_project_members_dates_chk CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE migration_api_keys (
    api_key_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES migration_tenants (tenant_id),
    user_id BIGINT REFERENCES migration_users (user_id),
    key_name TEXT NOT NULL,
    key_digest TEXT NOT NULL UNIQUE,
    scopes TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    last_used_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_api_keys_name_chk CHECK (char_length(key_name) BETWEEN 1 AND 150),
    CONSTRAINT migration_api_keys_digest_chk CHECK (char_length(key_digest) >= 32),
    CONSTRAINT migration_api_keys_expiry_chk CHECK (expires_at IS NULL OR expires_at > created_at)
);

CREATE TABLE migration_audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES migration_tenants (tenant_id),
    actor_user_id BIGINT REFERENCES migration_users (user_id),
    event_type TEXT NOT NULL,
    entity_type TEXT NOT NULL,
    entity_id BIGINT,
    request_id TEXT,
    source_ip TEXT,
    event_payload JSON,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_audit_events_type_chk CHECK (char_length(event_type) BETWEEN 1 AND 120),
    CONSTRAINT migration_audit_events_entity_chk CHECK (char_length(entity_type) BETWEEN 1 AND 120)
);

CREATE TABLE migration_invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES migration_tenants (tenant_id),
    project_id BIGINT REFERENCES migration_projects (project_id),
    invoice_number TEXT NOT NULL,
    invoice_status TEXT NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE,
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    paid_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoices_status_chk CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT migration_invoices_amounts_chk CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND total_amount >= 0),
    CONSTRAINT migration_invoices_total_chk CHECK (total_amount = subtotal_amount + tax_amount),
    CONSTRAINT migration_invoices_date_chk CHECK (due_date IS NULL OR due_date >= issue_date),
    CONSTRAINT migration_invoices_currency_chk CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT migration_invoices_tenant_number_uk UNIQUE (tenant_id, invoice_number)
);

CREATE TABLE migration_invoice_lines (
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES migration_invoices (invoice_id),
    line_number INTEGER NOT NULL,
    description TEXT NOT NULL,
    quantity NUMERIC(14, 3) NOT NULL DEFAULT 1,
    unit_price NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(6, 3) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_lines_number_chk CHECK (line_number > 0),
    CONSTRAINT migration_invoice_lines_quantity_chk CHECK (quantity > 0),
    CONSTRAINT migration_invoice_lines_price_chk CHECK (unit_price >= 0),
    CONSTRAINT migration_invoice_lines_tax_chk CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT migration_invoice_lines_total_chk CHECK (line_total >= 0),
    CONSTRAINT migration_invoice_lines_invoice_number_uk UNIQUE (invoice_id, line_number)
);

CREATE TABLE migration_documents (
    document_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES migration_tenants (tenant_id),
    project_id BIGINT REFERENCES migration_projects (project_id),
    uploaded_by BIGINT NOT NULL REFERENCES migration_users (user_id),
    document_name TEXT NOT NULL,
    storage_key TEXT NOT NULL UNIQUE,
    media_type TEXT NOT NULL,
    byte_size BIGINT NOT NULL,
    checksum_sha256 TEXT NOT NULL,
    document_status TEXT NOT NULL DEFAULT 'available',
    metadata JSON,
    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archived_at TIMESTAMPTZ,
    CONSTRAINT migration_documents_size_chk CHECK (byte_size >= 0),
    CONSTRAINT migration_documents_status_chk CHECK (document_status IN ('pending', 'available', 'quarantined', 'archived')),
    CONSTRAINT migration_documents_checksum_chk CHECK (char_length(checksum_sha256) = 64),
    CONSTRAINT migration_documents_name_chk CHECK (char_length(document_name) BETWEEN 1 AND 255)
);

CREATE TABLE migration_document_tags (
    document_id BIGINT NOT NULL REFERENCES migration_documents (document_id),
    tag_name TEXT NOT NULL,
    tagged_by BIGINT REFERENCES migration_users (user_id),
    tagged_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (document_id, tag_name),
    CONSTRAINT migration_document_tags_name_chk CHECK (char_length(tag_name) BETWEEN 1 AND 80)
);

CREATE TABLE migration_jobs (
    job_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES migration_tenants (tenant_id),
    job_type TEXT NOT NULL,
    job_status TEXT NOT NULL DEFAULT 'queued',
    priority SMALLINT NOT NULL DEFAULT 100,
    payload JSON,
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    attempt_count INTEGER NOT NULL DEFAULT 0,
    max_attempts INTEGER NOT NULL DEFAULT 5,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_jobs_status_chk CHECK (job_status IN ('queued', 'running', 'succeeded', 'failed', 'cancelled')),
    CONSTRAINT migration_jobs_priority_chk CHECK (priority BETWEEN 0 AND 1000),
    CONSTRAINT migration_jobs_attempts_chk CHECK (attempt_count >= 0 AND max_attempts > 0),
    CONSTRAINT migration_jobs_schedule_chk CHECK (finished_at IS NULL OR started_at IS NULL OR finished_at >= started_at)
);

CREATE TABLE migration_job_attempts (
    job_attempt_id BIGSERIAL PRIMARY KEY,
    job_id BIGINT NOT NULL REFERENCES migration_jobs (job_id),
    attempt_number INTEGER NOT NULL,
    attempt_status TEXT NOT NULL,
    worker_name TEXT,
    error_message TEXT,
    started_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    finished_at TIMESTAMPTZ,
    execution_metadata JSON,
    CONSTRAINT migration_job_attempts_number_chk CHECK (attempt_number > 0),
    CONSTRAINT migration_job_attempts_status_chk CHECK (attempt_status IN ('running', 'succeeded', 'failed', 'cancelled')),
    CONSTRAINT migration_job_attempts_dates_chk CHECK (finished_at IS NULL OR finished_at >= started_at),
    CONSTRAINT migration_job_attempts_job_number_uk UNIQUE (job_id, attempt_number)
);

CREATE INDEX migration_users_tenant_status_idx
    ON migration_users (tenant_id, status);

CREATE INDEX migration_projects_tenant_status_idx
    ON migration_projects (tenant_id, lifecycle_status);

CREATE INDEX migration_project_members_user_idx
    ON migration_project_members (user_id, membership_role);

CREATE INDEX migration_api_keys_tenant_active_idx
    ON migration_api_keys (tenant_id, revoked_at, expires_at);

CREATE INDEX migration_audit_events_tenant_time_idx
    ON migration_audit_events (tenant_id, occurred_at DESC);

CREATE INDEX migration_audit_events_actor_time_idx
    ON migration_audit_events (actor_user_id, occurred_at DESC);

CREATE INDEX migration_invoices_tenant_status_idx
    ON migration_invoices (tenant_id, invoice_status, due_date);

CREATE INDEX migration_invoice_lines_invoice_idx
    ON migration_invoice_lines (invoice_id, line_number);

CREATE INDEX migration_documents_tenant_status_idx
    ON migration_documents (tenant_id, document_status, uploaded_at DESC);

CREATE INDEX migration_documents_project_idx
    ON migration_documents (project_id, uploaded_at DESC);

CREATE INDEX migration_document_tags_tag_idx
    ON migration_document_tags (tag_name, document_id);

CREATE INDEX migration_jobs_queue_idx
    ON migration_jobs (job_status, priority DESC, scheduled_at);

CREATE INDEX migration_jobs_tenant_status_idx
    ON migration_jobs (tenant_id, job_status, created_at DESC);

CREATE INDEX migration_job_attempts_job_status_idx
    ON migration_job_attempts (job_id, attempt_status);

REVOKE ALL ON TABLE migration_tenants FROM PUBLIC;
REVOKE ALL ON TABLE migration_users FROM PUBLIC;
REVOKE ALL ON TABLE migration_projects FROM PUBLIC;
REVOKE ALL ON TABLE migration_project_members FROM PUBLIC;
REVOKE ALL ON TABLE migration_api_keys FROM PUBLIC;
REVOKE ALL ON TABLE migration_audit_events FROM PUBLIC;
REVOKE ALL ON TABLE migration_invoices FROM PUBLIC;
REVOKE ALL ON TABLE migration_invoice_lines FROM PUBLIC;
REVOKE ALL ON TABLE migration_documents FROM PUBLIC;
REVOKE ALL ON TABLE migration_document_tags FROM PUBLIC;
REVOKE ALL ON TABLE migration_jobs FROM PUBLIC;
REVOKE ALL ON TABLE migration_job_attempts FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_migration_user;
GRANT USAGE ON SCHEMA public TO app_reporting_user;

GRANT SELECT ON TABLE migration_tenants TO app_reader;
GRANT SELECT ON TABLE migration_users TO app_reader;
GRANT SELECT ON TABLE migration_projects TO app_reader;
GRANT SELECT ON TABLE migration_project_members TO app_reader;
GRANT SELECT ON TABLE migration_api_keys TO app_reader;
GRANT SELECT ON TABLE migration_audit_events TO app_reader;
GRANT SELECT ON TABLE migration_invoices TO app_reader;
GRANT SELECT ON TABLE migration_invoice_lines TO app_reader;
GRANT SELECT ON TABLE migration_documents TO app_reader;
GRANT SELECT ON TABLE migration_document_tags TO app_reader;
GRANT SELECT ON TABLE migration_jobs TO app_reader;
GRANT SELECT ON TABLE migration_job_attempts TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE migration_tenants TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE migration_project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_api_keys TO app_writer;
GRANT SELECT, INSERT ON TABLE migration_audit_events TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE migration_invoice_lines TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_documents TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE migration_document_tags TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_jobs TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE migration_job_attempts TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_migration_user;
GRANT SELECT ON migration_tenants TO app_reporting_user;
GRANT SELECT ON migration_users TO app_reporting_user;
GRANT SELECT ON migration_projects TO app_reporting_user;
GRANT SELECT ON migration_project_members TO app_reporting_user;
GRANT SELECT ON migration_invoices TO app_reporting_user;
GRANT SELECT ON migration_invoice_lines TO app_reporting_user;
GRANT SELECT ON migration_documents TO app_reporting_user;
GRANT SELECT ON migration_document_tags TO app_reporting_user;
GRANT SELECT ON migration_jobs TO app_reporting_user;
GRANT SELECT ON migration_job_attempts TO app_reporting_user;

GRANT USAGE, SELECT ON SEQUENCE migration_tenants_tenant_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_users_user_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_api_keys_api_key_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_audit_events_audit_event_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_invoices_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_invoice_lines_invoice_line_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_documents_document_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_jobs_job_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE migration_job_attempts_job_attempt_id_seq TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_migration_user;

GRANT app_reader TO app_reporting_user;
GRANT app_reader TO app_migration_user;
GRANT app_writer TO app_migration_user;

ALTER DEFAULT PRIVILEGES REVOKE ALL ON TABLES FROM PUBLIC;
ALTER DEFAULT PRIVILEGES GRANT SELECT ON TABLES TO app_reader;
ALTER DEFAULT PRIVILEGES GRANT SELECT, INSERT, UPDATE ON TABLES TO app_writer;
ALTER DEFAULT PRIVILEGES GRANT USAGE, SELECT ON SEQUENCES TO app_writer;