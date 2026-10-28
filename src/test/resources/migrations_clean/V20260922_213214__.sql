-- =========================================================================
-- COMPLEX MIGRATION: HR MANAGEMENT SYSTEM
-- Creates schema, multiple related tables, database roles/users and grants
-- =========================================================================

-- -------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (reverse dependency order, no CASCADE)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS hr_management.audit_logs;
DROP TABLE IF EXISTS hr_management.salaries;
DROP TABLE IF EXISTS hr_management.project_assignments;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.job_roles;
DROP TABLE IF EXISTS hr_management.departments;

-- -------------------------------------------------------------------------
-- STEP 2: Clean up and recreate schema
-- -------------------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_management;

CREATE SCHEMA hr_management;

-- -------------------------------------------------------------------------
-- STEP 3: Create base table - departments
-- -------------------------------------------------------------------------
CREATE TABLE hr_management.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget NUMERIC(18,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 4: Create base table - job_roles
-- -------------------------------------------------------------------------
CREATE TABLE hr_management.job_roles (
    job_role_id BIGSERIAL PRIMARY KEY,
    role_title VARCHAR(120) NOT NULL UNIQUE,
    role_level SMALLINT NOT NULL DEFAULT 1 CHECK (role_level BETWEEN 1 AND 10),
    minimum_salary NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    maximum_salary NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    role_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary_range CHECK (maximum_salary >= minimum_salary)
);

-- -------------------------------------------------------------------------
-- STEP 5: Create dependent table - employees
-- -------------------------------------------------------------------------
CREATE TABLE hr_management.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id BIGINT,
    job_role_id BIGINT,
    manager_id BIGINT,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','SUSPENDED')),
    date_of_birth DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 6: Create dependent table - projects
-- -------------------------------------------------------------------------
CREATE TABLE hr_management.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id BIGINT,
    project_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date DATE,
    project_budget NUMERIC(18,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (project_end_date IS NULL OR project_end_date >= project_start_date)
);

-- -------------------------------------------------------------------------
-- STEP 7: Create junction table - project_assignments
-- -------------------------------------------------------------------------
CREATE TABLE hr_management.project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    role_on_project VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- -------------------------------------------------------------------------
-- STEP 8: Create dependent table - salaries
-- -------------------------------------------------------------------------
CREATE TABLE hr_management.salaries (
    salary_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    base_salary NUMERIC(14,2) NOT NULL CHECK (base_salary >= 0),
    bonus_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (bonus_amount >= 0),
    currency_code VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_from DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary_dates CHECK (effective_to IS NULL OR effective_to >= effective_from)
);

-- -------------------------------------------------------------------------
-- STEP 9: Create audit table - audit_logs
-- -------------------------------------------------------------------------
CREATE TABLE hr_management.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT,
    action_type VARCHAR(50) NOT NULL,
    action_description TEXT,
    performed_by VARCHAR(150),
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

-- -------------------------------------------------------------------------
-- STEP 10: Add foreign key constraints via ALTER TABLE (autocommit, no checks)
-- -------------------------------------------------------------------------
ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr_management.departments (department_id);

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_job_role FOREIGN KEY (job_role_id) REFERENCES hr_management.job_roles (job_role_id);

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr_management.employees (employee_id);

ALTER TABLE hr_management.projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES hr_management.departments (department_id);

ALTER TABLE hr_management.project_assignments
    ADD CONSTRAINT fk_assignments_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees (employee_id);

ALTER TABLE hr_management.project_assignments
    ADD CONSTRAINT fk_assignments_project FOREIGN KEY (project_id) REFERENCES hr_management.projects (project_id);

ALTER TABLE hr_management.salaries
    ADD CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees (employee_id);

ALTER TABLE hr_management.audit_logs
    ADD CONSTRAINT fk_audit_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees (employee_id);

-- -------------------------------------------------------------------------
-- STEP 11: Create indexes for frequently queried columns
-- -------------------------------------------------------------------------
CREATE INDEX idx_employees_department ON hr_management.employees (department_id);
CREATE INDEX idx_employees_job_role ON hr_management.employees (job_role_id);
CREATE INDEX idx_employees_status ON hr_management.employees (employment_status);
CREATE INDEX idx_projects_department ON hr_management.projects (department_id);
CREATE INDEX idx_salaries_employee ON hr_management.salaries (employee_id);
CREATE INDEX idx_audit_employee ON hr_management.audit_logs (employee_id);

-- -------------------------------------------------------------------------
-- STEP 12: Drop existing roles/users if they exist
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS hr_auditor;

-- -------------------------------------------------------------------------
-- STEP 13: Create roles/users with login privileges
-- -------------------------------------------------------------------------
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- STEP 14: Grant schema usage permissions
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_management TO hr_admin;
GRANT USAGE ON SCHEMA hr_management TO hr_manager;
GRANT USAGE ON SCHEMA hr_management TO hr_readonly;
GRANT USAGE ON SCHEMA hr_management TO hr_auditor;

-- -------------------------------------------------------------------------
-- STEP 15: Grant full privileges to hr_admin on all tables
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin;

-- -------------------------------------------------------------------------
-- STEP 16: Grant read/write privileges to hr_manager on operational tables
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON hr_management.employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON hr_management.departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON hr_management.job_roles TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON hr_management.projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON hr_management.project_assignments TO hr_manager;
GRANT SELECT ON hr_management.salaries TO hr_manager;
GRANT SELECT ON hr_management.audit_logs TO hr_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_manager;

-- -------------------------------------------------------------------------
-- STEP 17: Grant read-only privileges to hr_readonly on all tables
-- -------------------------------------------------------------------------
GRANT SELECT ON hr_management.departments TO hr_readonly;
GRANT SELECT ON hr_management.job_roles TO hr_readonly;
GRANT SELECT ON hr_management.employees TO hr_readonly;
GRANT SELECT ON hr_management.projects TO hr_readonly;
GRANT SELECT ON hr_management.project_assignments TO hr_readonly;
GRANT SELECT ON hr_management.salaries TO hr_readonly;

-- -------------------------------------------------------------------------
-- STEP 18: Grant audit-specific privileges to hr_auditor
-- -------------------------------------------------------------------------
GRANT SELECT ON hr_management.audit_logs TO hr_auditor;
GRANT SELECT ON hr_management.employees TO hr_auditor;
GRANT SELECT ON hr_management.salaries TO hr_auditor;
GRANT INSERT ON hr_management.audit_logs TO hr_auditor;

-- -------------------------------------------------------------------------
-- STEP 19: Revoke unwanted public privileges for security hardening
-- -------------------------------------------------------------------------
REVOKE ALL ON hr_management.salaries FROM PUBLIC;
REVOKE ALL ON hr_management.audit_logs FROM PUBLIC;
REVOKE ALL ON hr_management.employees FROM PUBLIC;