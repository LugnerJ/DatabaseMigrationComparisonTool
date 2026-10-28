-- ============================================================
-- Migration: Complex schema with departments, employees,
-- projects, tasks, audit log and role based permissions
-- ============================================================

-- ------------------------------------------------------------
-- Drop existing tables (reverse dependency order) if they exist
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- Drop existing roles if they exist
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;

-- ------------------------------------------------------------
-- Create roles used by the application
-- ------------------------------------------------------------
CREATE ROLE app_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE app_readwrite WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- Table: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    department_code      VARCHAR(20) NOT NULL UNIQUE,
    description          TEXT,
    location              VARCHAR(200),
    budget                NUMERIC(16,2) DEFAULT 0,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Table: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id           BIGSERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    phone_number          VARCHAR(30),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(14,2) NOT NULL DEFAULT 0,
    employment_status     VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    department_id         BIGINT,
    manager_id            BIGINT,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Table: projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id            BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    description           TEXT,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    budget                NUMERIC(16,2) DEFAULT 0,
    project_status        VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    department_id         BIGINT,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Table: employee_projects (junction table)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id   BIGSERIAL PRIMARY KEY,
    employee_id           BIGINT NOT NULL,
    project_id            BIGINT NOT NULL,
    role_on_project        VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    hours_allocated       NUMERIC(8,2) DEFAULT 0,
    UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- Table: tasks
-- ------------------------------------------------------------
CREATE TABLE tasks (
    task_id               BIGSERIAL PRIMARY KEY,
    project_id            BIGINT NOT NULL,
    assigned_to           BIGINT,
    title                 VARCHAR(250) NOT NULL,
    description           TEXT,
    task_status            VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    priority              VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    due_date              DATE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- Table: audit_log
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name            VARCHAR(100) NOT NULL,
    operation_type         VARCHAR(20) NOT NULL,
    changed_by             VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data              JSON,
    new_data              JSON
);

-- ------------------------------------------------------------
-- Foreign key constraints (added via ALTER TABLE, autocommit)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_to) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- Indexes to support lookups
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_empproj_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_empproj_project_id ON employee_projects (project_id);
CREATE INDEX idx_tasks_project_id ON tasks (project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks (assigned_to);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ------------------------------------------------------------
-- Permission management
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE postgres TO app_admin, app_readwrite, app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_readwrite, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON
    departments,
    employees,
    projects,
    employee_projects,
    tasks
    TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT ON
    departments,
    employees,
    projects,
    employee_projects,
    tasks,
    audit_log
    TO app_readonly;

REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_readwrite;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

REVOKE CREATE ON SCHEMA public FROM app_readonly;
REVOKE CREATE ON SCHEMA public FROM app_readwrite;