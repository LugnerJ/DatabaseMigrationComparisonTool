-- ==========================================================
-- Migration: HR Management System - Tables, Roles & Permissions
-- ==========================================================

-- ----------------------------------------------------------------
-- Drop existing roles if they exist (idempotent re-creation)
-- ----------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_writer;
DROP ROLE IF EXISTS hr_readonly;

-- ----------------------------------------------------------------
-- Create roles with required password
-- ----------------------------------------------------------------
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------
-- Drop existing tables if they exist (idempotent re-creation)
-- ----------------------------------------------------------------
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS salaries CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

-- ----------------------------------------------------------------
-- Table: departments
-- ----------------------------------------------------------------
CREATE TABLE departments (
    department_id BIGINT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_location VARCHAR(200),
    department_budget NUMERIC(14,2) DEFAULT 0,
    department_head_name VARCHAR(150),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------
-- Table: employees
-- ----------------------------------------------------------------
CREATE TABLE employees (
    employee_id BIGINT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    job_title VARCHAR(120),
    department_id BIGINT,
    manager_id BIGINT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------
-- Table: projects
-- ----------------------------------------------------------------
CREATE TABLE projects (
    project_id BIGINT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id BIGINT,
    project_status VARCHAR(50) DEFAULT 'PLANNED',
    project_budget NUMERIC(14,2) DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------
-- Table: project_assignments
-- ----------------------------------------------------------------
CREATE TABLE project_assignments (
    assignment_id BIGINT PRIMARY KEY,
    project_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    role_on_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_on DATE DEFAULT CURRENT_DATE,
    unassigned_on DATE
);

-- ----------------------------------------------------------------
-- Table: salaries
-- ----------------------------------------------------------------
CREATE TABLE salaries (
    salary_id BIGINT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    base_salary NUMERIC(12,2) NOT NULL,
    bonus NUMERIC(12,2) DEFAULT 0,
    effective_date DATE NOT NULL,
    currency_code VARCHAR(10) DEFAULT 'USD',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------
-- Table: audit_log
-- ----------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id BIGINT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ----------------------------------------------------------------
-- Foreign key constraints (executed as autocommit ALTER TABLE)
-- ----------------------------------------------------------------
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE project_assignments ADD CONSTRAINT fk_assignments_project FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE project_assignments ADD CONSTRAINT fk_assignments_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE salaries ADD CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

-- ----------------------------------------------------------------
-- Indexes to support common query patterns
-- ----------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_salaries_employee_id ON salaries(employee_id);
CREATE INDEX idx_salaries_effective_date ON salaries(effective_date);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log(changed_at);

-- ----------------------------------------------------------------
-- Schema level privileges
-- ----------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO hr_writer;
GRANT USAGE ON SCHEMA public TO hr_readonly;

-- ----------------------------------------------------------------
-- Table level privileges: hr_admin (full control)
-- ----------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON project_assignments TO hr_admin;
GRANT ALL PRIVILEGES ON salaries TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;

-- ----------------------------------------------------------------
-- Table level privileges: hr_writer (read/write, no delete on salaries)
-- ----------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON salaries TO hr_writer;
GRANT SELECT, INSERT ON audit_log TO hr_writer;

-- ----------------------------------------------------------------
-- Table level privileges: hr_readonly (read only across schema)
-- ----------------------------------------------------------------
GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON project_assignments TO hr_readonly;
GRANT SELECT ON salaries TO hr_readonly;
GRANT SELECT ON audit_log TO hr_readonly;

-- ----------------------------------------------------------------
-- Explicit revocations to enforce least privilege
-- ----------------------------------------------------------------
REVOKE DELETE ON salaries FROM hr_writer;
REVOKE INSERT, UPDATE, DELETE ON departments FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON employees FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON projects FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON project_assignments FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON salaries FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM hr_readonly;

-- ----------------------------------------------------------------
-- Sequence privileges (in case sequences are added later)
-- ----------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_readonly;