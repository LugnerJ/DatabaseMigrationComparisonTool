-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a small HR/Project management schema with roles and permissions
-- Safe to re-run: existing objects are dropped before creation
-- ============================================================================

-- ----------------------------------------------------------------------------
-- STEP 1: DROP EXISTING TABLES (in dependency-safe order, no CASCADE used)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- STEP 2: CREATE TABLE departments
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    location            VARCHAR(200),
    cost_center_code    VARCHAR(50),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- STEP 3: CREATE TABLE employees
-- ----------------------------------------------------------------------------
CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email               VARCHAR(255) NOT NULL UNIQUE,
    phone_number        VARCHAR(30),
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    salary              NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (salary >= 0),
    department_id       INTEGER REFERENCES departments (department_id),
    manager_id          INTEGER REFERENCES employees (employee_id),
    employment_status   VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- STEP 4: CREATE TABLE projects
-- ----------------------------------------------------------------------------
CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name        VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date            DATE,
    budget              NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    department_id       INTEGER REFERENCES departments (department_id),
    project_status      VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- ----------------------------------------------------------------------------
-- STEP 5: CREATE TABLE employee_projects (many-to-many)
-- ----------------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id         INTEGER NOT NULL REFERENCES employees (employee_id),
    project_id          INTEGER NOT NULL REFERENCES projects (project_id),
    role_in_project     VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated     NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_allocated >= 0),
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- STEP 6: CREATE TABLE audit_log
-- ----------------------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id            BIGSERIAL PRIMARY KEY,
    table_name          VARCHAR(100) NOT NULL,
    operation_type      VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by          VARCHAR(150),
    changed_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data            TEXT,
    new_data            TEXT
);

-- ----------------------------------------------------------------------------
-- STEP 7: INDEXES (drop then create to be idempotent)
-- ----------------------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ----------------------------------------------------------------------------
-- STEP 8: ALTER TABLE examples (non-view relations only, autocommit statements)
-- ----------------------------------------------------------------------------
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(150);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_reference VARCHAR(100);

-- ----------------------------------------------------------------------------
-- STEP 9: DROP EXISTING ROLES/USERS BEFORE RE-CREATING THEM
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_editor_user;

-- ----------------------------------------------------------------------------
-- STEP 10: CREATE ROLES/USERS
-- ----------------------------------------------------------------------------
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- STEP 11: REVOKE DEFAULT PUBLIC PRIVILEGES FOR SAFETY
-- ----------------------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- STEP 12: GRANT FULL PRIVILEGES TO ADMIN ROLE
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO hr_admin_user;
GRANT ALL PRIVILEGES ON employees TO hr_admin_user;
GRANT ALL PRIVILEGES ON projects TO hr_admin_user;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin_user;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

-- ----------------------------------------------------------------------------
-- STEP 13: GRANT READ-ONLY PRIVILEGES
-- ----------------------------------------------------------------------------
GRANT SELECT ON departments TO hr_readonly_user;
GRANT SELECT ON employees TO hr_readonly_user;
GRANT SELECT ON projects TO hr_readonly_user;
GRANT SELECT ON employee_projects TO hr_readonly_user;
GRANT SELECT ON audit_log TO hr_readonly_user;

-- ----------------------------------------------------------------------------
-- STEP 14: GRANT EDITOR PRIVILEGES (READ/WRITE, NO DELETE ON CORE TABLES)
-- ----------------------------------------------------------------------------
GRANT SELECT ON departments TO hr_editor_user;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_editor_user;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_editor_user;
GRANT SELECT, INSERT ON audit_log TO hr_editor_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_editor_user;

-- ----------------------------------------------------------------------------
-- STEP 15: SEED SOME BASELINE DATA
-- ----------------------------------------------------------------------------
INSERT INTO departments (department_name, location, cost_center_code, is_active)
VALUES
    ('Human Resources', 'Berlin Headquarters', 'CC-1001', TRUE),
    ('Engineering', 'Remote / Global', 'CC-2002', TRUE),
    ('Finance', 'Frankfurt Office', 'CC-3003', TRUE),
    ('Sales', 'Munich Office', 'CC-4004', TRUE);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, employment_status)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@example.com', '2020-01-15', 65000.00, 1, 'ACTIVE'),
    ('Lukas', 'Meyer', 'lukas.meyer@example.com', '2019-03-10', 72000.00, 2, 'ACTIVE'),
    ('Sophie', 'Fischer', 'sophie.fischer@example.com', '2021-07-01', 58000.00, 3, 'ACTIVE'),
    ('Max', 'Wagner', 'max.wagner@example.com', '2018-11-20', 81000.00, 2, 'ON_LEAVE');

INSERT INTO projects (project_name, project_description, start_date, end_date, budget, department_id, project_status)
VALUES
    ('Payroll System Upgrade', 'Modernizing the internal payroll processing system', '2023-01-01', '2023-12-31', 150000.00, 1, 'IN_PROGRESS'),
    ('Cloud Migration Initiative', 'Migrating on-premise infrastructure to the cloud', '2022-06-01', '2023-06-01', 500000.00, 2, 'COMPLETED'),
    ('Quarterly Financial Audit', 'Comprehensive audit of quarterly financial statements', '2023-04-01', NULL, 75000.00, 3, 'PLANNED');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated)
VALUES
    (1, 1, 'PROJECT_LEAD', 120.00),
    (2, 2, 'TECH_LEAD', 300.00),
    (3, 3, 'AUDITOR', 80.00),
    (4, 2, 'CONTRIBUTOR', 200.00);

INSERT INTO audit_log (table_name, operation_type, changed_by, old_data, new_data)
VALUES
    ('employees', 'INSERT', 'system_migration', NULL, 'Initial seed data inserted'),
    ('projects', 'INSERT', 'system_migration', NULL, 'Initial seed data inserted'),
    ('departments', 'INSERT', 'system_migration', NULL, 'Initial seed data inserted');