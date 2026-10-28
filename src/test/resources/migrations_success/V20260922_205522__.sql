-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema, roles, tables, constraints, indexes and grants
-- Designed to be re-runnable (idempotent) on PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing tables (drop if exist) in correct
-- dependency order to avoid foreign key violations
-- ------------------------------------------------------------
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;

-- ------------------------------------------------------------
-- STEP 2: Drop existing roles/users if they already exist
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_write_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS corp_migration_user;

-- ------------------------------------------------------------
-- STEP 3: Recreate the schema fresh
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

-- ------------------------------------------------------------
-- STEP 4: Create roles and a login user with required password
-- ------------------------------------------------------------
CREATE ROLE app_admin_role NOLOGIN;
CREATE ROLE app_write_role NOLOGIN;
CREATE ROLE app_readonly_role NOLOGIN;

CREATE ROLE corp_migration_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- Grant admin role to the login user so it inherits full privileges
GRANT app_admin_role TO corp_migration_user;

-- ------------------------------------------------------------
-- STEP 5: Create the "departments" table
-- ------------------------------------------------------------
CREATE TABLE corporate.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL UNIQUE,
    department_code      VARCHAR(20)  NOT NULL UNIQUE,
    budget_allocated      NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- STEP 6: Create the "employees" table
-- ------------------------------------------------------------
CREATE TABLE corporate.employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(80)  NOT NULL,
    last_name            VARCHAR(80)  NOT NULL,
    email_address        VARCHAR(150) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_amount        NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER,
    manager_id           INTEGER,
    employment_status     VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    updated_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- STEP 7: Create the "projects" table
-- ------------------------------------------------------------
CREATE TABLE corporate.projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(150) NOT NULL,
    project_description   TEXT,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    project_budget         NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    lead_department_id     INTEGER,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- STEP 8: Create the join table "employee_projects"
-- ------------------------------------------------------------
CREATE TABLE corporate.employee_projects (
    employee_project_id   SERIAL PRIMARY KEY,
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    role_on_project        VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated        NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    assigned_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now()
);

-- ------------------------------------------------------------
-- STEP 9: Create the "audit_log" table
-- ------------------------------------------------------------
CREATE TABLE corporate.audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation_type          VARCHAR(20) NOT NULL,
    performed_by            VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT now(),
    old_data_summary         TEXT,
    new_data_summary         TEXT
);

-- ------------------------------------------------------------
-- STEP 10: Add foreign key constraints via ALTER TABLE
-- (executed as autocommit statements, none on views)
-- ------------------------------------------------------------
ALTER TABLE corporate.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES corporate.departments (department_id);

ALTER TABLE corporate.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES corporate.employees (employee_id);

ALTER TABLE corporate.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (lead_department_id)
    REFERENCES corporate.departments (department_id);

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id)
    REFERENCES corporate.employees (employee_id);

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id)
    REFERENCES corporate.projects (project_id);

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id);

-- ------------------------------------------------------------
-- STEP 11: Create supporting indexes for performance
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON corporate.employees (department_id);
CREATE INDEX idx_employees_manager_id ON corporate.employees (manager_id);
CREATE INDEX idx_projects_lead_department_id ON corporate.projects (lead_department_id);
CREATE INDEX idx_empproj_employee_id ON corporate.employee_projects (employee_id);
CREATE INDEX idx_empproj_project_id ON corporate.employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON corporate.audit_log (table_name);
CREATE INDEX idx_audit_log_performed_at ON corporate.audit_log (performed_at);

-- ------------------------------------------------------------
-- STEP 12: Grant schema usage to all application roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate TO app_admin_role;
GRANT USAGE ON SCHEMA corporate TO app_write_role;
GRANT USAGE ON SCHEMA corporate TO app_readonly_role;

-- ------------------------------------------------------------
-- STEP 13: Grant table level permissions
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE, REFERENCES, TRIGGER
    ON ALL TABLES IN SCHEMA corporate
    TO app_admin_role;

GRANT SELECT, INSERT, UPDATE
    ON corporate.employees,
       corporate.departments,
       corporate.projects,
       corporate.employee_projects
    TO app_write_role;

GRANT SELECT
    ON ALL TABLES IN SCHEMA corporate
    TO app_readonly_role;

-- ------------------------------------------------------------
-- STEP 14: Grant sequence usage for insert-capable roles
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO app_write_role;

-- ------------------------------------------------------------
-- STEP 15: Final sanity insert of seed data for departments
-- ------------------------------------------------------------
INSERT INTO corporate.departments (department_name, department_code, budget_allocated)
VALUES
    ('Engineering', 'ENG', 500000.00),
    ('Human Resources', 'HR', 120000.00),
    ('Finance', 'FIN', 250000.00),
    ('Sales', 'SALES', 300000.00);