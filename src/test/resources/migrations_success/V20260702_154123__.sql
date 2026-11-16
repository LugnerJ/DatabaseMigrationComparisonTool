DROP SCHEMA IF EXISTS enterprise CASCADE;
DROP ROLE IF EXISTS enterprise_reader;
DROP ROLE IF EXISTS enterprise_writer;
DROP ROLE IF EXISTS enterprise_admin;
DROP ROLE IF EXISTS enterprise_readonly_role;
DROP ROLE IF EXISTS enterprise_writer_role;
DROP ROLE IF EXISTS enterprise_admin_role;

CREATE ROLE enterprise_readonly_role NOLOGIN;
CREATE ROLE enterprise_writer_role NOLOGIN;
CREATE ROLE enterprise_admin_role NOLOGIN;

CREATE USER enterprise_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER enterprise_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER enterprise_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT enterprise_readonly_role TO enterprise_reader;
GRANT enterprise_writer_role TO enterprise_writer;
GRANT enterprise_admin_role TO enterprise_admin;
GRANT enterprise_writer_role TO enterprise_admin_role;
GRANT enterprise_readonly_role TO enterprise_writer_role;

CREATE SCHEMA enterprise;

CREATE TABLE enterprise.organizations (
    organization_id bigserial PRIMARY KEY,
    legal_name varchar(200) NOT NULL,
    display_name varchar(200) NOT NULL,
    registration_code varchar(60) NOT NULL UNIQUE,
    billing_email varchar(254) NOT NULL,
    support_email varchar(254),
    phone_number varchar(40),
    country_code char(2) NOT NULL,
    timezone_name varchar(64) NOT NULL DEFAULT 'UTC',
    status varchar(20) NOT NULL DEFAULT 'active',
    risk_score numeric(5,2) NOT NULL DEFAULT 0.00,
    contract_start_date date NOT NULL,
    contract_end_date date,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_status_ck CHECK (status IN ('active', 'paused', 'terminated')),
    CONSTRAINT organizations_contract_dates_ck CHECK (contract_end_date IS NULL OR contract_end_date >= contract_start_date),
    CONSTRAINT organizations_country_code_ck CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE enterprise.app_users (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    external_ref varchar(80) UNIQUE,
    email varchar(254) NOT NULL,
    username varchar(80) NOT NULL,
    password_hash varchar(255) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    locale varchar(16) NOT NULL DEFAULT 'en_US',
    role_name varchar(40) NOT NULL DEFAULT 'employee',
    is_active boolean NOT NULL DEFAULT true,
    failed_login_attempts integer NOT NULL DEFAULT 0,
    must_reset_password boolean NOT NULL DEFAULT false,
    last_login_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, email),
    UNIQUE (organization_id, username),
    CONSTRAINT app_users_role_ck CHECK (role_name IN ('employee', 'manager', 'auditor', 'owner')),
    CONSTRAINT app_users_failed_login_ck CHECK (failed_login_attempts >= 0)
);

CREATE TABLE enterprise.departments (
    department_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    department_code varchar(30) NOT NULL,
    department_name varchar(200) NOT NULL,
    cost_center varchar(40),
    manager_user_id bigint REFERENCES enterprise.app_users(user_id),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, department_code),
    UNIQUE (organization_id, department_name)
);

CREATE TABLE enterprise.teams (
    team_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    department_id bigint NOT NULL REFERENCES enterprise.departments(department_id) ON DELETE CASCADE,
    team_code varchar(30) NOT NULL,
    team_name varchar(200) NOT NULL,
    lead_user_id bigint REFERENCES enterprise.app_users(user_id),
    sprint_length_days integer NOT NULL DEFAULT 14,
    velocity_target numeric(10,2) NOT NULL DEFAULT 20.00,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, team_code),
    UNIQUE (department_id, team_name),
    CONSTRAINT teams_sprint_length_ck CHECK (sprint_length_days BETWEEN 1 AND 60),
    CONSTRAINT teams_velocity_target_ck CHECK (velocity_target >= 0)
);

CREATE TABLE enterprise.projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    team_id bigint REFERENCES enterprise.teams(team_id),
    owner_user_id bigint NOT NULL REFERENCES enterprise.app_users(user_id),
    project_key varchar(20) NOT NULL,
    project_name varchar(250) NOT NULL,
    project_description text,
    priority_level varchar(20) NOT NULL DEFAULT 'medium',
    status varchar(20) NOT NULL DEFAULT 'planned',
    budget_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    spent_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    starts_on date,
    due_on date,
    completed_on date,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, project_key),
    UNIQUE (organization_id, project_name),
    CONSTRAINT projects_priority_ck CHECK (priority_level IN ('low', 'medium', 'high', 'critical')),
    CONSTRAINT projects_status_ck CHECK (status IN ('planned', 'active', 'blocked', 'completed', 'cancelled')),
    CONSTRAINT projects_amounts_ck CHECK (budget_amount >= 0 AND spent_amount >= 0),
    CONSTRAINT projects_dates_ck CHECK (
        (due_on IS NULL OR starts_on IS NULL OR due_on >= starts_on)
        AND
        (completed_on IS NULL OR starts_on IS NULL OR completed_on >= starts_on)
    )
);

CREATE TABLE enterprise.project_members (
    project_member_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES enterprise.projects(project_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES enterprise.app_users(user_id) ON DELETE CASCADE,
    project_role varchar(40) NOT NULL DEFAULT 'contributor',
    hourly_rate numeric(12,2) NOT NULL DEFAULT 0.00,
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100.00,
    assigned_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at timestamp with time zone,
    UNIQUE (project_id, user_id),
    CONSTRAINT project_members_role_ck CHECK (project_role IN ('owner', 'manager', 'contributor', 'reviewer', 'observer')),
    CONSTRAINT project_members_hourly_rate_ck CHECK (hourly_rate >= 0),
    CONSTRAINT project_members_allocation_ck CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_members_time_ck CHECK (unassigned_at IS NULL OR unassigned_at >= assigned_at)
);

CREATE TABLE enterprise.tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES enterprise.projects(project_id) ON DELETE CASCADE,
    parent_task_id bigint REFERENCES enterprise.tasks(task_id) ON DELETE CASCADE,
    created_by_user_id bigint NOT NULL REFERENCES enterprise.app_users(user_id),
    assigned_user_id bigint REFERENCES enterprise.app_users(user_id),
    task_code varchar(40) NOT NULL,
    title varchar(300) NOT NULL,
    details text,
    task_type varchar(30) NOT NULL DEFAULT 'task',
    status varchar(30) NOT NULL DEFAULT 'todo',
    priority varchar(20) NOT NULL DEFAULT 'medium',
    story_points numeric(6,2) NOT NULL DEFAULT 0.00,
    estimate_hours numeric(8,2) NOT NULL DEFAULT 0.00,
    logged_hours numeric(8,2) NOT NULL DEFAULT 0.00,
    starts_at timestamp with time zone,
    due_at timestamp with time zone,
    completed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, task_code),
    CONSTRAINT tasks_type_ck CHECK (task_type IN ('task', 'bug', 'story', 'epic', 'chore')),
    CONSTRAINT tasks_status_ck CHECK (status IN ('todo', 'in_progress', 'in_review', 'done', 'cancelled')),
    CONSTRAINT tasks_priority_ck CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    CONSTRAINT tasks_hours_ck CHECK (story_points >= 0 AND estimate_hours >= 0 AND logged_hours >= 0),
    CONSTRAINT tasks_dates_ck CHECK (
        (due_at IS NULL OR starts_at IS NULL OR due_at >= starts_at)
        AND
        (completed_at IS NULL OR starts_at IS NULL OR completed_at >= starts_at)
    )
);

CREATE TABLE enterprise.time_entries (
    time_entry_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES enterprise.tasks(task_id) ON DELETE CASCADE,
    user_id bigint NOT NULL REFERENCES enterprise.app_users(user_id),
    entry_date date NOT NULL DEFAULT CURRENT_DATE,
    start_at timestamp with time zone,
    end_at timestamp with time zone,
    duration_minutes integer NOT NULL,
    billable_minutes integer NOT NULL DEFAULT 0,
    billing_rate numeric(10,2) NOT NULL DEFAULT 0.00,
    note text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT time_entries_duration_ck CHECK (duration_minutes > 0),
    CONSTRAINT time_entries_billable_ck CHECK (billable_minutes >= 0 AND billable_minutes <= duration_minutes),
    CONSTRAINT time_entries_rate_ck CHECK (billing_rate >= 0),
    CONSTRAINT time_entries_time_window_ck CHECK (end_at IS NULL OR start_at IS NULL OR end_at >= start_at),
    UNIQUE (task_id, user_id, entry_date, start_at)
);

CREATE TABLE enterprise.invoices (
    invoice_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    project_id bigint REFERENCES enterprise.projects(project_id),
    issued_by_user_id bigint NOT NULL REFERENCES enterprise.app_users(user_id),
    invoice_number varchar(50) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    payment_terms_days integer NOT NULL DEFAULT 30,
    status varchar(20) NOT NULL DEFAULT 'draft',
    issued_on date NOT NULL DEFAULT CURRENT_DATE,
    due_on date,
    paid_on date,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_currency_ck CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT invoices_amounts_ck CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT invoices_terms_ck CHECK (payment_terms_days BETWEEN 0 AND 365),
    CONSTRAINT invoices_status_ck CHECK (status IN ('draft', 'issued', 'partial', 'paid', 'void')),
    CONSTRAINT invoices_dates_ck CHECK (
        (due_on IS NULL OR due_on >= issued_on)
        AND
        (paid_on IS NULL OR paid_on >= issued_on)
    )
);

CREATE TABLE enterprise.invoice_items (
    invoice_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES enterprise.invoices(invoice_id) ON DELETE CASCADE,
    task_id bigint REFERENCES enterprise.tasks(task_id),
    line_number integer NOT NULL,
    description text NOT NULL,
    quantity numeric(12,2) NOT NULL DEFAULT 1.00,
    unit_price numeric(12,2) NOT NULL DEFAULT 0.00,
    tax_rate_percent numeric(6,3) NOT NULL DEFAULT 0.000,
    discount_percent numeric(6,3) NOT NULL DEFAULT 0.000,
    line_total numeric(14,2) NOT NULL DEFAULT 0.00,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_items_values_ck CHECK (
        quantity > 0
        AND unit_price >= 0
        AND tax_rate_percent >= 0
        AND discount_percent >= 0
        AND discount_percent <= 100
        AND line_total >= 0
    )
);

CREATE TABLE enterprise.file_assets (
    file_asset_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    uploaded_by_user_id bigint NOT NULL REFERENCES enterprise.app_users(user_id),
    project_id bigint REFERENCES enterprise.projects(project_id),
    task_id bigint REFERENCES enterprise.tasks(task_id),
    storage_provider varchar(30) NOT NULL,
    bucket_name varchar(120) NOT NULL,
    object_key varchar(500) NOT NULL,
    original_file_name varchar(255) NOT NULL,
    mime_type varchar(120) NOT NULL,
    file_size_bytes bigint NOT NULL,
    checksum_sha256 char(64) NOT NULL,
    is_public boolean NOT NULL DEFAULT false,
    uploaded_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT file_assets_provider_ck CHECK (storage_provider IN ('s3', 'gcs', 'azure', 'filesystem')),
    CONSTRAINT file_assets_size_ck CHECK (file_size_bytes >= 0),
    UNIQUE (storage_provider, bucket_name, object_key)
);

CREATE TABLE enterprise.audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    actor_user_id bigint REFERENCES enterprise.app_users(user_id),
    project_id bigint REFERENCES enterprise.projects(project_id),
    task_id bigint REFERENCES enterprise.tasks(task_id),
    event_category varchar(40) NOT NULL,
    event_action varchar(80) NOT NULL,
    source_ip varchar(64),
    user_agent text,
    before_state text,
    after_state text,
    metadata_text text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_category_ck CHECK (event_category IN ('auth', 'project', 'task', 'billing', 'admin', 'file'))
);

CREATE INDEX idx_app_users_org_active ON enterprise.app_users (organization_id, is_active);
CREATE INDEX idx_departments_org_active ON enterprise.departments (organization_id, is_active);
CREATE INDEX idx_teams_org_department ON enterprise.teams (organization_id, department_id);
CREATE INDEX idx_projects_org_status ON enterprise.projects (organization_id, status);
CREATE INDEX idx_tasks_project_status_priority ON enterprise.tasks (project_id, status, priority);
CREATE INDEX idx_time_entries_user_date ON enterprise.time_entries (user_id, entry_date);
CREATE INDEX idx_invoices_org_status_due ON enterprise.invoices (organization_id, status, due_on);
CREATE INDEX idx_audit_events_org_created ON enterprise.audit_events (organization_id, created_at);
CREATE INDEX idx_file_assets_org_uploaded ON enterprise.file_assets (organization_id, uploaded_at);

REVOKE ALL ON SCHEMA enterprise FROM PUBLIC;
GRANT USAGE ON SCHEMA enterprise TO enterprise_readonly_role;
GRANT USAGE ON SCHEMA enterprise TO enterprise_writer_role;
GRANT USAGE ON SCHEMA enterprise TO enterprise_admin_role;

REVOKE ALL ON ALL TABLES IN SCHEMA enterprise FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise TO enterprise_readonly_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise TO enterprise_writer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA enterprise TO enterprise_admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO enterprise_readonly_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO enterprise_writer_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA enterprise TO enterprise_admin_role;