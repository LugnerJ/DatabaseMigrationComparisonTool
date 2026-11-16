-- =========================================================================
-- COMPLEX MIGRATION: Workforce Management System
-- Creates schema, tables, roles/users and manages permissions
-- Safe to re-run: drops existing entities before creating them again
-- =========================================================================

-- -------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first, to respect FK order)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS workforce.audit_log;
DROP TABLE IF EXISTS workforce.employee_documents;
DROP TABLE IF EXISTS workforce.salaries;
DROP TABLE IF EXISTS workforce.employees;
DROP TABLE IF EXISTS workforce.positions;
DROP TABLE IF EXISTS workforce.departments;

-- -------------------------------------------------------------------------
-- STEP 2: Clean up existing schema
-- -------------------------------------------------------------------------
DROP SCHEMA IF EXISTS workforce;

-- -------------------------------------------------------------------------
-- STEP 3: Clean up existing roles/users
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_app_role;

-- -------------------------------------------------------------------------
-- STEP 4: Create schema
-- -------------------------------------------------------------------------
CREATE SCHEMA workforce;

-- -------------------------------------------------------------------------
-- STEP 5: Create roles / users with the required password
-- -------------------------------------------------------------------------
CREATE ROLE hr_admin_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_app_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- STEP 6: Create table "departments"
-- -------------------------------------------------------------------------
CREATE TABLE workforce.departments (
    department_id        SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    location              VARCHAR(200),
    budget                NUMERIC(14,2) NOT NULL DEFAULT 0,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_departments_budget_positive CHECK (budget >= 0)
);

-- -------------------------------------------------------------------------
-- STEP 7: Create table "positions"
-- -------------------------------------------------------------------------
CREATE TABLE workforce.positions (
    position_id           SERIAL PRIMARY KEY,
    title                 VARCHAR(120) NOT NULL,
    department_id         INTEGER NOT NULL,
    min_salary            NUMERIC(12,2) NOT NULL,
    max_salary            NUMERIC(12,2) NOT NULL,
    description           TEXT,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_positions_department
        FOREIGN KEY (department_id)
        REFERENCES workforce.departments (department_id),
    CONSTRAINT chk_positions_salary_range CHECK (max_salary >= min_salary)
);

-- -------------------------------------------------------------------------
-- STEP 8: Create table "employees" (self-referencing manager_id)
-- -------------------------------------------------------------------------
CREATE TABLE workforce.employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name            VARCHAR(80) NOT NULL,
    last_name             VARCHAR(80) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id         INTEGER,
    position_id           INTEGER,
    manager_id            INTEGER,
    status                VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES workforce.departments (department_id),
    CONSTRAINT fk_employees_position
        FOREIGN KEY (position_id)
        REFERENCES workforce.positions (position_id),
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES workforce.employees (employee_id),
    CONSTRAINT chk_employees_status CHECK (status IN ('ACTIVE', 'INACTIVE', 'TERMINATED', 'ON_LEAVE'))
);

-- -------------------------------------------------------------------------
-- STEP 9: Create table "salaries"
-- -------------------------------------------------------------------------
CREATE TABLE workforce.salaries (
    salary_id             SERIAL PRIMARY KEY,
    employee_id           INTEGER NOT NULL,
    amount                NUMERIC(12,2) NOT NULL,
    currency              VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salaries_amount_positive CHECK (amount > 0)
);

-- -------------------------------------------------------------------------
-- STEP 10: Create table "employee_documents"
-- -------------------------------------------------------------------------
CREATE TABLE workforce.employee_documents (
    document_id           SERIAL PRIMARY KEY,
    employee_id           INTEGER NOT NULL,
    document_type         VARCHAR(60) NOT NULL,
    file_path             TEXT NOT NULL,
    uploaded_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_documents_type CHECK (document_type IN ('CONTRACT', 'ID_CARD', 'CERTIFICATE', 'OTHER'))
);

-- -------------------------------------------------------------------------
-- STEP 11: Create table "audit_log"
-- -------------------------------------------------------------------------
CREATE TABLE workforce.audit_log (
    log_id                SERIAL PRIMARY KEY,
    table_name            VARCHAR(100) NOT NULL,
    operation             VARCHAR(20) NOT NULL,
    changed_by            VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data              JSONB,
    new_data              JSONB,
    CONSTRAINT chk_audit_log_operation CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);

-- -------------------------------------------------------------------------
-- STEP 12: Add foreign keys via ALTER TABLE (auto commit, not on views)
-- -------------------------------------------------------------------------
ALTER TABLE workforce.salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id)
    REFERENCES workforce.employees (employee_id);

ALTER TABLE workforce.employee_documents
    ADD CONSTRAINT fk_employee_documents_employee
    FOREIGN KEY (employee_id)
    REFERENCES workforce.employees (employee_id);

-- -------------------------------------------------------------------------
-- STEP 13: Create supporting indexes (drop first if they already exist)
-- -------------------------------------------------------------------------
DROP INDEX IF EXISTS workforce.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON workforce.employees (department_id);

DROP INDEX IF EXISTS workforce.idx_employees_position_id;
CREATE INDEX idx_employees_position_id ON workforce.employees (position_id);

DROP INDEX IF EXISTS workforce.idx_salaries_employee_id;
CREATE INDEX idx_salaries_employee_id ON workforce.salaries (employee_id);

DROP INDEX IF EXISTS workforce.idx_employee_documents_employee_id;
CREATE INDEX idx_employee_documents_employee_id ON workforce.employee_documents (employee_id);

DROP INDEX IF EXISTS workforce.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON workforce.audit_log (table_name);

-- -------------------------------------------------------------------------
-- STEP 14: Grant schema-level access
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA workforce TO hr_admin_role;
GRANT USAGE ON SCHEMA workforce TO hr_readonly_role;
GRANT USAGE ON SCHEMA workforce TO hr_app_role;

-- -------------------------------------------------------------------------
-- STEP 15: Grant table-level privileges to hr_admin_role (full control)
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON workforce.departments TO hr_admin_role;
GRANT ALL PRIVILEGES ON workforce.positions TO hr_admin_role;
GRANT ALL PRIVILEGES ON workforce.employees TO hr_admin_role;
GRANT ALL PRIVILEGES ON workforce.salaries TO hr_admin_role;
GRANT ALL PRIVILEGES ON workforce.employee_documents TO hr_admin_role;
GRANT ALL PRIVILEGES ON workforce.audit_log TO hr_admin_role;

-- -------------------------------------------------------------------------
-- STEP 16: Grant read-only privileges to hr_readonly_role
-- -------------------------------------------------------------------------
GRANT SELECT ON workforce.departments TO hr_readonly_role;
GRANT SELECT ON workforce.positions TO hr_readonly_role;
GRANT SELECT ON workforce.employees TO hr_readonly_role;
GRANT SELECT ON workforce.salaries TO hr_readonly_role;
GRANT SELECT ON workforce.employee_documents TO hr_readonly_role;
GRANT SELECT ON workforce.audit_log TO hr_readonly_role;

-- -------------------------------------------------------------------------
-- STEP 17: Grant limited application privileges to hr_app_role
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON workforce.departments TO hr_app_role;
GRANT SELECT, INSERT, UPDATE ON workforce.positions TO hr_app_role;
GRANT SELECT, INSERT, UPDATE ON workforce.employees TO hr_app_role;
GRANT SELECT, INSERT, UPDATE ON workforce.salaries TO hr_app_role;
GRANT SELECT, INSERT, UPDATE ON workforce.employee_documents TO hr_app_role;

-- -------------------------------------------------------------------------
-- STEP 18: Explicitly restrict application role from audit log
-- -------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON workforce.audit_log FROM hr_app_role;

-- -------------------------------------------------------------------------
-- STEP 19: Grant sequence usage for identity columns
-- -------------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA workforce TO hr_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA workforce TO hr_app_role;

-- -------------------------------------------------------------------------
-- STEP 20: Revoke default public privileges for security hardening
-- -------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON workforce.departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON workforce.positions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON workforce.employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON workforce.salaries FROM PUBLIC;
REVOKE ALL PRIVILEGES ON workforce.employee_documents FROM PUBLIC;
REVOKE ALL PRIVILEGES ON workforce.audit_log FROM PUBLIC;