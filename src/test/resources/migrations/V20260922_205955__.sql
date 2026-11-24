-- =========================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema objects, tables, relationships, roles/users and grants
-- Designed to be idempotent - drops existing entities before creating them
-- =========================================================================

-- -------------------------------------------------------------------------
-- 1. DROP EXISTING TABLES (IF THEY EXIST) TO ENSURE IDEMPOTENCY
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS company_settings CASCADE;

-- -------------------------------------------------------------------------
-- 2. CREATE CORE TABLES
-- -------------------------------------------------------------------------
CREATE TABLE departments (
    department_id           BIGINT PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL,
    department_code         VARCHAR(20) NOT NULL,
    location_city           VARCHAR(100),
    location_country        VARCHAR(100),
    is_active               BOOLEAN DEFAULT TRUE,
    created_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id             BIGINT PRIMARY KEY,
    first_name              VARCHAR(100) NOT NULL,
    last_name               VARCHAR(100) NOT NULL,
    email_address           VARCHAR(255) NOT NULL,
    phone_number             VARCHAR(30),
    hire_date               DATE NOT NULL,
    job_title               VARCHAR(150),
    salary_amount           NUMERIC(12,2) DEFAULT 0.00,
    department_id           BIGINT,
    manager_employee_id     BIGINT,
    is_active               BOOLEAN DEFAULT TRUE,
    created_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id              BIGINT PRIMARY KEY,
    project_name            VARCHAR(200) NOT NULL,
    project_description     TEXT,
    project_budget          NUMERIC(14,2) DEFAULT 0.00,
    start_date              DATE,
    end_date                DATE,
    project_status          VARCHAR(50) DEFAULT 'PLANNED',
    lead_employee_id        BIGINT,
    created_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id     BIGINT PRIMARY KEY,
    employee_id              BIGINT NOT NULL,
    project_id                BIGINT NOT NULL,
    role_on_project           VARCHAR(100),
    allocation_percentage     NUMERIC(5,2) DEFAULT 100.00,
    assigned_at                TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id                 BIGINT PRIMARY KEY,
    table_name                VARCHAR(100) NOT NULL,
    operation_type            VARCHAR(20) NOT NULL,
    changed_by                VARCHAR(150),
    change_description        TEXT,
    changed_at                TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_settings (
    setting_id                BIGINT PRIMARY KEY,
    setting_key                VARCHAR(150) NOT NULL,
    setting_value              VARCHAR(500),
    setting_description         TEXT,
    created_at                  TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- 3. ADD FOREIGN KEY CONSTRAINTS VIA ALTER TABLE (AUTOCOMMIT, NOT ON VIEWS)
-- -------------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_lead_employee
    FOREIGN KEY (lead_employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT uq_employee_project_pair
    UNIQUE (employee_id, project_id);

ALTER TABLE employees
    ADD CONSTRAINT uq_employee_email
    UNIQUE (email_address);

ALTER TABLE departments
    ADD CONSTRAINT uq_department_code
    UNIQUE (department_code);

-- -------------------------------------------------------------------------
-- 4. DROP EXISTING ROLES / USERS TO ENSURE IDEMPOTENCY
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS project_manager_user;
DROP ROLE IF EXISTS reporting_readonly_user;
DROP ROLE IF EXISTS audit_service_user;

-- -------------------------------------------------------------------------
-- 5. CREATE ROLES / USERS WITH REQUIRED PASSWORD
-- -------------------------------------------------------------------------
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE audit_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- 6. GRANT / REVOKE PERMISSIONS
-- -------------------------------------------------------------------------

-- HR Admin: full control over employee and department data
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_settings TO hr_admin_user;
GRANT USAGE ON SCHEMA public TO hr_admin_user;

-- Project Manager: manage projects and employee-project assignments
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;
GRANT USAGE ON SCHEMA public TO project_manager_user;

-- Reporting Read-Only: read access to everything for reporting purposes
GRANT SELECT ON departments TO reporting_readonly_user;
GRANT SELECT ON employees TO reporting_readonly_user;
GRANT SELECT ON projects TO reporting_readonly_user;
GRANT SELECT ON employee_projects TO reporting_readonly_user;
GRANT SELECT ON audit_log TO reporting_readonly_user;
GRANT SELECT ON company_settings TO reporting_readonly_user;
GRANT USAGE ON SCHEMA public TO reporting_readonly_user;

-- Audit Service: insert-only into audit_log, read access to core tables
GRANT SELECT, INSERT ON audit_log TO audit_service_user;
GRANT SELECT ON employees TO audit_service_user;
GRANT SELECT ON departments TO audit_service_user;
GRANT SELECT ON projects TO audit_service_user;
GRANT SELECT ON employee_projects TO audit_service_user;
GRANT USAGE ON SCHEMA public TO audit_service_user;

-- Explicitly revoke dangerous permissions from read-only and audit roles
REVOKE INSERT, UPDATE, DELETE ON departments FROM reporting_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON employees FROM reporting_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON projects FROM reporting_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON employee_projects FROM reporting_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM reporting_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON company_settings FROM reporting_readonly_user;

REVOKE UPDATE, DELETE ON audit_log FROM audit_service_user;
REVOKE INSERT, UPDATE, DELETE ON employees FROM audit_service_user;
REVOKE INSERT, UPDATE, DELETE ON departments FROM audit_service_user;
REVOKE INSERT, UPDATE, DELETE ON projects FROM audit_service_user;
REVOKE INSERT, UPDATE, DELETE ON employee_projects FROM audit_service_user;

-- -------------------------------------------------------------------------
-- 7. SEED SOME INITIAL REFERENCE DATA
-- -------------------------------------------------------------------------
INSERT INTO departments (department_id, department_name, department_code, location_city, location_country, is_active)
VALUES
    (1, 'Human Resources', 'HR001', 'Berlin', 'Germany', TRUE),
    (2, 'Engineering', 'ENG001', 'Amsterdam', 'Netherlands', TRUE),
    (3, 'Finance', 'FIN001', 'Vienna', 'Austria', TRUE),
    (4, 'Marketing', 'MKT001', 'Zurich', 'Switzerland', TRUE);

INSERT INTO company_settings (setting_id, setting_key, setting_value, setting_description)
VALUES
    (1, 'default_currency', 'EUR', 'Default currency used for financial reporting'),
    (2, 'fiscal_year_start', '01-01', 'Start date of the fiscal year in MM-DD format'),
    (3, 'max_project_budget', '1000000.00', 'Maximum allowed budget for a single project');