-- =====================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema, tables, roles/users, and configures permissions
-- Compatible with PostgreSQL 16
-- =====================================================================

-- ---------------------------------------------------------------------
-- STEP 1: Clean up existing schema (drop if exists) and recreate it
-- ---------------------------------------------------------------------
DROP SCHEMA IF EXISTS company_schema CASCADE;

CREATE SCHEMA company_schema;

-- ---------------------------------------------------------------------
-- STEP 2: Drop existing roles/users if they already exist
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_audit_user;

-- ---------------------------------------------------------------------
-- STEP 3: Create roles/users with secure password
-- ---------------------------------------------------------------------
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE app_audit_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ---------------------------------------------------------------------
-- STEP 4: Drop existing tables if they already exist (in dependency order)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS company_schema.audit_log CASCADE;
DROP TABLE IF EXISTS company_schema.employee_projects CASCADE;
DROP TABLE IF EXISTS company_schema.projects CASCADE;
DROP TABLE IF EXISTS company_schema.employees CASCADE;
DROP TABLE IF EXISTS company_schema.departments CASCADE;

-- ---------------------------------------------------------------------
-- STEP 5: Create table "departments"
-- ---------------------------------------------------------------------
CREATE TABLE company_schema.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_description TEXT,
    department_budget NUMERIC(14,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ---------------------------------------------------------------------
-- STEP 6: Create table "employees"
-- ---------------------------------------------------------------------
CREATE TABLE company_schema.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id BIGINT,
    manager_id BIGINT,
    job_title VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ---------------------------------------------------------------------
-- STEP 7: Create table "projects"
-- ---------------------------------------------------------------------
CREATE TABLE company_schema.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    project_description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_budget NUMERIC(14,2) DEFAULT 0.00,
    department_id BIGINT,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ---------------------------------------------------------------------
-- STEP 8: Create junction table "employee_projects"
-- ---------------------------------------------------------------------
CREATE TABLE company_schema.employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    role_on_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    unassigned_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ---------------------------------------------------------------------
-- STEP 9: Create table "audit_log"
-- ---------------------------------------------------------------------
CREATE TABLE company_schema.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data TEXT,
    new_data TEXT
);

-- ---------------------------------------------------------------------
-- STEP 10: Add foreign key constraints via ALTER TABLE (autocommit, non-view)
-- ---------------------------------------------------------------------
ALTER TABLE company_schema.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES company_schema.departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE company_schema.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES company_schema.employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE company_schema.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES company_schema.departments (department_id)
    ON DELETE CASCADE;

ALTER TABLE company_schema.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id)
    REFERENCES company_schema.employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE company_schema.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id)
    REFERENCES company_schema.projects (project_id)
    ON DELETE CASCADE;

-- ---------------------------------------------------------------------
-- STEP 11: Grant schema usage to all application roles
-- ---------------------------------------------------------------------
GRANT USAGE ON SCHEMA company_schema TO app_admin_user;
GRANT USAGE ON SCHEMA company_schema TO app_readwrite_user;
GRANT USAGE ON SCHEMA company_schema TO app_readonly_user;
GRANT USAGE ON SCHEMA company_schema TO app_audit_user;

-- ---------------------------------------------------------------------
-- STEP 12: Grant full privileges to admin user on all tables
-- ---------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA company_schema TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA company_schema TO app_admin_user;

-- ---------------------------------------------------------------------
-- STEP 13: Grant read/write privileges to readwrite user
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.employees TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.projects TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_schema.employee_projects TO app_readwrite_user;
GRANT SELECT ON company_schema.audit_log TO app_readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA company_schema TO app_readwrite_user;

-- ---------------------------------------------------------------------
-- STEP 14: Grant read-only privileges to readonly user
-- ---------------------------------------------------------------------
GRANT SELECT ON company_schema.departments TO app_readonly_user;
GRANT SELECT ON company_schema.employees TO app_readonly_user;
GRANT SELECT ON company_schema.projects TO app_readonly_user;
GRANT SELECT ON company_schema.employee_projects TO app_readonly_user;
GRANT SELECT ON company_schema.audit_log TO app_readonly_user;

-- ---------------------------------------------------------------------
-- STEP 15: Grant audit user access only to the audit_log table
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT ON company_schema.audit_log TO app_audit_user;

-- ---------------------------------------------------------------------
-- STEP 16: Revoke public access to ensure least-privilege principle
-- ---------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA company_schema FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA company_schema FROM PUBLIC;

-- ---------------------------------------------------------------------
-- STEP 17: Insert seed data into departments for testing purposes
-- ---------------------------------------------------------------------
INSERT INTO company_schema.departments (department_name, department_code, department_description, department_budget)
VALUES
    ('Engineering', 'ENG', 'Handles all software engineering tasks', 500000.00),
    ('Human Resources', 'HR', 'Manages employee relations and hiring', 150000.00),
    ('Sales', 'SALES', 'Responsible for revenue generation', 300000.00),
    ('Finance', 'FIN', 'Manages company finances and budgeting', 250000.00);

-- ---------------------------------------------------------------------
-- STEP 18: Insert seed data into employees for testing purposes
-- ---------------------------------------------------------------------
INSERT INTO company_schema.employees (first_name, last_name, email, phone_number, salary, department_id, job_title)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0101', 95000.00, 1, 'Senior Software Engineer'),
    ('Bob', 'Smith', 'bob.smith@example.com', '555-0102', 72000.00, 2, 'HR Specialist'),
    ('Carol', 'Williams', 'carol.williams@example.com', '555-0103', 88000.00, 3, 'Sales Manager'),
    ('David', 'Brown', 'david.brown@example.com', '555-0104', 91000.00, 4, 'Financial Analyst');

-- ---------------------------------------------------------------------
-- STEP 19: Insert seed data into projects for testing purposes
-- ---------------------------------------------------------------------
INSERT INTO company_schema.projects (project_name, project_code, project_description, department_id, status)
VALUES
    ('Platform Revamp', 'PROJ-001', 'Complete overhaul of the core platform', 1, 'IN_PROGRESS'),
    ('Recruitment Drive', 'PROJ-002', 'Annual recruitment initiative', 2, 'PLANNED'),
    ('Market Expansion', 'PROJ-003', 'Expanding into new markets', 3, 'IN_PROGRESS');

-- ---------------------------------------------------------------------
-- STEP 20: Insert seed data into employee_projects for testing purposes
-- ---------------------------------------------------------------------
INSERT INTO company_schema.employee_projects (employee_id, project_id, role_on_project, allocation_percentage)
VALUES
    (1, 1, 'Lead Developer', 80.00),
    (2, 2, 'Recruitment Coordinator', 100.00),
    (3, 3, 'Project Sponsor', 50.00);