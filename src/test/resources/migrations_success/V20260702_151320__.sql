DROP ROLE IF EXISTS enterprise_app_service;
DROP ROLE IF EXISTS enterprise_app_auditor;
DROP ROLE IF EXISTS enterprise_app_admin;
DROP ROLE IF EXISTS enterprise_app_writer;
DROP ROLE IF EXISTS enterprise_app_reader;
DROP ROLE IF EXISTS enterprise_app_audit_role;
DROP ROLE IF EXISTS enterprise_app_admin_role;
DROP ROLE IF EXISTS enterprise_app_write_role;
DROP ROLE IF EXISTS enterprise_app_read_role;
DROP SCHEMA IF EXISTS enterprise_app CASCADE;

CREATE ROLE enterprise_app_read_role NOLOGIN;
CREATE ROLE enterprise_app_write_role NOLOGIN;
CREATE ROLE enterprise_app_admin_role NOLOGIN;
CREATE ROLE enterprise_app_audit_role NOLOGIN;

CREATE ROLE enterprise_app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT enterprise_app_read_role TO enterprise_app_reader;
GRANT enterprise_app_write_role TO enterprise_app_writer;
GRANT enterprise_app_admin_role TO enterprise_app_admin;
GRANT enterprise_app_audit_role TO enterprise_app_auditor;
GRANT enterprise_app_write_role TO enterprise_app_service;
GRANT enterprise_app_read_role TO enterprise_app_service;

CREATE SCHEMA enterprise_app;

CREATE TABLE enterprise_app.countries (
    country_id bigserial PRIMARY KEY,
    iso_code char(2) NOT NULL UNIQUE,
    iso_code_3 char(3) NOT NULL UNIQUE,
    country_name varchar(200) NOT NULL,
    phone_prefix varchar(8) NOT NULL,
    currency_code char(3) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT countries_phone_prefix_len_chk CHECK (length(phone_prefix) >= 2),
    CONSTRAINT countries_name_len_chk CHECK (length(country_name) >= 2)
);

CREATE TABLE enterprise_app.addresses (
    address_id bigserial PRIMARY KEY,
    country_id bigint NOT NULL REFERENCES enterprise_app.countries(country_id) ON DELETE RESTRICT,
    line_1 varchar(250) NOT NULL,
    line_2 varchar(250),
    line_3 varchar(250),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    latitude numeric(9,6),
    longitude numeric(9,6),
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT addresses_latitude_chk CHECK (latitude IS NULL OR (latitude >= -90 AND latitude <= 90)),
    CONSTRAINT addresses_longitude_chk CHECK (longitude IS NULL OR (longitude >= -180 AND longitude <= 180))
);

CREATE TABLE enterprise_app.organizations (
    organization_id bigserial PRIMARY KEY,
    legal_name varchar(255) NOT NULL,
    display_name varchar(255) NOT NULL,
    registration_number varchar(100) NOT NULL UNIQUE,
    tax_identifier varchar(100) NOT NULL UNIQUE,
    primary_address_id bigint REFERENCES enterprise_app.addresses(address_id) ON DELETE RESTRICT,
    billing_address_id bigint REFERENCES enterprise_app.addresses(address_id) ON DELETE RESTRICT,
    status varchar(30) NOT NULL DEFAULT 'active',
    founded_on date,
    website_url varchar(500),
    support_email varchar(320),
    support_phone varchar(40),
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT organizations_status_chk CHECK (status IN ('active','inactive','suspended','pending'))
);

CREATE TABLE enterprise_app.departments (
    department_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    parent_department_id bigint REFERENCES enterprise_app.departments(department_id) ON DELETE RESTRICT,
    department_code varchar(50) NOT NULL,
    department_name varchar(255) NOT NULL,
    cost_center_code varchar(50),
    budget_year integer,
    annual_budget numeric(14,2) NOT NULL DEFAULT 0,
    is_billable boolean NOT NULL DEFAULT true,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT departments_unique_code_per_org UNIQUE (organization_id, department_code),
    CONSTRAINT departments_budget_chk CHECK (annual_budget >= 0),
    CONSTRAINT departments_budget_year_chk CHECK (budget_year IS NULL OR budget_year >= 2000)
);

CREATE TABLE enterprise_app.job_titles (
    job_title_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    title_code varchar(60) NOT NULL,
    title_name varchar(255) NOT NULL,
    level_code varchar(40) NOT NULL,
    salary_band_min numeric(12,2) NOT NULL DEFAULT 0,
    salary_band_max numeric(12,2) NOT NULL DEFAULT 0,
    is_management boolean NOT NULL DEFAULT false,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT job_titles_unique_code_per_org UNIQUE (organization_id, title_code),
    CONSTRAINT job_titles_salary_band_chk CHECK (salary_band_min >= 0 AND salary_band_max >= salary_band_min)
);

CREATE TABLE enterprise_app.employees (
    employee_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    department_id bigint REFERENCES enterprise_app.departments(department_id) ON DELETE RESTRICT,
    job_title_id bigint REFERENCES enterprise_app.job_titles(job_title_id) ON DELETE RESTRICT,
    manager_employee_id bigint REFERENCES enterprise_app.employees(employee_id) ON DELETE RESTRICT,
    work_address_id bigint REFERENCES enterprise_app.addresses(address_id) ON DELETE RESTRICT,
    home_address_id bigint REFERENCES enterprise_app.addresses(address_id) ON DELETE RESTRICT,
    employee_number varchar(50) NOT NULL,
    first_name varchar(120) NOT NULL,
    middle_name varchar(120),
    last_name varchar(120) NOT NULL,
    preferred_name varchar(120),
    corporate_email varchar(320) NOT NULL,
    personal_email varchar(320),
    birth_date date,
    hired_on date NOT NULL,
    terminated_on date,
    employment_status varchar(30) NOT NULL DEFAULT 'active',
    base_salary numeric(12,2) NOT NULL DEFAULT 0,
    commission_rate numeric(7,4) NOT NULL DEFAULT 0,
    timezone_name varchar(100) NOT NULL DEFAULT 'UTC',
    locale_code varchar(20) NOT NULL DEFAULT 'en_US',
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT employees_unique_org_empnum UNIQUE (organization_id, employee_number),
    CONSTRAINT employees_unique_corporate_email UNIQUE (corporate_email),
    CONSTRAINT employees_status_chk CHECK (employment_status IN ('active','inactive','on_leave','terminated')),
    CONSTRAINT employees_dates_chk CHECK (terminated_on IS NULL OR terminated_on >= hired_on),
    CONSTRAINT employees_salary_chk CHECK (base_salary >= 0 AND commission_rate >= 0 AND commission_rate <= 1)
);

CREATE TABLE enterprise_app.employee_contacts (
    contact_id bigserial PRIMARY KEY,
    employee_id bigint NOT NULL REFERENCES enterprise_app.employees(employee_id) ON DELETE CASCADE,
    contact_type varchar(30) NOT NULL,
    contact_value varchar(320) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    is_verified boolean NOT NULL DEFAULT false,
    verification_sent_at timestamp without time zone,
    verified_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT employee_contacts_type_chk CHECK (contact_type IN ('phone','email','emergency_phone','emergency_email')),
    CONSTRAINT employee_contacts_verified_dates_chk CHECK (
        (is_verified = false AND verified_at IS NULL) OR
        (is_verified = true AND verified_at IS NOT NULL)
    )
);

CREATE TABLE enterprise_app.projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    owning_department_id bigint REFERENCES enterprise_app.departments(department_id) ON DELETE RESTRICT,
    project_manager_employee_id bigint REFERENCES enterprise_app.employees(employee_id) ON DELETE RESTRICT,
    project_code varchar(80) NOT NULL,
    project_name varchar(255) NOT NULL,
    project_description text,
    client_reference varchar(120),
    planned_start_date date,
    planned_end_date date,
    actual_start_date date,
    actual_end_date date,
    billing_model varchar(30) NOT NULL DEFAULT 'time_and_material',
    status varchar(30) NOT NULL DEFAULT 'planned',
    budget_amount numeric(14,2) NOT NULL DEFAULT 0,
    hourly_rate numeric(10,2) NOT NULL DEFAULT 0,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT projects_unique_code_per_org UNIQUE (organization_id, project_code),
    CONSTRAINT projects_dates_chk CHECK (
        (planned_start_date IS NULL OR planned_end_date IS NULL OR planned_end_date >= planned_start_date) AND
        (actual_start_date IS NULL OR actual_end_date IS NULL OR actual_end_date >= actual_start_date)
    ),
    CONSTRAINT projects_status_chk CHECK (status IN ('planned','active','on_hold','completed','cancelled')),
    CONSTRAINT projects_billing_model_chk CHECK (billing_model IN ('time_and_material','fixed_fee','internal')),
    CONSTRAINT projects_financials_chk CHECK (budget_amount >= 0 AND hourly_rate >= 0)
);

CREATE TABLE enterprise_app.project_assignments (
    assignment_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES enterprise_app.projects(project_id) ON DELETE CASCADE,
    employee_id bigint NOT NULL REFERENCES enterprise_app.employees(employee_id) ON DELETE CASCADE,
    assignment_role varchar(80) NOT NULL,
    allocation_percent numeric(5,2) NOT NULL DEFAULT 100,
    is_billable boolean NOT NULL DEFAULT true,
    start_date date NOT NULL,
    end_date date,
    billing_rate_override numeric(10,2),
    notes text,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT project_assignments_unique_period UNIQUE (project_id, employee_id, start_date),
    CONSTRAINT project_assignments_percent_chk CHECK (allocation_percent > 0 AND allocation_percent <= 100),
    CONSTRAINT project_assignments_dates_chk CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT project_assignments_rate_chk CHECK (billing_rate_override IS NULL OR billing_rate_override >= 0)
);

CREATE TABLE enterprise_app.timesheets (
    timesheet_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    employee_id bigint NOT NULL REFERENCES enterprise_app.employees(employee_id) ON DELETE CASCADE,
    assignment_id bigint NOT NULL REFERENCES enterprise_app.project_assignments(assignment_id) ON DELETE CASCADE,
    work_date date NOT NULL,
    hours_worked numeric(5,2) NOT NULL,
    overtime_hours numeric(5,2) NOT NULL DEFAULT 0,
    billable_hours numeric(5,2) NOT NULL DEFAULT 0,
    non_billable_hours numeric(5,2) NOT NULL DEFAULT 0,
    task_code varchar(80),
    work_summary text NOT NULL,
    approval_status varchar(30) NOT NULL DEFAULT 'pending',
    approved_by_employee_id bigint REFERENCES enterprise_app.employees(employee_id) ON DELETE RESTRICT,
    approved_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT timesheets_unique_day_assignment UNIQUE (assignment_id, work_date),
    CONSTRAINT timesheets_hours_chk CHECK (
        hours_worked >= 0 AND
        overtime_hours >= 0 AND
        billable_hours >= 0 AND
        non_billable_hours >= 0 AND
        (billable_hours + non_billable_hours) <= hours_worked
    ),
    CONSTRAINT timesheets_approval_chk CHECK (
        (approval_status IN ('pending','rejected') AND approved_at IS NULL) OR
        (approval_status = 'approved' AND approved_at IS NOT NULL)
    )
);

CREATE TABLE enterprise_app.expense_reports (
    expense_report_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    employee_id bigint NOT NULL REFERENCES enterprise_app.employees(employee_id) ON DELETE CASCADE,
    approver_employee_id bigint REFERENCES enterprise_app.employees(employee_id) ON DELETE RESTRICT,
    report_number varchar(80) NOT NULL,
    period_start date NOT NULL,
    period_end date NOT NULL,
    submitted_at timestamp without time zone,
    approved_at timestamp without time zone,
    paid_at timestamp without time zone,
    currency_code char(3) NOT NULL,
    status varchar(30) NOT NULL DEFAULT 'draft',
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    reimbursable_amount numeric(14,2) NOT NULL DEFAULT 0,
    non_reimbursable_amount numeric(14,2) NOT NULL DEFAULT 0,
    notes text,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT expense_reports_unique_number_per_org UNIQUE (organization_id, report_number),
    CONSTRAINT expense_reports_period_chk CHECK (period_end >= period_start),
    CONSTRAINT expense_reports_amounts_chk CHECK (
        total_amount >= 0 AND
        reimbursable_amount >= 0 AND
        non_reimbursable_amount >= 0 AND
        total_amount = reimbursable_amount + non_reimbursable_amount
    ),
    CONSTRAINT expense_reports_status_chk CHECK (status IN ('draft','submitted','approved','rejected','paid'))
);

CREATE TABLE enterprise_app.expense_items (
    expense_item_id bigserial PRIMARY KEY,
    expense_report_id bigint NOT NULL REFERENCES enterprise_app.expense_reports(expense_report_id) ON DELETE CASCADE,
    project_id bigint REFERENCES enterprise_app.projects(project_id) ON DELETE RESTRICT,
    expense_date date NOT NULL,
    category_code varchar(60) NOT NULL,
    merchant_name varchar(255),
    description text,
    amount numeric(12,2) NOT NULL,
    tax_amount numeric(12,2) NOT NULL DEFAULT 0,
    is_reimbursable boolean NOT NULL DEFAULT true,
    receipt_file_name varchar(255),
    receipt_content_type varchar(120),
    receipt_size_bytes bigint,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT expense_items_amount_chk CHECK (amount >= 0 AND tax_amount >= 0),
    CONSTRAINT expense_items_receipt_size_chk CHECK (receipt_size_bytes IS NULL OR receipt_size_bytes >= 0)
);

CREATE TABLE enterprise_app.api_clients (
    api_client_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    created_by_employee_id bigint REFERENCES enterprise_app.employees(employee_id) ON DELETE RESTRICT,
    client_key varchar(120) NOT NULL UNIQUE,
    client_name varchar(255) NOT NULL,
    client_description text,
    callback_url varchar(500),
    is_active boolean NOT NULL DEFAULT true,
    rate_limit_per_minute integer NOT NULL DEFAULT 120,
    last_used_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    updated_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT api_clients_rate_limit_chk CHECK (rate_limit_per_minute > 0)
);

CREATE TABLE enterprise_app.client_tokens (
    client_token_id bigserial PRIMARY KEY,
    api_client_id bigint NOT NULL REFERENCES enterprise_app.api_clients(api_client_id) ON DELETE CASCADE,
    token_hash varchar(512) NOT NULL UNIQUE,
    token_label varchar(120) NOT NULL,
    issued_at timestamp without time zone NOT NULL DEFAULT now(),
    expires_at timestamp without time zone,
    revoked_at timestamp without time zone,
    revoked_reason varchar(255),
    created_at timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT client_tokens_dates_chk CHECK (
        (expires_at IS NULL OR expires_at >= issued_at) AND
        (revoked_at IS NULL OR revoked_at >= issued_at)
    )
);

CREATE TABLE enterprise_app.audit_log (
    audit_log_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES enterprise_app.organizations(organization_id) ON DELETE CASCADE,
    actor_employee_id bigint REFERENCES enterprise_app.employees(employee_id) ON DELETE RESTRICT,
    actor_role_name varchar(120),
    event_category varchar(80) NOT NULL,
    event_action varchar(80) NOT NULL,
    target_table varchar(120),
    target_record_id varchar(120),
    event_timestamp timestamp without time zone NOT NULL DEFAULT now(),
    source_ip varchar(64),
    request_id varchar(120),
    details text NOT NULL,
    is_sensitive boolean NOT NULL DEFAULT false
);

CREATE INDEX idx_addresses_country_id ON enterprise_app.addresses(country_id);
CREATE INDEX idx_organizations_status ON enterprise_app.organizations(status);
CREATE INDEX idx_departments_org_id ON enterprise_app.departments(organization_id);
CREATE INDEX idx_employees_org_department ON enterprise_app.employees(organization_id, department_id);
CREATE INDEX idx_employees_manager_id ON enterprise_app.employees(manager_employee_id);
CREATE INDEX idx_projects_org_status ON enterprise_app.projects(organization_id, status);
CREATE INDEX idx_project_assignments_project_employee ON enterprise_app.project_assignments(project_id, employee_id);
CREATE INDEX idx_timesheets_employee_work_date ON enterprise_app.timesheets(employee_id, work_date);
CREATE INDEX idx_expense_reports_employee_period ON enterprise_app.expense_reports(employee_id, period_start, period_end);
CREATE INDEX idx_expense_items_report_id ON enterprise_app.expense_items(expense_report_id);
CREATE INDEX idx_api_clients_org_active ON enterprise_app.api_clients(organization_id, is_active);
CREATE INDEX idx_client_tokens_client_id ON enterprise_app.client_tokens(api_client_id);
CREATE INDEX idx_audit_log_org_timestamp ON enterprise_app.audit_log(organization_id, event_timestamp);

REVOKE ALL ON SCHEMA enterprise_app FROM PUBLIC;
GRANT USAGE ON SCHEMA enterprise_app TO enterprise_app_read_role;
GRANT USAGE ON SCHEMA enterprise_app TO enterprise_app_write_role;
GRANT USAGE ON SCHEMA enterprise_app TO enterprise_app_admin_role;
GRANT USAGE ON SCHEMA enterprise_app TO enterprise_app_audit_role;

REVOKE ALL ON ALL TABLES IN SCHEMA enterprise_app FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise_app FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise_app TO enterprise_app_read_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise_app TO enterprise_app_write_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA enterprise_app TO enterprise_app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_app TO enterprise_app_read_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_app TO enterprise_app_write_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA enterprise_app TO enterprise_app_admin_role;

REVOKE INSERT, UPDATE, DELETE ON enterprise_app.audit_log FROM enterprise_app_read_role;
REVOKE INSERT, UPDATE, DELETE ON enterprise_app.audit_log FROM enterprise_app_write_role;
GRANT SELECT ON enterprise_app.audit_log TO enterprise_app_audit_role;
GRANT INSERT ON enterprise_app.audit_log TO enterprise_app_audit_role;

REVOKE UPDATE, DELETE ON enterprise_app.countries FROM enterprise_app_write_role;
REVOKE UPDATE, DELETE ON enterprise_app.job_titles FROM enterprise_app_write_role;
GRANT SELECT, INSERT, UPDATE ON enterprise_app.timesheets TO enterprise_app_write_role;
GRANT SELECT, INSERT, UPDATE ON enterprise_app.expense_reports TO enterprise_app_write_role;
GRANT SELECT, INSERT, UPDATE ON enterprise_app.expense_items TO enterprise_app_write_role;

GRANT enterprise_app_read_role TO enterprise_app_admin_role;
GRANT enterprise_app_write_role TO enterprise_app_admin_role;
GRANT enterprise_app_audit_role TO enterprise_app_admin_role;