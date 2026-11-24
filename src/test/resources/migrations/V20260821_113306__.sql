-- =====================================================================
-- COMPLEX MULTI-STEP MIGRATION SCRIPT
-- Target: PostgreSQL 16
-- Description: Creates a new database, multiple related tables,
--              several role-based users and configures permissions.
-- =====================================================================

-- ---------------------------------------------------------------------
-- STEP 0: Create a fresh database for this migration (autocommit, no txn)
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_hr_platform;

CREATE DATABASE corporate_hr_platform;

-- ---------------------------------------------------------------------
-- STEP 1: Drop pre-existing objects (idempotent re-run support)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_readwrite_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_auditor_user;

-- ---------------------------------------------------------------------
-- STEP 2: Begin transactional block for table creation
-- ---------------------------------------------------------------------
BEGIN;

CREATE TABLE departments (
    department_id        BIGSERIAL PRIMARY KEY,
    department_name       VARCHAR(150) NOT NULL,
    department_location   VARCHAR(200),
    department_budget     NUMERIC(14,2) DEFAULT 0.00,
    is_active             BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id           BIGSERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email_address         VARCHAR(255) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    current_salary        NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id         BIGINT REFERENCES departments (department_id),
    manager_id            BIGINT REFERENCES employees (employee_id),
    employment_status     VARCHAR(30) DEFAULT 'ACTIVE',
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id            BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_description   TEXT,
    project_start_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date      DATE,
    project_budget        NUMERIC(14,2) DEFAULT 0.00,
    department_id         BIGINT REFERENCES departments (department_id),
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id           BIGINT NOT NULL REFERENCES employees (employee_id),
    project_id            BIGINT NOT NULL REFERENCES projects (project_id),
    project_role          VARCHAR(100) DEFAULT 'CONTRIBUTOR',
    allocated_hours       NUMERIC(6,2) DEFAULT 0.00,
    assigned_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name            VARCHAR(100) NOT NULL,
    operation_type        VARCHAR(20) NOT NULL,
    changed_by            VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data              JSONB,
    new_data              JSONB
);

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

COMMIT;

-- ---------------------------------------------------------------------
-- STEP 3: Insert baseline seed data (transactional)
-- ---------------------------------------------------------------------
BEGIN;

INSERT INTO departments (department_name, department_location, department_budget)
VALUES
    ('Human Resources', 'Headquarters - Floor 3', 250000.00),
    ('Engineering', 'Headquarters - Floor 5', 1500000.00),
    ('Finance', 'Headquarters - Floor 2', 500000.00),
    ('Marketing', 'Branch Office - Floor 1', 350000.00);

INSERT INTO employees (first_name, last_name, email_address, department_id, current_salary)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corporate.example.com', 1, 78000.00),
    ('Brian', 'Smith', 'brian.smith@corporate.example.com', 2, 95000.00),
    ('Catherine', 'Lee', 'catherine.lee@corporate.example.com', 3, 82000.00),
    ('David', 'Martinez', 'david.martinez@corporate.example.com', 4, 71000.00);

INSERT INTO projects (project_name, project_description, department_id, project_budget)
VALUES
    ('Payroll Revamp', 'Modernize payroll processing pipeline', 1, 120000.00),
    ('Platform Migration', 'Migrate legacy systems to cloud infrastructure', 2, 500000.00),
    ('Quarterly Audit', 'Internal financial audit for Q3', 3, 60000.00);

INSERT INTO employee_projects (employee_id, project_id, project_role, allocated_hours)
VALUES
    (1, 1, 'LEAD', 120.00),
    (2, 2, 'LEAD', 200.00),
    (3, 3, 'CONTRIBUTOR', 80.00);

COMMIT;

-- ---------------------------------------------------------------------
-- STEP 4: Create roles / users with secure standard password
-- ---------------------------------------------------------------------
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- STEP 5: Configure schema-level and table-level permissions
-- ---------------------------------------------------------------------
BEGIN;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin_user;
GRANT USAGE ON SCHEMA public TO hr_admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

GRANT USAGE ON SCHEMA public TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_readwrite_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO hr_readwrite_user;

GRANT USAGE ON SCHEMA public TO hr_readonly_user;
GRANT SELECT ON departments TO hr_readonly_user;
GRANT SELECT ON employees TO hr_readonly_user;
GRANT SELECT ON projects TO hr_readonly_user;
GRANT SELECT ON employee_projects TO hr_readonly_user;

GRANT USAGE ON SCHEMA public TO hr_auditor_user;
GRANT SELECT ON audit_log TO hr_auditor_user;
GRANT INSERT ON audit_log TO hr_auditor_user;

REVOKE ALL PRIVILEGES ON departments FROM hr_auditor_user;
REVOKE ALL PRIVILEGES ON employees FROM hr_auditor_user;
REVOKE ALL PRIVILEGES ON projects FROM hr_auditor_user;
REVOKE ALL PRIVILEGES ON employee_projects FROM hr_auditor_user;

COMMIT;

-- ---------------------------------------------------------------------
-- STEP 6: Table-level structural adjustments (autocommit, outside txn)
-- ---------------------------------------------------------------------
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

-- ---------------------------------------------------------------------
-- STEP 7: Final verification / bookkeeping insert into audit_log
-- ---------------------------------------------------------------------
BEGIN;

INSERT INTO audit_log (table_name, operation_type, changed_by, old_data, new_data)
VALUES
    ('departments', 'MIGRATION_INIT', CURRENT_USER, NULL, '{"status": "created"}'),
    ('employees', 'MIGRATION_INIT', CURRENT_USER, NULL, '{"status": "created"}'),
    ('projects', 'MIGRATION_INIT', CURRENT_USER, NULL, '{"status": "created"}'),
    ('employee_projects', 'MIGRATION_INIT', CURRENT_USER, NULL, '{"status": "created"}');

COMMIT;