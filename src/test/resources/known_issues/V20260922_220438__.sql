-- =========================================================================
-- MIGRATION: Corporate HR Management System - Schema, Tables, Roles, Grants
-- =========================================================================

-- -------------------------------------------------------------------------
-- STEP 1: Clean up existing roles/users (drop if exists, then recreate)
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_app_role;

DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_app_user;

CREATE ROLE hr_admin_role NOLOGIN;
CREATE ROLE hr_readonly_role NOLOGIN;
CREATE ROLE hr_app_role NOLOGIN;

CREATE ROLE hr_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT hr_admin_role TO hr_admin_user;
GRANT hr_readonly_role TO hr_readonly_user;
GRANT hr_app_role TO hr_app_user;

-- -------------------------------------------------------------------------
-- STEP 2: Clean up and recreate schema
-- -------------------------------------------------------------------------
DROP SCHEMA IF EXISTS corporate_hr;
CREATE SCHEMA corporate_hr;

GRANT USAGE ON SCHEMA corporate_hr TO hr_admin_role;
GRANT USAGE ON SCHEMA corporate_hr TO hr_readonly_role;
GRANT USAGE ON SCHEMA corporate_hr TO hr_app_role;

-- -------------------------------------------------------------------------
-- STEP 3: Drop existing tables (in dependency order, child tables first)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS corporate_hr.audit_log;
DROP TABLE IF EXISTS corporate_hr.tasks;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.departments;

-- -------------------------------------------------------------------------
-- STEP 4: Create departments table
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    annual_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    location VARCHAR(200),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 5: Create employees table with self-referencing manager FK
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id INTEGER NOT NULL,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES corporate_hr.departments (department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES corporate_hr.employees (employee_id)
        ON DELETE RESTRICT
);

-- -------------------------------------------------------------------------
-- STEP 6: Create projects table
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER NOT NULL,
    project_lead_id INTEGER,
    start_date DATE NOT NULL,
    end_date DATE,
    total_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (department_id)
        REFERENCES corporate_hr.departments (department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_projects_lead
        FOREIGN KEY (project_lead_id)
        REFERENCES corporate_hr.employees (employee_id)
        ON DELETE RESTRICT
);

-- -------------------------------------------------------------------------
-- STEP 7: Create tasks table
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_employee_id INTEGER,
    task_name VARCHAR(200) NOT NULL,
    task_description TEXT,
    priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    task_status VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    due_date DATE,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tasks_project
        FOREIGN KEY (project_id)
        REFERENCES corporate_hr.projects (project_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_tasks_employee
        FOREIGN KEY (assigned_employee_id)
        REFERENCES corporate_hr.employees (employee_id)
        ON DELETE RESTRICT
);

-- -------------------------------------------------------------------------
-- STEP 8: Create audit_log table
-- -------------------------------------------------------------------------
CREATE TABLE corporate_hr.audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    action_performed VARCHAR(50) NOT NULL,
    changed_by VARCHAR(150) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 9: Create indexes to support common query patterns
-- -------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON corporate_hr.employees (department_id);
CREATE INDEX idx_employees_manager_id ON corporate_hr.employees (manager_id);
CREATE INDEX idx_projects_department_id ON corporate_hr.projects (department_id);
CREATE INDEX idx_projects_lead_id ON corporate_hr.projects (project_lead_id);
CREATE INDEX idx_tasks_project_id ON corporate_hr.tasks (project_id);
CREATE INDEX idx_tasks_assigned_employee_id ON corporate_hr.tasks (assigned_employee_id);
CREATE INDEX idx_audit_log_table_name ON corporate_hr.audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON corporate_hr.audit_log (changed_at);

-- -------------------------------------------------------------------------
-- STEP 10: Grant table-level permissions to roles
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin_role;

GRANT SELECT ON corporate_hr.departments TO hr_readonly_role;
GRANT SELECT ON corporate_hr.employees TO hr_readonly_role;
GRANT SELECT ON corporate_hr.projects TO hr_readonly_role;
GRANT SELECT ON corporate_hr.tasks TO hr_readonly_role;
GRANT SELECT ON corporate_hr.audit_log TO hr_readonly_role;

GRANT SELECT, INSERT, UPDATE ON corporate_hr.departments TO hr_app_role;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO hr_app_role;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO hr_app_role;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.tasks TO hr_app_role;
GRANT SELECT, INSERT ON corporate_hr.audit_log TO hr_app_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_app_role;

-- -------------------------------------------------------------------------
-- STEP 11: Revoke default public access for security hardening
-- -------------------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA corporate_hr FROM PUBLIC;
REVOKE ALL ON SCHEMA corporate_hr FROM PUBLIC;

-- -------------------------------------------------------------------------
-- STEP 12: Insert baseline seed data for departments
-- -------------------------------------------------------------------------
INSERT INTO corporate_hr.departments (department_name, department_code, annual_budget, location)
VALUES
    ('Human Resources', 'HR001', 250000.00, 'Building A - Floor 2'),
    ('Engineering', 'ENG001', 1500000.00, 'Building B - Floor 3'),
    ('Finance', 'FIN001', 400000.00, 'Building A - Floor 1'),
    ('Marketing', 'MKT001', 350000.00, 'Building C - Floor 1'),
    ('Sales', 'SLS001', 600000.00, 'Building C - Floor 2');

-- -------------------------------------------------------------------------
-- STEP 13: Insert baseline seed data for employees
-- -------------------------------------------------------------------------
INSERT INTO corporate_hr.employees
    (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id, manager_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corporate.example.com', '555-0101', '2018-03-14', 'HR Director', 95000.00, 1, NULL),
    ('Bob', 'Smith', 'bob.smith@corporate.example.com', '555-0102', '2019-06-01', 'Engineering Manager', 120000.00, 2, NULL),
    ('Carol', 'Williams', 'carol.williams@corporate.example.com', '555-0103', '2020-01-15', 'Software Engineer', 95000.00, 2, 2),
    ('David', 'Brown', 'david.brown@corporate.example.com', '555-0104', '2017-09-23', 'Finance Manager', 110000.00, 3, NULL),
    ('Eve', 'Davis', 'eve.davis@corporate.example.com', '555-0105', '2021-11-05', 'Marketing Specialist', 75000.00, 4, NULL);

-- -------------------------------------------------------------------------
-- STEP 14: Final ownership assignment (AUTOCOMMIT ALTER TABLE only)
-- -------------------------------------------------------------------------
ALTER TABLE corporate_hr.departments OWNER TO hr_admin_user;
ALTER TABLE corporate_hr.employees OWNER TO hr_admin_user;
ALTER TABLE corporate_hr.projects OWNER TO hr_admin_user;
ALTER TABLE corporate_hr.tasks OWNER TO hr_admin_user;
ALTER TABLE corporate_hr.audit_log OWNER TO hr_admin_user;