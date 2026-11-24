-- ============================================================
-- COMPLEX MIGRATION SCRIPT: CORPORATE MANAGEMENT SYSTEM
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DATABASE ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- SECTION 2: NEW DATABASE FOR THE CORPORATE SYSTEM
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_db;
CREATE DATABASE corporate_db OWNER app_admin;

COMMIT;

-- ------------------------------------------------------------
-- SECTION 3: SCHEMA SETUP
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr CASCADE;
CREATE SCHEMA hr;

COMMIT;

-- ------------------------------------------------------------
-- SECTION 4: TABLE DEFINITIONS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.audit_logs CASCADE;
DROP TABLE IF EXISTS hr.tasks CASCADE;
DROP TABLE IF EXISTS hr.employee_projects CASCADE;
DROP TABLE IF EXISTS hr.projects CASCADE;
DROP TABLE IF EXISTS hr.employees CASCADE;
DROP TABLE IF EXISTS hr.departments CASCADE;
DROP TABLE IF EXISTS hr.roles_permissions CASCADE;

CREATE TABLE hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(150),
    budget_allocated NUMERIC(15,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15,2) DEFAULT 0,
    department_id INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    role_on_project VARCHAR(100),
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE hr.tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(200) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    priority INTEGER NOT NULL DEFAULT 1,
    due_date DATE,
    assigned_to INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr.audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

CREATE TABLE hr.roles_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    can_select BOOLEAN NOT NULL DEFAULT FALSE,
    can_insert BOOLEAN NOT NULL DEFAULT FALSE,
    can_update BOOLEAN NOT NULL DEFAULT FALSE,
    can_delete BOOLEAN NOT NULL DEFAULT FALSE,
    granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 5: FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE hr.employees DROP CONSTRAINT IF EXISTS fk_employees_department;
ALTER TABLE hr.employees ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr.departments(department_id) ON DELETE CASCADE;

ALTER TABLE hr.employees DROP CONSTRAINT IF EXISTS fk_employees_manager;
ALTER TABLE hr.employees ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr.employees(employee_id);

ALTER TABLE hr.projects DROP CONSTRAINT IF EXISTS fk_projects_department;
ALTER TABLE hr.projects ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr.departments(department_id) ON DELETE CASCADE;

ALTER TABLE hr.employee_projects DROP CONSTRAINT IF EXISTS fk_ep_employee;
ALTER TABLE hr.employee_projects ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees(employee_id) ON DELETE CASCADE;

ALTER TABLE hr.employee_projects DROP CONSTRAINT IF EXISTS fk_ep_project;
ALTER TABLE hr.employee_projects ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES hr.projects(project_id) ON DELETE CASCADE;

ALTER TABLE hr.tasks DROP CONSTRAINT IF EXISTS fk_tasks_project;
ALTER TABLE hr.tasks ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES hr.projects(project_id) ON DELETE CASCADE;

ALTER TABLE hr.tasks DROP CONSTRAINT IF EXISTS fk_tasks_employee;
ALTER TABLE hr.tasks ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_to) REFERENCES hr.employees(employee_id);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 6: INDEXES
-- ------------------------------------------------------------
DROP INDEX IF EXISTS hr.idx_employees_department;
CREATE INDEX idx_employees_department ON hr.employees(department_id);

DROP INDEX IF EXISTS hr.idx_employees_manager;
CREATE INDEX idx_employees_manager ON hr.employees(manager_id);

DROP INDEX IF EXISTS hr.idx_projects_department;
CREATE INDEX idx_projects_department ON hr.projects(department_id);

DROP INDEX IF EXISTS hr.idx_tasks_project;
CREATE INDEX idx_tasks_project ON hr.tasks(project_id);

DROP INDEX IF EXISTS hr.idx_tasks_assigned_to;
CREATE INDEX idx_tasks_assigned_to ON hr.tasks(assigned_to);

DROP INDEX IF EXISTS hr.idx_audit_logs_table_name;
CREATE INDEX idx_audit_logs_table_name ON hr.audit_logs(table_name);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 7: PERMISSIONS / GRANTS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr TO app_admin, app_writer, app_readonly;

GRANT ALL PRIVILEGES ON SCHEMA hr TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON hr.departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.tasks TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_writer;
REVOKE ALL ON hr.audit_logs FROM app_writer;
REVOKE ALL ON hr.roles_permissions FROM app_writer;

GRANT SELECT ON hr.departments TO app_readonly;
GRANT SELECT ON hr.employees TO app_readonly;
GRANT SELECT ON hr.projects TO app_readonly;
GRANT SELECT ON hr.employee_projects TO app_readonly;
GRANT SELECT ON hr.tasks TO app_readonly;
GRANT SELECT ON hr.audit_logs TO app_readonly;
REVOKE ALL ON hr.roles_permissions FROM app_readonly;

COMMIT;

-- ------------------------------------------------------------
-- SECTION 8: SEED PERMISSION METADATA
-- ------------------------------------------------------------
INSERT INTO hr.roles_permissions (role_name, table_name, can_select, can_insert, can_update, can_delete)
VALUES
    ('app_admin', 'departments', TRUE, TRUE, TRUE, TRUE),
    ('app_admin', 'employees', TRUE, TRUE, TRUE, TRUE),
    ('app_admin', 'projects', TRUE, TRUE, TRUE, TRUE),
    ('app_writer', 'departments', TRUE, TRUE, TRUE, FALSE),
    ('app_writer', 'employees', TRUE, TRUE, TRUE, FALSE),
    ('app_writer', 'projects', TRUE, TRUE, TRUE, FALSE),
    ('app_readonly', 'departments', TRUE, FALSE, FALSE, FALSE),
    ('app_readonly', 'employees', TRUE, FALSE, FALSE, FALSE),
    ('app_readonly', 'projects', TRUE, FALSE, FALSE, FALSE);

COMMIT;