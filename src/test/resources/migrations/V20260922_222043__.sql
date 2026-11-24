-- =====================================================================
-- MIGRATION: Corporate HR Management System
-- Description: Creates schema, tables, roles/users, and permissions
-- Target: PostgreSQL 16
-- =====================================================================

-- ---------------------------------------------------------------------
-- STEP 1: Clean up existing roles (idempotent re-run support)
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS readonly_analyst;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS hr_group_role;

-- ---------------------------------------------------------------------
-- STEP 2: Clean up existing tables (children before parents)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS corporate_hr.employee_projects;
DROP TABLE IF EXISTS corporate_hr.audit_log;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.departments;

-- ---------------------------------------------------------------------
-- STEP 3: Clean up existing schema
-- ---------------------------------------------------------------------
DROP SCHEMA IF EXISTS corporate_hr;

-- ---------------------------------------------------------------------
-- STEP 4: Create fresh schema
-- ---------------------------------------------------------------------
CREATE SCHEMA corporate_hr;

-- ---------------------------------------------------------------------
-- STEP 5: Create table - departments
-- ---------------------------------------------------------------------
CREATE TABLE corporate_hr.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    location             VARCHAR(150),
    cost_center_code     VARCHAR(30),
    created_at            TIMESTAMP DEFAULT now(),
    updated_at            TIMESTAMP DEFAULT now()
);

-- ---------------------------------------------------------------------
-- STEP 6: Create table - employees
-- ---------------------------------------------------------------------
CREATE TABLE corporate_hr.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(50) NOT NULL,
    last_name             VARCHAR(50) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    phone_number          VARCHAR(30),
    hire_date             DATE NOT NULL,
    salary                NUMERIC(12,2) NOT NULL,
    job_title             VARCHAR(100),
    department_id         INTEGER,
    manager_id            INTEGER,
    is_active             BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP DEFAULT now(),
    updated_at            TIMESTAMP DEFAULT now()
);

-- ---------------------------------------------------------------------
-- STEP 7: Create table - projects
-- ---------------------------------------------------------------------
CREATE TABLE corporate_hr.projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(150) NOT NULL,
    description            TEXT,
    start_date             DATE NOT NULL,
    end_date               DATE,
    budget                 NUMERIC(14,2),
    status                  VARCHAR(30) DEFAULT 'PLANNED',
    department_id          INTEGER,
    created_at             TIMESTAMP DEFAULT now(),
    updated_at             TIMESTAMP DEFAULT now()
);

-- ---------------------------------------------------------------------
-- STEP 8: Create table - employee_projects (many-to-many)
-- ---------------------------------------------------------------------
CREATE TABLE corporate_hr.employee_projects (
    employee_id            INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_in_project         VARCHAR(100),
    hours_allocated         NUMERIC(6,2) DEFAULT 0,
    assigned_at             TIMESTAMP DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

-- ---------------------------------------------------------------------
-- STEP 9: Create table - audit_log
-- ---------------------------------------------------------------------
CREATE TABLE corporate_hr.audit_log (
    audit_id                BIGSERIAL PRIMARY KEY,
    table_name               VARCHAR(100) NOT NULL,
    operation                VARCHAR(20) NOT NULL,
    changed_by                VARCHAR(100),
    changed_at                TIMESTAMP DEFAULT now(),
    old_data                  TEXT,
    new_data                  TEXT
);

-- ---------------------------------------------------------------------
-- STEP 10: Add foreign key constraints (AUTO COMMIT, non-view relations)
-- ---------------------------------------------------------------------
ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id)
    REFERENCES corporate_hr.projects (project_id);

-- ---------------------------------------------------------------------
-- STEP 11: Create group role (no login) for shared permission bundling
-- ---------------------------------------------------------------------
CREATE ROLE hr_group_role NOLOGIN;

-- ---------------------------------------------------------------------
-- STEP 12: Create login roles / users with mandated password
-- ---------------------------------------------------------------------
CREATE ROLE hr_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB;

CREATE ROLE project_manager
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE readonly_analyst
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_service
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- STEP 13: Assign login roles into the group role
-- ---------------------------------------------------------------------
GRANT hr_group_role TO hr_admin;
GRANT hr_group_role TO project_manager;

-- ---------------------------------------------------------------------
-- STEP 14: Schema level privileges
-- ---------------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate_hr TO hr_admin;
GRANT USAGE ON SCHEMA corporate_hr TO project_manager;
GRANT USAGE ON SCHEMA corporate_hr TO readonly_analyst;
GRANT USAGE ON SCHEMA corporate_hr TO app_service;

-- ---------------------------------------------------------------------
-- STEP 15: hr_admin - full privileges on all tables
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.employee_projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.audit_log TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin;

-- ---------------------------------------------------------------------
-- STEP 16: project_manager - manage projects and assignments
-- ---------------------------------------------------------------------
GRANT SELECT ON corporate_hr.departments TO project_manager;
GRANT SELECT ON corporate_hr.employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate_hr.employee_projects TO project_manager;
GRANT SELECT, INSERT ON corporate_hr.audit_log TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO project_manager;

-- ---------------------------------------------------------------------
-- STEP 17: readonly_analyst - read only access
-- ---------------------------------------------------------------------
GRANT SELECT ON corporate_hr.departments TO readonly_analyst;
GRANT SELECT ON corporate_hr.employees TO readonly_analyst;
GRANT SELECT ON corporate_hr.projects TO readonly_analyst;
GRANT SELECT ON corporate_hr.employee_projects TO readonly_analyst;
GRANT SELECT ON corporate_hr.audit_log TO readonly_analyst;

-- ---------------------------------------------------------------------
-- STEP 18: app_service - service account limited write access
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO app_service;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO app_service;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employee_projects TO app_service;
GRANT SELECT, INSERT ON corporate_hr.audit_log TO app_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO app_service;

-- ---------------------------------------------------------------------
-- STEP 19: Explicitly revoke dangerous privileges from lower roles
-- ---------------------------------------------------------------------
REVOKE DELETE ON corporate_hr.employees FROM app_service;
REVOKE DELETE ON corporate_hr.projects FROM app_service;
REVOKE INSERT, UPDATE, DELETE ON corporate_hr.departments FROM readonly_analyst;
REVOKE INSERT, UPDATE, DELETE ON corporate_hr.employees FROM readonly_analyst;
REVOKE INSERT, UPDATE, DELETE ON corporate_hr.projects FROM readonly_analyst;
REVOKE INSERT, UPDATE, DELETE ON corporate_hr.employee_projects FROM readonly_analyst;
REVOKE INSERT, UPDATE, DELETE ON corporate_hr.audit_log FROM readonly_analyst;

-- ---------------------------------------------------------------------
-- STEP 20: Restrict default public privileges on the schema
-- ---------------------------------------------------------------------
REVOKE ALL ON SCHEMA corporate_hr FROM PUBLIC;
REVOKE ALL ON corporate_hr.departments FROM PUBLIC;
REVOKE ALL ON corporate_hr.employees FROM PUBLIC;
REVOKE ALL ON corporate_hr.projects FROM PUBLIC;
REVOKE ALL ON corporate_hr.employee_projects FROM PUBLIC;
REVOKE ALL ON corporate_hr.audit_log FROM PUBLIC;