-- ============================================================================
-- Complex Migration Script: HR Management System
-- Creates roles, tables, relationships and grants/revokes permissions
-- Compatible with PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- Drop existing roles if they exist, then recreate them cleanly
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (reverse dependency order)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    id                  SERIAL PRIMARY KEY,
    name                VARCHAR(100) NOT NULL,
    location            VARCHAR(150),
    budget              NUMERIC(14,2) DEFAULT 0.00,
    cost_center_code    VARCHAR(20),
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_name UNIQUE (name)
);

CREATE TABLE employees (
    id                  SERIAL PRIMARY KEY,
    first_name          VARCHAR(60) NOT NULL,
    last_name           VARCHAR(60) NOT NULL,
    email               VARCHAR(120) NOT NULL,
    phone_number        VARCHAR(30),
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    salary              NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employment_status   VARCHAR(20) NOT NULL DEFAULT 'active',
    department_id       INTEGER REFERENCES departments(id) ON DELETE RESTRICT,
    manager_id          INTEGER REFERENCES employees(id) ON DELETE RESTRICT,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_employee_email UNIQUE (email),
    CONSTRAINT chk_employee_salary_positive CHECK (salary >= 0),
    CONSTRAINT chk_employee_status CHECK (employment_status IN ('active', 'inactive', 'terminated', 'on_leave'))
);

CREATE TABLE projects (
    id                  SERIAL PRIMARY KEY,
    name                VARCHAR(150) NOT NULL,
    description         VARCHAR(500),
    start_date          DATE NOT NULL,
    end_date            DATE,
    budget              NUMERIC(14,2) DEFAULT 0.00,
    status              VARCHAR(30) NOT NULL DEFAULT 'planned',
    department_id       INTEGER REFERENCES departments(id) ON DELETE CASCADE,
    project_lead_id     INTEGER REFERENCES employees(id) ON DELETE RESTRICT,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_status CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled'))
);

CREATE TABLE tasks (
    id                  SERIAL PRIMARY KEY,
    title               VARCHAR(200) NOT NULL,
    description         TEXT,
    status              VARCHAR(30) NOT NULL DEFAULT 'pending',
    priority            VARCHAR(20) NOT NULL DEFAULT 'medium',
    due_date            DATE,
    completed_at        TIMESTAMP,
    project_id          INTEGER NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    assigned_to         INTEGER REFERENCES employees(id) ON DELETE RESTRICT,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_task_status CHECK (status IN ('pending', 'in_progress', 'completed', 'blocked', 'cancelled')),
    CONSTRAINT chk_task_priority CHECK (priority IN ('low', 'medium', 'high', 'urgent'))
);

CREATE TABLE employee_projects (
    employee_id         INTEGER NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    project_id          INTEGER NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    role                VARCHAR(60) NOT NULL DEFAULT 'contributor',
    hours_allocated     NUMERIC(6,2) DEFAULT 0.00,
    joined_at           TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    left_at             TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_hours_allocated_positive CHECK (hours_allocated >= 0)
);

CREATE TABLE audit_log (
    id                  SERIAL PRIMARY KEY,
    table_name          VARCHAR(100) NOT NULL,
    operation           VARCHAR(20) NOT NULL,
    changed_by          VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data            TEXT,
    new_data            TEXT,
    CONSTRAINT chk_audit_operation CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);

-- ----------------------------------------------------------------------------
-- SECTION 4: ADDITIONAL COLUMN VIA AUTOCOMMIT ALTER TABLE (new columns only)
-- ----------------------------------------------------------------------------

ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE projects ADD COLUMN external_reference_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6,2) DEFAULT 0.00;

-- ----------------------------------------------------------------------------
-- SECTION 5: INDEXES FOR PERFORMANCE
-- ----------------------------------------------------------------------------

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_tasks_project_id;
CREATE INDEX idx_tasks_project_id ON tasks (project_id);

DROP INDEX IF EXISTS idx_tasks_assigned_to;
CREATE INDEX idx_tasks_assigned_to ON tasks (assigned_to);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ----------------------------------------------------------------------------
-- SECTION 6: PERMISSIONS AND GRANTS
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON SCHEMA public TO hr_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT USAGE ON SCHEMA public TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_writer;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_writer;

GRANT USAGE ON SCHEMA public TO hr_readonly;
GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON tasks TO hr_readonly;
GRANT SELECT ON employee_projects TO hr_readonly;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_readonly;

GRANT USAGE ON SCHEMA public TO hr_auditor;
GRANT SELECT, INSERT ON audit_log TO hr_auditor;
GRANT SELECT ON departments TO hr_auditor;
GRANT SELECT ON employees TO hr_auditor;
GRANT SELECT ON projects TO hr_auditor;
GRANT SELECT ON tasks TO hr_auditor;
REVOKE INSERT, UPDATE, DELETE ON employees FROM hr_auditor;
REVOKE INSERT, UPDATE, DELETE ON projects FROM hr_auditor;

-- ----------------------------------------------------------------------------
-- SECTION 7: REVOKE PUBLIC DEFAULT ACCESS FOR SECURITY HARDENING
-- ----------------------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;