-- ==========================================================================
-- MIGRATION: HR Management System - Full Schema, Tables, Roles & Permissions
-- Target: PostgreSQL 16
-- ==========================================================================

-- --------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (reverse dependency order) if they exist
-- --------------------------------------------------------------------------
DROP TABLE IF EXISTS hr_management.task_comments;
DROP TABLE IF EXISTS hr_management.tasks;
DROP TABLE IF EXISTS hr_management.project_assignments;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.departments;
DROP TABLE IF EXISTS hr_management.audit_log;

-- --------------------------------------------------------------------------
-- STEP 2: Clean up and recreate schema
-- --------------------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_management;
CREATE SCHEMA hr_management;

-- --------------------------------------------------------------------------
-- STEP 3: Create core tables
-- --------------------------------------------------------------------------

CREATE TABLE hr_management.departments (
    department_id     SERIAL PRIMARY KEY,
    department_name   VARCHAR(100) NOT NULL UNIQUE,
    location          VARCHAR(150),
    budget_allocated  NUMERIC(14,2) DEFAULT 0.00,
    created_at        TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.employees (
    employee_id       SERIAL PRIMARY KEY,
    first_name        VARCHAR(80)  NOT NULL,
    last_name         VARCHAR(80)  NOT NULL,
    email             VARCHAR(150) NOT NULL UNIQUE,
    phone_number      VARCHAR(30),
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    salary            NUMERIC(12,2) CHECK (salary >= 0),
    department_id     INTEGER REFERENCES hr_management.departments(department_id),
    manager_id        INTEGER REFERENCES hr_management.employees(employee_id),
    is_active         BOOLEAN NOT NULL DEFAULT TRUE,
    created_at        TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.projects (
    project_id        SERIAL PRIMARY KEY,
    project_name      VARCHAR(150) NOT NULL,
    project_description TEXT,
    start_date        DATE NOT NULL,
    end_date          DATE,
    budget            NUMERIC(14,2) CHECK (budget >= 0),
    department_id     INTEGER REFERENCES hr_management.departments(department_id),
    status            VARCHAR(30) NOT NULL DEFAULT 'planned',
    created_at        TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.project_assignments (
    assignment_id         SERIAL PRIMARY KEY,
    project_id            INTEGER NOT NULL REFERENCES hr_management.projects(project_id),
    employee_id           INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
    role_on_project       VARCHAR(80),
    allocation_percentage NUMERIC(5,2) CHECK (allocation_percentage BETWEEN 0 AND 100),
    assigned_on           DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (project_id, employee_id)
);

CREATE TABLE hr_management.tasks (
    task_id           SERIAL PRIMARY KEY,
    project_id        INTEGER NOT NULL REFERENCES hr_management.projects(project_id),
    task_name         VARCHAR(200) NOT NULL,
    task_description TEXT,
    priority          VARCHAR(20) NOT NULL DEFAULT 'medium',
    due_date          DATE,
    completed         BOOLEAN NOT NULL DEFAULT FALSE,
    created_at        TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.task_comments (
    comment_id        SERIAL PRIMARY KEY,
    task_id           INTEGER NOT NULL REFERENCES hr_management.tasks(task_id),
    employee_id       INTEGER NOT NULL REFERENCES hr_management.employees(employee_id),
    comment_text      TEXT NOT NULL,
    commented_at      TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE hr_management.audit_log (
    log_id            BIGSERIAL PRIMARY KEY,
    table_name        VARCHAR(100) NOT NULL,
    operation         VARCHAR(20)  NOT NULL,
    changed_by        VARCHAR(100),
    changed_at        TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data          TEXT,
    new_data          TEXT
);

-- --------------------------------------------------------------------------
-- STEP 4: Create helpful indexes for query performance
-- --------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON hr_management.employees (department_id);
CREATE INDEX idx_employees_manager_id ON hr_management.employees (manager_id);
CREATE INDEX idx_projects_department_id ON hr_management.projects (department_id);
CREATE INDEX idx_project_assignments_project_id ON hr_management.project_assignments (project_id);
CREATE INDEX idx_project_assignments_employee_id ON hr_management.project_assignments (employee_id);
CREATE INDEX idx_tasks_project_id ON hr_management.tasks (project_id);
CREATE INDEX idx_task_comments_task_id ON hr_management.task_comments (task_id);
CREATE INDEX idx_task_comments_employee_id ON hr_management.task_comments (employee_id);
CREATE INDEX idx_audit_log_table_name ON hr_management.audit_log (table_name);

-- --------------------------------------------------------------------------
-- STEP 5: Add supplementary columns via ALTER TABLE (autocommit, non-view)
-- --------------------------------------------------------------------------
ALTER TABLE hr_management.departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE hr_management.employees ADD COLUMN employment_type VARCHAR(30) DEFAULT 'full_time';
ALTER TABLE hr_management.projects ADD COLUMN priority_level INTEGER DEFAULT 1;

-- --------------------------------------------------------------------------
-- STEP 6: Drop and recreate roles/users
-- --------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;

CREATE ROLE app_readonly WITH NOLOGIN;
CREATE ROLE app_readwrite WITH NOLOGIN;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readwrite;
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly;

-- --------------------------------------------------------------------------
-- STEP 7: Assign ownership of schema objects to hr_admin
-- --------------------------------------------------------------------------
ALTER TABLE hr_management.departments OWNER TO hr_admin;
ALTER TABLE hr_management.employees OWNER TO hr_admin;
ALTER TABLE hr_management.projects OWNER TO hr_admin;
ALTER TABLE hr_management.project_assignments OWNER TO hr_admin;
ALTER TABLE hr_management.tasks OWNER TO hr_admin;
ALTER TABLE hr_management.task_comments OWNER TO hr_admin;
ALTER TABLE hr_management.audit_log OWNER TO hr_admin;

-- --------------------------------------------------------------------------
-- STEP 8: Grant schema usage privileges
-- --------------------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_management TO app_readonly;
GRANT USAGE ON SCHEMA hr_management TO app_readwrite;
GRANT USAGE ON SCHEMA hr_management TO hr_manager;
GRANT USAGE ON SCHEMA hr_management TO reporting_user;

-- --------------------------------------------------------------------------
-- STEP 9: Grant table-level privileges to readonly role
-- --------------------------------------------------------------------------
GRANT SELECT ON hr_management.departments TO app_readonly;
GRANT SELECT ON hr_management.employees TO app_readonly;
GRANT SELECT ON hr_management.projects TO app_readonly;
GRANT SELECT ON hr_management.project_assignments TO app_readonly;
GRANT SELECT ON hr_management.tasks TO app_readonly;
GRANT SELECT ON hr_management.task_comments TO app_readonly;
GRANT SELECT ON hr_management.audit_log TO app_readonly;

-- --------------------------------------------------------------------------
-- STEP 10: Grant table-level privileges to readwrite role
-- --------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.project_assignments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.tasks TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.task_comments TO app_readwrite;
GRANT SELECT, INSERT ON hr_management.audit_log TO app_readwrite;

-- --------------------------------------------------------------------------
-- STEP 11: Grant sequence usage privileges (required for INSERT with SERIAL)
-- --------------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO app_readwrite;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO app_readonly;

-- --------------------------------------------------------------------------
-- STEP 12: Explicit grants for direct login roles
-- --------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin;

GRANT SELECT ON hr_management.departments TO reporting_user;
GRANT SELECT ON hr_management.employees TO reporting_user;
GRANT SELECT ON hr_management.projects TO reporting_user;
GRANT SELECT ON hr_management.project_assignments TO reporting_user;
GRANT SELECT ON hr_management.tasks TO reporting_user;
GRANT SELECT ON hr_management.task_comments TO reporting_user;
GRANT SELECT ON hr_management.audit_log TO reporting_user;

-- --------------------------------------------------------------------------
-- STEP 13: Revoke default public privileges for security hardening
-- --------------------------------------------------------------------------
REVOKE ALL ON SCHEMA hr_management FROM PUBLIC;
REVOKE ALL ON hr_management.departments FROM PUBLIC;
REVOKE ALL ON hr_management.employees FROM PUBLIC;
REVOKE ALL ON hr_management.projects FROM PUBLIC;
REVOKE ALL ON hr_management.project_assignments FROM PUBLIC;
REVOKE ALL ON hr_management.tasks FROM PUBLIC;
REVOKE ALL ON hr_management.task_comments FROM PUBLIC;
REVOKE ALL ON hr_management.audit_log FROM PUBLIC;

-- --------------------------------------------------------------------------
-- STEP 14: Seed baseline reference data
-- --------------------------------------------------------------------------
INSERT INTO hr_management.departments (department_name, location, budget_allocated)
VALUES
    ('Engineering', 'Building A - Floor 3', 500000.00),
    ('Human Resources', 'Building B - Floor 1', 150000.00),
    ('Sales', 'Building C - Floor 2', 300000.00),
    ('Finance', 'Building A - Floor 1', 250000.00);

INSERT INTO hr_management.employees (first_name, last_name, email, hire_date, salary, department_id, is_active)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '2020-01-15', 95000.00, 1, TRUE),
    ('Bob', 'Smith', 'bob.smith@example.com', '2019-06-01', 88000.00, 2, TRUE),
    ('Carla', 'Davis', 'carla.davis@example.com', '2021-03-10', 72000.00, 3, TRUE),
    ('David', 'Lee', 'david.lee@example.com', '2018-11-20', 105000.00, 4, TRUE);