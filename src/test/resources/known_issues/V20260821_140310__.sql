-- =========================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, a schema, multiple tables,
-- constraints, indexes and permission grants.
-- =========================================================

-- ---------------------------------------------------------
-- STEP 1: Clean up and recreate application roles
-- ---------------------------------------------------------
DROP ROLE IF EXISTS corp_admin;
DROP ROLE IF EXISTS corp_hr_manager;
DROP ROLE IF EXISTS corp_finance_manager;
DROP ROLE IF EXISTS corp_readonly;

CREATE ROLE corp_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE corp_hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE corp_finance_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE corp_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------
-- STEP 2: Clean up and recreate the working schema
-- (Database creation/drop removed because DROP DATABASE
--  cannot be executed within a pipelined/batched session;
--  all objects are instead created inside the current
--  database under a dedicated schema.)
-- ---------------------------------------------------------
DROP SCHEMA IF EXISTS core CASCADE;
CREATE SCHEMA core;

-- ---------------------------------------------------------
-- STEP 3: Table creation block (wrapped in explicit transaction)
-- ---------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS core.departments;
CREATE TABLE core.departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL,
    department_code    VARCHAR(20) NOT NULL,
    location            VARCHAR(200),
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE
);

DROP TABLE IF EXISTS core.employees;
CREATE TABLE core.employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email               VARCHAR(255) NOT NULL,
    phone_number        VARCHAR(30),
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id       INTEGER,
    manager_id          INTEGER,
    salary              NUMERIC(12,2) NOT NULL DEFAULT 0,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS core.projects;
CREATE TABLE core.projects (
    project_id          SERIAL PRIMARY KEY,
    project_name        VARCHAR(200) NOT NULL,
    description         TEXT,
    start_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date            DATE,
    budget              NUMERIC(15,2) NOT NULL DEFAULT 0,
    department_id       INTEGER,
    status              VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS core.employee_projects;
CREATE TABLE core.employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id         INTEGER NOT NULL,
    project_id          INTEGER NOT NULL,
    role_on_project     VARCHAR(100),
    assigned_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated      NUMERIC(6,2) NOT NULL DEFAULT 0
);

DROP TABLE IF EXISTS core.salaries_history;
CREATE TABLE core.salaries_history (
    salary_history_id   SERIAL PRIMARY KEY,
    employee_id         INTEGER NOT NULL,
    old_salary          NUMERIC(12,2) NOT NULL,
    new_salary          NUMERIC(12,2) NOT NULL,
    change_reason       VARCHAR(255),
    changed_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS core.audit_log;
CREATE TABLE core.audit_log (
    audit_id            SERIAL PRIMARY KEY,
    table_name          VARCHAR(100) NOT NULL,
    operation_type      VARCHAR(20) NOT NULL,
    performed_by        VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    detail_text         TEXT
);

COMMIT;

-- ---------------------------------------------------------
-- STEP 4: Foreign key constraints (run as AUTOCOMMIT ALTER TABLE)
-- ---------------------------------------------------------
ALTER TABLE core.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES core.departments (department_id);

ALTER TABLE core.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES core.employees (employee_id);

ALTER TABLE core.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES core.departments (department_id);

ALTER TABLE core.employee_projects
    ADD CONSTRAINT fk_emp_proj_employee
    FOREIGN KEY (employee_id) REFERENCES core.employees (employee_id);

ALTER TABLE core.employee_projects
    ADD CONSTRAINT fk_emp_proj_project
    FOREIGN KEY (project_id) REFERENCES core.projects (project_id);

ALTER TABLE core.salaries_history
    ADD CONSTRAINT fk_salary_history_employee
    FOREIGN KEY (employee_id) REFERENCES core.employees (employee_id);

ALTER TABLE core.employees
    ADD CONSTRAINT uq_employees_email UNIQUE (email);

ALTER TABLE core.departments
    ADD CONSTRAINT uq_departments_code UNIQUE (department_code);

-- ---------------------------------------------------------
-- STEP 5: Indexes for performance
-- ---------------------------------------------------------
DROP INDEX IF EXISTS core.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON core.employees (department_id);

DROP INDEX IF EXISTS core.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON core.employees (manager_id);

DROP INDEX IF EXISTS core.idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON core.projects (department_id);

DROP INDEX IF EXISTS core.idx_employee_projects_employee_id;
CREATE INDEX idx_employee_projects_employee_id ON core.employee_projects (employee_id);

DROP INDEX IF EXISTS core.idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON core.employee_projects (project_id);

DROP INDEX IF EXISTS core.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON core.audit_log (table_name);

-- ---------------------------------------------------------
-- STEP 6: Permission management (revoke then grant)
-- ---------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA core FROM PUBLIC;
REVOKE ALL ON SCHEMA core FROM PUBLIC;

GRANT USAGE ON SCHEMA core TO corp_admin, corp_hr_manager, corp_finance_manager, corp_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA core TO corp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA core TO corp_admin;

GRANT SELECT, INSERT, UPDATE ON core.employees TO corp_hr_manager;
GRANT SELECT, INSERT, UPDATE ON core.departments TO corp_hr_manager;
GRANT SELECT, INSERT, UPDATE ON core.employee_projects TO corp_hr_manager;
GRANT SELECT ON core.audit_log TO corp_hr_manager;
GRANT USAGE, SELECT ON core.employees_employee_id_seq TO corp_hr_manager;
GRANT USAGE, SELECT ON core.departments_department_id_seq TO corp_hr_manager;

GRANT SELECT, INSERT, UPDATE ON core.salaries_history TO corp_finance_manager;
GRANT SELECT ON core.employees TO corp_finance_manager;
GRANT SELECT ON core.projects TO corp_finance_manager;
GRANT USAGE, SELECT ON core.salaries_history_salary_history_id_seq TO corp_finance_manager;

GRANT SELECT ON core.departments TO corp_readonly;
GRANT SELECT ON core.employees TO corp_readonly;
GRANT SELECT ON core.projects TO corp_readonly;
GRANT SELECT ON core.employee_projects TO corp_readonly;
GRANT SELECT ON core.salaries_history TO corp_readonly;
GRANT SELECT ON core.audit_log TO corp_readonly;

-- ---------------------------------------------------------
-- STEP 7: Seed reference data (wrapped and committed separately)
-- ---------------------------------------------------------
BEGIN;

INSERT INTO core.departments (department_name, department_code, location)
VALUES
    ('Human Resources', 'HR001', 'Building A - Floor 2'),
    ('Finance', 'FIN001', 'Building B - Floor 3'),
    ('Engineering', 'ENG001', 'Building C - Floor 1'),
    ('Sales', 'SAL001', 'Building A - Floor 1');

INSERT INTO core.employees (first_name, last_name, email, department_id, salary)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corp.example.com', 1, 75000.00),
    ('Bob', 'Smith', 'bob.smith@corp.example.com', 2, 82000.00),
    ('Carol', 'White', 'carol.white@corp.example.com', 3, 95000.00),
    ('David', 'Brown', 'david.brown@corp.example.com', 4, 68000.00);

INSERT INTO core.projects (project_name, description, department_id, budget, status)
VALUES
    ('Payroll Revamp', 'Modernize payroll processing pipeline', 2, 150000.00, 'IN_PROGRESS'),
    ('Talent Portal', 'New employee onboarding portal', 1, 90000.00, 'PLANNED'),
    ('Cloud Migration', 'Migrate infrastructure to cloud', 3, 500000.00, 'IN_PROGRESS');

COMMIT;

-- ---------------------------------------------------------
-- STEP 8: Final ownership adjustments (AUTOCOMMIT statements)
-- ---------------------------------------------------------
ALTER TABLE core.departments OWNER TO corp_admin;
ALTER TABLE core.employees OWNER TO corp_admin;
ALTER TABLE core.projects OWNER TO corp_admin;
ALTER TABLE core.employee_projects OWNER TO corp_admin;
ALTER TABLE core.salaries_history OWNER TO corp_admin;
ALTER TABLE core.audit_log OWNER TO corp_admin;