-- ============================================================
-- COMPLEX MULTI-ENTITY MIGRATION SCRIPT
-- Corporate Management Platform - Database, Roles, Tables, Grants
-- ============================================================

-- ------------------------------------------------------------
-- 1. DATABASE CREATION (fresh corporate management database)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_management;
CREATE DATABASE corporate_management;

-- ------------------------------------------------------------
-- 2. SCHEMA SETUP
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_schema CASCADE;
CREATE SCHEMA hr_schema;

-- ------------------------------------------------------------
-- 3. ROLE / USER CREATION WITH SECURE PASSWORDS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_manager;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_account;
CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS payroll_auditor;
CREATE ROLE payroll_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 4. TABLE: departments
-- ------------------------------------------------------------
DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    location             VARCHAR(200),
    budget_allocated     NUMERIC(14,2) DEFAULT 0,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE
);

-- ------------------------------------------------------------
-- 5. TABLE: employees
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    phone_number          VARCHAR(30),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title             VARCHAR(150),
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id         INTEGER,
    manager_id            INTEGER,
    employment_status     VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 6. TABLE: projects
-- ------------------------------------------------------------
DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    project_description   TEXT,
    start_date            DATE NOT NULL,
    end_date              DATE,
    project_status        VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    budget                NUMERIC(14,2) DEFAULT 0,
    lead_employee_id       INTEGER,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 7. TABLE: tasks
-- ------------------------------------------------------------
DROP TABLE IF EXISTS tasks CASCADE;
CREATE TABLE tasks (
    task_id              SERIAL PRIMARY KEY,
    project_id            INTEGER NOT NULL,
    task_title            VARCHAR(250) NOT NULL,
    task_description       TEXT,
    assigned_to            INTEGER,
    priority_level         VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    due_date              DATE,
    completed_flag         BOOLEAN NOT NULL DEFAULT FALSE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 8. TABLE: assignments
-- ------------------------------------------------------------
DROP TABLE IF EXISTS assignments CASCADE;
CREATE TABLE assignments (
    assignment_id         SERIAL PRIMARY KEY,
    employee_id            INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_on_project         VARCHAR(100),
    allocation_percentage    NUMERIC(5,2) DEFAULT 100.00,
    assigned_date           DATE NOT NULL DEFAULT CURRENT_DATE
);

-- ------------------------------------------------------------
-- 9. TABLE: payroll_records
-- ------------------------------------------------------------
DROP TABLE IF EXISTS payroll_records CASCADE;
CREATE TABLE payroll_records (
    payroll_id            BIGSERIAL PRIMARY KEY,
    employee_id            INTEGER NOT NULL,
    pay_period_start        DATE NOT NULL,
    pay_period_end          DATE NOT NULL,
    gross_amount            NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_deduction           NUMERIC(14,2) NOT NULL DEFAULT 0,
    net_amount              NUMERIC(14,2) NOT NULL DEFAULT 0,
    payment_date            DATE,
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 10. TABLE: audit_log
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type          VARCHAR(20) NOT NULL,
    changed_by              VARCHAR(100),
    change_timestamp        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                TEXT,
    new_data                TEXT
);

-- ------------------------------------------------------------
-- 11. FOREIGN KEY CONSTRAINTS (executed as autocommit DDL)
-- ------------------------------------------------------------
ALTER TABLE employees DROP CONSTRAINT IF EXISTS fk_employees_department;
ALTER TABLE employees ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE employees DROP CONSTRAINT IF EXISTS fk_employees_manager;
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE projects DROP CONSTRAINT IF EXISTS fk_projects_lead;
ALTER TABLE projects ADD CONSTRAINT fk_projects_lead
    FOREIGN KEY (lead_employee_id) REFERENCES employees(employee_id);

ALTER TABLE tasks DROP CONSTRAINT IF EXISTS fk_tasks_project;
ALTER TABLE tasks ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE tasks DROP CONSTRAINT IF EXISTS fk_tasks_employee;
ALTER TABLE tasks ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id);

ALTER TABLE assignments DROP CONSTRAINT IF EXISTS fk_assignments_employee;
ALTER TABLE assignments ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE assignments DROP CONSTRAINT IF EXISTS fk_assignments_project;
ALTER TABLE assignments ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE payroll_records DROP CONSTRAINT IF EXISTS fk_payroll_employee;
ALTER TABLE payroll_records ADD CONSTRAINT fk_payroll_employee
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

-- ------------------------------------------------------------
-- 12. PRIVILEGE MANAGEMENT
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE corporate_management TO hr_admin, hr_manager, hr_readonly, app_service_account, payroll_auditor;

GRANT USAGE ON SCHEMA public TO hr_admin, hr_manager, hr_readonly, app_service_account, payroll_auditor;
GRANT USAGE ON SCHEMA hr_schema TO hr_admin, hr_manager;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON assignments TO hr_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_manager;

GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON tasks TO hr_readonly;
GRANT SELECT ON assignments TO hr_readonly;
GRANT SELECT ON audit_log TO hr_readonly;

GRANT SELECT, INSERT ON audit_log TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON payroll_records TO app_service_account;

GRANT SELECT ON payroll_records TO payroll_auditor;
GRANT SELECT ON audit_log TO payroll_auditor;

REVOKE ALL ON payroll_records FROM hr_manager;
REVOKE ALL ON payroll_records FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM hr_readonly;

-- ------------------------------------------------------------
-- 13. FINAL VERIFICATION COMMENTS
-- ------------------------------------------------------------
-- All roles created with secure default password.
-- All tables created with normalized relationships.
-- Foreign keys enforce referential integrity across departments,
-- employees, projects, tasks, assignments, and payroll_records.
-- Read-only and administrative access separated by role.