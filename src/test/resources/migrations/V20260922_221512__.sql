-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, indexes, constraints and permissions
-- Idempotent: drops existing entities before creating new ones
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first, no CASCADE)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Clean up existing roles/users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_auditor;

-- ------------------------------------------------------------
-- STEP 3: Create roles / users with secure default password
-- ------------------------------------------------------------
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 4: Create table: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id BIGINT NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (department_code)
);

-- ------------------------------------------------------------
-- STEP 5: Create table: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id BIGINT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id BIGINT,
    manager_id BIGINT,
    status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email)
);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- STEP 6: Create table: projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id BIGINT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id BIGINT,
    lead_employee_id BIGINT,
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_projects PRIMARY KEY (project_id)
);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_lead_employee
    FOREIGN KEY (lead_employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- STEP 7: Create table: tasks
-- ------------------------------------------------------------
CREATE TABLE tasks (
    task_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    assigned_employee_id BIGINT,
    task_name VARCHAR(200) NOT NULL,
    task_description TEXT,
    priority SMALLINT NOT NULL DEFAULT 3,
    due_date DATE,
    completed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_tasks PRIMARY KEY (task_id)
);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- STEP 8: Create junction table: employee_projects
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id)
);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ------------------------------------------------------------
-- STEP 9: Create table: audit_log
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id BIGINT NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    CONSTRAINT pk_audit_log PRIMARY KEY (audit_id)
);

-- ------------------------------------------------------------
-- STEP 10: Create indexes for performance
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_projects_lead_employee_id ON projects (lead_employee_id);
CREATE INDEX idx_tasks_project_id ON tasks (project_id);
CREATE INDEX idx_tasks_assigned_employee_id ON tasks (assigned_employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ------------------------------------------------------------
-- STEP 11: Revoke default public privileges
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 12: Grant privileges to app_admin (full control)
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON tasks TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

-- ------------------------------------------------------------
-- STEP 13: Grant privileges to app_readwrite
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

-- ------------------------------------------------------------
-- STEP 14: Grant privileges to app_readonly
-- ------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON tasks TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ------------------------------------------------------------
-- STEP 15: Grant privileges to app_auditor (audit table only)
-- ------------------------------------------------------------
GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON departments TO app_auditor;
GRANT SELECT ON projects TO app_auditor;