-- =====================================================================
-- COMPLEX MIGRATION SCRIPT: Corporate Management System
-- Creates roles/users, tables, constraints, indexes and grants
-- =====================================================================

-- ---------------------------------------------------------------------
-- STEP 1: Drop existing roles/users if they already exist (idempotent)
-- ---------------------------------------------------------------------
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_auditor;

-- ---------------------------------------------------------------------
-- STEP 2: Create fresh roles/users with the mandated secure password
-- ---------------------------------------------------------------------
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- STEP 3: Drop dependent tables first (children before parents)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- STEP 4: Create the "departments" master table
-- ---------------------------------------------------------------------
CREATE TABLE departments (
    department_id           BIGSERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL,
    department_code         VARCHAR(20)  NOT NULL,
    department_description  TEXT,
    location_city            VARCHAR(100),
    location_country         VARCHAR(100),
    is_active_department     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- STEP 5: Create the "employees" table
-- ---------------------------------------------------------------------
CREATE TABLE employees (
    employee_id              BIGSERIAL PRIMARY KEY,
    first_name                VARCHAR(100) NOT NULL,
    last_name                 VARCHAR(100) NOT NULL,
    email_address              VARCHAR(255) NOT NULL,
    phone_number               VARCHAR(50),
    hire_date_value             DATE NOT NULL,
    job_title_description       VARCHAR(150),
    department_id_reference      BIGINT,
    manager_id_reference          BIGINT,
    annual_base_salary_amount     NUMERIC(14,2) NOT NULL DEFAULT 0,
    employment_status_flag         VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at_timestamp             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- STEP 6: Create the "projects" table
-- ---------------------------------------------------------------------
CREATE TABLE projects (
    project_id                 BIGSERIAL PRIMARY KEY,
    project_name                 VARCHAR(200) NOT NULL,
    project_code                  VARCHAR(40) NOT NULL,
    project_description            TEXT,
    department_id_reference          BIGINT,
    project_start_date                DATE NOT NULL,
    project_end_date                   DATE,
    project_budget_amount               NUMERIC(16,2) NOT NULL DEFAULT 0,
    project_status_description           VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at_timestamp                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- STEP 7: Create the "employee_projects" junction table
-- ---------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_project_id           BIGSERIAL PRIMARY KEY,
    employee_id_reference           BIGINT NOT NULL,
    project_id_reference              BIGINT NOT NULL,
    role_on_project_description         VARCHAR(150),
    allocation_percentage_value           NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at_timestamp                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at_timestamp                  TIMESTAMP WITHOUT TIME ZONE
);

-- ---------------------------------------------------------------------
-- STEP 8: Create the "salaries" history table
-- ---------------------------------------------------------------------
CREATE TABLE salaries (
    salary_record_id               BIGSERIAL PRIMARY KEY,
    employee_id_reference             BIGINT NOT NULL,
    salary_amount_value                 NUMERIC(14,2) NOT NULL,
    currency_code_value                   VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_from_date                     DATE NOT NULL,
    effective_to_date                        DATE,
    created_at_timestamp                       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- STEP 9: Create the "audit_log" table for tracking changes
-- ---------------------------------------------------------------------
CREATE TABLE audit_log (
    audit_log_id                  BIGSERIAL PRIMARY KEY,
    affected_table_name              VARCHAR(100) NOT NULL,
    affected_record_id                 BIGINT,
    performed_action_description         VARCHAR(50) NOT NULL,
    performed_by_username                  VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    action_details_description               TEXT,
    action_timestamp_value                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- STEP 10: Add foreign key constraints (executed after table creation)
-- ---------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id_reference)
    REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id_reference)
    REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id_reference)
    REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id_reference)
    REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id_reference)
    REFERENCES projects (project_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id_reference)
    REFERENCES employees (employee_id);

-- ---------------------------------------------------------------------
-- STEP 11: Add uniqueness constraints for business keys
-- ---------------------------------------------------------------------
ALTER TABLE departments
    ADD CONSTRAINT uq_departments_code UNIQUE (department_code);

ALTER TABLE employees
    ADD CONSTRAINT uq_employees_email UNIQUE (email_address);

ALTER TABLE projects
    ADD CONSTRAINT uq_projects_code UNIQUE (project_code);

-- ---------------------------------------------------------------------
-- STEP 12: Create supporting indexes for query performance
-- ---------------------------------------------------------------------
CREATE INDEX idx_employees_department_id_reference ON employees (department_id_reference);
CREATE INDEX idx_employees_manager_id_reference ON employees (manager_id_reference);
CREATE INDEX idx_projects_department_id_reference ON projects (department_id_reference);
CREATE INDEX idx_employee_projects_employee_id_reference ON employee_projects (employee_id_reference);
CREATE INDEX idx_employee_projects_project_id_reference ON employee_projects (project_id_reference);
CREATE INDEX idx_salaries_employee_id_reference ON salaries (employee_id_reference);
CREATE INDEX idx_audit_log_affected_table_name ON audit_log (affected_table_name);

-- ---------------------------------------------------------------------
-- STEP 13: Revoke default public privileges for tighter security posture
-- ---------------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON salaries FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ---------------------------------------------------------------------
-- STEP 14: Grant full privileges to the administrative role
-- ---------------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON salaries TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

-- ---------------------------------------------------------------------
-- STEP 15: Grant read/write privileges to the application read-write role
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

-- ---------------------------------------------------------------------
-- STEP 16: Grant read-only privileges to the reporting role
-- ---------------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON salaries TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ---------------------------------------------------------------------
-- STEP 17: Grant auditor role exclusive read access to the audit trail
-- ---------------------------------------------------------------------
GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON salaries TO app_auditor;

-- ---------------------------------------------------------------------
-- STEP 18: Grant sequence usage so read-write role can insert new rows
-- ---------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;