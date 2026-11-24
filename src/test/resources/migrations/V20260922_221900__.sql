-- ============================================================
-- Migration: HR Management System Schema, Roles & Permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing objects (idempotent migration)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr_audit_log;
DROP TABLE IF EXISTS hr_salary_history;
DROP TABLE IF EXISTS hr_employee_projects;
DROP TABLE IF EXISTS hr_projects;
DROP TABLE IF EXISTS hr_employees;
DROP TABLE IF EXISTS hr_departments;

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS hr_app_user;

-- ------------------------------------------------------------
-- STEP 2: Create application roles / users
-- ------------------------------------------------------------
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: Create core table - Departments
-- ------------------------------------------------------------
CREATE TABLE hr_departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    department_code     CHAR(5) NOT NULL UNIQUE,
    location             VARCHAR(150),
    budget                NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 4: Create core table - Employees
-- ------------------------------------------------------------
CREATE TABLE hr_employees (
    employee_id       SERIAL PRIMARY KEY,
    first_name         VARCHAR(80) NOT NULL,
    last_name          VARCHAR(80) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    phone_number        VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(100) NOT NULL,
    department_id        INTEGER,
    manager_id           INTEGER,
    salary                NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id)
        REFERENCES hr_departments(department_id) ON DELETE RESTRICT,
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id)
        REFERENCES hr_employees(employee_id) ON DELETE RESTRICT
);

-- ------------------------------------------------------------
-- STEP 5: Create table - Projects
-- ------------------------------------------------------------
CREATE TABLE hr_projects (
    project_id         SERIAL PRIMARY KEY,
    project_name        VARCHAR(150) NOT NULL,
    project_code         VARCHAR(20) NOT NULL UNIQUE,
    start_date            DATE NOT NULL,
    end_date              DATE,
    status                 VARCHAR(20) NOT NULL DEFAULT 'PLANNED',
    budget                  NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id          INTEGER,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_department FOREIGN KEY (department_id)
        REFERENCES hr_departments(department_id) ON DELETE RESTRICT,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- ------------------------------------------------------------
-- STEP 6: Create junction table - Employee <-> Project
-- ------------------------------------------------------------
CREATE TABLE hr_employee_projects (
    employee_project_id     SERIAL PRIMARY KEY,
    employee_id               INTEGER NOT NULL,
    project_id                 INTEGER NOT NULL,
    role_in_project              VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    allocation_percentage         NUMERIC(5,2) NOT NULL DEFAULT 100.00
        CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_date                  DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id)
        REFERENCES hr_employees(employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id)
        REFERENCES hr_projects(project_id) ON DELETE CASCADE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- STEP 7: Create table - Salary History
-- ------------------------------------------------------------
CREATE TABLE hr_salary_history (
    salary_history_id     SERIAL PRIMARY KEY,
    employee_id             INTEGER NOT NULL,
    old_salary                NUMERIC(12,2) NOT NULL,
    new_salary                 NUMERIC(12,2) NOT NULL,
    change_reason                VARCHAR(255),
    changed_by                     VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_salary_employee FOREIGN KEY (employee_id)
        REFERENCES hr_employees(employee_id) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- STEP 8: Create table - Audit Log
-- ------------------------------------------------------------
CREATE TABLE hr_audit_log (
    audit_id           BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type         VARCHAR(20) NOT NULL
        CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    record_id                INTEGER,
    old_data                   TEXT,
    new_data                     TEXT,
    performed_by                   VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 9: Extend Departments table with a manager reference
-- ------------------------------------------------------------
ALTER TABLE hr_departments
    ADD COLUMN manager_employee_id INTEGER;

ALTER TABLE hr_departments
    ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_employee_id)
        REFERENCES hr_employees(employee_id) ON DELETE RESTRICT;

-- ------------------------------------------------------------
-- STEP 10: Create supporting indexes for performance
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department ON hr_employees(department_id);
CREATE INDEX idx_employees_manager ON hr_employees(manager_id);
CREATE INDEX idx_employees_lastname ON hr_employees(last_name);
CREATE INDEX idx_projects_department ON hr_projects(department_id);
CREATE INDEX idx_projects_status ON hr_projects(status);
CREATE INDEX idx_employee_projects_employee ON hr_employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project ON hr_employee_projects(project_id);
CREATE INDEX idx_salary_history_employee ON hr_salary_history(employee_id);
CREATE INDEX idx_audit_log_table_name ON hr_audit_log(table_name);
CREATE INDEX idx_audit_log_performed_at ON hr_audit_log(performed_at);

-- ------------------------------------------------------------
-- STEP 11: Grant privileges to hr_admin (full control)
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON hr_departments TO hr_admin;
GRANT ALL PRIVILEGES ON hr_employees TO hr_admin;
GRANT ALL PRIVILEGES ON hr_projects TO hr_admin;
GRANT ALL PRIVILEGES ON hr_employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON hr_salary_history TO hr_admin;
GRANT ALL PRIVILEGES ON hr_audit_log TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

-- ------------------------------------------------------------
-- STEP 12: Grant read-only privileges to hr_readonly
-- ------------------------------------------------------------
GRANT SELECT ON hr_departments TO hr_readonly;
GRANT SELECT ON hr_employees TO hr_readonly;
GRANT SELECT ON hr_projects TO hr_readonly;
GRANT SELECT ON hr_employee_projects TO hr_readonly;
GRANT SELECT ON hr_salary_history TO hr_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_readonly;

-- ------------------------------------------------------------
-- STEP 13: Grant application-level privileges to hr_app_user
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON hr_departments TO hr_app_user;
GRANT SELECT, INSERT, UPDATE ON hr_employees TO hr_app_user;
GRANT SELECT, INSERT, UPDATE ON hr_projects TO hr_app_user;
GRANT SELECT, INSERT, UPDATE ON hr_employee_projects TO hr_app_user;
GRANT SELECT, INSERT ON hr_salary_history TO hr_app_user;
GRANT SELECT, INSERT ON hr_audit_log TO hr_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_app_user;

-- ------------------------------------------------------------
-- STEP 14: Explicitly restrict sensitive operations
-- ------------------------------------------------------------
REVOKE DELETE ON hr_employees FROM hr_app_user;
REVOKE DELETE ON hr_departments FROM hr_app_user;
REVOKE UPDATE, DELETE ON hr_salary_history FROM hr_app_user;
REVOKE ALL ON hr_audit_log FROM hr_readonly;