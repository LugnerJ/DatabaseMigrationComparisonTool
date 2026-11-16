-- ============================================================================
-- MIGRATION: HR Management System - Schema, Tables, Roles, and Permissions
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING TABLES (in dependency-safe order)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS hr_management.audit_log;
DROP TABLE IF EXISTS hr_management.salary_history;
DROP TABLE IF EXISTS hr_management.employee_projects;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.departments;

-- ----------------------------------------------------------------------------
-- SECTION 2: CLEAN UP AND RECREATE SCHEMA
-- ----------------------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_management;
CREATE SCHEMA hr_management;

-- ----------------------------------------------------------------------------
-- SECTION 3: TABLE DEFINITIONS
-- ----------------------------------------------------------------------------

CREATE TABLE hr_management.departments (
    department_id      BIGSERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL UNIQUE,
    department_code    CHAR(6) NOT NULL UNIQUE,
    location            VARCHAR(255),
    established_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget       NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.employees (
    employee_id          BIGSERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(20),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title             VARCHAR(120) NOT NULL,
    department_id        BIGINT REFERENCES hr_management.departments(department_id) ON DELETE RESTRICT,
    manager_id            BIGINT REFERENCES hr_management.employees(employee_id) ON DELETE RESTRICT,
    base_salary           NUMERIC(12,2) NOT NULL CHECK (base_salary >= 0),
    employment_status    VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.projects (
    project_id            BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_code          VARCHAR(20) NOT NULL UNIQUE,
    department_id         BIGINT REFERENCES hr_management.departments(department_id) ON DELETE CASCADE,
    start_date             DATE NOT NULL,
    end_date               DATE,
    project_budget         NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    project_status         VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at              TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE hr_management.employee_projects (
    employee_project_id     BIGSERIAL PRIMARY KEY,
    employee_id               BIGINT NOT NULL REFERENCES hr_management.employees(employee_id) ON DELETE CASCADE,
    project_id                 BIGINT NOT NULL REFERENCES hr_management.projects(project_id) ON DELETE CASCADE,
    role_on_project            VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage     NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_on                 DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE hr_management.salary_history (
    salary_history_id       BIGSERIAL PRIMARY KEY,
    employee_id               BIGINT NOT NULL REFERENCES hr_management.employees(employee_id) ON DELETE CASCADE,
    previous_salary            NUMERIC(12,2) NOT NULL,
    new_salary                  NUMERIC(12,2) NOT NULL,
    change_reason               VARCHAR(255),
    changed_by                  VARCHAR(100),
    changed_at                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.audit_log (
    audit_log_id              BIGSERIAL PRIMARY KEY,
    table_name                  VARCHAR(100) NOT NULL,
    operation_type              VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    record_id                    BIGINT,
    changed_data                 TEXT,
    performed_by                 VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at                  TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- SECTION 4: INDEXES FOR PERFORMANCE OPTIMIZATION
-- ----------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON hr_management.employees (department_id);
CREATE INDEX idx_employees_manager_id ON hr_management.employees (manager_id);
CREATE INDEX idx_employees_email ON hr_management.employees (email);
CREATE INDEX idx_projects_department_id ON hr_management.projects (department_id);
CREATE INDEX idx_projects_status ON hr_management.projects (project_status);
CREATE INDEX idx_employee_projects_employee_id ON hr_management.employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON hr_management.employee_projects (project_id);
CREATE INDEX idx_salary_history_employee_id ON hr_management.salary_history (employee_id);
CREATE INDEX idx_audit_log_table_name ON hr_management.audit_log (table_name);
CREATE INDEX idx_audit_log_performed_at ON hr_management.audit_log (performed_at);

-- ----------------------------------------------------------------------------
-- SECTION 5: ROLE AND USER MANAGEMENT
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS app_service_user;
DROP ROLE IF EXISTS reporting_user;

CREATE ROLE hr_admin_role NOLOGIN;
CREATE ROLE hr_readonly_role NOLOGIN;

CREATE USER app_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 20;
CREATE USER reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CONNECTION LIMIT 10;

GRANT hr_admin_role TO app_service_user;
GRANT hr_readonly_role TO reporting_user;

-- ----------------------------------------------------------------------------
-- SECTION 6: SCHEMA AND OBJECT LEVEL PERMISSIONS
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_management TO hr_admin_role;
GRANT USAGE ON SCHEMA hr_management TO hr_readonly_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_management TO hr_admin_role;
GRANT SELECT ON ALL TABLES IN SCHEMA hr_management TO hr_readonly_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_readonly_role;

-- Restrict sensitive audit data visibility for reporting user
REVOKE ALL ON hr_management.audit_log FROM hr_readonly_role;
GRANT SELECT (audit_log_id, table_name, operation_type, performed_at) ON hr_management.audit_log TO hr_readonly_role;

-- Restrict salary history writes to admin role only, no delete for anyone else
REVOKE ALL ON hr_management.salary_history FROM hr_readonly_role;
GRANT SELECT ON hr_management.salary_history TO hr_readonly_role;

-- Ensure reporting user cannot modify employee compensation data
REVOKE INSERT, UPDATE, DELETE ON hr_management.employees FROM hr_readonly_role;
REVOKE INSERT, UPDATE, DELETE ON hr_management.departments FROM hr_readonly_role;
REVOKE INSERT, UPDATE, DELETE ON hr_management.projects FROM hr_readonly_role;
REVOKE INSERT, UPDATE, DELETE ON hr_management.employee_projects FROM hr_readonly_role;