-- ============================================================
-- Migration: Complex schema with tables, roles and permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- 1. Clean up existing roles (idempotent) and recreate them
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_app_user;

CREATE ROLE hr_admin_role WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 50;

CREATE ROLE hr_readonly_role WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 20;

CREATE ROLE hr_app_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    CONNECTION LIMIT 100;

-- ------------------------------------------------------------
-- 2. Drop existing tables (idempotent), respecting dependency
--    order (children first)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- 3. Create base table: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL UNIQUE,
    department_location VARCHAR(255),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 4. Create table: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id       BIGSERIAL PRIMARY KEY,
    first_name        VARCHAR(100) NOT NULL,
    last_name         VARCHAR(100) NOT NULL,
    email_address     VARCHAR(255) NOT NULL UNIQUE,
    phone_number      VARCHAR(30),
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title         VARCHAR(150) NOT NULL,
    department_id     BIGINT REFERENCES departments (department_id) ON DELETE RESTRICT,
    manager_id        BIGINT REFERENCES employees (employee_id) ON DELETE RESTRICT,
    base_salary       NUMERIC(12, 2) NOT NULL DEFAULT 0,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 5. Create table: projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id        BIGSERIAL PRIMARY KEY,
    project_name      VARCHAR(200) NOT NULL,
    project_code      VARCHAR(50) NOT NULL UNIQUE,
    department_id     BIGINT REFERENCES departments (department_id) ON DELETE CASCADE,
    project_budget    NUMERIC(14, 2) NOT NULL DEFAULT 0,
    start_date        DATE NOT NULL,
    end_date          DATE,
    project_status    VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 6. Create table: project_assignments (junction table)
-- ------------------------------------------------------------
CREATE TABLE project_assignments (
    assignment_id     BIGSERIAL PRIMARY KEY,
    project_id        BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    employee_id       BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    assigned_role     VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percent NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date   DATE,
    created_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_project_employee UNIQUE (project_id, employee_id)
);

-- ------------------------------------------------------------
-- 7. Create table: salaries_history
-- ------------------------------------------------------------
CREATE TABLE salaries_history (
    history_id       BIGSERIAL PRIMARY KEY,
    employee_id      BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    old_salary       NUMERIC(12, 2) NOT NULL,
    new_salary       NUMERIC(12, 2) NOT NULL,
    change_reason    VARCHAR(255),
    changed_by       VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 8. Create table: audit_logs
-- ------------------------------------------------------------
CREATE TABLE audit_logs (
    log_id           BIGSERIAL PRIMARY KEY,
    table_name       VARCHAR(100) NOT NULL,
    operation_type   VARCHAR(20) NOT NULL,
    record_id        BIGINT,
    performed_by     VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    performed_at     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    additional_info  TEXT
);

-- ------------------------------------------------------------
-- 9. Additional indexes for performance
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_assignments_project_id ON project_assignments (project_id);
CREATE INDEX idx_assignments_employee_id ON project_assignments (employee_id);
CREATE INDEX idx_salaries_history_employee_id ON salaries_history (employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs (table_name);

-- ------------------------------------------------------------
-- 10. Alter existing columns (AUTOCOMMIT-safe, no check constraints)
-- ------------------------------------------------------------
ALTER TABLE employees ALTER COLUMN employment_status SET DEFAULT 'ACTIVE';
ALTER TABLE projects ALTER COLUMN project_status SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;

-- ------------------------------------------------------------
-- 11. Grant schema level usage privileges
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin_role;
GRANT USAGE ON SCHEMA public TO hr_readonly_role;
GRANT USAGE ON SCHEMA public TO hr_app_user;

-- ------------------------------------------------------------
-- 12. Grant full privileges to admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE departments TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE salaries_history TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO hr_admin_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_role;

-- ------------------------------------------------------------
-- 13. Grant read-only privileges to readonly role
-- ------------------------------------------------------------
GRANT SELECT ON TABLE departments TO hr_readonly_role;
GRANT SELECT ON TABLE employees TO hr_readonly_role;
GRANT SELECT ON TABLE projects TO hr_readonly_role;
GRANT SELECT ON TABLE project_assignments TO hr_readonly_role;
GRANT SELECT ON TABLE salaries_history TO hr_readonly_role;
GRANT SELECT ON TABLE audit_logs TO hr_readonly_role;

-- ------------------------------------------------------------
-- 14. Grant limited CRUD privileges to application user role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO hr_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO hr_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO hr_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO hr_app_user;
GRANT SELECT, INSERT ON TABLE salaries_history TO hr_app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO hr_app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_app_user;

-- ------------------------------------------------------------
-- 15. Revoke direct write access to sensitive tables from readonly role
-- ------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON TABLE salaries_history FROM hr_readonly_role;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_logs FROM hr_readonly_role;

-- ------------------------------------------------------------
-- 16. Seed baseline department data
-- ------------------------------------------------------------
INSERT INTO departments (department_name, department_code, department_location, is_active)
VALUES
    ('Human Resources', 'HR001', 'Building A, Floor 1', TRUE),
    ('Engineering', 'ENG001', 'Building B, Floor 3', TRUE),
    ('Finance', 'FIN001', 'Building A, Floor 2', TRUE),
    ('Sales', 'SAL001', 'Building C, Floor 1', TRUE),
    ('Research and Development', 'RND001', 'Building D, Floor 4', TRUE);