-- ============================================================================
-- MIGRATION: Human Resources & Project Management Schema
-- Description: Creates core tables for departments, employees, projects,
--              employee-project assignments, and an audit log table.
--              Also creates and configures database roles/users with
--              appropriate permissions for different access levels.
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING OBJECTS (IF THEY EXIST)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS hr_readwrite;
DROP ROLE IF EXISTS app_service_user;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE CORE TABLES
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    description         TEXT,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(120),
    salary               NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER,
    manager_id           INTEGER,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees (employee_id)
        ON DELETE RESTRICT
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_code         VARCHAR(30) NOT NULL UNIQUE,
    description          TEXT,
    start_date           DATE NOT NULL,
    end_date             DATE,
    budget               NUMERIC(16, 2) NOT NULL DEFAULT 0.00,
    status               VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    lead_department_id   INTEGER,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (lead_department_id)
        REFERENCES departments (department_id)
        ON DELETE RESTRICT
);

CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL,
    project_id           INTEGER NOT NULL,
    role_on_project       VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date       DATE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects
        PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE CASCADE
);

CREATE TABLE audit_log (
    log_id                BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type          VARCHAR(20) NOT NULL,
    changed_by_user         VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_identifier        VARCHAR(100),
    old_data_snapshot        TEXT,
    new_data_snapshot        TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 3: INDEXES FOR PERFORMANCE
-- ----------------------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_lead_department_id ON projects (lead_department_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ----------------------------------------------------------------------------
-- SECTION 4: ALTER EXISTING COLUMNS (AUTOCOMMIT-SAFE, NO CHECK CONSTRAINTS)
-- ----------------------------------------------------------------------------

ALTER TABLE departments ALTER COLUMN description SET DEFAULT 'No description provided';
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Unassigned';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';

-- ----------------------------------------------------------------------------
-- SECTION 5: CREATE ROLES / USERS
-- ----------------------------------------------------------------------------

CREATE ROLE hr_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    NOSUPERUSER;

CREATE ROLE hr_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

CREATE ROLE hr_readwrite
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

CREATE ROLE app_service_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

-- ----------------------------------------------------------------------------
-- SECTION 6: REVOKE DEFAULT PUBLIC PERMISSIONS
-- ----------------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 7: GRANT PERMISSIONS TO ROLES
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;

GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON employee_projects TO hr_readonly;
GRANT SELECT ON audit_log TO hr_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_readwrite;
GRANT SELECT, INSERT ON audit_log TO hr_readwrite;

GRANT SELECT, INSERT, UPDATE ON employees TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_service_user;
GRANT SELECT ON departments TO app_service_user;
GRANT SELECT ON projects TO app_service_user;
GRANT INSERT ON audit_log TO app_service_user;

-- ----------------------------------------------------------------------------
-- SECTION 8: GRANT USAGE ON SEQUENCES
-- ----------------------------------------------------------------------------

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin, hr_readwrite, app_service_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin, hr_readwrite, app_service_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin, hr_readwrite, app_service_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO hr_admin, hr_readwrite, app_service_user;

-- ----------------------------------------------------------------------------
-- SECTION 9: SEED SAMPLE DATA
-- ----------------------------------------------------------------------------

INSERT INTO departments (department_name, department_code, description)
VALUES
    ('Human Resources', 'HR001', 'Handles employee relations and hiring'),
    ('Engineering', 'ENG001', 'Builds and maintains software products'),
    ('Finance', 'FIN001', 'Manages budgets and financial reporting');

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, department_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '2020-01-15', 'HR Manager', 85000.00, 1),
    ('Bob', 'Smith', 'bob.smith@example.com', '2019-03-10', 'Senior Engineer', 105000.00, 2),
    ('Carol', 'Williams', 'carol.williams@example.com', '2021-07-01', 'Financial Analyst', 75000.00, 3);

INSERT INTO projects (project_name, project_code, start_date, end_date, budget, status, lead_department_id)
VALUES
    ('Payroll System Upgrade', 'PRJ-001', '2023-01-01', '2023-12-31', 250000.00, 'IN_PROGRESS', 1),
    ('Customer Portal Redesign', 'PRJ-002', '2023-03-01', NULL, 500000.00, 'PLANNED', 2);

INSERT INTO employee_projects (employee_id, project_id, role_on_project, allocation_percentage)
VALUES
    (1, 1, 'PROJECT_LEAD', 50.00),
    (2, 2, 'LEAD_DEVELOPER', 80.00),
    (3, 1, 'CONTRIBUTOR', 30.00);