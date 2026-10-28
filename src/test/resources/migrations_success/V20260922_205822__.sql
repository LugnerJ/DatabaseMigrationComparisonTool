-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a Human Resources / Project Management schema
-- along with role-based access control
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- Drop existing roles if present, then recreate them
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS reporting_user;

CREATE ROLE hr_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE app_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readwrite
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (in dependency-safe order)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

-- ------------------------------------------------------------
-- SECTION 3: CREATE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id           SERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL,
    department_code         VARCHAR(20) NOT NULL,
    department_budget       NUMERIC(14,2) DEFAULT 0,
    department_location     VARCHAR(200),
    department_created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id              SERIAL PRIMARY KEY,
    first_name               VARCHAR(100) NOT NULL,
    last_name                VARCHAR(100) NOT NULL,
    email_address             VARCHAR(255) NOT NULL,
    phone_number              VARCHAR(30),
    hire_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                 VARCHAR(150),
    salary_amount              NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id             INTEGER,
    manager_id                 INTEGER,
    employment_status          VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                 TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id                SERIAL PRIMARY KEY,
    project_name               VARCHAR(200) NOT NULL,
    project_description         TEXT,
    project_start_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date            DATE,
    project_status              VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    project_budget               NUMERIC(14,2) DEFAULT 0,
    lead_department_id           INTEGER,
    created_at                   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id          SERIAL PRIMARY KEY,
    employee_id                   INTEGER NOT NULL,
    project_id                    INTEGER NOT NULL,
    role_on_project                 VARCHAR(100),
    allocation_percentage            NUMERIC(5,2) DEFAULT 100.00,
    assigned_at                      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id                       SERIAL PRIMARY KEY,
    project_id                     INTEGER NOT NULL,
    task_title                      VARCHAR(200) NOT NULL,
    task_description                 TEXT,
    task_priority                     VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    task_status                       VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    due_date                          DATE,
    created_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    task_assignment_id                 SERIAL PRIMARY KEY,
    task_id                             INTEGER NOT NULL,
    employee_id                         INTEGER NOT NULL,
    assigned_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completion_percentage                 NUMERIC(5,2) DEFAULT 0.00
);

CREATE TABLE audit_log (
    audit_id                           SERIAL PRIMARY KEY,
    table_name                          VARCHAR(100) NOT NULL,
    operation_type                       VARCHAR(20) NOT NULL,
    changed_by                            VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_timestamp                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_snapshot                        TEXT,
    new_data_snapshot                        TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS (Autocommit ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (lead_department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE task_assignments
    ADD CONSTRAINT fk_taskassign_task
    FOREIGN KEY (task_id) REFERENCES tasks (task_id);

ALTER TABLE task_assignments
    ADD CONSTRAINT fk_taskassign_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- SECTION 5: UNIQUE CONSTRAINTS
-- ------------------------------------------------------------

ALTER TABLE departments
    ADD CONSTRAINT uq_departments_code UNIQUE (department_code);

ALTER TABLE employees
    ADD CONSTRAINT uq_employees_email UNIQUE (email_address);

ALTER TABLE employee_projects
    ADD CONSTRAINT uq_empproj_employee_project UNIQUE (employee_id, project_id);

-- ------------------------------------------------------------
-- SECTION 6: PRIVILEGE MANAGEMENT
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO hr_admin, app_readonly, app_readwrite, reporting_user;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, tasks, task_assignments, audit_log TO hr_admin;

GRANT SELECT ON departments, employees, projects, employee_projects, tasks, task_assignments TO app_readonly;

GRANT SELECT ON departments, employees, projects, employee_projects, tasks, task_assignments TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects, tasks, task_assignments TO app_readwrite;

GRANT SELECT, INSERT ON audit_log TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin, app_readwrite;

REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly;

REVOKE ALL PRIVILEGES ON audit_log FROM reporting_user;