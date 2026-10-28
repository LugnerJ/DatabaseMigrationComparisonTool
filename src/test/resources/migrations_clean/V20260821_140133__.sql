-- ============================================================
-- COMPLEX MULTI-DATABASE MIGRATION SCRIPT
-- Creates a new database, roles, tables, indexes and grants
-- ============================================================

-- Drop and recreate the target database
DROP DATABASE IF EXISTS company_analytics;
CREATE DATABASE company_analytics;

-- ============================================================
-- ROLE / USER MANAGEMENT
-- ============================================================

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ============================================================
-- SCHEMA PREPARATION
-- ============================================================

DROP SCHEMA IF EXISTS public;
CREATE SCHEMA public;

COMMIT;

-- ============================================================
-- DROP EXISTING TABLES (CHILD -> PARENT ORDER, NO CASCADE)
-- ============================================================

DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_certifications;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

COMMIT;

-- ============================================================
-- TABLE CREATION
-- ============================================================

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(100) NOT NULL UNIQUE,
    location            VARCHAR(150),
    annual_budget       NUMERIC(16,2) DEFAULT 0,
    created_at          TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name          VARCHAR(50) NOT NULL,
    last_name           VARCHAR(50) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL,
    department_id        INTEGER,
    manager_id           INTEGER,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at           TIMESTAMP DEFAULT NOW()
);

CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    start_date            DATE,
    end_date               DATE,
    budget                 NUMERIC(14,2),
    status                 VARCHAR(30) DEFAULT 'planned'
);

CREATE TABLE project_assignments (
    assignment_id        SERIAL PRIMARY KEY,
    employee_id            INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_title              VARCHAR(100),
    assigned_date           DATE DEFAULT CURRENT_DATE,
    hours_allocated         NUMERIC(6,2)
);

CREATE TABLE salaries (
    salary_id             SERIAL PRIMARY KEY,
    employee_id             INTEGER NOT NULL,
    base_salary              NUMERIC(12,2) NOT NULL,
    bonus                    NUMERIC(12,2) DEFAULT 0,
    effective_date           DATE NOT NULL,
    currency                 VARCHAR(10) DEFAULT 'USD'
);

CREATE TABLE employee_certifications (
    certification_id       SERIAL PRIMARY KEY,
    employee_id               INTEGER NOT NULL,
    certification_name         VARCHAR(150) NOT NULL,
    issued_date                 DATE,
    expiry_date                 DATE
);

CREATE TABLE audit_log (
    log_id                 BIGSERIAL PRIMARY KEY,
    table_name                VARCHAR(100),
    operation                  VARCHAR(20),
    changed_by                  VARCHAR(100),
    changed_at                   TIMESTAMP DEFAULT NOW(),
    old_data                     TEXT,
    new_data                     TEXT
);

COMMIT;

-- ============================================================
-- FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE STATEMENTS)
-- ============================================================

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE project_assignments
    ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_certifications
    ADD CONSTRAINT fk_certifications_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

COMMIT;

-- ============================================================
-- INDEXES
-- ============================================================

DROP INDEX IF EXISTS idx_employees_department;
CREATE INDEX idx_employees_department ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager;
CREATE INDEX idx_employees_manager ON employees (manager_id);

DROP INDEX IF EXISTS idx_assignments_employee;
CREATE INDEX idx_assignments_employee ON project_assignments (employee_id);

DROP INDEX IF EXISTS idx_assignments_project;
CREATE INDEX idx_assignments_project ON project_assignments (project_id);

DROP INDEX IF EXISTS idx_salaries_employee;
CREATE INDEX idx_salaries_employee ON salaries (employee_id);

DROP INDEX IF EXISTS idx_certifications_employee;
CREATE INDEX idx_certifications_employee ON employee_certifications (employee_id);

DROP INDEX IF EXISTS idx_projects_status;
CREATE INDEX idx_projects_status ON projects (status);

COMMIT;

-- ============================================================
-- INITIAL SEED DATA
-- ============================================================

INSERT INTO departments (department_name, location, annual_budget)
VALUES
    ('Engineering', 'Berlin', 2500000.00),
    ('Human Resources', 'Munich', 800000.00),
    ('Sales', 'Hamburg', 1200000.00),
    ('Finance', 'Frankfurt', 950000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@example.com', '2020-01-15', 1),
    ('Michael', 'Weber', 'michael.weber@example.com', '2019-03-22', 2),
    ('Laura', 'Fischer', 'laura.fischer@example.com', '2021-07-01', 3),
    ('Thomas', 'Becker', 'thomas.becker@example.com', '2018-11-05', 4);

INSERT INTO projects (project_name, start_date, end_date, budget, status)
VALUES
    ('Data Platform Revamp', '2023-01-01', '2023-12-31', 500000.00, 'active'),
    ('HR Portal Upgrade', '2022-05-01', '2022-11-30', 150000.00, 'completed');

COMMIT;

-- ============================================================
-- PERMISSIONS AND ACCESS CONTROL
-- ============================================================

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_readwrite;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_auditor;

GRANT CONNECT ON DATABASE company_analytics TO app_readonly, app_readwrite, app_auditor, app_admin;

GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite, app_auditor, app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_auditor;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON audit_log TO app_auditor;

COMMIT;