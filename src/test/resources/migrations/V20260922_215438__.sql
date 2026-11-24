-- ============================================================
-- COMPLEX MIGRATION: HR / PROJECT MANAGEMENT SCHEMA
-- Includes tables, roles/users, and permission management
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing tables (children first) if they exist
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Drop existing roles/users if they exist
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_readwrite_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readwrite_role;
DROP ROLE IF EXISTS hr_readonly_role;

-- ------------------------------------------------------------
-- STEP 3: Create Roles (group-level permission holders)
-- ------------------------------------------------------------
CREATE ROLE hr_admin_role;
CREATE ROLE hr_readwrite_role;
CREATE ROLE hr_readonly_role;

-- ------------------------------------------------------------
-- STEP 4: Create Login Users and assign them to roles
-- ------------------------------------------------------------
CREATE USER hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT hr_admin_role TO hr_admin_user;
GRANT hr_readwrite_role TO hr_readwrite_user;
GRANT hr_readonly_role TO hr_readonly_user;

-- ------------------------------------------------------------
-- STEP 5: Create Tables
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(14,2) DEFAULT 0.00 CHECK (budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    department_id INTEGER,
    manager_id INTEGER,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    date_of_birth DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    department_id INTEGER,
    total_budget NUMERIC(16,2) DEFAULT 0.00 CHECK (total_budget >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_on DATE NOT NULL DEFAULT CURRENT_DATE,
    removed_on DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    base_salary NUMERIC(14,2) NOT NULL CHECK (base_salary >= 0),
    bonus NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (bonus >= 0),
    currency VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_from DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary_period CHECK (effective_to IS NULL OR effective_to >= effective_from)
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    action_type VARCHAR(20) NOT NULL CHECK (action_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_description TEXT,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: Add Foreign Key Constraints (post table creation)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- STEP 7: Revoke default public privileges for safety
-- ------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON salaries FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 8: Grant Permissions to Roles
-- ------------------------------------------------------------

-- Admin role: full privileges on all tables
GRANT ALL PRIVILEGES ON departments TO hr_admin_role;
GRANT ALL PRIVILEGES ON employees TO hr_admin_role;
GRANT ALL PRIVILEGES ON projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON salaries TO hr_admin_role;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin_role;

-- Read-write role: select/insert/update, no delete on sensitive tables
GRANT SELECT, INSERT, UPDATE ON departments TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON salaries TO hr_readwrite_role;
GRANT SELECT, INSERT ON audit_log TO hr_readwrite_role;

-- Read-only role: select privileges only
GRANT SELECT ON departments TO hr_readonly_role;
GRANT SELECT ON employees TO hr_readonly_role;
GRANT SELECT ON projects TO hr_readonly_role;
GRANT SELECT ON employee_projects TO hr_readonly_role;
GRANT SELECT ON salaries TO hr_readonly_role;
GRANT SELECT ON audit_log TO hr_readonly_role;

-- ------------------------------------------------------------
-- STEP 9: Grant Sequence Usage for serial columns
-- ------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_readonly_role;