-- ============================================================
-- COMPLEX MIGRATION: HR MANAGEMENT SYSTEM
-- Creates roles, schema, tables, relationships and permissions
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing roles (idempotent recreation)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readwrite_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_auditor_role;

CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 2: Recreate schema cleanly
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr_management CASCADE;
CREATE SCHEMA hr_management;

-- ------------------------------------------------------------
-- STEP 3: Drop and recreate core tables
-- ------------------------------------------------------------

DROP TABLE IF EXISTS hr_management.audit_log CASCADE;
DROP TABLE IF EXISTS hr_management.salary_history CASCADE;
DROP TABLE IF EXISTS hr_management.assignments CASCADE;
DROP TABLE IF EXISTS hr_management.tasks CASCADE;
DROP TABLE IF EXISTS hr_management.projects CASCADE;
DROP TABLE IF EXISTS hr_management.employees CASCADE;
DROP TABLE IF EXISTS hr_management.departments CASCADE;

CREATE TABLE hr_management.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(6) NOT NULL UNIQUE,
    location_city VARCHAR(100) NOT NULL DEFAULT 'Unknown',
    location_country VARCHAR(100) NOT NULL DEFAULT 'Unknown',
    annual_budget NUMERIC(18,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL DEFAULT 'Employee',
    base_salary NUMERIC(14,2) NOT NULL CHECK (base_salary >= 0),
    manager_id BIGINT,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','INACTIVE','TERMINATED','ON_LEAVE')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.projects (
    project_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_budget NUMERIC(18,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    project_status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    task_name VARCHAR(200) NOT NULL,
    task_description TEXT,
    priority VARCHAR(10) NOT NULL DEFAULT 'MEDIUM' CHECK (priority IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    estimated_hours NUMERIC(8,2) NOT NULL DEFAULT 0.00 CHECK (estimated_hours >= 0),
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    task_id BIGINT NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_logged NUMERIC(8,2) NOT NULL DEFAULT 0.00 CHECK (hours_logged >= 0),
    assignment_notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.salary_history (
    history_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    previous_salary NUMERIC(14,2) NOT NULL CHECK (previous_salary >= 0),
    new_salary NUMERIC(14,2) NOT NULL CHECK (new_salary >= 0),
    change_reason VARCHAR(255) NOT NULL DEFAULT 'Not specified',
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ------------------------------------------------------------
-- STEP 4: Foreign key relationships (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr_management.departments (department_id) ON DELETE RESTRICT;

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr_management.employees (employee_id) ON DELETE RESTRICT;

ALTER TABLE hr_management.projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES hr_management.departments (department_id) ON DELETE RESTRICT;

ALTER TABLE hr_management.tasks
    ADD CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES hr_management.projects (project_id) ON DELETE CASCADE;

ALTER TABLE hr_management.assignments
    ADD CONSTRAINT fk_assignments_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees (employee_id) ON DELETE CASCADE;

ALTER TABLE hr_management.assignments
    ADD CONSTRAINT fk_assignments_task FOREIGN KEY (task_id) REFERENCES hr_management.tasks (task_id) ON DELETE CASCADE;

ALTER TABLE hr_management.salary_history
    ADD CONSTRAINT fk_salary_history_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees (employee_id) ON DELETE CASCADE;

-- ------------------------------------------------------------
-- STEP 5: Indexes to support common query patterns
-- ------------------------------------------------------------

CREATE INDEX idx_employees_department_id ON hr_management.employees (department_id);
CREATE INDEX idx_employees_manager_id ON hr_management.employees (manager_id);
CREATE INDEX idx_projects_department_id ON hr_management.projects (department_id);
CREATE INDEX idx_tasks_project_id ON hr_management.tasks (project_id);
CREATE INDEX idx_assignments_employee_id ON hr_management.assignments (employee_id);
CREATE INDEX idx_assignments_task_id ON hr_management.assignments (task_id);
CREATE INDEX idx_salary_history_employee_id ON hr_management.salary_history (employee_id);
CREATE INDEX idx_audit_log_table_name ON hr_management.audit_log (table_name);

-- ------------------------------------------------------------
-- STEP 6: Revoke default public access
-- ------------------------------------------------------------

REVOKE ALL ON SCHEMA hr_management FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA hr_management FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA hr_management FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 7: Grant schema usage to roles
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA hr_management TO hr_admin_role;
GRANT USAGE ON SCHEMA hr_management TO hr_readwrite_role;
GRANT USAGE ON SCHEMA hr_management TO hr_readonly_role;
GRANT USAGE ON SCHEMA hr_management TO hr_auditor_role;

-- ------------------------------------------------------------
-- STEP 8: Admin role - full privileges on everything
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin_role;

-- ------------------------------------------------------------
-- STEP 9: Read-write role - operational access, no audit control
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.departments TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.employees TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.projects TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.tasks TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.assignments TO hr_readwrite_role;
GRANT SELECT, INSERT ON hr_management.salary_history TO hr_readwrite_role;
GRANT SELECT ON hr_management.audit_log TO hr_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_readwrite_role;

-- ------------------------------------------------------------
-- STEP 10: Read-only role - reporting access only
-- ------------------------------------------------------------

GRANT SELECT ON hr_management.departments TO hr_readonly_role;
GRANT SELECT ON hr_management.employees TO hr_readonly_role;
GRANT SELECT ON hr_management.projects TO hr_readonly_role;
GRANT SELECT ON hr_management.tasks TO hr_readonly_role;
GRANT SELECT ON hr_management.assignments TO hr_readonly_role;
GRANT SELECT ON hr_management.salary_history TO hr_readonly_role;

-- ------------------------------------------------------------
-- STEP 11: Auditor role - full read on audit and salary data only
-- ------------------------------------------------------------

GRANT SELECT ON hr_management.audit_log TO hr_auditor_role;
GRANT SELECT ON hr_management.salary_history TO hr_auditor_role;
GRANT SELECT ON hr_management.employees TO hr_auditor_role;
GRANT SELECT ON hr_management.departments TO hr_auditor_role;

-- ------------------------------------------------------------
-- STEP 12: Explicit revocation to enforce least privilege
-- ------------------------------------------------------------

REVOKE INSERT, UPDATE, DELETE ON hr_management.audit_log FROM hr_readwrite_role;
REVOKE INSERT, UPDATE, DELETE ON hr_management.salary_history FROM hr_readonly_role;
REVOKE ALL ON hr_management.audit_log FROM hr_readonly_role;
REVOKE ALL ON hr_management.tasks FROM hr_auditor_role;
REVOKE ALL ON hr_management.projects FROM hr_auditor_role;
REVOKE ALL ON hr_management.assignments FROM hr_auditor_role;