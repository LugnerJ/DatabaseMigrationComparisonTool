-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, constraints and permission grants
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: CLEAN UP EXISTING ROLES (IF THEY EXIST)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS project_manager_user;
DROP ROLE IF EXISTS read_only_auditor_user;
DROP ROLE IF EXISTS payroll_service_user;

-- ------------------------------------------------------------
-- SECTION 2: CREATE ROLES / USERS WITH STANDARD PASSWORD
-- ------------------------------------------------------------
CREATE ROLE hr_admin_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE project_manager_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE read_only_auditor_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE payroll_service_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

-- ------------------------------------------------------------
-- SECTION 3: DROP EXISTING TABLES (CHILD FIRST, NO CASCADE)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 4: CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_location VARCHAR(200) NOT NULL DEFAULT 'Unknown Location',
    department_budget   NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(120) NOT NULL DEFAULT 'Unassigned',
    base_salary          NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (base_salary >= 0),
    employment_status    VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','INACTIVE','TERMINATED','ON_LEAVE')),
    department_id        INTEGER,
    manager_id            INTEGER,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_description  TEXT,
    start_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date             DATE,
    project_budget       NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    department_id         INTEGER,
    project_status         VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id    INTEGER NOT NULL,
    project_id      INTEGER NOT NULL,
    assigned_role    VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated  NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_allocated >= 0),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salary_history (
    salary_history_id  SERIAL PRIMARY KEY,
    employee_id          INTEGER NOT NULL,
    old_salary            NUMERIC(12,2) NOT NULL CHECK (old_salary >= 0),
    new_salary            NUMERIC(12,2) NOT NULL CHECK (new_salary >= 0),
    change_reason          VARCHAR(255) NOT NULL DEFAULT 'Not specified',
    changed_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_log_id     SERIAL PRIMARY KEY,
    table_name        VARCHAR(100) NOT NULL,
    operation_type     VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by_user      VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_details        TEXT,
    changed_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 5: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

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
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id)
    REFERENCES projects (project_id);

ALTER TABLE salary_history
    ADD CONSTRAINT fk_salary_history_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id);

-- ------------------------------------------------------------
-- SECTION 6: REVOKE DEFAULT PUBLIC ACCESS
-- ------------------------------------------------------------

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON salary_history FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- SECTION 7: GRANT PERMISSIONS TO HR ADMIN USER
-- ------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON salary_history TO hr_admin_user;
GRANT SELECT ON projects TO hr_admin_user;
GRANT SELECT ON employee_projects TO hr_admin_user;
GRANT SELECT, INSERT ON audit_log TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE salary_history_salary_history_id_seq TO hr_admin_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_log_id_seq TO hr_admin_user;

-- ------------------------------------------------------------
-- SECTION 8: GRANT PERMISSIONS TO PROJECT MANAGER USER
-- ------------------------------------------------------------

GRANT SELECT ON departments TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager_user;
GRANT SELECT, INSERT ON audit_log TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_log_id_seq TO project_manager_user;

-- ------------------------------------------------------------
-- SECTION 9: GRANT PERMISSIONS TO READ ONLY AUDITOR USER
-- ------------------------------------------------------------

GRANT SELECT ON departments TO read_only_auditor_user;
GRANT SELECT ON employees TO read_only_auditor_user;
GRANT SELECT ON projects TO read_only_auditor_user;
GRANT SELECT ON employee_projects TO read_only_auditor_user;
GRANT SELECT ON salary_history TO read_only_auditor_user;
GRANT SELECT ON audit_log TO read_only_auditor_user;

-- ------------------------------------------------------------
-- SECTION 10: GRANT PERMISSIONS TO PAYROLL SERVICE USER
-- ------------------------------------------------------------

GRANT SELECT ON employees TO payroll_service_user;
GRANT SELECT, INSERT, UPDATE ON salary_history TO payroll_service_user;
GRANT SELECT, INSERT ON audit_log TO payroll_service_user;
GRANT USAGE, SELECT ON SEQUENCE salary_history_salary_history_id_seq TO payroll_service_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_log_id_seq TO payroll_service_user;