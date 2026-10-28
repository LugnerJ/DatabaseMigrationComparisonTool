-- =====================================================================
-- COMPLEX MIGRATION SCRIPT: Company HR & Project Management Schema
-- Target: PostgreSQL 16
-- =====================================================================

-- =====================================================================
-- SECTION 1: DROP EXISTING TABLES (IN DEPENDENCY ORDER, NO CASCADE)
-- =====================================================================
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- =====================================================================
-- SECTION 2: DROP EXISTING ROLES / USERS (PRIVILEGES DROPPED AUTOMATICALLY)
-- =====================================================================
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS hr_manager_user;

-- =====================================================================
-- SECTION 3: CREATE ROLES AND USERS WITH DEFINED PASSWORDS
-- =====================================================================
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- =====================================================================
-- SECTION 4: CREATE CORE TABLES
-- =====================================================================

-- Departments table: stores organizational department information
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL UNIQUE,
    location           VARCHAR(200),
    cost_center_code   VARCHAR(50),
    established_date   DATE DEFAULT CURRENT_DATE,
    created_at          TIMESTAMP DEFAULT NOW(),
    updated_at          TIMESTAMP DEFAULT NOW()
);

-- Employees table: stores all employee master data
CREATE TABLE employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name         VARCHAR(100) NOT NULL,
    last_name          VARCHAR(100) NOT NULL,
    email               VARCHAR(255) NOT NULL UNIQUE,
    phone_number        VARCHAR(30),
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title           VARCHAR(150),
    salary               NUMERIC(12,2) DEFAULT 0.00,
    department_id       INTEGER,
    manager_id           INTEGER,
    is_active             BOOLEAN DEFAULT TRUE,
    termination_date      DATE,
    created_at             TIMESTAMP DEFAULT NOW(),
    updated_at             TIMESTAMP DEFAULT NOW()
);

-- Projects table: stores project metadata
CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_code          VARCHAR(50) UNIQUE,
    description             TEXT,
    start_date               DATE,
    end_date                 DATE,
    budget                     NUMERIC(14,2) DEFAULT 0.00,
    department_id               INTEGER,
    status                        VARCHAR(50) DEFAULT 'PLANNED',
    created_at                     TIMESTAMP DEFAULT NOW()
);

-- Junction table linking employees and projects (many-to-many)
CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    project_role            VARCHAR(100),
    assigned_date              DATE DEFAULT CURRENT_DATE,
    hours_allocated             NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

-- Employee addresses table
CREATE TABLE addresses (
    address_id           SERIAL PRIMARY KEY,
    employee_id            INTEGER NOT NULL,
    address_type              VARCHAR(30) DEFAULT 'HOME',
    street_line_1                VARCHAR(255),
    street_line_2                VARCHAR(255),
    city                             VARCHAR(150),
    state_province                    VARCHAR(150),
    postal_code                          VARCHAR(30),
    country                                 VARCHAR(100) DEFAULT 'USA',
    created_at                                 TIMESTAMP DEFAULT NOW()
);

-- Salary history table to track salary changes over time
CREATE TABLE salaries_history (
    salary_history_id       SERIAL PRIMARY KEY,
    employee_id                INTEGER NOT NULL,
    old_salary                    NUMERIC(12,2),
    new_salary                       NUMERIC(12,2),
    change_reason                       VARCHAR(255),
    changed_by                             VARCHAR(150),
    changed_at                                TIMESTAMP DEFAULT NOW()
);

-- Generic audit log table capturing changes across the schema
CREATE TABLE audit_log (
    audit_id                BIGSERIAL PRIMARY KEY,
    table_name                 VARCHAR(150) NOT NULL,
    operation_type                 VARCHAR(20) NOT NULL,
    record_id                         INTEGER,
    changed_data                         TEXT,
    performed_by                            VARCHAR(150),
    performed_at                                TIMESTAMP DEFAULT NOW()
);

-- =====================================================================
-- SECTION 5: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT DDL, NOT VIEWS)
-- =====================================================================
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

ALTER TABLE addresses
    ADD CONSTRAINT fk_addresses_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE salaries_history
    ADD CONSTRAINT fk_salaryhist_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

-- =====================================================================
-- SECTION 6: GRANT SCHEMA-LEVEL USAGE PERMISSIONS
-- =====================================================================
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO hr_manager_user;

-- =====================================================================
-- SECTION 7: GRANT TABLE-LEVEL PERMISSIONS PER ROLE
-- =====================================================================

-- app_admin: full control over all created tables
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON addresses TO app_admin;
GRANT ALL PRIVILEGES ON salaries_history TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

-- app_readwrite: can read and write, no schema alteration rights
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON addresses TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries_history TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

-- app_readonly: read-only reporting access
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON addresses TO app_readonly;
GRANT SELECT ON salaries_history TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- hr_manager_user: specialized access focused on HR-related tables
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON salaries_history TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON addresses TO hr_manager_user;
GRANT SELECT ON departments TO hr_manager_user;
GRANT SELECT ON audit_log TO hr_manager_user;

-- =====================================================================
-- SECTION 8: GRANT USAGE ON SEQUENCES FOR WRITE-CAPABLE ROLES
-- =====================================================================
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE salaries_history_salary_history_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE salaries_history_salary_history_id_seq TO app_readwrite;
GRANT USAGE, SELECT ON SEQUENCE salaries_history_salary_history_id_seq TO hr_manager_user;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_readwrite;