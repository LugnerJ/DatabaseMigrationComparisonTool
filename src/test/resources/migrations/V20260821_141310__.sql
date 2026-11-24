-- ============================================================
-- COMPLEX MULTI-SCHEMA MIGRATION SCRIPT
-- Creates roles, schemas, tables, and configures granular
-- permissions. Database creation/drop statements have been
-- removed because DROP DATABASE / CREATE DATABASE cannot be
-- executed within a pipelined/transactional batch context.
-- ============================================================

-- ------------------------------------------------------------
-- 1. ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 2. SCHEMA CREATION (created within the currently connected database)
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr;
CREATE SCHEMA hr;

DROP SCHEMA IF EXISTS finance;
CREATE SCHEMA finance;

DROP SCHEMA IF EXISTS audit;
CREATE SCHEMA audit;

-- ------------------------------------------------------------
-- 3. TABLE CLEANUP (drop dependents first, no CASCADE usage)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.employee_projects;
DROP TABLE IF EXISTS finance.salaries;
DROP TABLE IF EXISTS finance.projects;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.departments;
DROP TABLE IF EXISTS audit.audit_log;

-- ------------------------------------------------------------
-- 4. TABLE CREATION
-- ------------------------------------------------------------
CREATE TABLE hr.departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    location             VARCHAR(150),
    established_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE hr.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(80) NOT NULL,
    last_name             VARCHAR(80) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id         INTEGER,
    manager_id            INTEGER,
    job_title              VARCHAR(100),
    employment_status      VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE finance.projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(150) NOT NULL,
    project_code            VARCHAR(30) NOT NULL UNIQUE,
    start_date              DATE NOT NULL,
    end_date                DATE,
    budget                   NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id            INTEGER,
    status                   VARCHAR(30) NOT NULL DEFAULT 'PLANNED'
);

CREATE TABLE hr.employee_projects (
    employee_project_id     SERIAL PRIMARY KEY,
    employee_id               INTEGER NOT NULL,
    project_id                 INTEGER NOT NULL,
    role_on_project             VARCHAR(80),
    allocation_percentage       NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_date                DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE finance.salaries (
    salary_id              SERIAL PRIMARY KEY,
    employee_id              INTEGER NOT NULL,
    base_salary                NUMERIC(12,2) NOT NULL,
    bonus                      NUMERIC(12,2) NOT NULL DEFAULT 0,
    currency                   VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    is_current                  BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE audit.audit_log (
    audit_id                SERIAL PRIMARY KEY,
    table_name                 VARCHAR(100) NOT NULL,
    operation_type              VARCHAR(20) NOT NULL,
    changed_by                   VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                       TEXT,
    new_data                       TEXT
);

-- ------------------------------------------------------------
-- 5. FOREIGN KEY CONSTRAINTS (added via ALTER TABLE, autocommit)
-- ------------------------------------------------------------
ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr.employees (employee_id);

ALTER TABLE finance.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES finance.projects (project_id);

ALTER TABLE finance.salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

-- ------------------------------------------------------------
-- 6. ADDITIONAL COLUMNS ON NEWLY CREATED TABLES
-- ------------------------------------------------------------
ALTER TABLE hr.departments
    ADD COLUMN cost_center_code VARCHAR(30);

ALTER TABLE finance.projects
    ADD COLUMN priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM';

-- ------------------------------------------------------------
-- 7. GRANT SCHEMA USAGE
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr TO app_writer, app_readonly, app_auditor;
GRANT USAGE ON SCHEMA finance TO app_writer, app_readonly, app_auditor;
GRANT USAGE ON SCHEMA audit TO app_auditor;

-- ------------------------------------------------------------
-- 8. TABLE-LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA finance TO app_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA hr TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA finance TO app_readonly;

GRANT SELECT ON audit.audit_log TO app_auditor;
GRANT INSERT ON audit.audit_log TO app_writer;

-- ------------------------------------------------------------
-- 9. SEQUENCE PERMISSIONS FOR SERIAL COLUMNS
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA finance TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit TO app_writer;

-- ------------------------------------------------------------
-- 10. REVOKE UNWANTED DEFAULT PUBLIC ACCESS
-- ------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA hr FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA finance FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA audit FROM PUBLIC;

-- ------------------------------------------------------------
-- 11. OWNERSHIP ASSIGNMENT
-- ------------------------------------------------------------
ALTER TABLE hr.departments OWNER TO app_admin;
ALTER TABLE hr.employees OWNER TO app_admin;
ALTER TABLE finance.projects OWNER TO app_admin;
ALTER TABLE hr.employee_projects OWNER TO app_admin;
ALTER TABLE finance.salaries OWNER TO app_admin;
ALTER TABLE audit.audit_log OWNER TO app_admin;

-- ------------------------------------------------------------
-- 12. SAMPLE DATA INSERTION
-- ------------------------------------------------------------
INSERT INTO hr.departments (department_name, department_code, location)
VALUES
    ('Engineering', 'ENG', 'Berlin'),
    ('Human Resources', 'HR', 'Munich'),
    ('Finance', 'FIN', 'Frankfurt');

INSERT INTO hr.employees (first_name, last_name, email, department_id, job_title)
VALUES
    ('Anna', 'Keller', 'anna.keller@example.com', 1, 'Senior Engineer'),
    ('Tom', 'Weber', 'tom.weber@example.com', 2, 'HR Specialist'),
    ('Lisa', 'Fischer', 'lisa.fischer@example.com', 3, 'Financial Analyst');

INSERT INTO finance.projects (project_name, project_code, start_date, department_id, budget)
VALUES
    ('Cloud Migration', 'PRJ-001', CURRENT_DATE, 1, 250000.00),
    ('Employee Portal', 'PRJ-002', CURRENT_DATE, 2, 75000.00);

INSERT INTO hr.employee_projects (employee_id, project_id, role_on_project)
VALUES
    (1, 1, 'Lead Developer'),
    (3, 2, 'Budget Coordinator');

INSERT INTO finance.salaries (employee_id, base_salary, bonus)
VALUES
    (1, 85000.00, 5000.00),
    (2, 60000.00, 2000.00),
    (3, 70000.00, 3000.00);