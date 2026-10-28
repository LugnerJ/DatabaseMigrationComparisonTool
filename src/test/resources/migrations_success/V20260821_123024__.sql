-- =====================================================================
-- COMPLEX MIGRATION SCRIPT
-- Corporate HR Management System
-- Includes: Database creation, Schema, Tables, Constraints, Roles, Grants
-- =====================================================================

-- ---------------------------------------------------------------------
-- STEP 0: Create a dedicated database for this migration (if needed)
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_hr_db;
CREATE DATABASE corporate_hr_db;

-- ---------------------------------------------------------------------
-- STEP 1: Create a dedicated schema for HR related objects
-- ---------------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_schema;
CREATE SCHEMA hr_schema;

-- ---------------------------------------------------------------------
-- STEP 2: Drop existing tables (children first, no CASCADE used)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS hr_schema.employee_projects;
DROP TABLE IF EXISTS hr_schema.audit_log;
DROP TABLE IF EXISTS hr_schema.projects;
DROP TABLE IF EXISTS hr_schema.employees;
DROP TABLE IF EXISTS hr_schema.departments;

-- ---------------------------------------------------------------------
-- STEP 3: Create the "departments" table
-- ---------------------------------------------------------------------
CREATE TABLE hr_schema.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    location             VARCHAR(150),
    annual_budget        NUMERIC(16,2) NOT NULL DEFAULT 0,
    created_at           TIMESTAMP NOT NULL DEFAULT now(),
    updated_at           TIMESTAMP NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- STEP 4: Create the "employees" table
-- ---------------------------------------------------------------------
CREATE TABLE hr_schema.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(60) NOT NULL,
    last_name            VARCHAR(60) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date     DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id        INTEGER,
    manager_id           INTEGER,
    is_active            BOOLEAN NOT NULL DEFAULT true,
    created_at           TIMESTAMP NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- STEP 5: Create the "projects" table
-- ---------------------------------------------------------------------
CREATE TABLE hr_schema.projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    description          TEXT,
    start_date           DATE NOT NULL,
    end_date             DATE,
    budget               NUMERIC(16,2) NOT NULL DEFAULT 0,
    department_id        INTEGER,
    created_at           TIMESTAMP NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- STEP 6: Create the "employee_projects" junction table
-- ---------------------------------------------------------------------
CREATE TABLE hr_schema.employee_projects (
    employee_id          INTEGER NOT NULL,
    project_id           INTEGER NOT NULL,
    role_on_project      VARCHAR(100),
    allocation_percent   NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at          TIMESTAMP NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

-- ---------------------------------------------------------------------
-- STEP 7: Create the "audit_log" table
-- ---------------------------------------------------------------------
CREATE TABLE hr_schema.audit_log (
    audit_id             BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20) NOT NULL,
    changed_by           VARCHAR(150),
    changed_at           TIMESTAMP NOT NULL DEFAULT now(),
    old_row_data         TEXT,
    new_row_data         TEXT
);

-- ---------------------------------------------------------------------
-- STEP 8: Add Foreign Key Constraints via ALTER TABLE (non-view relations)
-- ---------------------------------------------------------------------
ALTER TABLE hr_schema.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr_schema.departments (department_id);

ALTER TABLE hr_schema.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr_schema.employees (employee_id);

ALTER TABLE hr_schema.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr_schema.departments (department_id);

ALTER TABLE hr_schema.employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES hr_schema.employees (employee_id);

ALTER TABLE hr_schema.employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES hr_schema.projects (project_id);

COMMIT;

-- ---------------------------------------------------------------------
-- STEP 9: Create Roles/Users (drop first if they already exist)
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_app;
CREATE ROLE hr_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ---------------------------------------------------------------------
-- STEP 10: Grant Schema Usage
-- ---------------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_schema TO hr_admin;
GRANT USAGE ON SCHEMA hr_schema TO hr_readonly;
GRANT USAGE ON SCHEMA hr_schema TO hr_app;
GRANT USAGE ON SCHEMA hr_schema TO hr_auditor;

-- ---------------------------------------------------------------------
-- STEP 11: Grant Table Permissions
-- ---------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_schema TO hr_admin;

GRANT SELECT ON hr_schema.departments TO hr_readonly;
GRANT SELECT ON hr_schema.employees TO hr_readonly;
GRANT SELECT ON hr_schema.projects TO hr_readonly;
GRANT SELECT ON hr_schema.employee_projects TO hr_readonly;

GRANT SELECT, INSERT, UPDATE ON hr_schema.departments TO hr_app;
GRANT SELECT, INSERT, UPDATE ON hr_schema.employees TO hr_app;
GRANT SELECT, INSERT, UPDATE ON hr_schema.projects TO hr_app;
GRANT SELECT, INSERT, UPDATE ON hr_schema.employee_projects TO hr_app;
GRANT SELECT, INSERT ON hr_schema.audit_log TO hr_app;

GRANT SELECT ON hr_schema.audit_log TO hr_auditor;

REVOKE ALL ON hr_schema.audit_log FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON hr_schema.audit_log FROM hr_auditor;

-- ---------------------------------------------------------------------
-- STEP 12: Grant Sequence Permissions
-- ---------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_app;

COMMIT;

-- ---------------------------------------------------------------------
-- STEP 13: Insert Sample Seed Data
-- ---------------------------------------------------------------------
INSERT INTO hr_schema.departments (department_name, location, annual_budget)
VALUES
    ('Engineering', 'Building A - Floor 3', 2500000.00),
    ('Human Resources', 'Building B - Floor 1', 800000.00),
    ('Sales', 'Building C - Floor 2', 1500000.00),
    ('Finance', 'Building A - Floor 1', 1200000.00);

INSERT INTO hr_schema.employees (first_name, last_name, email, salary, department_id, is_active)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corporate.com', 95000.00, 1, true),
    ('Bob', 'Smith', 'bob.smith@corporate.com', 72000.00, 2, true),
    ('Carla', 'Diaz', 'carla.diaz@corporate.com', 88000.00, 3, true),
    ('David', 'Lee', 'david.lee@corporate.com', 105000.00, 1, true);

INSERT INTO hr_schema.projects (project_name, description, start_date, end_date, budget, department_id)
VALUES
    ('Cloud Migration Initiative', 'Migrate all internal systems to cloud infrastructure', '2024-01-15', '2024-12-31', 500000.00, 1),
    ('Employee Wellness Program', 'Company wide wellness and benefits rollout', '2024-03-01', NULL, 150000.00, 2);

INSERT INTO hr_schema.employee_projects (employee_id, project_id, role_on_project, allocation_percent)
VALUES
    (1, 1, 'Lead Architect', 80.00),
    (4, 1, 'Senior Developer', 60.00),
    (2, 2, 'Program Manager', 100.00);

COMMIT;