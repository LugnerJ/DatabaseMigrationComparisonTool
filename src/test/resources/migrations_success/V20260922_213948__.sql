-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Purpose: Create a company management schema (departments,
-- employees, projects, tasks, timesheets, audit_log), create
-- application roles/users and configure granular permissions.
-- Designed to be re-runnable: existing objects are dropped
-- before being recreated.
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing tables (child tables first) if they
-- already exist, to allow safe re-execution of this script.
-- ------------------------------------------------------------
DROP TABLE IF EXISTS timesheets;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

-- ------------------------------------------------------------
-- STEP 2: Drop existing application roles/users if they exist.
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

-- ------------------------------------------------------------
-- STEP 3: Create application roles/users with required
-- privileges and the mandated password.
-- ------------------------------------------------------------
CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 4: Create the "departments" table.
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id    SERIAL PRIMARY KEY,
    department_name  VARCHAR(100) NOT NULL UNIQUE,
    department_code  VARCHAR(10)  NOT NULL UNIQUE,
    location         VARCHAR(150),
    budget           NUMERIC(14,2) DEFAULT 0.00,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Create the "employees" table with a self-referencing
-- manager relationship and a foreign key to departments.
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id      SERIAL PRIMARY KEY,
    first_name       VARCHAR(80)  NOT NULL,
    last_name        VARCHAR(80)  NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    phone_number     VARCHAR(30),
    hire_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title        VARCHAR(100),
    salary           NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id    INTEGER REFERENCES departments(department_id),
    manager_id       INTEGER,
    is_active        BOOLEAN NOT NULL DEFAULT TRUE,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- ------------------------------------------------------------
-- STEP 6: Create the "projects" table.
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id       SERIAL PRIMARY KEY,
    project_name     VARCHAR(150) NOT NULL,
    project_code     VARCHAR(20)  NOT NULL UNIQUE,
    description      TEXT,
    start_date       DATE NOT NULL,
    end_date         DATE,
    status           VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    department_id    INTEGER REFERENCES departments(department_id),
    project_lead_id  INTEGER REFERENCES employees(employee_id),
    budget           NUMERIC(14,2) DEFAULT 0.00,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 7: Create the "tasks" table linked to projects and
-- optionally assigned to an employee.
-- ------------------------------------------------------------
CREATE TABLE tasks (
    task_id          SERIAL PRIMARY KEY,
    project_id       INTEGER NOT NULL REFERENCES projects(project_id),
    task_name        VARCHAR(150) NOT NULL,
    task_description TEXT,
    assigned_to      INTEGER REFERENCES employees(employee_id),
    priority         VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    status           VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    due_date         DATE,
    completed_at     TIMESTAMP,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 8: Create the "timesheets" table tracking hours logged
-- by employees against specific tasks.
-- ------------------------------------------------------------
CREATE TABLE timesheets (
    timesheet_id     SERIAL PRIMARY KEY,
    employee_id      INTEGER NOT NULL REFERENCES employees(employee_id),
    task_id          INTEGER NOT NULL REFERENCES tasks(task_id),
    work_date        DATE NOT NULL,
    hours_worked     NUMERIC(5,2) NOT NULL,
    notes            TEXT,
    approved         BOOLEAN NOT NULL DEFAULT FALSE,
    created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 9: Create the "audit_log" table for generic tracking of
-- changes across the schema.
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id         BIGSERIAL PRIMARY KEY,
    table_name       VARCHAR(100) NOT NULL,
    operation        VARCHAR(20)  NOT NULL,
    changed_by       VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data         TEXT,
    new_data         TEXT
);

-- ------------------------------------------------------------
-- STEP 10: Recreate performance indexes (drop first for
-- idempotency).
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees(department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees(manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects(department_id);

DROP INDEX IF EXISTS idx_projects_lead_id;
CREATE INDEX idx_projects_lead_id ON projects(project_lead_id);

DROP INDEX IF EXISTS idx_tasks_project_id;
CREATE INDEX idx_tasks_project_id ON tasks(project_id);

DROP INDEX IF EXISTS idx_tasks_assigned_to;
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);

DROP INDEX IF EXISTS idx_timesheets_employee_id;
CREATE INDEX idx_timesheets_employee_id ON timesheets(employee_id);

DROP INDEX IF EXISTS idx_timesheets_task_id;
CREATE INDEX idx_timesheets_task_id ON timesheets(task_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);

-- ------------------------------------------------------------
-- STEP 11: Baseline schema access for all application roles.
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

-- ------------------------------------------------------------
-- STEP 12: Revoke any implicit public access on all newly
-- created tables to enforce explicit, least-privilege grants.
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON timesheets FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 13: Grant full privileges to the administrator role.
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON tasks TO app_admin;
GRANT ALL PRIVILEGES ON timesheets TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

-- ------------------------------------------------------------
-- STEP 14: Grant read/write privileges to the writer role for
-- operational tables, and read/insert on the audit log.
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON timesheets TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

-- ------------------------------------------------------------
-- STEP 15: Grant read-only privileges to the reporting role
-- across the whole schema.
-- ------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON tasks TO app_readonly;
GRANT SELECT ON timesheets TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;