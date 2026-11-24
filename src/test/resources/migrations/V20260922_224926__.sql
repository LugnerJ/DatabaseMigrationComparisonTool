-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles/users, tables, indexes and grants permissions
-- Safe to re-run: drops existing objects before creating new ones
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing roles/users (idempotency)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_audit_role;

-- ------------------------------------------------------------
-- STEP 2: Create fresh roles/users with required password
-- ------------------------------------------------------------
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_audit_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: Drop existing tables in correct dependency order
-- (children first, then parents, no CASCADE keyword used)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 4: Create departments table
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_description TEXT,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Create projects table
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    project_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    department_id INTEGER NOT NULL,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE RESTRICT
);

-- ------------------------------------------------------------
-- STEP 6: Create employees table
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT
);

-- ------------------------------------------------------------
-- STEP 7: Create employee_projects mapping table (many-to-many)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
        ON DELETE RESTRICT,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- STEP 8: Create audit_log table for tracking changes
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    record_identifier VARCHAR(100)
);

-- ------------------------------------------------------------
-- STEP 9: Drop and recreate indexes for performance
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
DROP INDEX IF EXISTS idx_employees_manager_id;
DROP INDEX IF EXISTS idx_projects_department_id;
DROP INDEX IF EXISTS idx_employee_projects_employee_id;
DROP INDEX IF EXISTS idx_employee_projects_project_id;
DROP INDEX IF EXISTS idx_audit_log_table_name;
DROP INDEX IF EXISTS idx_employees_email;

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_employees_email ON employees (email);

-- ------------------------------------------------------------
-- STEP 10: Revoke any pre-existing broad privileges (safety reset)
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readwrite_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_audit_role;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_readwrite_role;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_readonly_role;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_audit_role;

-- ------------------------------------------------------------
-- STEP 11: Grant schema usage to all application roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_audit_role;

-- ------------------------------------------------------------
-- STEP 12: Grant full privileges to admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin_role;
GRANT ALL PRIVILEGES ON projects TO app_admin_role;
GRANT ALL PRIVILEGES ON employees TO app_admin_role;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON audit_log TO app_admin_role;

-- ------------------------------------------------------------
-- STEP 13: Grant read-write privileges to readwrite role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite_role;
GRANT SELECT, INSERT ON audit_log TO app_readwrite_role;

-- ------------------------------------------------------------
-- STEP 14: Grant read-only privileges to readonly role
-- ------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON projects TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON employee_projects TO app_readonly_role;
GRANT SELECT ON audit_log TO app_readonly_role;

-- ------------------------------------------------------------
-- STEP 15: Grant audit role access only to the audit_log table
-- ------------------------------------------------------------
GRANT SELECT, INSERT ON audit_log TO app_audit_role;

-- ------------------------------------------------------------
-- STEP 16: Grant sequence usage so INSERT works for serial columns
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_audit_role;

-- ------------------------------------------------------------
-- STEP 17: Alter table ownership can be skipped, use ALTER TABLE only
-- for column adjustments as autocommit-friendly statements
-- ------------------------------------------------------------
ALTER TABLE departments OWNER TO app_admin_role;
ALTER TABLE projects OWNER TO app_admin_role;
ALTER TABLE employees OWNER TO app_admin_role;
ALTER TABLE employee_projects OWNER TO app_admin_role;
ALTER TABLE audit_log OWNER TO app_admin_role;

-- ------------------------------------------------------------
-- STEP 18: Insert baseline seed data for departments
-- ------------------------------------------------------------
INSERT INTO departments (department_name, department_code, department_description, department_budget)
VALUES
    ('Engineering', 'ENG', 'Handles all software and hardware engineering tasks', 500000.00),
    ('Human Resources', 'HR', 'Manages recruitment, benefits and employee relations', 150000.00),
    ('Finance', 'FIN', 'Oversees budgeting, accounting and financial reporting', 300000.00),
    ('Marketing', 'MKT', 'Responsible for branding, campaigns and outreach', 200000.00);

-- ------------------------------------------------------------
-- STEP 19: Insert baseline seed data for projects
-- ------------------------------------------------------------
INSERT INTO projects (project_name, project_code, project_start_date, project_status, department_id, project_budget)
VALUES
    ('Core Platform Revamp', 'PRJ-001', CURRENT_DATE, 'IN_PROGRESS', 1, 120000.00),
    ('Talent Acquisition Drive', 'PRJ-002', CURRENT_DATE, 'PLANNED', 2, 45000.00),
    ('Annual Budget Review', 'PRJ-003', CURRENT_DATE, 'PLANNED', 3, 30000.00);

-- ------------------------------------------------------------
-- STEP 20: Insert baseline seed data for employees
-- ------------------------------------------------------------
INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, manager_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0101', CURRENT_DATE, 'Engineering Manager', 95000.00, 1, NULL),
    ('Bob', 'Smith', 'bob.smith@example.com', '555-0102', CURRENT_DATE, 'Software Engineer', 78000.00, 1, 1),
    ('Carol', 'Williams', 'carol.williams@example.com', '555-0103', CURRENT_DATE, 'HR Specialist', 62000.00, 2, NULL),
    ('David', 'Brown', 'david.brown@example.com', '555-0104', CURRENT_DATE, 'Financial Analyst', 71000.00, 3, NULL);

-- ------------------------------------------------------------
-- STEP 21: Insert baseline seed data for employee_projects
-- ------------------------------------------------------------
INSERT INTO employee_projects (employee_id, project_id, role_on_project, allocation_percentage)
VALUES
    (1, 1, 'LEAD', 60.00),
    (2, 1, 'CONTRIBUTOR', 100.00),
    (3, 2, 'LEAD', 80.00),
    (4, 3, 'LEAD', 50.00);