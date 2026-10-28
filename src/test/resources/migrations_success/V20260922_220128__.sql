-- =====================================================================
-- MIGRATION: HR Management System - Full Schema, Roles and Permissions
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. ROLE / USER MANAGEMENT
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_reader;
CREATE ROLE hr_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- 2. DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER, NO CASCADE)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- 3. TABLE: departments
-- ---------------------------------------------------------------------
CREATE TABLE departments (
    department_id            SERIAL PRIMARY KEY,
    department_name          VARCHAR(100) NOT NULL UNIQUE,
    department_code          CHAR(5) NOT NULL UNIQUE,
    description              TEXT,
    annual_budget             NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 4. TABLE: employees
-- ---------------------------------------------------------------------
CREATE TABLE employees (
    employee_id              BIGSERIAL PRIMARY KEY,
    department_id            INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    manager_id                BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    first_name               VARCHAR(60) NOT NULL,
    last_name                VARCHAR(60) NOT NULL,
    email                     VARCHAR(150) NOT NULL UNIQUE,
    phone_number              VARCHAR(20),
    hire_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title                 VARCHAR(80) NOT NULL,
    salary                    NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    is_active                 BOOLEAN NOT NULL DEFAULT TRUE,
    created_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 5. TABLE: projects
-- ---------------------------------------------------------------------
CREATE TABLE projects (
    project_id                 SERIAL PRIMARY KEY,
    project_name                VARCHAR(150) NOT NULL,
    project_code                 VARCHAR(20) NOT NULL UNIQUE,
    department_id                INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    lead_employee_id              BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    start_date                    DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                      DATE,
    status                         VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','IN_PROGRESS','ON_HOLD','COMPLETED','CANCELLED')),
    total_budget                   NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_budget >= 0),
    created_at                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- ---------------------------------------------------------------------
-- 6. TABLE: employee_projects (many-to-many junction table)
-- ---------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id                    BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id                     INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role_on_project                 VARCHAR(60) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage            NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_at                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

-- ---------------------------------------------------------------------
-- 7. TABLE: tasks
-- ---------------------------------------------------------------------
CREATE TABLE tasks (
    task_id                          BIGSERIAL PRIMARY KEY,
    project_id                        INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_to                       BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    task_title                         VARCHAR(200) NOT NULL,
    task_description                   TEXT,
    priority                            VARCHAR(20) NOT NULL DEFAULT 'MEDIUM' CHECK (priority IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    status                               VARCHAR(30) NOT NULL DEFAULT 'OPEN' CHECK (status IN ('OPEN','IN_PROGRESS','BLOCKED','DONE','CANCELLED')),
    due_date                             DATE,
    estimated_hours                      NUMERIC(6,2) CHECK (estimated_hours >= 0),
    created_at                            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 8. TABLE: audit_log
-- ---------------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id                              BIGSERIAL PRIMARY KEY,
    table_name                             VARCHAR(60) NOT NULL,
    record_id                               BIGINT NOT NULL,
    action_type                              VARCHAR(20) NOT NULL CHECK (action_type IN ('INSERT','UPDATE','DELETE')),
    changed_by                               BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    change_description                        TEXT,
    changed_at                                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 9. ADDITIONAL COLUMN (demonstrating ALTER TABLE usage, no check constraint on existing column)
-- ---------------------------------------------------------------------
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN notes TEXT;

-- ---------------------------------------------------------------------
-- 10. INDEXES FOR PERFORMANCE
-- ---------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_audit_log_table_record ON audit_log(table_name, record_id);

-- ---------------------------------------------------------------------
-- 11. PERMISSIONS: hr_admin (full control)
-- ---------------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON tasks TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;

-- ---------------------------------------------------------------------
-- 12. PERMISSIONS: hr_writer (read/write, no delete on audit_log)
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO hr_writer;
GRANT SELECT, INSERT ON audit_log TO hr_writer;

-- ---------------------------------------------------------------------
-- 13. PERMISSIONS: hr_reader (read only)
-- ---------------------------------------------------------------------
GRANT SELECT ON departments TO hr_reader;
GRANT SELECT ON employees TO hr_reader;
GRANT SELECT ON projects TO hr_reader;
GRANT SELECT ON employee_projects TO hr_reader;
GRANT SELECT ON tasks TO hr_reader;

-- ---------------------------------------------------------------------
-- 14. PERMISSIONS: hr_auditor (audit_log focused access)
-- ---------------------------------------------------------------------
GRANT SELECT ON employees TO hr_auditor;
GRANT SELECT ON projects TO hr_auditor;
GRANT SELECT, INSERT ON audit_log TO hr_auditor;

-- ---------------------------------------------------------------------
-- 15. REVOKE DEFAULT PUBLIC ACCESS FOR SECURITY HARDENING
-- ---------------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;