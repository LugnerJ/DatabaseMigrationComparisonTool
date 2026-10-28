DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP SCHEMA IF EXISTS business_data CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_editor;

CREATE SCHEMA business_data;

CREATE TABLE business_data.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    manager_id INTEGER,
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE business_data.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    birth_date DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES business_data.departments(department_id),
    CONSTRAINT salary_positive_check CHECK (salary >= 0),
    CONSTRAINT valid_employment_status CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'ON_LEAVE'))
);

CREATE TABLE business_data.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_code VARCHAR(100) NOT NULL UNIQUE,
    department_id INTEGER NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    priority_level INTEGER NOT NULL DEFAULT 3 CHECK (priority_level >= 1 AND priority_level <= 5),
    description TEXT,
    lead_employee_id INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES business_data.departments(department_id),
    FOREIGN KEY (lead_employee_id) REFERENCES business_data.employees(employee_id),
    CONSTRAINT budget_non_negative CHECK (budget >= 0),
    CONSTRAINT valid_project_status CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE business_data.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_on_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    assignment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES business_data.projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES business_data.employees(employee_id),
    UNIQUE(project_id, employee_id),
    CONSTRAINT allocation_percentage_valid CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    CONSTRAINT valid_assignment_status CHECK (assignment_status IN ('ACTIVE', 'INACTIVE', 'COMPLETED', 'SUSPENDED'))
);

CREATE TABLE business_data.role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    permission_level VARCHAR(50) NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    expiration_date DATE,
    is_current BOOLEAN NOT NULL DEFAULT TRUE,
    assigned_by INTEGER,
    reason_for_assignment TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES business_data.employees(employee_id),
    FOREIGN KEY (assigned_by) REFERENCES business_data.employees(employee_id),
    CONSTRAINT valid_permission_level CHECK (permission_level IN ('VIEWER', 'EDITOR', 'ADMIN', 'SUPERADMIN'))
);

CREATE TABLE business_data.user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    resource_name VARCHAR(150) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    granted_date DATE NOT NULL DEFAULT CURRENT_DATE,
    expiration_date DATE,
    is_granted BOOLEAN NOT NULL DEFAULT TRUE,
    granted_by INTEGER,
    justification TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES business_data.employees(employee_id),
    FOREIGN KEY (granted_by) REFERENCES business_data.employees(employee_id),
    UNIQUE(employee_id, resource_name, action_type),
    CONSTRAINT valid_action_type CHECK (action_type IN ('READ', 'WRITE', 'DELETE', 'EXECUTE', 'MANAGE'))
);

CREATE TABLE business_data.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    employee_id INTEGER,
    affected_record_id INTEGER,
    old_values JSON,
    new_values JSON,
    operation_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255),
    FOREIGN KEY (employee_id) REFERENCES business_data.employees(employee_id),
    CONSTRAINT valid_operation_type CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

CREATE INDEX idx_employees_department_id ON business_data.employees(department_id);
CREATE INDEX idx_employees_email ON business_data.employees(email_address);
CREATE INDEX idx_employees_active_status ON business_data.employees(is_active);
CREATE INDEX idx_projects_department_id ON business_data.projects(department_id);
CREATE INDEX idx_projects_status ON business_data.projects(project_status);
CREATE INDEX idx_project_assignments_project_id ON business_data.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON business_data.project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON business_data.role_assignments(employee_id);
CREATE INDEX idx_user_permissions_employee_id ON business_data.user_permissions(employee_id);
CREATE INDEX idx_audit_logs_employee_id ON business_data.audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON business_data.audit_logs(operation_timestamp);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA business_data TO app_admin, app_readonly, app_editor;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA business_data TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA business_data TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA business_data TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON business_data.employees, business_data.projects, business_data.project_assignments, business_data.departments TO app_editor;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA business_data TO app_editor;