DROP SCHEMA IF EXISTS enterprise CASCADE;
DROP ROLE IF EXISTS enterprise_api;
DROP ROLE IF EXISTS enterprise_reporter;
DROP ROLE IF EXISTS enterprise_billing;
DROP ROLE IF EXISTS enterprise_owner;
DROP ROLE IF EXISTS enterprise_app_read;
DROP ROLE IF EXISTS enterprise_app_write;

CREATE ROLE enterprise_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_api LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_reporter LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_billing LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE enterprise_app_read NOLOGIN;
CREATE ROLE enterprise_app_write NOLOGIN;

CREATE SCHEMA enterprise;

CREATE TABLE enterprise.organizations
(
    organization_id BIGSERIAL PRIMARY KEY,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    registration_code VARCHAR(100) NOT NULL UNIQUE,
    tax_identifier VARCHAR(100) NOT NULL UNIQUE,
    primary_email VARCHAR(320) NOT NULL,
    primary_phone VARCHAR(50) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    onboarding_reference VARCHAR(120) NOT NULL DEFAULT ('ORG-' || to_char(CURRENT_TIMESTAMP, 'YYYYMMDDHH24MISS') || '-' || lpad((floor(random() * 1000000))::text, 6, '0')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT organizations_status_valid CHECK (status IN ('active', 'inactive', 'suspended')),
    CONSTRAINT organizations_email_like CHECK (position('@' in primary_email) > 1 AND position('.' in primary_email) > 3)
);

CREATE TABLE enterprise.offices
(
    office_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    office_code VARCHAR(40) NOT NULL,
    office_name VARCHAR(200) NOT NULL,
    address_line_1 VARCHAR(300) NOT NULL,
    address_line_2 VARCHAR(300),
    city_name VARCHAR(120) NOT NULL,
    region_name VARCHAR(120) NOT NULL,
    postal_code VARCHAR(40) NOT NULL,
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(120) NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT offices_unique_code_per_org UNIQUE (organization_id, office_code)
);

CREATE TABLE enterprise.departments
(
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    office_id BIGINT NOT NULL REFERENCES enterprise.offices(office_id) ON DELETE RESTRICT,
    department_code VARCHAR(40) NOT NULL,
    department_name VARCHAR(200) NOT NULL,
    cost_center_code VARCHAR(80) NOT NULL,
    budget_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT departments_unique_code_per_org UNIQUE (organization_id, department_code),
    CONSTRAINT departments_budget_nonnegative CHECK (budget_amount >= 0)
);

CREATE TABLE enterprise.job_titles
(
    job_title_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    title_code VARCHAR(40) NOT NULL,
    title_name VARCHAR(200) NOT NULL,
    level_band VARCHAR(40) NOT NULL,
    min_salary NUMERIC(14,2) NOT NULL DEFAULT 0,
    max_salary NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT job_titles_unique_code_per_org UNIQUE (organization_id, title_code),
    CONSTRAINT job_titles_salary_range_valid CHECK (min_salary >= 0 AND max_salary >= min_salary)
);

CREATE TABLE enterprise.employees
(
    employee_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    department_id BIGINT NOT NULL REFERENCES enterprise.departments(department_id) ON DELETE RESTRICT,
    job_title_id BIGINT NOT NULL REFERENCES enterprise.job_titles(job_title_id) ON DELETE RESTRICT,
    office_id BIGINT NOT NULL REFERENCES enterprise.offices(office_id) ON DELETE RESTRICT,
    manager_employee_id BIGINT REFERENCES enterprise.employees(employee_id) ON DELETE RESTRICT,
    employee_number VARCHAR(50) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    work_email VARCHAR(320) NOT NULL,
    personal_email VARCHAR(320),
    phone_number VARCHAR(50) NOT NULL,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'active',
    hire_date DATE NOT NULL,
    termination_date DATE,
    base_salary NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    full_name_normalized VARCHAR(400) NOT NULL DEFAULT (lower(trim(both from coalesce(''::text, '') || ''::text))),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT employees_unique_number_per_org UNIQUE (organization_id, employee_number),
    CONSTRAINT employees_unique_work_email UNIQUE (work_email),
    CONSTRAINT employees_email_like CHECK (position('@' in work_email) > 1 AND position('.' in work_email) > 3),
    CONSTRAINT employees_status_valid CHECK (employment_status IN ('active', 'inactive', 'terminated', 'leave')),
    CONSTRAINT employees_salary_nonnegative CHECK (base_salary >= 0),
    CONSTRAINT employees_dates_valid CHECK (termination_date IS NULL OR termination_date >= hire_date)
);

CREATE TABLE enterprise.employee_emergency_contacts
(
    contact_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES enterprise.employees(employee_id) ON DELETE CASCADE,
    contact_name VARCHAR(240) NOT NULL,
    relationship VARCHAR(80) NOT NULL,
    primary_phone VARCHAR(50) NOT NULL,
    secondary_phone VARCHAR(50),
    email VARCHAR(320),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise.clients
(
    client_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    client_code VARCHAR(60) NOT NULL,
    legal_name VARCHAR(255) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    billing_phone VARCHAR(50) NOT NULL,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    risk_classification VARCHAR(20) NOT NULL DEFAULT 'medium',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0,
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT clients_unique_code_per_org UNIQUE (organization_id, client_code),
    CONSTRAINT clients_status_valid CHECK (account_status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT clients_risk_valid CHECK (risk_classification IN ('low', 'medium', 'high')),
    CONSTRAINT clients_credit_limit_nonnegative CHECK (credit_limit >= 0),
    CONSTRAINT clients_payment_terms_valid CHECK (payment_terms_days >= 0)
);

CREATE TABLE enterprise.projects
(
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    client_id BIGINT NOT NULL REFERENCES enterprise.clients(client_id) ON DELETE RESTRICT,
    department_id BIGINT NOT NULL REFERENCES enterprise.departments(department_id) ON DELETE RESTRICT,
    owner_employee_id BIGINT NOT NULL REFERENCES enterprise.employees(employee_id) ON DELETE RESTRICT,
    project_code VARCHAR(60) NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level VARCHAR(20) NOT NULL DEFAULT 'normal',
    lifecycle_status VARCHAR(30) NOT NULL DEFAULT 'planned',
    start_date DATE NOT NULL,
    end_date DATE,
    budget_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    billable_rate NUMERIC(12,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_unique_code_per_org UNIQUE (organization_id, project_code),
    CONSTRAINT projects_priority_valid CHECK (priority_level IN ('low', 'normal', 'high', 'critical')),
    CONSTRAINT projects_status_valid CHECK (lifecycle_status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    CONSTRAINT projects_dates_valid CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT projects_budget_nonnegative CHECK (budget_total >= 0 AND billable_rate >= 0)
);

CREATE TABLE enterprise.project_memberships
(
    membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES enterprise.projects(project_id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES enterprise.employees(employee_id) ON DELETE CASCADE,
    role_name VARCHAR(100) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_billable BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT project_memberships_unique_member UNIQUE (project_id, employee_id),
    CONSTRAINT project_memberships_allocation_valid CHECK (allocation_percent >= 0 AND allocation_percent <= 100),
    CONSTRAINT project_memberships_dates_valid CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date)
);

CREATE TABLE enterprise.contracts
(
    contract_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES enterprise.projects(project_id) ON DELETE RESTRICT,
    client_id BIGINT NOT NULL REFERENCES enterprise.clients(client_id) ON DELETE RESTRICT,
    contract_number VARCHAR(80) NOT NULL,
    contract_type VARCHAR(40) NOT NULL DEFAULT 'time_and_material',
    signed_date DATE,
    effective_start_date DATE NOT NULL,
    effective_end_date DATE NOT NULL,
    contract_value NUMERIC(16,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    renewal_terms TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'draft',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT contracts_unique_number_per_org UNIQUE (organization_id, contract_number),
    CONSTRAINT contracts_type_valid CHECK (contract_type IN ('time_and_material', 'fixed_price', 'retainer')),
    CONSTRAINT contracts_status_valid CHECK (status IN ('draft', 'active', 'expired', 'terminated')),
    CONSTRAINT contracts_dates_valid CHECK (effective_end_date >= effective_start_date),
    CONSTRAINT contracts_value_nonnegative CHECK (contract_value >= 0)
);

CREATE TABLE enterprise.invoices
(
    invoice_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    contract_id BIGINT NOT NULL REFERENCES enterprise.contracts(contract_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(80) NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    subtotal_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(16,2) NOT NULL DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoices_unique_number_per_org UNIQUE (organization_id, invoice_number),
    CONSTRAINT invoices_status_valid CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoices_amounts_nonnegative CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0),
    CONSTRAINT invoices_due_after_issue CHECK (due_date >= issue_date)
);

CREATE TABLE enterprise.invoice_lines
(
    invoice_line_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES enterprise.invoices(invoice_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    item_code VARCHAR(80),
    item_description VARCHAR(500) NOT NULL,
    quantity NUMERIC(12,2) NOT NULL DEFAULT 1,
    unit_price NUMERIC(16,4) NOT NULL DEFAULT 0,
    line_discount_percent NUMERIC(5,2) NOT NULL DEFAULT 0,
    line_tax_percent NUMERIC(5,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(16,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT invoice_lines_unique_number UNIQUE (invoice_id, line_number),
    CONSTRAINT invoice_lines_values_valid CHECK (
        quantity >= 0
        AND unit_price >= 0
        AND line_discount_percent >= 0
        AND line_discount_percent <= 100
        AND line_tax_percent >= 0
        AND line_tax_percent <= 100
        AND line_total >= 0
    )
);

CREATE TABLE enterprise.payments
(
    payment_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    invoice_id BIGINT NOT NULL REFERENCES enterprise.invoices(invoice_id) ON DELETE RESTRICT,
    payment_reference VARCHAR(120) NOT NULL,
    payment_method VARCHAR(40) NOT NULL DEFAULT 'bank_transfer',
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    payment_date DATE,
    amount_received NUMERIC(16,2) NOT NULL DEFAULT 0,
    processing_fee NUMERIC(16,2) NOT NULL DEFAULT 0,
    external_transaction_id VARCHAR(200),
    reconciliation_note TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_unique_reference_per_org UNIQUE (organization_id, payment_reference),
    CONSTRAINT payments_method_valid CHECK (payment_method IN ('bank_transfer', 'credit_card', 'cash', 'check', 'other')),
    CONSTRAINT payments_status_valid CHECK (payment_status IN ('pending', 'confirmed', 'failed', 'reversed')),
    CONSTRAINT payments_amounts_nonnegative CHECK (amount_received >= 0 AND processing_fee >= 0)
);

CREATE TABLE enterprise.leave_requests
(
    leave_request_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES enterprise.employees(employee_id) ON DELETE CASCADE,
    approver_employee_id BIGINT NOT NULL REFERENCES enterprise.employees(employee_id) ON DELETE RESTRICT,
    leave_type VARCHAR(40) NOT NULL,
    leave_status VARCHAR(30) NOT NULL DEFAULT 'submitted',
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_days NUMERIC(6,2) NOT NULL DEFAULT 0,
    reason_text TEXT,
    submitted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    decided_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT leave_requests_type_valid CHECK (leave_type IN ('vacation', 'sick', 'parental', 'bereavement', 'unpaid', 'other')),
    CONSTRAINT leave_requests_status_valid CHECK (leave_status IN ('submitted', 'approved', 'rejected', 'cancelled')),
    CONSTRAINT leave_requests_dates_valid CHECK (end_date >= start_date),
    CONSTRAINT leave_requests_days_nonnegative CHECK (total_days >= 0)
);

CREATE TABLE enterprise.system_audit_events
(
    event_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES enterprise.organizations(organization_id) ON DELETE CASCADE,
    actor_employee_id BIGINT NOT NULL REFERENCES enterprise.employees(employee_id) ON DELETE RESTRICT,
    event_category VARCHAR(80) NOT NULL,
    event_action VARCHAR(120) NOT NULL,
    target_table VARCHAR(150) NOT NULL,
    target_record_id BIGINT,
    source_ip VARCHAR(80) NOT NULL,
    user_agent_text TEXT,
    event_result VARCHAR(30) NOT NULL DEFAULT 'success',
    details_text TEXT,
    occurred_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT system_audit_events_result_valid CHECK (event_result IN ('success', 'failure', 'partial'))
);

CREATE TABLE enterprise.api_keys
(
    api_key_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES enterprise.employees(employee_id) ON DELETE CASCADE,
    key_name VARCHAR(120) NOT NULL,
    key_prefix VARCHAR(20) NOT NULL,
    key_hash VARCHAR(300) NOT NULL,
    key_status VARCHAR(30) NOT NULL DEFAULT 'active',
    scopes_text VARCHAR(1000) NOT NULL DEFAULT 'read',
    expires_at TIMESTAMP,
    last_used_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_keys_status_valid CHECK (key_status IN ('active', 'revoked', 'expired')),
    CONSTRAINT api_keys_unique_prefix UNIQUE (key_prefix)
);

CREATE INDEX idx_offices_org_id ON enterprise.offices(organization_id);
CREATE INDEX idx_departments_org_id ON enterprise.departments(organization_id);
CREATE INDEX idx_departments_office_id ON enterprise.departments(office_id);
CREATE INDEX idx_job_titles_org_id ON enterprise.job_titles(organization_id);
CREATE INDEX idx_employees_org_id ON enterprise.employees(organization_id);
CREATE INDEX idx_employees_dept_id ON enterprise.employees(department_id);
CREATE INDEX idx_employees_title_id ON enterprise.employees(job_title_id);
CREATE INDEX idx_employees_manager_id ON enterprise.employees(manager_employee_id);
CREATE INDEX idx_contacts_employee_id ON enterprise.employee_emergency_contacts(employee_id);
CREATE INDEX idx_clients_org_id ON enterprise.clients(organization_id);
CREATE INDEX idx_projects_org_id ON enterprise.projects(organization_id);
CREATE INDEX idx_projects_client_id ON enterprise.projects(client_id);
CREATE INDEX idx_projects_department_id ON enterprise.projects(department_id);
CREATE INDEX idx_memberships_project_id ON enterprise.project_memberships(project_id);
CREATE INDEX idx_memberships_employee_id ON enterprise.project_memberships(employee_id);
CREATE INDEX idx_contracts_org_id ON enterprise.contracts(organization_id);
CREATE INDEX idx_contracts_project_id ON enterprise.contracts(project_id);
CREATE INDEX idx_invoices_org_id ON enterprise.invoices(organization_id);
CREATE INDEX idx_invoices_contract_id ON enterprise.invoices(contract_id);
CREATE INDEX idx_invoice_lines_invoice_id ON enterprise.invoice_lines(invoice_id);
CREATE INDEX idx_payments_org_id ON enterprise.payments(organization_id);
CREATE INDEX idx_payments_invoice_id ON enterprise.payments(invoice_id);
CREATE INDEX idx_leave_requests_employee_id ON enterprise.leave_requests(employee_id);
CREATE INDEX idx_leave_requests_approver_id ON enterprise.leave_requests(approver_employee_id);
CREATE INDEX idx_audit_org_id ON enterprise.system_audit_events(organization_id);
CREATE INDEX idx_audit_actor_id ON enterprise.system_audit_events(actor_employee_id);
CREATE INDEX idx_api_keys_employee_id ON enterprise.api_keys(employee_id);

REVOKE ALL ON SCHEMA enterprise FROM PUBLIC;
GRANT USAGE ON SCHEMA enterprise TO enterprise_app_read;
GRANT USAGE ON SCHEMA enterprise TO enterprise_app_write;
GRANT USAGE ON SCHEMA enterprise TO enterprise_owner;

REVOKE ALL ON ALL TABLES IN SCHEMA enterprise FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise TO enterprise_app_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise TO enterprise_app_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO enterprise_app_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO enterprise_app_read;

REVOKE DELETE ON enterprise.system_audit_events FROM enterprise_app_write;
REVOKE UPDATE ON enterprise.system_audit_events FROM enterprise_app_write;
REVOKE INSERT ON enterprise.system_audit_events FROM enterprise_app_read;
REVOKE INSERT, UPDATE, DELETE ON enterprise.api_keys FROM enterprise_app_read;

GRANT INSERT, UPDATE ON enterprise.invoices TO enterprise_billing;
GRANT INSERT, UPDATE ON enterprise.invoice_lines TO enterprise_billing;
GRANT INSERT, UPDATE ON enterprise.payments TO enterprise_billing;
GRANT SELECT ON enterprise.contracts TO enterprise_billing;
GRANT SELECT ON enterprise.clients TO enterprise_billing;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise TO enterprise_billing;

GRANT enterprise_app_read TO enterprise_reporter;
GRANT enterprise_app_read TO enterprise_api;
GRANT enterprise_app_write TO enterprise_api;

REVOKE INSERT, UPDATE, DELETE ON enterprise.organizations FROM enterprise_api;
REVOKE INSERT, UPDATE, DELETE ON enterprise.job_titles FROM enterprise_reporter;
GRANT SELECT ON enterprise.system_audit_events TO enterprise_reporter;
GRANT SELECT ON enterprise.leave_requests TO enterprise_reporter;