-- =====================================================================================
-- COMPLEX MIGRATION SCRIPT: HR MANAGEMENT SYSTEM SCHEMA, ROLES AND PERMISSIONS
-- This migration is idempotent: existing objects are dropped before recreation
-- =====================================================================================

-- =====================================================================================
-- SECTION 1: CLEAN UP EXISTING TABLES (CHILD TABLES FIRST TO RESPECT DEPENDENCIES)
-- =====================================================================================
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- =====================================================================================
-- SECTION 2: CREATE CORE TABLES
-- =====================================================================================

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    location             VARCHAR(200),
    cost_center_code     VARCHAR(50),
    established_on       DATE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email                  VARCHAR(255) NOT NULL UNIQUE,
    phone_number           VARCHAR(30),
    hire_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                  NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id          INTEGER,
    manager_id              INTEGER,
    employment_status       VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    project_description     TEXT,
    start_date               DATE NOT NULL,
    end_date                 DATE,
    total_budget              NUMERIC(14,2) DEFAULT 0.00,
    department_id             INTEGER,
    project_status              VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at                   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id              INTEGER NOT NULL,
    project_id                INTEGER NOT NULL,
    assigned_role               VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated                 NUMERIC(6,2) DEFAULT 0.00,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    log_id                    SERIAL PRIMARY KEY,
    table_name                  VARCHAR(100) NOT NULL,
    operation_type                VARCHAR(20) NOT NULL,
    changed_by                      VARCHAR(150),
    changed_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_row_data                        TEXT,
    new_row_data                        TEXT
);

-- =====================================================================================
-- SECTION 3: ADD FOREIGN KEY CONSTRAINTS (EXECUTED AS SEPARATE AUTOCOMMIT STATEMENTS)
-- =====================================================================================

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_proj_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_proj_project
    FOREIGN KEY (project_id)
    REFERENCES projects (project_id);

-- =====================================================================================
-- SECTION 4: CREATE SUPPORTING INDEXES FOR PERFORMANCE
-- =====================================================================================

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);

-- =====================================================================================
-- SECTION 5: DROP AND RECREATE APPLICATION ROLES / USERS
-- (DROP OWNED BY statements removed since they are disallowed and also fail
--  when the role does not yet exist; DROP USER IF EXISTS is sufficient here)
-- =====================================================================================

DROP USER IF EXISTS hr_admin_user;
CREATE USER hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP USER IF EXISTS hr_app_user;
CREATE USER hr_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS hr_readonly_user;
CREATE USER hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_managers_role;
CREATE ROLE hr_managers_role NOLOGIN;

DROP ROLE IF EXISTS hr_auditors_role;
CREATE ROLE hr_auditors_role NOLOGIN;

-- =====================================================================================
-- SECTION 6: ASSIGN ROLE MEMBERSHIPS
-- =====================================================================================

GRANT hr_managers_role TO hr_admin_user;
GRANT hr_auditors_role TO hr_readonly_user;

-- =====================================================================================
-- SECTION 7: REVOKE DEFAULT / PUBLIC PRIVILEGES FOR SECURITY HARDENING
-- =====================================================================================

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

-- =====================================================================================
-- SECTION 8: GRANT GRANULAR PERMISSIONS TO APPLICATION USER
-- =====================================================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_app_user;
GRANT SELECT, INSERT ON audit_log TO hr_app_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO hr_app_user;

-- =====================================================================================
-- SECTION 9: GRANT READ-ONLY PERMISSIONS TO REPORTING USER
-- =====================================================================================

GRANT SELECT ON departments TO hr_readonly_user;
GRANT SELECT ON employees TO hr_readonly_user;
GRANT SELECT ON projects TO hr_readonly_user;
GRANT SELECT ON employee_projects TO hr_readonly_user;
GRANT SELECT ON audit_log TO hr_readonly_user;

-- =====================================================================================
-- SECTION 10: GRANT FULL PRIVILEGES TO MANAGERS ROLE AND ADMIN USER
-- =====================================================================================

GRANT ALL PRIVILEGES ON departments TO hr_managers_role;
GRANT ALL PRIVILEGES ON employees TO hr_managers_role;
GRANT ALL PRIVILEGES ON projects TO hr_managers_role;
GRANT ALL PRIVILEGES ON employee_projects TO hr_managers_role;
GRANT ALL PRIVILEGES ON audit_log TO hr_managers_role;

GRANT ALL PRIVILEGES ON departments TO hr_admin_user;
GRANT ALL PRIVILEGES ON employees TO hr_admin_user;
GRANT ALL PRIVILEGES ON projects TO hr_admin_user;
GRANT ALL PRIVILEGES ON employee_projects TO hr_admin_user;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin_user;

-- =====================================================================================
-- SECTION 11: GRANT AUDITORS ROLE SELECT-ONLY VISIBILITY ON AUDIT LOG
-- =====================================================================================

GRANT SELECT ON audit_log TO hr_auditors_role;
GRANT SELECT ON employees TO hr_auditors_role;
GRANT SELECT ON departments TO hr_auditors_role;

-- =====================================================================================
-- END OF MIGRATION SCRIPT
-- =====================================================================================