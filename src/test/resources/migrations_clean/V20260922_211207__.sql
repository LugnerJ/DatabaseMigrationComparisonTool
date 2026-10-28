-- ============================================================
-- COMPLEX MIGRATION SCRIPT: Company Management System
-- Creates users, tables, relationships, and permission structure
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: USER MANAGEMENT
-- Drop existing users if they exist, then recreate them
-- ------------------------------------------------------------
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS data_entry;

CREATE USER hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (reverse dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ------------------------------------------------------------

-- Departments table
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL,
    location VARCHAR(200),
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget NUMERIC(14,2) DEFAULT 0.00 CHECK (annual_budget >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- Roles table
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    permission_level SMALLINT NOT NULL DEFAULT 1 CHECK (permission_level BETWEEN 1 AND 10),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- Employees table
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES roles(role_id),
    manager_id INTEGER,
    employee_metadata JSONB DEFAULT '{}'::jsonb,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- Projects table
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    budget NUMERIC(14,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- Employee-Projects junction table
CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_on_project VARCHAR(100),
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

-- Tasks table
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority SMALLINT NOT NULL DEFAULT 3 CHECK (priority BETWEEN 1 AND 5),
    due_date DATE,
    task_status VARCHAR(50) NOT NULL DEFAULT 'OPEN' CHECK (task_status IN ('OPEN','IN_PROGRESS','DONE','BLOCKED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

-- Audit log table
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data JSONB,
    new_data JSONB
);

-- ------------------------------------------------------------
-- SECTION 4: ADDITIONAL SCHEMA ADJUSTMENTS (autocommit ALTER TABLE)
-- No check constraints are added to existing columns here
-- ------------------------------------------------------------
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN priority_level SMALLINT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6,2) DEFAULT 0;
ALTER TABLE audit_log ADD COLUMN client_reference VARCHAR(100);

-- ------------------------------------------------------------
-- SECTION 5: PERMISSION MANAGEMENT
-- ------------------------------------------------------------

-- Revoke all existing privileges first for a clean baseline
REVOKE ALL PRIVILEGES ON departments FROM hr_admin, report_viewer, data_entry;
REVOKE ALL PRIVILEGES ON roles FROM hr_admin, report_viewer, data_entry;
REVOKE ALL PRIVILEGES ON employees FROM hr_admin, report_viewer, data_entry;
REVOKE ALL PRIVILEGES ON projects FROM hr_admin, report_viewer, data_entry;
REVOKE ALL PRIVILEGES ON employee_projects FROM hr_admin, report_viewer, data_entry;
REVOKE ALL PRIVILEGES ON tasks FROM hr_admin, report_viewer, data_entry;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_admin, report_viewer, data_entry;

-- Grant schema usage to all application users
GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO report_viewer;
GRANT USAGE ON SCHEMA public TO data_entry;

-- hr_admin: full administrative access across all tables
GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON roles TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON tasks TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

-- report_viewer: read-only access to business tables
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON roles TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON employee_projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;

-- data_entry: limited write access to operational tables
GRANT SELECT, INSERT, UPDATE ON employees TO data_entry;
GRANT SELECT, INSERT, UPDATE ON projects TO data_entry;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO data_entry;
GRANT SELECT, INSERT, UPDATE ON tasks TO data_entry;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_entry;

-- Explicitly restrict data_entry and report_viewer from sensitive audit data
REVOKE ALL PRIVILEGES ON audit_log FROM data_entry;
REVOKE ALL PRIVILEGES ON audit_log FROM report_viewer;

-- Explicitly restrict deletion rights for non-admin roles
REVOKE DELETE ON departments FROM report_viewer, data_entry;
REVOKE DELETE ON roles FROM report_viewer, data_entry;
REVOKE DELETE ON employees FROM report_viewer, data_entry;
REVOKE DELETE ON projects FROM report_viewer, data_entry;
REVOKE DELETE ON employee_projects FROM report_viewer, data_entry;
REVOKE DELETE ON tasks FROM report_viewer, data_entry;