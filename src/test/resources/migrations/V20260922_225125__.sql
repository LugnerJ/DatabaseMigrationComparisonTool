-- ============================================================
-- Migration: Corporate HR & Project Management System
-- Creates departments, employees, projects, employee_projects,
-- audit_log and salary_history tables along with dedicated
-- roles and users, then configures granular permissions.
-- ============================================================

-- ------------------------------------------------------------
-- Drop existing indexes (idempotency)
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
DROP INDEX IF EXISTS idx_employees_manager_id;
DROP INDEX IF EXISTS idx_projects_department_id;
DROP INDEX IF EXISTS idx_employee_projects_project_id;
DROP INDEX IF EXISTS idx_salary_history_employee_id;
DROP INDEX IF EXISTS idx_audit_log_table_name;

-- ------------------------------------------------------------
-- Drop existing tables in correct dependency order
-- ------------------------------------------------------------
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- Drop existing login users first (they depend on roles)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS project_manager_user;
DROP ROLE IF EXISTS readonly_auditor_user;
DROP ROLE IF EXISTS app_service_user;

-- ------------------------------------------------------------
-- Drop existing group roles
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS project_manager_role;
DROP ROLE IF EXISTS readonly_role;

-- ------------------------------------------------------------
-- Create group roles (no login, used for permission bundling)
-- ------------------------------------------------------------
CREATE ROLE hr_admin_role NOLOGIN;
CREATE ROLE project_manager_role NOLOGIN;
CREATE ROLE readonly_role NOLOGIN;

-- ------------------------------------------------------------
-- Create login users with mandated secure password
-- ------------------------------------------------------------
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- Map login users to their respective group roles
-- ------------------------------------------------------------
GRANT hr_admin_role TO hr_admin_user;
GRANT project_manager_role TO project_manager_user;
GRANT readonly_role TO readonly_auditor_user;

-- ------------------------------------------------------------
-- Table: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    location VARCHAR(200),
    budget NUMERIC(14,2) DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

-- ------------------------------------------------------------
-- Table: employees (self-referencing manager relationship)
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id BIGINT REFERENCES departments(department_id),
    manager_id BIGINT REFERENCES employees(employee_id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Table: projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0,
    department_id BIGINT REFERENCES departments(department_id),
    status VARCHAR(50) NOT NULL DEFAULT 'planned',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Table: employee_projects (junction table)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    project_id BIGINT NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'contributor',
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- Table: audit_log
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ------------------------------------------------------------
-- Table: salary_history
-- ------------------------------------------------------------
CREATE TABLE salary_history (
    history_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    old_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2) NOT NULL,
    change_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(150)
);

-- ------------------------------------------------------------
-- Schema level usage grants
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin_role, project_manager_role, readonly_role, app_service_user;

-- ------------------------------------------------------------
-- Permissions: hr_admin_role - full control over HR related data
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON salary_history TO hr_admin_role;
GRANT SELECT ON audit_log TO hr_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_role;

-- ------------------------------------------------------------
-- Permissions: project_manager_role - manage projects & staffing
-- ------------------------------------------------------------
GRANT SELECT ON departments TO project_manager_role;
GRANT SELECT ON employees TO project_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager_role;

-- ------------------------------------------------------------
-- Permissions: readonly_role - reporting and audit access
-- ------------------------------------------------------------
GRANT SELECT ON departments TO readonly_role;
GRANT SELECT ON employees TO readonly_role;
GRANT SELECT ON projects TO readonly_role;
GRANT SELECT ON employee_projects TO readonly_role;
GRANT SELECT ON audit_log TO readonly_role;
GRANT SELECT ON salary_history TO readonly_role;

-- ------------------------------------------------------------
-- Permissions: app_service_user - application runtime access
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_service_user;
GRANT INSERT ON audit_log TO app_service_user;
GRANT INSERT ON salary_history TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;

-- ------------------------------------------------------------
-- Revoke default public access for security hardening
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;
REVOKE ALL ON salary_history FROM PUBLIC;

-- ------------------------------------------------------------
-- Performance indexes
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
CREATE INDEX idx_salary_history_employee_id ON salary_history(employee_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);