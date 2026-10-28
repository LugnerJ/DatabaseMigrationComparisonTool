-- ============================================================
-- COMPLEX MULTI-DATABASE / MULTI-TABLE MIGRATION SCRIPT
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Create a fresh dedicated database for this migration
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_platform;
CREATE DATABASE corporate_platform;

-- ------------------------------------------------------------
-- STEP 2: Recreate application roles/users with fixed password
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_writer_user;
CREATE ROLE app_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor_user;
CREATE ROLE app_auditor_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: Create a dedicated schema for organizational data
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_management;
CREATE SCHEMA hr_management;

-- ------------------------------------------------------------
-- STEP 4: Drop existing tables (children first) for idempotency
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr_management.employee_projects;
DROP TABLE IF EXISTS hr_management.audit_log;
DROP TABLE IF EXISTS hr_management.salaries;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.departments;
DROP TABLE IF EXISTS hr_management.company_roles;

-- ------------------------------------------------------------
-- STEP 5: Create base lookup table for company roles
-- ------------------------------------------------------------
CREATE TABLE hr_management.company_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    role_description TEXT,
    is_managerial BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: Create departments table
-- ------------------------------------------------------------
CREATE TABLE hr_management.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    location VARCHAR(200),
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 7: Create employees table with references
-- ------------------------------------------------------------
CREATE TABLE hr_management.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER NOT NULL,
    role_id INTEGER NOT NULL,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES hr_management.departments (department_id),
    CONSTRAINT fk_employees_role
        FOREIGN KEY (role_id)
        REFERENCES hr_management.company_roles (role_id)
);

-- ------------------------------------------------------------
-- STEP 8: Add self-referencing manager foreign key via ALTER TABLE
-- ------------------------------------------------------------
ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES hr_management.employees (employee_id);

-- ------------------------------------------------------------
-- STEP 9: Create salaries table
-- ------------------------------------------------------------
CREATE TABLE hr_management.salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    base_salary NUMERIC(12,2) NOT NULL,
    bonus_amount NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    currency_code VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_salaries_employee
        FOREIGN KEY (employee_id)
        REFERENCES hr_management.employees (employee_id)
);

-- ------------------------------------------------------------
-- STEP 10: Create projects table
-- ------------------------------------------------------------
CREATE TABLE hr_management.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER NOT NULL,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (department_id)
        REFERENCES hr_management.departments (department_id)
);

-- ------------------------------------------------------------
-- STEP 11: Create junction table employee_projects
-- ------------------------------------------------------------
CREATE TABLE hr_management.employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    assigned_role VARCHAR(150),
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_projects_employee
        FOREIGN KEY (employee_id)
        REFERENCES hr_management.employees (employee_id),
    CONSTRAINT fk_employee_projects_project
        FOREIGN KEY (project_id)
        REFERENCES hr_management.projects (project_id)
);

-- ------------------------------------------------------------
-- STEP 12: Create audit_log table
-- ------------------------------------------------------------
CREATE TABLE hr_management.audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_details TEXT,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 13: Insert baseline seed data
-- ------------------------------------------------------------
INSERT INTO hr_management.company_roles (role_name, role_description, is_managerial)
VALUES
    ('Chief Executive Officer', 'Top level executive role', TRUE),
    ('Department Manager', 'Manages a specific department', TRUE),
    ('Senior Engineer', 'Senior technical contributor', FALSE),
    ('Junior Engineer', 'Entry level technical contributor', FALSE),
    ('Human Resources Specialist', 'Handles HR operations', FALSE);

INSERT INTO hr_management.departments (department_name, department_budget, location)
VALUES
    ('Engineering', 500000.00, 'Building A'),
    ('Human Resources', 150000.00, 'Building B'),
    ('Sales', 300000.00, 'Building C'),
    ('Finance', 250000.00, 'Building D');

-- ------------------------------------------------------------
-- STEP 14: Revoke default public privileges for safety
-- ------------------------------------------------------------
REVOKE ALL ON SCHEMA hr_management FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA hr_management FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 15: Grant schema usage to application roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_management TO app_admin_user;
GRANT USAGE ON SCHEMA hr_management TO app_writer_user;
GRANT USAGE ON SCHEMA hr_management TO app_readonly_user;
GRANT USAGE ON SCHEMA hr_management TO app_auditor_user;

-- ------------------------------------------------------------
-- STEP 16: Grant full privileges to admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO app_admin_user;

-- ------------------------------------------------------------
-- STEP 17: Grant read/write privileges to writer role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE
    ON hr_management.company_roles,
       hr_management.departments,
       hr_management.employees,
       hr_management.salaries,
       hr_management.projects,
       hr_management.employee_projects
    TO app_writer_user;

-- ------------------------------------------------------------
-- STEP 18: Grant read-only privileges to readonly role
-- ------------------------------------------------------------
GRANT SELECT
    ON hr_management.company_roles,
       hr_management.departments,
       hr_management.employees,
       hr_management.salaries,
       hr_management.projects,
       hr_management.employee_projects
    TO app_readonly_user;

-- ------------------------------------------------------------
-- STEP 19: Grant audit access exclusively to auditor role
-- ------------------------------------------------------------
GRANT SELECT, INSERT ON hr_management.audit_log TO app_auditor_user;
GRANT SELECT ON hr_management.employees TO app_auditor_user;
GRANT SELECT ON hr_management.salaries TO app_auditor_user;

-- ------------------------------------------------------------
-- STEP 20: Grant sequence usage for insert operations
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO app_writer_user;
GRANT USAGE, SELECT ON hr_management.audit_log_audit_id_seq TO app_auditor_user;