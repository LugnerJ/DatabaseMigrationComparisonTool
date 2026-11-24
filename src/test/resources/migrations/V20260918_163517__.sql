DROP TABLE IF EXISTS document_versions;
DROP TABLE IF EXISTS documents;
DROP TABLE IF EXISTS invoice_lines;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS tenants;

DROP ROLE IF EXISTS app_owner;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE tenants (
    tenant_id bigserial PRIMARY KEY,
    tenant_code varchar(64) NOT NULL UNIQUE,
    legal_name varchar(255) NOT NULL,
    display_name varchar(255) NOT NULL,
    billing_email varchar(320) NOT NULL,
    status varchar(32) NOT NULL DEFAULT 'active',
    settings json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    created_by varchar(128) NOT NULL,
    updated_by varchar(128) NOT NULL
);

CREATE TABLE app_users (
    user_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    external_subject varchar(255) NOT NULL,
    email varchar(320) NOT NULL,
    full_name varchar(255) NOT NULL,
    preferred_locale varchar(16) NOT NULL DEFAULT 'en-US',
    time_zone varchar(64) NOT NULL DEFAULT 'UTC',
    status varchar(32) NOT NULL DEFAULT 'active',
    last_login_at timestamptz,
    profile json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    created_by varchar(128) NOT NULL,
    updated_by varchar(128) NOT NULL,
    UNIQUE (tenant_id, external_subject),
    UNIQUE (tenant_id, email)
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    project_key varchar(32) NOT NULL,
    project_name varchar(255) NOT NULL,
    description text,
    lifecycle_state varchar(32) NOT NULL DEFAULT 'planned',
    owner_user_id bigint REFERENCES app_users (user_id),
    budget_amount numeric(18,2) NOT NULL DEFAULT 0,
    budget_currency varchar(3) NOT NULL DEFAULT 'USD',
    start_date date,
    target_date date,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    created_by varchar(128) NOT NULL,
    updated_by varchar(128) NOT NULL,
    UNIQUE (tenant_id, project_key)
);

CREATE TABLE project_members (
    project_member_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects (project_id),
    user_id bigint NOT NULL REFERENCES app_users (user_id),
    member_role varchar(64) NOT NULL DEFAULT 'member',
    access_level varchar(32) NOT NULL DEFAULT 'read',
    invited_at timestamptz NOT NULL DEFAULT now(),
    accepted_at timestamptz,
    removed_at timestamptz,
    invitation_note text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (project_id, user_id)
);

CREATE TABLE api_keys (
    api_key_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    user_id bigint REFERENCES app_users (user_id),
    project_id bigint REFERENCES projects (project_id),
    key_name varchar(128) NOT NULL,
    key_prefix varchar(32) NOT NULL,
    key_digest bytea NOT NULL,
    scopes json,
    status varchar(32) NOT NULL DEFAULT 'active',
    expires_at timestamptz,
    last_used_at timestamptz,
    revoked_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    created_by varchar(128) NOT NULL,
    UNIQUE (tenant_id, key_prefix)
);

CREATE TABLE documents (
    document_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    project_id bigint REFERENCES projects (project_id),
    document_key varchar(128) NOT NULL,
    title varchar(500) NOT NULL,
    document_type varchar(64) NOT NULL,
    current_version_number integer NOT NULL DEFAULT 0,
    lifecycle_state varchar(32) NOT NULL DEFAULT 'draft',
    owner_user_id bigint REFERENCES app_users (user_id),
    tags json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    created_by varchar(128) NOT NULL,
    updated_by varchar(128) NOT NULL,
    UNIQUE (tenant_id, document_key)
);

CREATE TABLE document_versions (
    document_version_id bigserial PRIMARY KEY,
    document_id bigint NOT NULL REFERENCES documents (document_id),
    version_number integer NOT NULL,
    content text NOT NULL,
    content_type varchar(128) NOT NULL DEFAULT 'text/plain',
    content_hash bytea NOT NULL,
    change_summary varchar(1000),
    created_at timestamptz NOT NULL DEFAULT now(),
    created_by varchar(128) NOT NULL,
    published_at timestamptz,
    archived_at timestamptz,
    UNIQUE (document_id, version_number)
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants (tenant_id),
    project_id bigint REFERENCES projects (project_id),
    invoice_number varchar(64) NOT NULL,
    invoice_status varchar(32) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL,
    due_date date,
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    billing_contact json,
    notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    created_by varchar(128) NOT NULL,
    updated_by varchar(128) NOT NULL,
    UNIQUE (tenant_id, invoice_number)
);

CREATE TABLE invoice_lines (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices (invoice_id),
    line_number integer NOT NULL,
    description varchar(1000) NOT NULL,
    quantity numeric(18,4) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    line_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_rate numeric(8,4) NOT NULL DEFAULT 0,
    service_period_start date,
    service_period_end date,
    project_reference varchar(128),
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    tenant_id bigint REFERENCES tenants (tenant_id),
    actor_user_id bigint REFERENCES app_users (user_id),
    event_name varchar(128) NOT NULL,
    resource_type varchar(128) NOT NULL,
    resource_id varchar(255),
    request_id varchar(128),
    source_ip varchar(64),
    user_agent text,
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    recorded_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX tenants_status_idx
    ON tenants (status);

CREATE INDEX app_users_tenant_status_idx
    ON app_users (tenant_id, status);

CREATE INDEX projects_tenant_state_idx
    ON projects (tenant_id, lifecycle_state);

CREATE INDEX project_members_user_idx
    ON project_members (user_id);

CREATE INDEX api_keys_tenant_status_idx
    ON api_keys (tenant_id, status);

CREATE INDEX documents_project_state_idx
    ON documents (project_id, lifecycle_state);

CREATE INDEX document_versions_document_created_idx
    ON document_versions (document_id, created_at DESC);

CREATE INDEX invoices_tenant_status_idx
    ON invoices (tenant_id, invoice_status);

CREATE INDEX invoice_lines_invoice_idx
    ON invoice_lines (invoice_id);

CREATE INDEX audit_events_tenant_occurred_idx
    ON audit_events (tenant_id, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_auditor;

GRANT ALL PRIVILEGES ON TABLE tenants TO app_owner;
GRANT ALL PRIVILEGES ON TABLE app_users TO app_owner;
GRANT ALL PRIVILEGES ON TABLE projects TO app_owner;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_owner;
GRANT ALL PRIVILEGES ON TABLE api_keys TO app_owner;
GRANT ALL PRIVILEGES ON TABLE documents TO app_owner;
GRANT ALL PRIVILEGES ON TABLE document_versions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_owner;
GRANT ALL PRIVILEGES ON TABLE invoice_lines TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE tenants TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE api_keys TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE documents TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE document_versions TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoice_lines TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE tenants TO app_reader;
GRANT SELECT ON TABLE app_users TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE project_members TO app_reader;
GRANT SELECT ON TABLE api_keys TO app_reader;
GRANT SELECT ON TABLE documents TO app_reader;
GRANT SELECT ON TABLE document_versions TO app_reader;
GRANT SELECT ON TABLE invoices TO app_reader;
GRANT SELECT ON TABLE invoice_lines TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;

GRANT SELECT ON TABLE tenants TO app_auditor;
GRANT SELECT ON TABLE app_users TO app_auditor;
GRANT SELECT ON TABLE projects TO app_auditor;
GRANT SELECT ON TABLE project_members TO app_auditor;
GRANT SELECT ON TABLE api_keys TO app_auditor;
GRANT SELECT ON TABLE documents TO app_auditor;
GRANT SELECT ON TABLE document_versions TO app_auditor;
GRANT SELECT ON TABLE invoices TO app_auditor;
GRANT SELECT ON TABLE invoice_lines TO app_auditor;
GRANT SELECT ON TABLE audit_events TO app_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_auditor;