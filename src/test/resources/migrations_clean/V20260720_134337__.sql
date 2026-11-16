DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_timesheets;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;

CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_code VARCHAR(50) NOT NULL UNIQUE,
    registration_number VARCHAR(100),
    tax_identification_number VARCHAR(100),
    headquarters_address TEXT,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(20),
    founded_year INTEGER CHECK (founded_year >= 1800 AND founded_year <= 2100),
    employee_count INTEGER DEFAULT 0 CHECK (employee_count >= 0),
    annual_revenue NUMERIC(15, 2),
    industry_classification VARCHAR(100),
    organization_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (organization_status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'DISSOLVED')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    employee_code VARCHAR(50) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    mobile_number VARCHAR(20),
    alternate_phone VARCHAR(20),
    date_of_birth DATE,
    gender VARCHAR(50),
    nationality VARCHAR(100),
    identification_type VARCHAR(50),
    identification_number VARCHAR(100),
    permanent_address TEXT,
    current_address TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    emergency_contact_relationship VARCHAR(100),
    employment_type VARCHAR(50) CHECK (employment_type IN ('FULL_TIME', 'PART_TIME', 'CONTRACT', 'TEMPORARY')),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    employment_start_date DATE NOT NULL,
    employment_end_date DATE,
    salary_grade VARCHAR(50),
    salary_amount NUMERIC(12, 2),
    salary_currency VARCHAR(10) DEFAULT 'USD',
    reports_to_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, employee_code),
    UNIQUE(organization_id, email_address)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    project_code VARCHAR(50) NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED', 'ARCHIVED')),
    project_type VARCHAR(50),
    start_date DATE NOT NULL,
    end_date DATE,
    expected_completion_date DATE,
    actual_completion_date DATE,
    budget_amount NUMERIC(15, 2),
    budget_currency VARCHAR(10) DEFAULT 'USD',
    spent_amount NUMERIC(15, 2) DEFAULT 0.00,
    project_manager_id INTEGER REFERENCES employees(employee_id),
    client_name VARCHAR(255),
    client_contact_email VARCHAR(255),
    client_contact_phone VARCHAR(20),
    priority_level VARCHAR(50) CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    risk_assessment_score NUMERIC(3, 1) CHECK (risk_assessment_score >= 0 AND risk_assessment_score <= 10),
    resource_allocation_percentage NUMERIC(5, 2) CHECK (resource_allocation_percentage >= 0 AND resource_allocation_percentage <= 100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, project_code)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
    department_code VARCHAR(50) NOT NULL,
    department_name VARCHAR(255) NOT NULL,
    department_description TEXT,
    department_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (department_status IN ('ACTIVE', 'INACTIVE', 'MERGED', 'DISSOLVED')),
    parent_department_id INTEGER REFERENCES departments(department_id),
    department_head_id INTEGER REFERENCES employees(employee_id),
    budget_allocation NUMERIC(15, 2),
    budget_currency VARCHAR(10) DEFAULT 'USD',
    headcount_limit INTEGER CHECK (headcount_limit > 0),
    current_headcount INTEGER DEFAULT 0 CHECK (current_headcount >= 0),
    location VARCHAR(255),
    cost_center_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(organization_id, department_code)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    assignment_role VARCHAR(100),
    allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    billable_flag BOOLEAN DEFAULT TRUE,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    hourly_rate NUMERIC(10, 2),
    rate_currency VARCHAR(10) DEFAULT 'USD',
    assignment_status VARCHAR(50) DEFAULT 'ASSIGNED' CHECK (assignment_status IN ('ASSIGNED', 'ACTIVE', 'COMPLETED', 'CANCELLED')),
    performance_rating NUMERIC(3, 1) CHECK (performance_rating IS NULL OR (performance_rating >= 1 AND performance_rating <= 5)),
    assignment_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id, assignment_start_date)
);

CREATE TABLE employee_timesheets (
    timesheet_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    timesheet_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL CHECK (hours_worked >= 0 AND hours_worked <= 24),
    work_description TEXT,
    task_category VARCHAR(100),
    billable_hours NUMERIC(5, 2) CHECK (billable_hours IS NULL OR billable_hours <= hours_worked),
    hourly_rate NUMERIC(10, 2),
    timesheet_status VARCHAR(50) DEFAULT 'DRAFT' CHECK (timesheet_status IN ('DRAFT', 'SUBMITTED', 'APPROVED', 'REJECTED', 'PAID')),
    submitted_at TIMESTAMP,
    approved_at TIMESTAMP,
    approved_by_employee_id INTEGER REFERENCES employees(employee_id),
    rejection_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    fiscal_year INTEGER NOT NULL CHECK (fiscal_year >= 2000 AND fiscal_year <= 2100),
    budget_quarter VARCHAR(10),
    allocated_amount NUMERIC(15, 2) NOT NULL CHECK (allocated_amount > 0),
    spent_amount NUMERIC(15, 2) DEFAULT 0.00 CHECK (spent_amount >= 0),
    committed_amount NUMERIC(15, 2) DEFAULT 0.00 CHECK (committed_amount >= 0),
    available_amount NUMERIC(15, 2),
    budget_currency VARCHAR(10) DEFAULT 'USD',
    budget_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (budget_status IN ('DRAFT', 'ACTIVE', 'FROZEN', 'CLOSED')),
    budget_owner_id INTEGER REFERENCES employees(employee_id),
    budget_approval_date DATE,
    budget_approved_by_id INTEGER REFERENCES employees(employee_id),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(department_id, fiscal_year, budget_quarter)
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    role_level VARCHAR(50),
    assignment_effective_date DATE NOT NULL,
    assignment_end_date DATE,
    assignment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (assignment_status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'TERMINATED')),
    role_responsibilities TEXT,
    role_authority_level VARCHAR(50),
    assigned_by_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    resource_type VARCHAR(100) NOT NULL,
    resource_identifier VARCHAR(255),
    permission_action VARCHAR(50) NOT NULL CHECK (permission_action IN ('CREATE', 'READ', 'UPDATE', 'DELETE', 'APPROVE', 'REJECT', 'EXECUTE')),
    permission_granted_date DATE NOT NULL,
    permission_expiry_date DATE,
    permission_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (permission_status IN ('ACTIVE', 'INACTIVE', 'EXPIRED', 'REVOKED')),
    granted_by_employee_id INTEGER REFERENCES employees(employee_id),
    permission_context VARCHAR(255),
    delegation_allowed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, resource_type, resource_identifier, permission_action)
);

CREATE TABLE audit_logs (
    audit_log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    action_type VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100),
    entity_identifier VARCHAR(255),
    before_state JSONB,
    after_state JSONB,
    change_description TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    audit_status VARCHAR(50) DEFAULT 'RECORDED' CHECK (audit_status IN ('RECORDED', 'REVIEWED', 'ARCHIVED', 'DELETED'))
);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_timesheets TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budgets TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON employee_timesheets TO app_readonly;
GRANT SELECT ON department_budgets TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

CREATE INDEX idx_organizations_status ON organizations(organization_status);
CREATE INDEX idx_employees_organization ON employees(organization_id);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employees_department ON employees(reports_to_employee_id);
CREATE INDEX idx_projects_organization ON projects(organization_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_departments_organization ON departments(organization_id);
CREATE INDEX idx_departments_status ON departments(department_status);
CREATE INDEX idx_departments_head ON departments(department_head_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_status ON project_assignments(assignment_status);
CREATE INDEX idx_timesheets_employee ON employee_timesheets(employee_id);
CREATE INDEX idx_timesheets_project ON employee_timesheets(project_id);
CREATE INDEX idx_timesheets_date ON employee_timesheets(timesheet_date);
CREATE INDEX idx_timesheets_status ON employee_timesheets(timesheet_status);
CREATE INDEX idx_dept_budgets_department ON department_budgets(department_id);
CREATE INDEX idx_dept_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_dept_budgets_status ON department_budgets(budget_status);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_status ON role_assignments(assignment_status);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_type);
CREATE INDEX idx_user_permissions_status ON user_permissions(permission_status);
CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(audit_timestamp);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);