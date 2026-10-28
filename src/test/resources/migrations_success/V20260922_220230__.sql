-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates HR management schema objects, roles, users and permission grants
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEANUP OF EXISTING TABLES (CHILD -> PARENT ORDER)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- SECTION 2: TABLE CREATION - DEPARTMENTS
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    location              VARCHAR(200),
    cost_center_code      VARCHAR(50),
    is_active_department  BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT now(),
    updated_at            TIMESTAMP NOT NULL DEFAULT now()
);

-- ----------------------------------------------------------------------------
-- SECTION 3: TABLE CREATION - EMPLOYEES
-- ----------------------------------------------------------------------------
CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    email                   VARCHAR(255) NOT NULL UNIQUE,
    phone_number            VARCHAR(30),
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                  NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id           INTEGER,
    manager_id              INTEGER,
    is_active               BOOLEAN NOT NULL DEFAULT TRUE,
    employment_type         VARCHAR(50) NOT NULL DEFAULT 'FULL_TIME',
    created_at              TIMESTAMP NOT NULL DEFAULT now(),
    updated_at              TIMESTAMP NOT NULL DEFAULT now()
);

-- ----------------------------------------------------------------------------
-- SECTION 4: TABLE CREATION - PROJECTS
-- ----------------------------------------------------------------------------
CREATE TABLE projects (
    project_id             SERIAL PRIMARY KEY,
    project_name            VARCHAR(200) NOT NULL,
    project_description      TEXT,
    start_date               DATE,
    end_date                 DATE,
    budget                   NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id            INTEGER,
    project_status            VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at                TIMESTAMP NOT NULL DEFAULT now(),
    updated_at                TIMESTAMP NOT NULL DEFAULT now()
);

-- ----------------------------------------------------------------------------
-- SECTION 5: TABLE CREATION - EMPLOYEE_PROJECTS (JUNCTION TABLE)
-- ----------------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id            INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_in_project         VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage    NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at              TIMESTAMP NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- SECTION 6: TABLE CREATION - AUDIT LOG
-- ----------------------------------------------------------------------------
CREATE TABLE audit_log (
    log_id                 BIGSERIAL PRIMARY KEY,
    table_name              VARCHAR(100) NOT NULL,
    operation_type           VARCHAR(20) NOT NULL,
    changed_by_user          VARCHAR(100),
    changed_at               TIMESTAMP NOT NULL DEFAULT now(),
    old_row_data             TEXT,
    new_row_data             TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 7: FOREIGN KEY CONSTRAINTS (STANDALONE AUTOCOMMIT ALTER STATEMENTS)
-- ----------------------------------------------------------------------------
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
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ----------------------------------------------------------------------------
-- SECTION 8: CLEANUP OF EXISTING LOGIN USERS
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_readwrite_user;
DROP ROLE IF EXISTS hr_reporting_user;

-- ----------------------------------------------------------------------------
-- SECTION 9: CLEANUP OF EXISTING GROUP ROLES
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_readwrite_role;
DROP ROLE IF EXISTS hr_reporting_role;

-- ----------------------------------------------------------------------------
-- SECTION 10: CREATE GROUP ROLES (NO LOGIN)
-- ----------------------------------------------------------------------------
CREATE ROLE hr_admin_role NOLOGIN;
CREATE ROLE hr_readonly_role NOLOGIN;
CREATE ROLE hr_readwrite_role NOLOGIN;
CREATE ROLE hr_reporting_role NOLOGIN;

-- ----------------------------------------------------------------------------
-- SECTION 11: CREATE LOGIN USERS WITH SECURE PASSWORD
-- ----------------------------------------------------------------------------
CREATE ROLE hr_admin_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_readonly_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_readwrite_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 12: SCHEMA USAGE GRANTS
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin_role;
GRANT USAGE ON SCHEMA public TO hr_readonly_role;
GRANT USAGE ON SCHEMA public TO hr_readwrite_role;
GRANT USAGE ON SCHEMA public TO hr_reporting_role;

-- ----------------------------------------------------------------------------
-- SECTION 13: TABLE LEVEL PERMISSIONS - ADMIN ROLE (FULL ACCESS)
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE departments TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO hr_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_log TO hr_admin_role;

-- ----------------------------------------------------------------------------
-- SECTION 14: TABLE LEVEL PERMISSIONS - READONLY ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT ON TABLE departments TO hr_readonly_role;
GRANT SELECT ON TABLE employees TO hr_readonly_role;
GRANT SELECT ON TABLE projects TO hr_readonly_role;
GRANT SELECT ON TABLE employee_projects TO hr_readonly_role;

-- ----------------------------------------------------------------------------
-- SECTION 15: TABLE LEVEL PERMISSIONS - READWRITE ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO hr_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO hr_readwrite_role;

-- ----------------------------------------------------------------------------
-- SECTION 16: TABLE LEVEL PERMISSIONS - REPORTING ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT ON TABLE audit_log TO hr_reporting_role;
GRANT SELECT ON TABLE departments TO hr_reporting_role;
GRANT SELECT ON TABLE employees TO hr_reporting_role;

-- ----------------------------------------------------------------------------
-- SECTION 17: EXPLICIT REVOCATIONS TO ENFORCE LEAST PRIVILEGE
-- ----------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON TABLE audit_log FROM hr_readonly_role;
REVOKE ALL PRIVILEGES ON TABLE audit_log FROM hr_readwrite_role;
REVOKE DELETE ON TABLE departments FROM hr_readwrite_role;
REVOKE DELETE ON TABLE employees FROM hr_readwrite_role;
REVOKE DELETE ON TABLE projects FROM hr_readwrite_role;

-- ----------------------------------------------------------------------------
-- SECTION 18: SEQUENCE PERMISSIONS FOR SERIAL COLUMNS
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_admin_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO hr_admin_role;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_readwrite_role;

-- ----------------------------------------------------------------------------
-- SECTION 19: ASSIGN GROUP ROLES TO LOGIN USERS
-- ----------------------------------------------------------------------------
GRANT hr_admin_role TO hr_admin_user;
GRANT hr_readonly_role TO hr_readonly_user;
GRANT hr_readwrite_role TO hr_readwrite_user;
GRANT hr_reporting_role TO hr_reporting_user;

-- ----------------------------------------------------------------------------
-- SECTION 20: FINAL SANITY GRANTS FOR PUBLIC SCHEMA OBJECT VISIBILITY
-- ----------------------------------------------------------------------------
GRANT CONNECT ON DATABASE postgres TO hr_admin_user;
GRANT CONNECT ON DATABASE postgres TO hr_readonly_user;
GRANT CONNECT ON DATABASE postgres TO hr_readwrite_user;
GRANT CONNECT ON DATABASE postgres TO hr_reporting_user;