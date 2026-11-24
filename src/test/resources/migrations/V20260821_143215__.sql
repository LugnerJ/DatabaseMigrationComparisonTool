-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates database objects, roles, tables and permissions
-- for a Human Resources management system
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Create dedicated roles/users for the application
-- ------------------------------------------------------------
BEGIN;

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service;
CREATE ROLE app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- STEP 2: Create a dedicated schema for the HR domain
-- ------------------------------------------------------------
BEGIN;

DROP SCHEMA IF EXISTS hr;
CREATE SCHEMA hr;

COMMIT;

-- ------------------------------------------------------------
-- STEP 3: Create core tables inside the hr schema
-- ------------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS hr.departments;
CREATE TABLE hr.departments (
    department_id    SERIAL PRIMARY KEY,
    department_name  VARCHAR(150) NOT NULL,
    department_code  CHAR(5) NOT NULL,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active        BOOLEAN NOT NULL DEFAULT TRUE
);

DROP TABLE IF EXISTS hr.employees;
CREATE TABLE hr.employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(100) NOT NULL,
    last_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    phone_number    VARCHAR(20),
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id   INTEGER REFERENCES hr.departments(department_id),
    manager_id      INTEGER,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS hr.projects;
CREATE TABLE hr.projects (
    project_id          SERIAL PRIMARY KEY,
    project_name        VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date          DATE NOT NULL,
    end_date            DATE,
    budget              NUMERIC(14,2) DEFAULT 0.00,
    department_id       INTEGER REFERENCES hr.departments(department_id),
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS hr.employee_projects;
CREATE TABLE hr.employee_projects (
    employee_id      INTEGER NOT NULL REFERENCES hr.employees(employee_id),
    project_id       INTEGER NOT NULL REFERENCES hr.projects(project_id),
    role_in_project  VARCHAR(100),
    assigned_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated  NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

DROP TABLE IF EXISTS hr.audit_log;
CREATE TABLE hr.audit_log (
    audit_id        BIGSERIAL PRIMARY KEY,
    table_name      VARCHAR(100) NOT NULL,
    operation_type  VARCHAR(20) NOT NULL,
    changed_by      VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data        TEXT,
    new_data        TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 4: Add self-referencing foreign key for manager hierarchy
-- Executed as its own autocommit statement (not batched)
-- ------------------------------------------------------------
ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employee_manager
    FOREIGN KEY (manager_id) REFERENCES hr.employees(employee_id);

-- ------------------------------------------------------------
-- STEP 5: Grant schema level and object level permissions
-- ------------------------------------------------------------
BEGIN;

GRANT USAGE ON SCHEMA hr TO hr_admin, hr_readonly, app_service;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO hr_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA hr TO hr_readonly;

GRANT SELECT, INSERT, UPDATE ON hr.employees TO app_service;
GRANT SELECT, INSERT, UPDATE ON hr.departments TO app_service;
GRANT SELECT, INSERT, UPDATE ON hr.projects TO app_service;
GRANT SELECT, INSERT, UPDATE ON hr.employee_projects TO app_service;
GRANT INSERT ON hr.audit_log TO app_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_admin, app_service;

REVOKE ALL PRIVILEGES ON hr.audit_log FROM hr_readonly;

COMMIT;

-- ------------------------------------------------------------
-- STEP 6: Seed initial data for departments, employees, projects
-- ------------------------------------------------------------
BEGIN;

INSERT INTO hr.departments (department_name, department_code) VALUES
    ('Human Resources', 'HR001'),
    ('Engineering',      'ENG01'),
    ('Finance',          'FIN01'),
    ('Marketing',        'MKT01');

INSERT INTO hr.employees (first_name, last_name, email, phone_number, salary, department_id) VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0101', 75000.00, 1),
    ('Bob',   'Smith',   'bob.smith@example.com',     '555-0102', 85000.00, 2),
    ('Carol', 'Williams','carol.williams@example.com','555-0103', 65000.00, 3),
    ('David', 'Brown',   'david.brown@example.com',   '555-0104', 95000.00, 2);

UPDATE hr.employees SET manager_id = 2 WHERE employee_id = 4;

INSERT INTO hr.projects (project_name, project_description, start_date, end_date, budget, department_id) VALUES
    ('Website Redesign',      'Redesign corporate website',       '2024-01-01', '2024-06-30', 50000.00, 2),
    ('Payroll System Upgrade','Upgrade payroll processing system','2024-02-01', '2024-08-31', 75000.00, 3);

INSERT INTO hr.employee_projects (employee_id, project_id, role_in_project, hours_allocated) VALUES
    (2, 1, 'Lead Developer', 120.5),
    (4, 1, 'Developer',      100.0),
    (3, 2, 'Analyst',         80.0);

COMMIT;

-- ------------------------------------------------------------
-- STEP 7: Create a secondary archive database (autocommit, outside tx)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_archive;
CREATE DATABASE company_archive OWNER hr_admin;