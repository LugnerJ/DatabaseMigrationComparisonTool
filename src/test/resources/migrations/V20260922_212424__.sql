-- =========================================================================
-- COMPLEX MIGRATION SCRIPT: HR / PROJECT MANAGEMENT SCHEMA
-- Creates tables, roles, indexes and permission grants.
-- Safe for re-execution: drops existing objects before recreating them.
-- =========================================================================

-- -------------------------------------------------------------------------
-- STEP 1: Drop dependent tables first (respecting foreign key dependencies)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS public.employee_projects;
DROP TABLE IF EXISTS public.audit_log;
DROP TABLE IF EXISTS public.employees;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.departments;

-- -------------------------------------------------------------------------
-- STEP 2: Drop existing roles (users) before recreating them
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

-- -------------------------------------------------------------------------
-- STEP 3: Recreate roles with defined privileges and secure password
-- -------------------------------------------------------------------------
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE VALID UNTIL 'infinity';
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- -------------------------------------------------------------------------
-- STEP 4: Create the departments table
-- -------------------------------------------------------------------------
CREATE TABLE public.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL UNIQUE,
    location VARCHAR(200),
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 5: Create the employees table with self-referencing manager relation
-- -------------------------------------------------------------------------
CREATE TABLE public.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id INTEGER REFERENCES public.departments (department_id),
    manager_id INTEGER REFERENCES public.employees (employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------------
-- STEP 6: Create the projects table
-- -------------------------------------------------------------------------
CREATE TABLE public.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','ACTIVE','ON_HOLD','COMPLETED','CANCELLED')),
    department_id INTEGER REFERENCES public.departments (department_id),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- -------------------------------------------------------------------------
-- STEP 7: Create the employee_projects junction table
-- -------------------------------------------------------------------------
CREATE TABLE public.employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES public.employees (employee_id),
    project_id INTEGER NOT NULL REFERENCES public.projects (project_id),
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- -------------------------------------------------------------------------
-- STEP 8: Create the audit_log table for tracking changes
-- -------------------------------------------------------------------------
CREATE TABLE public.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    record_id INTEGER,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- -------------------------------------------------------------------------
-- STEP 9: Drop and recreate helpful indexes for query performance
-- -------------------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department;
DROP INDEX IF EXISTS idx_employees_manager;
DROP INDEX IF EXISTS idx_projects_department;
DROP INDEX IF EXISTS idx_employee_projects_employee;
DROP INDEX IF EXISTS idx_employee_projects_project;
DROP INDEX IF EXISTS idx_audit_log_table_name;

CREATE INDEX idx_employees_department ON public.employees (department_id);
CREATE INDEX idx_employees_manager ON public.employees (manager_id);
CREATE INDEX idx_projects_department ON public.projects (department_id);
CREATE INDEX idx_employee_projects_employee ON public.employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project ON public.employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON public.audit_log (table_name);

-- -------------------------------------------------------------------------
-- STEP 10: Grant schema level usage to all application roles
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

-- -------------------------------------------------------------------------
-- STEP 11: Grant full privileges to the administrative role
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON public.departments TO app_admin;
GRANT ALL PRIVILEGES ON public.employees TO app_admin;
GRANT ALL PRIVILEGES ON public.projects TO app_admin;
GRANT ALL PRIVILEGES ON public.employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON public.audit_log TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

-- -------------------------------------------------------------------------
-- STEP 12: Grant read/write privileges to the writer role
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON public.departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.employee_projects TO app_writer;
GRANT SELECT, INSERT ON public.audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

-- -------------------------------------------------------------------------
-- STEP 13: Grant read only privileges to the readonly role
-- -------------------------------------------------------------------------
GRANT SELECT ON public.departments TO app_readonly;
GRANT SELECT ON public.employees TO app_readonly;
GRANT SELECT ON public.projects TO app_readonly;
GRANT SELECT ON public.employee_projects TO app_readonly;
GRANT SELECT ON public.audit_log TO app_readonly;

-- -------------------------------------------------------------------------
-- STEP 14: Explicitly revoke dangerous privileges from lower roles
-- -------------------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON public.departments FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON public.employees FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON public.projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON public.employee_projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON public.audit_log FROM app_readonly;
REVOKE DELETE, UPDATE ON public.audit_log FROM app_writer;