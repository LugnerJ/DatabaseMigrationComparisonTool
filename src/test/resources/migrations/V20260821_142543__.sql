-- ============================================================
-- COMPLEX MULTI-STEP MIGRATION SCRIPT
-- Creates a new database, multiple tables, roles/users and
-- configures fine-grained permissions across the schema.
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: Fresh database for this migration cycle
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_operations_db;
CREATE DATABASE company_operations_db;
COMMIT;

-- ------------------------------------------------------------
-- STEP 1: Clean slate for roles/users (recreate if exists)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS project_manager;
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS auditor_user;
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_group;
CREATE ROLE app_readonly_group WITH NOLOGIN;

GRANT app_readonly_group TO auditor_user;
COMMIT;

-- ------------------------------------------------------------
-- STEP 2: Clean slate for tables (drop dependents first)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

-- ------------------------------------------------------------
-- STEP 3: Core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id     SERIAL PRIMARY KEY,
    department_name   VARCHAR(100) NOT NULL UNIQUE,
    department_code   VARCHAR(10)  NOT NULL,
    location          VARCHAR(150),
    established_on    DATE,
    created_at         TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id       SERIAL PRIMARY KEY,
    first_name        VARCHAR(50)  NOT NULL,
    last_name         VARCHAR(50)  NOT NULL,
    email              VARCHAR(120) NOT NULL UNIQUE,
    phone_number       VARCHAR(30),
    department_id      INTEGER,
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    salary             NUMERIC(12,2) NOT NULL DEFAULT 0,
    manager_id         INTEGER,
    is_active          BOOLEAN DEFAULT TRUE,
    created_at          TIMESTAMP DEFAULT NOW()
);

CREATE TABLE projects (
    project_id         SERIAL PRIMARY KEY,
    project_name        VARCHAR(150) NOT NULL,
    description          TEXT,
    department_id        INTEGER,
    start_date            DATE NOT NULL,
    end_date              DATE,
    budget                 NUMERIC(14,2) NOT NULL DEFAULT 0,
    status                 VARCHAR(30) DEFAULT 'PLANNED',
    created_at              TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_id       INTEGER NOT NULL,
    project_id        INTEGER NOT NULL,
    role_on_project    VARCHAR(80) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date       DATE DEFAULT CURRENT_DATE,
    hours_allocated      NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    log_id             BIGSERIAL PRIMARY KEY,
    table_name          VARCHAR(60) NOT NULL,
    operation            VARCHAR(15) NOT NULL,
    changed_by           VARCHAR(80) NOT NULL,
    changed_at            TIMESTAMP DEFAULT NOW(),
    old_data              TEXT,
    new_data              TEXT
);
COMMIT;

-- ------------------------------------------------------------
-- STEP 4: Relationships (foreign keys via ALTER TABLE, autocommit)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);
COMMIT;

-- ------------------------------------------------------------
-- STEP 5: Supporting indexes (drop then create for idempotency)
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

DROP INDEX IF EXISTS idx_empproj_project_id;
CREATE INDEX idx_empproj_project_id ON employee_projects (project_id);
COMMIT;

-- ------------------------------------------------------------
-- STEP 6: Seed reference data
-- ------------------------------------------------------------
INSERT INTO departments (department_name, department_code, location, established_on)
VALUES
    ('Human Resources', 'HR', 'Building A - Floor 2', '2010-01-15'),
    ('Engineering',      'ENG', 'Building B - Floor 4', '2008-06-01'),
    ('Finance',           'FIN', 'Building A - Floor 3', '2009-03-22'),
    ('Project Management','PMO', 'Building C - Floor 1', '2012-11-10');
COMMIT;

-- ------------------------------------------------------------
-- STEP 7: Permission management
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON departments, employees, projects, employee_projects, audit_log
    FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO hr_admin, project_manager, auditor_user, app_readonly_group;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees TO hr_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON projects, employee_projects TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager;

GRANT SELECT ON departments, employees, projects, employee_projects, audit_log TO app_readonly_group;

GRANT INSERT, SELECT ON audit_log TO hr_admin, project_manager;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO hr_admin, project_manager;

GRANT SELECT ON audit_log TO auditor_user;
COMMIT;