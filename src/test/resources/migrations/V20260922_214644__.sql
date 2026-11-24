-- ============================================================
-- Migration: HR / Project Management Schema with Roles & Grants
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing tables (children first, no CASCADE)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Drop existing roles / users if they already exist
-- ------------------------------------------------------------
DROP ROLE IF EXISTS migration_admin_user;
DROP ROLE IF EXISTS migration_readonly_user;
DROP ROLE IF EXISTS migration_editor_user;
DROP ROLE IF EXISTS hr_department_managers;

-- ------------------------------------------------------------
-- STEP 3: Create roles and users
-- ------------------------------------------------------------
CREATE ROLE migration_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

CREATE ROLE migration_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE migration_editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_department_managers;

GRANT hr_department_managers TO migration_editor_user;

-- ------------------------------------------------------------
-- STEP 4: Create core tables
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    location             VARCHAR(255),
    budget_allocated     NUMERIC(14,2) DEFAULT 0.00,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at           TIMESTAMP DEFAULT NOW(),
    updated_at           TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(150),
    salary               NUMERIC(12,2) CHECK (salary >= 0),
    department_id        INTEGER,
    manager_id           INTEGER,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at           TIMESTAMP DEFAULT NOW(),
    updated_at           TIMESTAMP DEFAULT NOW()
);

CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_code         VARCHAR(50) NOT NULL UNIQUE,
    department_id        INTEGER,
    start_date           DATE NOT NULL,
    end_date             DATE,
    status               VARCHAR(50) DEFAULT 'planned',
    budget               NUMERIC(14,2) DEFAULT 0.00,
    description          TEXT,
    created_at           TIMESTAMP DEFAULT NOW()
);

CREATE TABLE tasks (
    task_id              SERIAL PRIMARY KEY,
    project_id            INTEGER NOT NULL,
    assigned_employee_id  INTEGER,
    task_name             VARCHAR(200) NOT NULL,
    task_description      TEXT,
    priority               VARCHAR(20) DEFAULT 'medium',
    status                 VARCHAR(30) DEFAULT 'open',
    due_date               DATE,
    completed_at           TIMESTAMP,
    created_at             TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_id           INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_in_project         VARCHAR(100),
    allocated_hours         NUMERIC(6,2) DEFAULT 0.00,
    joined_at                DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_logs (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type          VARCHAR(20) NOT NULL,
    changed_by               VARCHAR(150),
    changed_at                TIMESTAMP DEFAULT NOW(),
    old_data                  TEXT,
    new_data                  TEXT
);

-- ------------------------------------------------------------
-- STEP 5: Add foreign key constraints (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_employee_id) REFERENCES employees (employee_id) ON DELETE RESTRICT;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

-- ------------------------------------------------------------
-- STEP 6: Create supporting indexes
-- ------------------------------------------------------------

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_tasks_project_id;
CREATE INDEX idx_tasks_project_id ON tasks (project_id);

DROP INDEX IF EXISTS idx_tasks_assigned_employee_id;
CREATE INDEX idx_tasks_assigned_employee_id ON tasks (assigned_employee_id);

DROP INDEX IF EXISTS idx_audit_logs_table_name;
CREATE INDEX idx_audit_logs_table_name ON audit_logs (table_name);

-- ------------------------------------------------------------
-- STEP 7: Grant and revoke permissions
-- ------------------------------------------------------------

GRANT SELECT ON departments, employees, projects, tasks, employee_projects TO migration_readonly_user;

REVOKE ALL ON audit_logs FROM migration_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, tasks, employee_projects, audit_logs TO migration_editor_user;

GRANT ALL PRIVILEGES ON departments, employees, projects, tasks, employee_projects, audit_logs TO migration_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_editor_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

GRANT SELECT, UPDATE ON employees, departments TO hr_department_managers;

GRANT SELECT ON projects, tasks TO hr_department_managers;

REVOKE INSERT, DELETE ON departments FROM migration_editor_user;

REVOKE ALL ON audit_logs FROM hr_department_managers;