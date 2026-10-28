-- ============================================================================
-- MIGRATION: Corporate Management System - Schema, Tables, Roles & Permissions
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- STEP 1: Clean up existing objects (idempotent migration)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.tasks;
DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;
DROP SCHEMA IF EXISTS corporate;

-- ----------------------------------------------------------------------------
-- STEP 2: Create the dedicated schema for this migration
-- ----------------------------------------------------------------------------
CREATE SCHEMA corporate;

-- ----------------------------------------------------------------------------
-- STEP 3: Create the "departments" master table
-- ----------------------------------------------------------------------------
CREATE TABLE corporate.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(100) NOT NULL UNIQUE,
    location             VARCHAR(150),
    cost_center_code     VARCHAR(30),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- STEP 4: Create the "employees" table with self-referencing manager link
-- ----------------------------------------------------------------------------
CREATE TABLE corporate.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    phone_number          VARCHAR(30),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id         INTEGER REFERENCES corporate.departments (department_id) ON DELETE CASCADE,
    manager_id            INTEGER REFERENCES corporate.employees (employee_id) ON DELETE RESTRICT,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- STEP 5: Create the "projects" table linked to departments
-- ----------------------------------------------------------------------------
CREATE TABLE corporate.projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    project_description    TEXT,
    start_date             DATE NOT NULL,
    end_date               DATE,
    budget                 NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id          INTEGER REFERENCES corporate.departments (department_id) ON DELETE CASCADE,
    created_at             TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- STEP 6: Create the "employee_projects" many-to-many junction table
-- ----------------------------------------------------------------------------
CREATE TABLE corporate.employee_projects (
    employee_id            INTEGER NOT NULL REFERENCES corporate.employees (employee_id) ON DELETE CASCADE,
    project_id             INTEGER NOT NULL REFERENCES corporate.projects (project_id) ON DELETE CASCADE,
    role_in_project         VARCHAR(100),
    assigned_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    allocation_percentage   NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    PRIMARY KEY (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- STEP 7: Create the "tasks" table linked to projects and employees
-- ----------------------------------------------------------------------------
CREATE TABLE corporate.tasks (
    task_id                SERIAL PRIMARY KEY,
    project_id              INTEGER NOT NULL REFERENCES corporate.projects (project_id) ON DELETE CASCADE,
    employee_id             INTEGER REFERENCES corporate.employees (employee_id) ON DELETE CASCADE,
    task_description        TEXT NOT NULL,
    status                  VARCHAR(50) NOT NULL DEFAULT 'PENDING'
                              CHECK (status IN ('PENDING','IN_PROGRESS','COMPLETED','CANCELLED')),
    priority                VARCHAR(20) NOT NULL DEFAULT 'MEDIUM'
                              CHECK (priority IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    due_date                DATE,
    completed_at            TIMESTAMP,
    created_at              TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- STEP 8: Create the "audit_log" table for tracking data changes
-- ----------------------------------------------------------------------------
CREATE TABLE corporate.audit_log (
    log_id                  BIGSERIAL PRIMARY KEY,
    table_name               VARCHAR(100) NOT NULL,
    operation                VARCHAR(20) NOT NULL
                               CHECK (operation IN ('INSERT','UPDATE','DELETE')),
    changed_by               VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data                  TEXT,
    new_data                  TEXT
);

-- ----------------------------------------------------------------------------
-- STEP 9: Create supporting indexes for performance
-- ----------------------------------------------------------------------------
DROP INDEX IF EXISTS corporate.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON corporate.employees (department_id);

DROP INDEX IF EXISTS corporate.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON corporate.employees (manager_id);

DROP INDEX IF EXISTS corporate.idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON corporate.projects (department_id);

DROP INDEX IF EXISTS corporate.idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON corporate.employee_projects (project_id);

DROP INDEX IF EXISTS corporate.idx_tasks_project_id;
CREATE INDEX idx_tasks_project_id ON corporate.tasks (project_id);

DROP INDEX IF EXISTS corporate.idx_tasks_employee_id;
CREATE INDEX idx_tasks_employee_id ON corporate.tasks (employee_id);

DROP INDEX IF EXISTS corporate.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON corporate.audit_log (table_name);

-- ----------------------------------------------------------------------------
-- STEP 10: Drop pre-existing roles and users before recreating them
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS corp_admin;
DROP ROLE IF EXISTS corp_read_only;
DROP ROLE IF EXISTS corp_read_write;
DROP ROLE IF EXISTS corp_app_user;

-- ----------------------------------------------------------------------------
-- STEP 11: Create roles and users with the required password policy
-- ----------------------------------------------------------------------------
CREATE ROLE corp_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    SUPERUSER
    CREATEDB
    CREATEROLE;

CREATE ROLE corp_read_only WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 50;

CREATE ROLE corp_read_write WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 30;

CREATE ROLE corp_app_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 20;

-- ----------------------------------------------------------------------------
-- STEP 12: Grant schema usage privileges to all roles
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate TO corp_admin;
GRANT USAGE ON SCHEMA corporate TO corp_read_only;
GRANT USAGE ON SCHEMA corporate TO corp_read_write;
GRANT USAGE ON SCHEMA corporate TO corp_app_user;

-- ----------------------------------------------------------------------------
-- STEP 13: Grant table-level privileges based on role responsibilities
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON SCHEMA corporate TO corp_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO corp_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO corp_read_only;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate TO corp_read_write;

GRANT SELECT, INSERT, UPDATE ON corporate.employees TO corp_app_user;
GRANT SELECT, INSERT, UPDATE ON corporate.projects TO corp_app_user;
GRANT SELECT, INSERT, UPDATE ON corporate.tasks TO corp_app_user;
GRANT SELECT ON corporate.departments TO corp_app_user;
GRANT SELECT ON corporate.employee_projects TO corp_app_user;

-- ----------------------------------------------------------------------------
-- STEP 14: Grant sequence privileges required for SERIAL / BIGSERIAL columns
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO corp_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO corp_read_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO corp_app_user;

-- ----------------------------------------------------------------------------
-- STEP 15: Restrict sensitive audit data from lower-privileged roles
-- ----------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON corporate.audit_log FROM corp_app_user;
REVOKE ALL PRIVILEGES ON corporate.audit_log FROM corp_read_write;
GRANT SELECT ON corporate.audit_log TO corp_admin;

-- ----------------------------------------------------------------------------
-- STEP 16: Restrict destructive operations on core employee records
-- ----------------------------------------------------------------------------
REVOKE DELETE ON corporate.employees FROM corp_read_write;
REVOKE DELETE ON corporate.departments FROM corp_read_write;

-- ----------------------------------------------------------------------------
-- END OF MIGRATION
-- ----------------------------------------------------------------------------