-- =========================================================
-- Migration: Company / Department / Employee Management Schema
-- =========================================================

-- ---------------------------------------------------------
-- Drop existing tables (child tables first, to respect FKs)
-- ---------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;

-- ---------------------------------------------------------
-- Drop existing roles / users if they already exist
-- ---------------------------------------------------------
DROP ROLE IF EXISTS migration_admin_user;
DROP ROLE IF EXISTS migration_readwrite_user;
DROP ROLE IF EXISTS migration_readonly_user;
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_readonly_role;

-- ---------------------------------------------------------
-- Create group roles (no login, used for permission bundling)
-- ---------------------------------------------------------
CREATE ROLE app_admin_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;
CREATE ROLE app_readonly_role NOLOGIN;

-- ---------------------------------------------------------
-- Create login users and assign them to group roles
-- ---------------------------------------------------------
CREATE ROLE migration_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE migration_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin_role TO migration_admin_user;
GRANT app_readwrite_role TO migration_readwrite_user;
GRANT app_readonly_role TO migration_readonly_user;

-- ---------------------------------------------------------
-- Table: companies
-- ---------------------------------------------------------
CREATE TABLE companies (
    company_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL UNIQUE,
    company_registration_number VARCHAR(64) NOT NULL,
    company_founded_date DATE NOT NULL DEFAULT CURRENT_DATE,
    company_annual_revenue NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    company_is_active BOOLEAN NOT NULL DEFAULT TRUE,
    company_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    company_updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------
-- Table: departments
-- ---------------------------------------------------------
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    company_id BIGINT NOT NULL REFERENCES companies(company_id) ON DELETE CASCADE,
    department_name VARCHAR(150) NOT NULL,
    department_budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    department_location VARCHAR(255),
    department_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_company_name UNIQUE (company_id, department_name)
);

-- ---------------------------------------------------------
-- Table: employees
-- ---------------------------------------------------------
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES departments(department_id) ON DELETE CASCADE,
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_email VARCHAR(255) NOT NULL UNIQUE,
    employee_hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary NUMERIC(12,2) NOT NULL CHECK (employee_salary >= 0),
    employee_is_manager BOOLEAN NOT NULL DEFAULT FALSE,
    employee_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    employee_updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------
-- Table: projects
-- ---------------------------------------------------------
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date DATE,
    project_budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    project_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------
-- Table: employee_projects (many-to-many mapping)
-- ---------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    employee_role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    employee_project_allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (employee_project_allocation_percentage BETWEEN 0 AND 100),
    employee_project_assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ---------------------------------------------------------
-- Table: audit_log
-- ---------------------------------------------------------
CREATE TABLE audit_log (
    audit_log_id BIGSERIAL PRIMARY KEY,
    audit_table_name VARCHAR(100) NOT NULL,
    audit_operation_type VARCHAR(20) NOT NULL CHECK (audit_operation_type IN ('INSERT','UPDATE','DELETE')),
    audit_record_id BIGINT NOT NULL,
    audit_changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    audit_changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    audit_old_values TEXT,
    audit_new_values TEXT
);

-- ---------------------------------------------------------
-- Indexes for performance
-- ---------------------------------------------------------
CREATE INDEX idx_departments_company_id ON departments(company_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(audit_table_name);
CREATE INDEX idx_employees_email ON employees(employee_email);
CREATE INDEX idx_projects_status ON projects(project_status);

-- ---------------------------------------------------------
-- Additional structural change via ALTER TABLE (new column only)
-- ---------------------------------------------------------
ALTER TABLE companies ADD COLUMN company_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN employee_phone_number VARCHAR(50);

-- ---------------------------------------------------------
-- Permission cleanup before granting fresh privileges
-- ---------------------------------------------------------
REVOKE ALL PRIVILEGES ON companies FROM app_readonly_role, app_readwrite_role, app_admin_role;
REVOKE ALL PRIVILEGES ON departments FROM app_readonly_role, app_readwrite_role, app_admin_role;
REVOKE ALL PRIVILEGES ON employees FROM app_readonly_role, app_readwrite_role, app_admin_role;
REVOKE ALL PRIVILEGES ON projects FROM app_readonly_role, app_readwrite_role, app_admin_role;
REVOKE ALL PRIVILEGES ON employee_projects FROM app_readonly_role, app_readwrite_role, app_admin_role;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly_role, app_readwrite_role, app_admin_role;

-- ---------------------------------------------------------
-- Grant read-only privileges
-- ---------------------------------------------------------
GRANT SELECT ON companies TO app_readonly_role;
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON projects TO app_readonly_role;
GRANT SELECT ON employee_projects TO app_readonly_role;
GRANT SELECT ON audit_log TO app_readonly_role;

-- ---------------------------------------------------------
-- Grant read-write privileges
-- ---------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO app_readwrite_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ---------------------------------------------------------
-- Grant full administrative privileges
-- ---------------------------------------------------------
GRANT ALL PRIVILEGES ON companies TO app_admin_role;
GRANT ALL PRIVILEGES ON departments TO app_admin_role;
GRANT ALL PRIVILEGES ON employees TO app_admin_role;
GRANT ALL PRIVILEGES ON projects TO app_admin_role;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON audit_log TO app_admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_admin_role, app_readwrite_role, app_readonly_role;