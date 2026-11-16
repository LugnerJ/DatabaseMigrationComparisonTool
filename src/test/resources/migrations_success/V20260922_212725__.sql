-- ============================================================
-- COMPLEX MIGRATION SCRIPT: CORPORATE HR MANAGEMENT SYSTEM
-- Target: PostgreSQL 16
-- Description: Creates schema, tables, roles/users and grants
--              appropriate permissions. Safe to re-run.
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing objects (idempotent re-run support)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS corporate_hr.audit_log CASCADE;
DROP TABLE IF EXISTS corporate_hr.salary_history CASCADE;
DROP TABLE IF EXISTS corporate_hr.employee_projects CASCADE;
DROP TABLE IF EXISTS corporate_hr.projects CASCADE;
DROP TABLE IF EXISTS corporate_hr.employees CASCADE;
DROP TABLE IF EXISTS corporate_hr.departments CASCADE;

DROP SCHEMA IF EXISTS corporate_hr CASCADE;

-- ------------------------------------------------------------
-- STEP 2: Create schema for the HR system
-- ------------------------------------------------------------

CREATE SCHEMA corporate_hr;

-- ------------------------------------------------------------
-- STEP 3: Create core tables
-- ------------------------------------------------------------

CREATE TABLE corporate_hr.departments (
    department_id          SERIAL PRIMARY KEY,
    department_name        VARCHAR(120) NOT NULL UNIQUE,
    department_code        VARCHAR(20) NOT NULL UNIQUE,
    location                VARCHAR(150),
    budget_allocated        NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active               BOOLEAN NOT NULL DEFAULT TRUE,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.employees (
    employee_id             SERIAL PRIMARY KEY,
    first_name              VARCHAR(80) NOT NULL,
    last_name               VARCHAR(80) NOT NULL,
    email                    VARCHAR(150) NOT NULL UNIQUE,
    phone_number             VARCHAR(30),
    hire_date                DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                VARCHAR(100) NOT NULL,
    department_id            INTEGER,
    manager_id                INTEGER,
    base_salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employment_status         VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.projects (
    project_id               SERIAL PRIMARY KEY,
    project_name              VARCHAR(150) NOT NULL,
    project_code               VARCHAR(30) NOT NULL UNIQUE,
    department_id               INTEGER,
    start_date                   DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                      DATE,
    project_status                 VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    total_budget                    NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.employee_projects (
    employee_project_id       SERIAL PRIMARY KEY,
    employee_id                 INTEGER NOT NULL,
    project_id                   INTEGER NOT NULL,
    role_on_project                VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage           NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at                      TIMESTAMP
);

CREATE TABLE corporate_hr.salary_history (
    salary_history_id           SERIAL PRIMARY KEY,
    employee_id                   INTEGER NOT NULL,
    previous_salary                 NUMERIC(12,2) NOT NULL,
    new_salary                       NUMERIC(12,2) NOT NULL,
    change_reason                     VARCHAR(255),
    changed_by                          VARCHAR(150),
    changed_at                            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.audit_log (
    audit_id                      BIGSERIAL PRIMARY KEY,
    table_name                       VARCHAR(100) NOT NULL,
    operation_type                     VARCHAR(20) NOT NULL,
    record_id                            INTEGER,
    performed_by                           VARCHAR(150) NOT NULL DEFAULT 'SYSTEM',
    performed_at                             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_summary                           TEXT,
    new_data_summary                             TEXT
);

-- ------------------------------------------------------------
-- STEP 4: Add foreign key constraints via ALTER TABLE
-- ------------------------------------------------------------

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES corporate_hr.departments (department_id)
    ON DELETE RESTRICT;

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES corporate_hr.employees (employee_id)
    ON DELETE RESTRICT;

ALTER TABLE corporate_hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES corporate_hr.departments (department_id)
    ON DELETE RESTRICT;

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id)
    REFERENCES corporate_hr.employees (employee_id)
    ON DELETE RESTRICT;

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id)
    REFERENCES corporate_hr.projects (project_id)
    ON DELETE RESTRICT;

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT uq_employee_project_active
    UNIQUE (employee_id, project_id);

ALTER TABLE corporate_hr.salary_history
    ADD CONSTRAINT fk_salaryhist_employee
    FOREIGN KEY (employee_id)
    REFERENCES corporate_hr.employees (employee_id)
    ON DELETE RESTRICT;

-- ------------------------------------------------------------
-- STEP 5: Create roles/users (drop first for idempotency)
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS hr_app_service;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 6: Grant schema level permissions
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA corporate_hr TO hr_admin;
GRANT USAGE ON SCHEMA corporate_hr TO hr_readonly;
GRANT USAGE ON SCHEMA corporate_hr TO hr_app_service;

GRANT CREATE ON SCHEMA corporate_hr TO hr_admin;

-- ------------------------------------------------------------
-- STEP 7: Grant table level permissions - Administrator (full access)
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin;

-- ------------------------------------------------------------
-- STEP 8: Grant table level permissions - Read Only user
-- ------------------------------------------------------------

GRANT SELECT ON corporate_hr.departments TO hr_readonly;
GRANT SELECT ON corporate_hr.employees TO hr_readonly;
GRANT SELECT ON corporate_hr.projects TO hr_readonly;
GRANT SELECT ON corporate_hr.employee_projects TO hr_readonly;
GRANT SELECT ON corporate_hr.salary_history TO hr_readonly;
GRANT SELECT ON corporate_hr.audit_log TO hr_readonly;

-- ------------------------------------------------------------
-- STEP 9: Grant table level permissions - Application service account
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE ON corporate_hr.departments TO hr_app_service;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO hr_app_service;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO hr_app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.employee_projects TO hr_app_service;
GRANT SELECT, INSERT ON corporate_hr.salary_history TO hr_app_service;
GRANT SELECT, INSERT ON corporate_hr.audit_log TO hr_app_service;

GRANT USAGE, SELECT ON corporate_hr.departments_department_id_seq TO hr_app_service;
GRANT USAGE, SELECT ON corporate_hr.employees_employee_id_seq TO hr_app_service;
GRANT USAGE, SELECT ON corporate_hr.projects_project_id_seq TO hr_app_service;
GRANT USAGE, SELECT ON corporate_hr.employee_projects_employee_project_id_seq TO hr_app_service;
GRANT USAGE, SELECT ON corporate_hr.salary_history_salary_history_id_seq TO hr_app_service;
GRANT USAGE, SELECT ON corporate_hr.audit_log_audit_id_seq TO hr_app_service;

-- ------------------------------------------------------------
-- STEP 10: Revoke unwanted default public privileges
-- ------------------------------------------------------------

REVOKE ALL ON ALL TABLES IN SCHEMA corporate_hr FROM PUBLIC;
REVOKE ALL ON SCHEMA corporate_hr FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 11: Seed initial reference data
-- ------------------------------------------------------------

INSERT INTO corporate_hr.departments (department_name, department_code, location, budget_allocated)
VALUES
    ('Human Resources', 'HR001', 'Headquarters - Floor 3', 250000.00),
    ('Engineering', 'ENG001', 'Headquarters - Floor 5', 1500000.00),
    ('Finance', 'FIN001', 'Headquarters - Floor 2', 500000.00),
    ('Marketing', 'MKT001', 'Headquarters - Floor 1', 350000.00);

INSERT INTO corporate_hr.employees (first_name, last_name, email, job_title, department_id, base_salary)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corporate.example.com', 'HR Director', 1, 95000.00),
    ('Bob', 'Smith', 'bob.smith@corporate.example.com', 'Lead Software Engineer', 2, 120000.00),
    ('Carla', 'Diaz', 'carla.diaz@corporate.example.com', 'Finance Manager', 3, 105000.00),
    ('David', 'Nguyen', 'david.nguyen@corporate.example.com', 'Marketing Specialist', 4, 78000.00);

INSERT INTO corporate_hr.projects (project_name, project_code, department_id, total_budget)
VALUES
    ('Employee Portal Revamp', 'PRJ-001', 2, 200000.00),
    ('Annual Financial Audit', 'PRJ-002', 3, 75000.00),
    ('Brand Awareness Campaign', 'PRJ-003', 4, 130000.00);

INSERT INTO corporate_hr.employee_projects (employee_id, project_id, role_on_project, allocation_percentage)
VALUES
    (2, 1, 'Technical Lead', 80.00),
    (3, 2, 'Auditor', 60.00),
    (4, 3, 'Campaign Manager', 100.00);

-- ============================================================
-- END OF MIGRATION SCRIPT
-- ============================================================