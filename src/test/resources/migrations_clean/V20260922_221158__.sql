-- ============================================================
-- Migration: HR Management System - Schema, Tables, Roles & Permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ----------------------------------------------------------
-- SECTION 1: Drop existing dependent tables (reverse dependency order)
-- ----------------------------------------------------------
DROP TABLE IF EXISTS hr.employee_projects;
DROP TABLE IF EXISTS hr.salaries;
DROP TABLE IF EXISTS hr.audit_log;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.projects;
DROP TABLE IF EXISTS hr.departments;

-- ----------------------------------------------------------
-- SECTION 2: Drop and recreate schema
-- ----------------------------------------------------------
DROP SCHEMA IF EXISTS hr;
CREATE SCHEMA hr;

-- ----------------------------------------------------------
-- SECTION 3: Create core tables
-- ----------------------------------------------------------

CREATE TABLE hr.departments (
    department_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name       VARCHAR(120) NOT NULL UNIQUE,
    department_code       VARCHAR(10) NOT NULL UNIQUE,
    department_budget     NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    department_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_active     BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE hr.employees (
    employee_id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name            VARCHAR(80) NOT NULL,
    last_name             VARCHAR(80) NOT NULL,
    email_address         VARCHAR(160) NOT NULL UNIQUE,
    hire_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id           BIGINT,
    manager_id             BIGINT,
    employment_status      VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','INACTIVE','TERMINATED','ON_LEAVE')),
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr.projects (
    project_id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_name           VARCHAR(150) NOT NULL,
    project_start_date     DATE NOT NULL,
    project_end_date       DATE,
    project_status         VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    project_budget         NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    lead_department_id      BIGINT
);

CREATE TABLE hr.employee_projects (
    employee_id            BIGINT NOT NULL,
    project_id             BIGINT NOT NULL,
    assigned_role           VARCHAR(60) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage    NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE hr.salaries (
    salary_id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id             BIGINT NOT NULL,
    base_salary              NUMERIC(12,2) NOT NULL CHECK (base_salary >= 0),
    bonus_amount              NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (bonus_amount >= 0),
    currency_code              VARCHAR(3) NOT NULL DEFAULT 'USD',
    effective_from              DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to                DATE
);

CREATE TABLE hr.audit_log (
    audit_id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name                VARCHAR(80) NOT NULL,
    operation_type              VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    performed_by                VARCHAR(80) NOT NULL DEFAULT CURRENT_USER,
    performed_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    change_description             TEXT
);

-- ----------------------------------------------------------
-- SECTION 4: Foreign key constraints (added via ALTER TABLE)
-- ----------------------------------------------------------

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.projects
    ADD CONSTRAINT fk_projects_lead_department
    FOREIGN KEY (lead_department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_emp_projects_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_emp_projects_project
    FOREIGN KEY (project_id) REFERENCES hr.projects (project_id);

ALTER TABLE hr.salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

-- ----------------------------------------------------------
-- SECTION 5: Drop and recreate application roles / users
-- ----------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_writer;
DROP ROLE IF EXISTS hr_readonly;

CREATE ROLE hr_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------
-- SECTION 6: Schema level permissions
-- ----------------------------------------------------------

GRANT USAGE ON SCHEMA hr TO hr_admin;
GRANT USAGE ON SCHEMA hr TO hr_writer;
GRANT USAGE ON SCHEMA hr TO hr_readonly;

-- ----------------------------------------------------------
-- SECTION 7: Table level permissions - hr_admin (full control)
-- ----------------------------------------------------------

GRANT ALL PRIVILEGES ON TABLE hr.departments TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE hr.employees TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE hr.projects TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE hr.employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE hr.salaries TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE hr.audit_log TO hr_admin;

-- ----------------------------------------------------------
-- SECTION 8: Table level permissions - hr_writer (read/write, no delete on salaries)
-- ----------------------------------------------------------

GRANT SELECT, INSERT, UPDATE ON TABLE hr.departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE hr.employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE hr.projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE hr.employee_projects TO hr_writer;
GRANT SELECT, INSERT ON TABLE hr.salaries TO hr_writer;
GRANT SELECT, INSERT ON TABLE hr.audit_log TO hr_writer;

REVOKE DELETE ON TABLE hr.salaries FROM hr_writer;
REVOKE DELETE ON TABLE hr.departments FROM hr_writer;

-- ----------------------------------------------------------
-- SECTION 9: Table level permissions - hr_readonly (read only)
-- ----------------------------------------------------------

GRANT SELECT ON TABLE hr.departments TO hr_readonly;
GRANT SELECT ON TABLE hr.employees TO hr_readonly;
GRANT SELECT ON TABLE hr.projects TO hr_readonly;
GRANT SELECT ON TABLE hr.employee_projects TO hr_readonly;
GRANT SELECT ON TABLE hr.salaries TO hr_readonly;
GRANT SELECT ON TABLE hr.audit_log TO hr_readonly;

-- ----------------------------------------------------------
-- SECTION 10: Sequence permissions for identity columns
-- ----------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_readonly;

-- ----------------------------------------------------------
-- SECTION 11: Seed baseline reference data
-- ----------------------------------------------------------

INSERT INTO hr.departments (department_name, department_code, department_budget)
VALUES
    ('Engineering', 'ENG', 500000.00),
    ('Human Resources', 'HRD', 150000.00),
    ('Finance', 'FIN', 250000.00),
    ('Sales', 'SLS', 300000.00);

INSERT INTO hr.projects (project_name, project_start_date, project_status, project_budget, lead_department_id)
VALUES
    ('Platform Modernization', CURRENT_DATE, 'IN_PROGRESS', 120000.00, 1),
    ('Annual Compliance Review', CURRENT_DATE, 'PLANNED', 40000.00, 2);