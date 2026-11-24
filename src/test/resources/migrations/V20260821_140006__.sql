-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, multiple roles/users, several tables
-- with relationships, indexes, and grants appropriate permissions
-- ============================================================

-- ----------------------------------------------------------------
-- 1. CREATE A NEW DATABASE FOR THE COMPANY MANAGEMENT SYSTEM
-- ----------------------------------------------------------------
CREATE DATABASE company_management;

-- ----------------------------------------------------------------
-- 2. CREATE / RECREATE APPLICATION ROLES AND USERS
-- ----------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS auditor_user;
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS payroll_service;
CREATE ROLE payroll_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------
-- 3. DROP EXISTING TABLES (IN REVERSE DEPENDENCY ORDER) IF THEY EXIST
-- ----------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------
-- 4. CREATE CORE TABLES
-- ----------------------------------------------------------------
BEGIN;

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20)  NOT NULL,
    location_city        VARCHAR(100),
    location_country     VARCHAR(100),
    established_date    DATE,
    is_active            BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    email                   VARCHAR(255) NOT NULL,
    phone_number           VARCHAR(30),
    hire_date               DATE NOT NULL,
    job_title               VARCHAR(150),
    department_id          INTEGER REFERENCES departments(department_id),
    manager_id              INTEGER REFERENCES employees(employee_id),
    employment_status      VARCHAR(30) DEFAULT 'ACTIVE',
    date_of_birth           DATE,
    created_at               TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salaries (
    salary_id              SERIAL PRIMARY KEY,
    employee_id             INTEGER NOT NULL REFERENCES employees(employee_id),
    base_salary             NUMERIC(12,2) NOT NULL,
    bonus_amount            NUMERIC(12,2) DEFAULT 0,
    currency_code           VARCHAR(10) DEFAULT 'USD',
    effective_date          DATE NOT NULL,
    end_date                DATE,
    created_at                TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id             SERIAL PRIMARY KEY,
    project_name            VARCHAR(200) NOT NULL,
    project_description     TEXT,
    department_id           INTEGER REFERENCES departments(department_id),
    start_date               DATE,
    end_date                 DATE,
    budget_allocated         NUMERIC(14,2),
    project_status           VARCHAR(30) DEFAULT 'PLANNED',
    created_at                 TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_member_id       SERIAL PRIMARY KEY,
    project_id                INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id               INTEGER NOT NULL REFERENCES employees(employee_id),
    role_in_project           VARCHAR(100),
    joined_date                DATE DEFAULT CURRENT_DATE,
    left_date                   DATE
);

CREATE TABLE tasks (
    task_id                  SERIAL PRIMARY KEY,
    project_id                 INTEGER NOT NULL REFERENCES projects(project_id),
    task_title                  VARCHAR(255) NOT NULL,
    task_description             TEXT,
    priority_level                VARCHAR(20) DEFAULT 'MEDIUM',
    task_status                    VARCHAR(30) DEFAULT 'OPEN',
    due_date                        DATE,
    created_at                        TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    task_assignment_id           SERIAL PRIMARY KEY,
    task_id                         INTEGER NOT NULL REFERENCES tasks(task_id),
    employee_id                     INTEGER NOT NULL REFERENCES employees(employee_id),
    assigned_date                    DATE DEFAULT CURRENT_DATE,
    completion_percentage            NUMERIC(5,2) DEFAULT 0
);

CREATE TABLE audit_log (
    audit_id                       SERIAL PRIMARY KEY,
    table_name                       VARCHAR(100) NOT NULL,
    operation_type                    VARCHAR(20) NOT NULL,
    record_identifier                  INTEGER,
    changed_by                          VARCHAR(150),
    change_timestamp                     TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value_snapshot                    TEXT,
    new_value_snapshot                     TEXT
);

COMMIT;

-- ----------------------------------------------------------------
-- 5. CREATE INDEXES TO SUPPORT COMMON QUERIES
-- ----------------------------------------------------------------
BEGIN;

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees(department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees(manager_id);

DROP INDEX IF EXISTS idx_salaries_employee_id;
CREATE INDEX idx_salaries_employee_id ON salaries(employee_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects(department_id);

DROP INDEX IF EXISTS idx_tasks_project_id;
CREATE INDEX idx_tasks_project_id ON tasks(project_id);

DROP INDEX IF EXISTS idx_task_assignments_task_id;
CREATE INDEX idx_task_assignments_task_id ON task_assignments(task_id);

DROP INDEX IF EXISTS idx_task_assignments_employee_id;
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);

COMMIT;

-- ----------------------------------------------------------------
-- 6. ALTER TABLE STATEMENTS (RUN AS AUTOCOMMIT, NOT INSIDE TRANSACTIONS)
-- ----------------------------------------------------------------
ALTER TABLE employees ADD COLUMN IF NOT EXISTS national_id_number VARCHAR(50);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER DEFAULT 1;

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(8,2) DEFAULT 0;

-- ----------------------------------------------------------------
-- 7. REVOKE EXISTING PERMISSIONS TO ENSURE CLEAN STATE
-- ----------------------------------------------------------------
BEGIN;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readwrite;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM auditor_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM payroll_service;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM hr_admin;

COMMIT;

-- ----------------------------------------------------------------
-- 8. GRANT NEW PERMISSIONS BASED ON ROLE RESPONSIBILITIES
-- ----------------------------------------------------------------
BEGIN;

GRANT CONNECT ON DATABASE company_management TO hr_admin, app_readonly, app_readwrite, auditor_user, payroll_service;

GRANT USAGE ON SCHEMA public TO hr_admin, app_readonly, app_readwrite, auditor_user, payroll_service;

GRANT SELECT ON departments, employees, projects, project_members, tasks, task_assignments TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_members, tasks, task_assignments TO app_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_members, tasks, task_assignments, salaries TO hr_admin;

GRANT SELECT ON audit_log TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON departments TO auditor_user;

GRANT SELECT, INSERT, UPDATE ON salaries TO payroll_service;
GRANT SELECT ON employees TO payroll_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite, hr_admin, payroll_service;

COMMIT;

-- ----------------------------------------------------------------
-- 9. INSERT SOME INITIAL SEED DATA
-- ----------------------------------------------------------------
BEGIN;

INSERT INTO departments (department_name, department_code, location_city, location_country, established_date)
VALUES
    ('Human Resources', 'HR001', 'New York', 'USA', '2010-01-15'),
    ('Engineering', 'ENG001', 'San Francisco', 'USA', '2008-05-20'),
    ('Finance', 'FIN001', 'London', 'UK', '2012-03-10');

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, employment_status)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '2015-06-01', 'HR Manager', 1, 'ACTIVE'),
    ('Bob', 'Smith', 'bob.smith@example.com', '2016-09-12', 'Senior Engineer', 2, 'ACTIVE'),
    ('Carol', 'Davis', 'carol.davis@example.com', '2018-02-25', 'Finance Analyst', 3, 'ACTIVE');

COMMIT;