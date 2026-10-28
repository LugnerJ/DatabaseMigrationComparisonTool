-- ============================================================
-- COMPLEX MULTI-STEP MIGRATION
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: Create a fresh analytical database (occasional new DB)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_analytics_db;

CREATE DATABASE corporate_analytics_db;

-- ------------------------------------------------------------
-- STEP 1: Recreate application roles / users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_writer_role;
CREATE ROLE app_writer_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor_role;
CREATE ROLE app_auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- STEP 2: Drop existing tables in correct dependency order
-- ------------------------------------------------------------
BEGIN;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

COMMIT;

-- ------------------------------------------------------------
-- STEP 3: Create core organizational tables
-- ------------------------------------------------------------
BEGIN;

CREATE TABLE departments (
    department_id            BIGSERIAL PRIMARY KEY,
    department_name          VARCHAR(150) NOT NULL UNIQUE,
    department_code          VARCHAR(20)  NOT NULL UNIQUE,
    department_budget        NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id               BIGSERIAL PRIMARY KEY,
    first_name                VARCHAR(100) NOT NULL,
    last_name                 VARCHAR(100) NOT NULL,
    email                     VARCHAR(255) NOT NULL UNIQUE,
    phone_number               VARCHAR(30),
    hire_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id             BIGINT REFERENCES departments(department_id),
    manager_id                BIGINT REFERENCES employees(employee_id),
    employment_status         VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
        CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    base_salary                NUMERIC(12,2) NOT NULL CHECK (base_salary >= 0),
    created_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id                 BIGSERIAL PRIMARY KEY,
    project_name                VARCHAR(200) NOT NULL,
    project_description          TEXT,
    start_date                  DATE NOT NULL,
    end_date                    DATE,
    project_status               VARCHAR(20) NOT NULL DEFAULT 'PLANNED'
        CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    allocated_budget             NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (allocated_budget >= 0),
    department_id                BIGINT REFERENCES departments(department_id),
    created_at                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_project_id           BIGSERIAL PRIMARY KEY,
    employee_id                    BIGINT NOT NULL REFERENCES employees(employee_id),
    project_id                     BIGINT NOT NULL REFERENCES projects(project_id),
    role_on_project                 VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated                  NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_allocated >= 0),
    assigned_at                       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id                      BIGSERIAL PRIMARY KEY,
    employee_id                     BIGINT NOT NULL REFERENCES employees(employee_id),
    effective_date                   DATE NOT NULL DEFAULT CURRENT_DATE,
    gross_amount                      NUMERIC(12,2) NOT NULL CHECK (gross_amount >= 0),
    bonus_amount                      NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (bonus_amount >= 0),
    currency_code                      VARCHAR(3) NOT NULL DEFAULT 'USD',
    created_at                          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_logs (
    audit_id                        BIGSERIAL PRIMARY KEY,
    table_name                       VARCHAR(100) NOT NULL,
    operation_type                    VARCHAR(20) NOT NULL
        CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by                          VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_description                   TEXT,
    changed_at                            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 4: Create supporting indexes for performance
-- ------------------------------------------------------------
BEGIN;

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_employee_projects_employee_id;
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);

DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);

DROP INDEX IF EXISTS idx_salaries_employee_id;
CREATE INDEX idx_salaries_employee_id ON salaries (employee_id);

COMMIT;

-- ------------------------------------------------------------
-- STEP 5: Add additional structural columns via ALTER TABLE
-- (executed as standalone autocommit statements)
-- ------------------------------------------------------------
ALTER TABLE employees ADD COLUMN IF NOT EXISTS remote_work_allowed BOOLEAN NOT NULL DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level SMALLINT NOT NULL DEFAULT 3;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS location_code VARCHAR(10) NOT NULL DEFAULT 'HQ';

-- ------------------------------------------------------------
-- STEP 6: Grant and revoke privileges for the created roles
-- ------------------------------------------------------------
BEGIN;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_writer_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_auditor_role;

GRANT CONNECT ON DATABASE corporate_analytics_db TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, employee_projects, salaries TO app_writer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer_role;

GRANT SELECT ON departments, employees, projects, employee_projects, salaries TO app_readonly_role;

GRANT SELECT ON audit_logs TO app_auditor_role;
GRANT INSERT ON audit_logs TO app_writer_role;
GRANT INSERT ON audit_logs TO app_admin_role;

COMMIT;

-- ------------------------------------------------------------
-- STEP 7: Seed baseline reference data
-- ------------------------------------------------------------
BEGIN;

INSERT INTO departments (department_name, department_code, department_budget, location_code)
VALUES
    ('Engineering', 'ENG', 5000000.00, 'HQ'),
    ('Human Resources', 'HR', 800000.00, 'HQ'),
    ('Finance', 'FIN', 1200000.00, 'HQ'),
    ('Sales', 'SAL', 2500000.00, 'REMOTE');

INSERT INTO employees (first_name, last_name, email, department_id, base_salary, remote_work_allowed)
VALUES
    ('Alice', 'Nguyen', 'alice.nguyen@example.com', 1, 95000.00, TRUE),
    ('Bob', 'Smith', 'bob.smith@example.com', 1, 87000.00, FALSE),
    ('Carla', 'Diaz', 'carla.diaz@example.com', 2, 72000.00, TRUE),
    ('David', 'Kim', 'david.kim@example.com', 3, 91000.00, FALSE);

INSERT INTO projects (project_name, project_description, start_date, end_date, allocated_budget, department_id, priority_level)
VALUES
    ('Platform Migration', 'Migrate legacy systems to new cloud infrastructure', '2024-01-01', '2024-12-31', 750000.00, 1, 1),
    ('Payroll Overhaul', 'Redesign payroll processing pipeline', '2024-03-01', NULL, 300000.00, 3, 2);

INSERT INTO employee_projects (employee_id, project_id, role_on_project, hours_allocated)
VALUES
    (1, 1, 'LEAD_ENGINEER', 400.00),
    (2, 1, 'CONTRIBUTOR', 320.00),
    (4, 2, 'FINANCE_ANALYST', 200.00);

INSERT INTO salaries (employee_id, gross_amount, bonus_amount)
VALUES
    (1, 95000.00, 5000.00),
    (2, 87000.00, 2000.00),
    (3, 72000.00, 1000.00),
    (4, 91000.00, 3000.00);

INSERT INTO audit_logs (table_name, operation_type, change_description)
VALUES
    ('departments', 'INSERT', 'Initial seeding of department reference data'),
    ('employees', 'INSERT', 'Initial seeding of employee reference data');

COMMIT;