-- =========================================================
-- MIGRATION: Company Management System - Full Schema Setup
-- =========================================================

-- ---------------------------------------------------------
-- SECTION 1: DATABASE ROLES / USERS
-- ---------------------------------------------------------

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILD -> PARENT ORDER)
-- ---------------------------------------------------------

DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS audit_logs;

-- ---------------------------------------------------------
-- SECTION 3: CREATE CORE ORGANIZATIONAL TABLES
-- ---------------------------------------------------------

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL UNIQUE,
    location            VARCHAR(200),
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    budget               NUMERIC(14,2) CHECK (budget >= 0)
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) CHECK (salary > 0),
    department_id       INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id           INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    department_id       INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    start_date           DATE NOT NULL,
    end_date             DATE,
    status                VARCHAR(50) NOT NULL DEFAULT 'PLANNED'
        CHECK (status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED'))
);

CREATE TABLE tasks (
    task_id               SERIAL PRIMARY KEY,
    project_id           INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    task_name            VARCHAR(200) NOT NULL,
    description          TEXT,
    priority              INTEGER NOT NULL DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    due_date             DATE,
    completed            BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE task_assignments (
    assignment_id        SERIAL PRIMARY KEY,
    task_id               INTEGER NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    employee_id          INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    assigned_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (task_id, employee_id)
);

-- ---------------------------------------------------------
-- SECTION 4: CREATE APPLICATION-LEVEL RBAC TABLES
-- ---------------------------------------------------------

CREATE TABLE roles (
    role_id               SERIAL PRIMARY KEY,
    role_name            VARCHAR(100) NOT NULL UNIQUE,
    description          VARCHAR(500)
);

CREATE TABLE permissions (
    permission_id        SERIAL PRIMARY KEY,
    permission_name      VARCHAR(100) NOT NULL UNIQUE,
    description          VARCHAR(500)
);

CREATE TABLE role_permissions (
    role_id               INTEGER NOT NULL REFERENCES roles(role_id) ON DELETE CASCADE,
    permission_id        INTEGER NOT NULL REFERENCES permissions(permission_id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE user_roles (
    employee_id          INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    role_id               INTEGER NOT NULL REFERENCES roles(role_id) ON DELETE CASCADE,
    assigned_on          DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, role_id)
);

-- ---------------------------------------------------------
-- SECTION 5: CREATE AUDIT LOGGING TABLE
-- ---------------------------------------------------------

CREATE TABLE audit_logs (
    log_id                BIGSERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation             VARCHAR(20) NOT NULL CHECK (operation IN ('INSERT','UPDATE','DELETE')),
    changed_by            VARCHAR(100),
    changed_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data              TEXT,
    new_data              TEXT
);

-- ---------------------------------------------------------
-- SECTION 6: SEED BASE PERMISSION AND ROLE DATA
-- ---------------------------------------------------------

INSERT INTO permissions (permission_name, description) VALUES
    ('VIEW_EMPLOYEES', 'Allows viewing employee records'),
    ('EDIT_EMPLOYEES', 'Allows editing employee records'),
    ('DELETE_EMPLOYEES', 'Allows deleting employee records'),
    ('MANAGE_PROJECTS', 'Allows full management of projects'),
    ('MANAGE_TASKS', 'Allows full management of tasks'),
    ('VIEW_AUDIT_LOGS', 'Allows viewing of audit log entries');

INSERT INTO roles (role_name, description) VALUES
    ('ADMINISTRATOR', 'Full administrative access to all resources'),
    ('PROJECT_MANAGER', 'Manages projects, tasks and assignments'),
    ('STANDARD_EMPLOYEE', 'Standard limited access role');

-- ---------------------------------------------------------
-- SECTION 7: SCHEMA-LEVEL AND TABLE-LEVEL PRIVILEGES
-- ---------------------------------------------------------

REVOKE ALL ON departments, employees, projects, tasks, task_assignments,
    roles, permissions, role_permissions, user_roles, audit_logs
    FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly;

GRANT SELECT
    ON departments, employees, projects, tasks, task_assignments,
       roles, permissions, role_permissions, user_roles, audit_logs
    TO app_readonly;

GRANT SELECT, INSERT, UPDATE
    ON departments, employees, projects, tasks, task_assignments
    TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON roles, permissions, role_permissions, user_roles, audit_logs
    TO app_writer;

GRANT ALL PRIVILEGES
    ON departments, employees, projects, tasks, task_assignments,
       roles, permissions, role_permissions, user_roles, audit_logs
    TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer, app_admin;