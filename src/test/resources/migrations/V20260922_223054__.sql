-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships and permission grants
-- Designed to be re-runnable (idempotent) on PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Clean up existing roles before recreating them
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_auditor;

-- ------------------------------------------------------------
-- STEP 2: Create fresh roles with secure default password
-- ------------------------------------------------------------
CREATE ROLE app_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB;

CREATE ROLE app_readwrite
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_auditor
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: Drop dependent tables first (reverse dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 4: Create base table - departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id           SERIAL PRIMARY KEY,
    department_name         VARCHAR(150)        NOT NULL,
    department_code         VARCHAR(20)         NOT NULL,
    department_description  TEXT,
    department_location     VARCHAR(255),
    department_budget       NUMERIC(14,2)       DEFAULT 0.00,
    is_active                BOOLEAN            DEFAULT TRUE,
    created_at               TIMESTAMP          DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP          DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Create base table - projects
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id              SERIAL PRIMARY KEY,
    project_name            VARCHAR(200)        NOT NULL,
    project_code             VARCHAR(30)        NOT NULL,
    project_description      TEXT,
    project_start_date       DATE,
    project_end_date         DATE,
    project_status           VARCHAR(50)        DEFAULT 'PLANNED',
    project_budget           NUMERIC(14,2)      DEFAULT 0.00,
    department_id            INTEGER,
    created_at                TIMESTAMP         DEFAULT CURRENT_TIMESTAMP,
    updated_at                TIMESTAMP         DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: Create base table - employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id              SERIAL PRIMARY KEY,
    first_name               VARCHAR(100)       NOT NULL,
    last_name                VARCHAR(100)       NOT NULL,
    email_address             VARCHAR(255)      NOT NULL UNIQUE,
    phone_number              VARCHAR(30),
    hire_date                 DATE              NOT NULL,
    job_title                 VARCHAR(150),
    salary                     NUMERIC(12,2)    DEFAULT 0.00,
    department_id              INTEGER,
    manager_id                  INTEGER,
    is_active                    BOOLEAN        DEFAULT TRUE,
    created_at                    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
    updated_at                    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 7: Create junction table - employee_projects
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id      SERIAL PRIMARY KEY,
    employee_id               INTEGER           NOT NULL,
    project_id                 INTEGER          NOT NULL,
    role_on_project             VARCHAR(100),
    assigned_hours_per_week      NUMERIC(5,2)   DEFAULT 0.0,
    assignment_start_date         DATE,
    assignment_end_date            DATE,
    created_at                      TIMESTAMP   DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 8: Create audit table - audit_log
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id                 SERIAL PRIMARY KEY,
    table_name                VARCHAR(100)      NOT NULL,
    operation_type              VARCHAR(20)     NOT NULL,
    changed_by                   VARCHAR(150),
    changed_at                    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
    old_data                       TEXT,
    new_data                        TEXT
);

-- ------------------------------------------------------------
-- STEP 9: Add foreign key relationships (autocommit, no checks)
-- ------------------------------------------------------------
ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id)
    REFERENCES projects (project_id);

-- ------------------------------------------------------------
-- STEP 10: Grant schema usage to all application roles
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_auditor;

-- ------------------------------------------------------------
-- STEP 11: Grant full privileges to admin role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

-- ------------------------------------------------------------
-- STEP 12: Grant read/write privileges to readwrite role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

-- ------------------------------------------------------------
-- STEP 13: Grant read-only privileges to readonly role
-- ------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ------------------------------------------------------------
-- STEP 14: Grant auditor role read access to audit related data
-- ------------------------------------------------------------
GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON employee_projects TO app_auditor;

-- ------------------------------------------------------------
-- STEP 15: Revoke unnecessary public privileges for security
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;