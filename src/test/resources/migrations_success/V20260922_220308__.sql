-- ==========================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates Roles, Tables, Constraints, Indexes and Grants Permissions
-- Compatible with PostgreSQL 16
-- ==========================================================================

-- --------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (in reverse dependency order)
-- --------------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

-- --------------------------------------------------------------------------
-- STEP 2: Clean up existing roles / users
-- --------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_writer;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS app_service_account;

-- --------------------------------------------------------------------------
-- STEP 3: Create Roles / Users
-- --------------------------------------------------------------------------
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 20;

-- --------------------------------------------------------------------------
-- STEP 4: Create Table: departments
-- --------------------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL UNIQUE,
    department_location  VARCHAR(200),
    department_budget    NUMERIC(14,2) DEFAULT 0.00 CHECK (department_budget >= 0),
    created_at            TIMESTAMP NOT NULL DEFAULT now(),
    updated_at            TIMESTAMP NOT NULL DEFAULT now()
);

-- --------------------------------------------------------------------------
-- STEP 5: Create Table: employees
-- --------------------------------------------------------------------------
CREATE TABLE employees (
    employee_id      SERIAL PRIMARY KEY,
    first_name        VARCHAR(80) NOT NULL,
    last_name         VARCHAR(80) NOT NULL,
    email              VARCHAR(150) NOT NULL UNIQUE,
    phone_number       VARCHAR(30),
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title          VARCHAR(100),
    salary             NUMERIC(12,2) CHECK (salary >= 0),
    commission_pct     NUMERIC(5,4) DEFAULT 0.0000,
    department_id      INTEGER REFERENCES departments (department_id),
    manager_id          INTEGER REFERENCES employees (employee_id),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT now(),
    updated_at          TIMESTAMP NOT NULL DEFAULT now()
);

-- --------------------------------------------------------------------------
-- STEP 6: Create Table: projects
-- --------------------------------------------------------------------------
CREATE TABLE projects (
    project_id        SERIAL PRIMARY KEY,
    project_name       VARCHAR(150) NOT NULL,
    project_description TEXT,
    start_date          DATE NOT NULL,
    end_date            DATE,
    budget              NUMERIC(14,2) DEFAULT 0.00 CHECK (budget >= 0),
    department_id       INTEGER REFERENCES departments (department_id),
    status              VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at           TIMESTAMP NOT NULL DEFAULT now(),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- --------------------------------------------------------------------------
-- STEP 7: Create Table: employee_projects (Many-to-Many)
-- --------------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id     INTEGER NOT NULL REFERENCES employees (employee_id),
    project_id       INTEGER NOT NULL REFERENCES projects (project_id),
    role_name         VARCHAR(80) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated    NUMERIC(6,2) DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

-- --------------------------------------------------------------------------
-- STEP 8: Create Table: audit_log
-- --------------------------------------------------------------------------
CREATE TABLE audit_log (
    log_id         BIGSERIAL PRIMARY KEY,
    table_name      VARCHAR(100) NOT NULL,
    operation        VARCHAR(20) NOT NULL,
    changed_by       VARCHAR(100) NOT NULL DEFAULT current_user,
    changed_at       TIMESTAMP NOT NULL DEFAULT now(),
    old_data          TEXT,
    new_data          TEXT
);

-- --------------------------------------------------------------------------
-- STEP 9: Create supporting indexes
-- --------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- --------------------------------------------------------------------------
-- STEP 10: Grant schema level permissions
-- --------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin, hr_writer, hr_readonly, app_service_account;
GRANT CREATE ON SCHEMA public TO hr_admin;

-- --------------------------------------------------------------------------
-- STEP 11: Grant table level permissions - hr_admin (full control)
-- --------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE departments TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO hr_admin;

-- --------------------------------------------------------------------------
-- STEP 12: Grant table level permissions - hr_writer (read/write, no delete)
-- --------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO hr_writer;
GRANT SELECT, INSERT ON TABLE audit_log TO hr_writer;

-- --------------------------------------------------------------------------
-- STEP 13: Grant table level permissions - hr_readonly (read only)
-- --------------------------------------------------------------------------
GRANT SELECT ON TABLE departments TO hr_readonly;
GRANT SELECT ON TABLE employees TO hr_readonly;
GRANT SELECT ON TABLE projects TO hr_readonly;
GRANT SELECT ON TABLE employee_projects TO hr_readonly;
GRANT SELECT ON TABLE audit_log TO hr_readonly;

-- --------------------------------------------------------------------------
-- STEP 14: Grant table level permissions - app_service_account (service usage)
-- --------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_service_account;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_service_account;
GRANT SELECT, INSERT ON TABLE audit_log TO app_service_account;

-- --------------------------------------------------------------------------
-- STEP 15: Grant sequence usage for serial columns
-- --------------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin, hr_writer, app_service_account;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin, hr_writer, app_service_account;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin, hr_writer, app_service_account;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO hr_admin, hr_writer, app_service_account;

-- --------------------------------------------------------------------------
-- STEP 16: Revoke default public privileges for security hardening
-- --------------------------------------------------------------------------
REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;