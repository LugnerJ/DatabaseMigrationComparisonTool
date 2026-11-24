-- ================================================================
-- Migration: HR Management System bootstrap
-- Creates multiple roles, two schemas with several related tables,
-- indexes and a full permission model.
-- Note: CREATE DATABASE / DROP DATABASE cannot be executed inside
-- a pipelined/transactional migration run, therefore this migration
-- operates entirely within the current database using schemas
-- instead of a dedicated database.
-- ================================================================

-- ----------------------------------------------------------------
-- 1. Roles / Users setup (drop first to keep migration idempotent)
-- ----------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_readwrite;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS hr_auditor;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------
-- 2. Core HR schema and tables
-- ----------------------------------------------------------------
DROP TABLE IF EXISTS hr_schema.employee_projects;
DROP TABLE IF EXISTS hr_schema.audit_log;
DROP TABLE IF EXISTS hr_schema.projects;
DROP TABLE IF EXISTS hr_schema.employees;
DROP TABLE IF EXISTS hr_schema.departments;
DROP SCHEMA IF EXISTS hr_schema;

CREATE SCHEMA hr_schema;

CREATE TABLE hr_schema.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(120) NOT NULL UNIQUE,
    location VARCHAR(150),
    established_on DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget NUMERIC(14,2) CHECK (annual_budget >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_schema.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id BIGINT REFERENCES hr_schema.departments(department_id),
    manager_id BIGINT REFERENCES hr_schema.employees(employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_schema.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) CHECK (budget >= 0),
    department_id BIGINT REFERENCES hr_schema.departments(department_id),
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','ACTIVE','ON_HOLD','COMPLETED','CANCELLED')),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_schema.employee_projects (
    employee_id BIGINT NOT NULL REFERENCES hr_schema.employees(employee_id),
    project_id BIGINT NOT NULL REFERENCES hr_schema.projects(project_id),
    role_on_project VARCHAR(80) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) CHECK (hours_allocated >= 0),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE hr_schema.audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(80) NOT NULL,
    operation VARCHAR(10) NOT NULL CHECK (operation IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(80) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data TEXT,
    new_data TEXT
);

-- ----------------------------------------------------------------
-- 3. Reporting schema and summary tables
-- ----------------------------------------------------------------
DROP TABLE IF EXISTS reporting_schema.department_summary;
DROP TABLE IF EXISTS reporting_schema.project_status_history;
DROP SCHEMA IF EXISTS reporting_schema;

CREATE SCHEMA reporting_schema;

CREATE TABLE reporting_schema.department_summary (
    summary_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL,
    total_employees INTEGER NOT NULL DEFAULT 0,
    total_salary_cost NUMERIC(16,2) NOT NULL DEFAULT 0,
    generated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE reporting_schema.project_status_history (
    history_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    previous_status VARCHAR(30),
    new_status VARCHAR(30) NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------
-- 4. Indexes for performance
-- ----------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON hr_schema.employees(department_id);
CREATE INDEX idx_employees_manager_id ON hr_schema.employees(manager_id);
CREATE INDEX idx_projects_department_id ON hr_schema.projects(department_id);
CREATE INDEX idx_employee_projects_project_id ON hr_schema.employee_projects(project_id);
CREATE INDEX idx_audit_log_table_name ON hr_schema.audit_log(table_name);
CREATE INDEX idx_department_summary_department_id ON reporting_schema.department_summary(department_id);
CREATE INDEX idx_project_status_history_project_id ON reporting_schema.project_status_history(project_id);

-- ----------------------------------------------------------------
-- 5. Ownership adjustments
-- ----------------------------------------------------------------
ALTER TABLE hr_schema.departments OWNER TO hr_admin;
ALTER TABLE hr_schema.employees OWNER TO hr_admin;
ALTER TABLE hr_schema.projects OWNER TO hr_admin;
ALTER TABLE hr_schema.employee_projects OWNER TO hr_admin;
ALTER TABLE hr_schema.audit_log OWNER TO hr_admin;
ALTER TABLE reporting_schema.department_summary OWNER TO hr_admin;
ALTER TABLE reporting_schema.project_status_history OWNER TO hr_admin;

-- ----------------------------------------------------------------
-- 6. Schema level permissions
-- ----------------------------------------------------------------
REVOKE ALL ON SCHEMA hr_schema FROM PUBLIC;
REVOKE ALL ON SCHEMA reporting_schema FROM PUBLIC;

GRANT USAGE ON SCHEMA hr_schema TO hr_admin, hr_readwrite, hr_readonly, hr_auditor;
GRANT USAGE ON SCHEMA reporting_schema TO hr_admin, hr_readwrite, hr_readonly, hr_auditor;

-- ----------------------------------------------------------------
-- 7. Table level permissions
-- ----------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_schema TO hr_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting_schema TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_schema TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA reporting_schema TO hr_readwrite;

GRANT SELECT ON ALL TABLES IN SCHEMA hr_schema TO hr_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO hr_readonly;

GRANT SELECT ON hr_schema.audit_log TO hr_auditor;
GRANT SELECT ON reporting_schema.project_status_history TO hr_auditor;

-- ----------------------------------------------------------------
-- 8. Sequence permissions
-- ----------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_readwrite, hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting_schema TO hr_readwrite, hr_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA reporting_schema TO hr_readonly;

-- ----------------------------------------------------------------
-- 9. Revoke dangerous default privileges from PUBLIC
-- ----------------------------------------------------------------
REVOKE CREATE ON SCHEMA hr_schema FROM PUBLIC;
REVOKE CREATE ON SCHEMA reporting_schema FROM PUBLIC;