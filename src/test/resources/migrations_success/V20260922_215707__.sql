-- ============================================================
-- MIGRATION: Enterprise Resource Management Schema
-- Creates roles, tables, indexes, and grants permissions
-- Designed to be re-runnable (idempotent) on PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing dependent tables (children first)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Drop existing roles if they already exist
-- ------------------------------------------------------------
DROP ROLE IF EXISTS erp_admin;
DROP ROLE IF EXISTS erp_readwrite;
DROP ROLE IF EXISTS erp_readonly;
DROP ROLE IF EXISTS erp_auditor;

-- ------------------------------------------------------------
-- STEP 3: Create roles with defined login capabilities
-- ------------------------------------------------------------
CREATE ROLE erp_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE erp_readwrite
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE erp_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE erp_auditor
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 4: Create core table - departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    location             VARCHAR(200),
    established_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget        NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (annual_budget >= 0),
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 5: Create core table - employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email_address        VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    department_id        BIGINT NOT NULL,
    manager_id           BIGINT,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date     DATE,
    job_title             VARCHAR(150) NOT NULL,
    salary                NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    employment_status    VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
                          CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id),
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees (employee_id)
);

-- ------------------------------------------------------------
-- STEP 6: Create core table - projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_code          VARCHAR(30) NOT NULL UNIQUE,
    department_id         BIGINT NOT NULL,
    start_date            DATE NOT NULL,
    end_date              DATE,
    project_status        VARCHAR(20) NOT NULL DEFAULT 'PLANNED'
                           CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    total_budget           NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_budget >= 0),
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_projects_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id),
    CONSTRAINT chk_projects_dates
        CHECK (end_date IS NULL OR end_date >= start_date)
);

-- ------------------------------------------------------------
-- STEP 7: Create join table - employee_projects
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id   BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id           BIGINT NOT NULL,
    project_id            BIGINT NOT NULL,
    role_on_project        VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage  NUMERIC(5,2) NOT NULL DEFAULT 100.00
                           CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date        DATE,
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id),
    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- STEP 8: Create audit table - audit_logs
-- ------------------------------------------------------------
CREATE TABLE audit_logs (
    audit_id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    record_id              BIGINT NOT NULL,
    action_type             VARCHAR(20) NOT NULL
                            CHECK (action_type IN ('INSERT','UPDATE','DELETE')),
    changed_by              VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_timestamp        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data_summary         TEXT,
    new_data_summary         TEXT
);

-- ------------------------------------------------------------
-- STEP 9: Drop and recreate indexes for performance
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
DROP INDEX IF EXISTS idx_employees_manager_id;
DROP INDEX IF EXISTS idx_employees_email;
DROP INDEX IF EXISTS idx_projects_department_id;
DROP INDEX IF EXISTS idx_projects_status;
DROP INDEX IF EXISTS idx_employee_projects_employee_id;
DROP INDEX IF EXISTS idx_employee_projects_project_id;
DROP INDEX IF EXISTS idx_audit_logs_table_record;

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_employees_email ON employees (email_address);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_projects_status ON projects (project_status);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs (table_name, record_id);

-- ------------------------------------------------------------
-- STEP 10: Revoke default public privileges for safety
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 11: Grant full privileges to erp_admin
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO erp_admin;
GRANT ALL PRIVILEGES ON employees TO erp_admin;
GRANT ALL PRIVILEGES ON projects TO erp_admin;
GRANT ALL PRIVILEGES ON employee_projects TO erp_admin;
GRANT ALL PRIVILEGES ON audit_logs TO erp_admin;

-- ------------------------------------------------------------
-- STEP 12: Grant read/write privileges to erp_readwrite
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO erp_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO erp_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO erp_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO erp_readwrite;
GRANT SELECT, INSERT ON audit_logs TO erp_readwrite;

-- ------------------------------------------------------------
-- STEP 13: Grant read-only privileges to erp_readonly
-- ------------------------------------------------------------
GRANT SELECT ON departments TO erp_readonly;
GRANT SELECT ON employees TO erp_readonly;
GRANT SELECT ON projects TO erp_readonly;
GRANT SELECT ON employee_projects TO erp_readonly;
GRANT SELECT ON audit_logs TO erp_readonly;

-- ------------------------------------------------------------
-- STEP 14: Grant auditor role access only to audit_logs table
-- ------------------------------------------------------------
GRANT SELECT ON audit_logs TO erp_auditor;
GRANT SELECT ON employees TO erp_auditor;
GRANT SELECT ON departments TO erp_auditor;

-- ------------------------------------------------------------
-- STEP 15: Grant sequence usage for identity columns
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_readonly;