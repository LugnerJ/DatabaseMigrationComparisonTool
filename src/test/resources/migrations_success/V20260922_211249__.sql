-- ============================================================
-- Migration: Company HR / Project Management Schema
-- Includes tables, indexes, roles, users and permission grants
-- ============================================================

-- ------------------------------------------------------------
-- Drop existing tables (in reverse dependency order) if present
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- Table: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    department_code      VARCHAR(20) NOT NULL UNIQUE,
    department_budget    NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_active    BOOLEAN NOT NULL DEFAULT TRUE
);

-- ------------------------------------------------------------
-- Table: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email_address         VARCHAR(255) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_amount         NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id         INTEGER,
    manager_id            INTEGER,
    employment_status     VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Table: projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_description   TEXT,
    department_id         INTEGER,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    project_budget        NUMERIC(14,2) NOT NULL DEFAULT 0,
    project_status        VARCHAR(30) NOT NULL DEFAULT 'PLANNED'
);

-- ------------------------------------------------------------
-- Table: employee_projects (junction table)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id   SERIAL PRIMARY KEY,
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    assigned_role         VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated       NUMERIC(6,2) NOT NULL DEFAULT 0,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- Table: audit_log
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name            VARCHAR(100) NOT NULL,
    operation_type        VARCHAR(20) NOT NULL,
    changed_by            VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data              TEXT,
    new_data              TEXT
);

-- ------------------------------------------------------------
-- Foreign Key Constraints (via ALTER TABLE, autocommit)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ------------------------------------------------------------
-- Indexes
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_empproj_employee_id;
CREATE INDEX idx_empproj_employee_id ON employee_projects (employee_id);

DROP INDEX IF EXISTS idx_empproj_project_id;
CREATE INDEX idx_empproj_project_id ON employee_projects (project_id);

DROP INDEX IF EXISTS idx_audit_table_name;
CREATE INDEX idx_audit_table_name ON audit_log (table_name);

-- ------------------------------------------------------------
-- Roles
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_manager_role;
CREATE ROLE hr_manager_role;

DROP ROLE IF EXISTS hr_readonly_role;
CREATE ROLE hr_readonly_role;

DROP ROLE IF EXISTS hr_readwrite_role;
CREATE ROLE hr_readwrite_role;

-- ------------------------------------------------------------
-- Users
-- ------------------------------------------------------------
DROP USER IF EXISTS hr_admin_user;
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS hr_readonly_user;
CREATE USER hr_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS hr_readwrite_user;
CREATE USER hr_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- Role Membership Assignment
-- ------------------------------------------------------------
GRANT hr_manager_role TO hr_admin_user;
GRANT hr_readonly_role TO hr_readonly_user;
GRANT hr_readwrite_role TO hr_readwrite_user;

-- ------------------------------------------------------------
-- Permission Grants: hr_manager_role (full access)
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE departments TO hr_manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO hr_manager_role;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO hr_manager_role;
GRANT ALL PRIVILEGES ON TABLE audit_log TO hr_manager_role;

-- ------------------------------------------------------------
-- Permission Grants: hr_readonly_role (select only)
-- ------------------------------------------------------------
GRANT SELECT ON TABLE departments TO hr_readonly_role;
GRANT SELECT ON TABLE employees TO hr_readonly_role;
GRANT SELECT ON TABLE projects TO hr_readonly_role;
GRANT SELECT ON TABLE employee_projects TO hr_readonly_role;
GRANT SELECT ON TABLE audit_log TO hr_readonly_role;

-- ------------------------------------------------------------
-- Permission Grants: hr_readwrite_role (select, insert, update)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO hr_readwrite_role;
GRANT SELECT, INSERT ON TABLE audit_log TO hr_readwrite_role;

-- ------------------------------------------------------------
-- Sequence Usage Grants (required for SERIAL columns)
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO hr_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO hr_readwrite_role;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_manager_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_manager_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_manager_role;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO hr_manager_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO hr_manager_role;

-- ------------------------------------------------------------
-- Revoke public access to keep schema secure by default
-- ------------------------------------------------------------
REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;