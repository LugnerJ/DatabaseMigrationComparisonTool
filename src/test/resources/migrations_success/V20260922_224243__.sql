-- =========================================================================
-- COMPLEX MIGRATION: Corporate HR Management System
-- Creates schema, tables, roles/users, and permission grants
-- Idempotent: drops existing entities before creating them
-- =========================================================================

DROP SCHEMA IF EXISTS corporate_hr CASCADE;
CREATE SCHEMA corporate_hr;

-- =========================================================================
-- ROLES / USERS
-- =========================================================================

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly_user;
CREATE ROLE hr_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_writer_user;
CREATE ROLE hr_writer_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_service_account;
CREATE ROLE hr_service_account LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_reporting_group;
CREATE ROLE hr_reporting_group NOLOGIN;

-- =========================================================================
-- TABLE: departments
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.departments CASCADE;
CREATE TABLE corporate_hr.departments (
    department_id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_code         VARCHAR(10) NOT NULL UNIQUE,
    department_name         VARCHAR(150) NOT NULL,
    department_description  TEXT,
    is_active                BOOLEAN NOT NULL DEFAULT TRUE,
    created_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================================
-- TABLE: job_positions
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.job_positions CASCADE;
CREATE TABLE corporate_hr.job_positions (
    job_position_id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    position_title           VARCHAR(150) NOT NULL,
    minimum_salary           NUMERIC(12,2) NOT NULL DEFAULT 0,
    maximum_salary           NUMERIC(12,2) NOT NULL DEFAULT 0,
    is_managerial_position   BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================================
-- TABLE: employees
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.employees CASCADE;
CREATE TABLE corporate_hr.employees (
    employee_id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name               VARCHAR(100) NOT NULL,
    last_name                VARCHAR(100) NOT NULL,
    email_address             VARCHAR(255) NOT NULL UNIQUE,
    phone_number              VARCHAR(30),
    hire_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date          DATE,
    department_id             BIGINT,
    job_position_id           BIGINT,
    manager_employee_id       BIGINT,
    current_salary            NUMERIC(12,2) NOT NULL DEFAULT 0,
    employment_status         VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_job_position
    FOREIGN KEY (job_position_id) REFERENCES corporate_hr.job_positions (job_position_id);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id) REFERENCES corporate_hr.employees (employee_id);

-- =========================================================================
-- TABLE: employee_salary_history
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.employee_salary_history CASCADE;
CREATE TABLE corporate_hr.employee_salary_history (
    salary_history_id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id                BIGINT NOT NULL,
    previous_salary            NUMERIC(12,2) NOT NULL,
    new_salary                 NUMERIC(12,2) NOT NULL,
    change_reason               VARCHAR(255),
    changed_by_employee_id      BIGINT,
    changed_at                   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE corporate_hr.employee_salary_history
    ADD CONSTRAINT fk_salary_history_employee
    FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.employee_salary_history
    ADD CONSTRAINT fk_salary_history_changed_by
    FOREIGN KEY (changed_by_employee_id) REFERENCES corporate_hr.employees (employee_id);

-- =========================================================================
-- TABLE: projects
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.projects CASCADE;
CREATE TABLE corporate_hr.projects (
    project_id                BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_code               VARCHAR(20) NOT NULL UNIQUE,
    project_name                VARCHAR(200) NOT NULL,
    project_description          TEXT,
    department_id               BIGINT,
    start_date                   DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                     DATE,
    total_budget                 NUMERIC(14,2) NOT NULL DEFAULT 0,
    project_status                VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE corporate_hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

-- =========================================================================
-- TABLE: employee_project_assignments
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.employee_project_assignments CASCADE;
CREATE TABLE corporate_hr.employee_project_assignments (
    assignment_id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id                  BIGINT NOT NULL,
    project_id                   BIGINT NOT NULL,
    role_on_project               VARCHAR(100),
    allocation_percentage          NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at                  TIMESTAMP WITHOUT TIME ZONE
);

ALTER TABLE corporate_hr.employee_project_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.employee_project_assignments
    ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES corporate_hr.projects (project_id);

ALTER TABLE corporate_hr.employee_project_assignments
    ADD CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id);

-- =========================================================================
-- TABLE: department_budget
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.department_budget CASCADE;
CREATE TABLE corporate_hr.department_budget (
    budget_id                    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_id                 BIGINT NOT NULL,
    fiscal_year                    INTEGER NOT NULL,
    allocated_amount                NUMERIC(14,2) NOT NULL DEFAULT 0,
    spent_amount                    NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at                       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE corporate_hr.department_budget
    ADD CONSTRAINT fk_budget_department
    FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.department_budget
    ADD CONSTRAINT uq_department_fiscal_year UNIQUE (department_id, fiscal_year);

-- =========================================================================
-- TABLE: audit_log
-- =========================================================================

DROP TABLE IF EXISTS corporate_hr.audit_log CASCADE;
CREATE TABLE corporate_hr.audit_log (
    audit_id                      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    table_name                     VARCHAR(100) NOT NULL,
    operation_type                  VARCHAR(20) NOT NULL,
    performed_by_username             VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    record_identifier                  BIGINT,
    change_summary                     TEXT,
    performed_at                        TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =========================================================================
-- INDEXES
-- =========================================================================

DROP INDEX IF EXISTS corporate_hr.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON corporate_hr.employees (department_id);

DROP INDEX IF EXISTS corporate_hr.idx_employees_job_position_id;
CREATE INDEX idx_employees_job_position_id ON corporate_hr.employees (job_position_id);

DROP INDEX IF EXISTS corporate_hr.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON corporate_hr.employees (manager_employee_id);

DROP INDEX IF EXISTS corporate_hr.idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON corporate_hr.projects (department_id);

DROP INDEX IF EXISTS corporate_hr.idx_assignments_employee_id;
CREATE INDEX idx_assignments_employee_id ON corporate_hr.employee_project_assignments (employee_id);

DROP INDEX IF EXISTS corporate_hr.idx_assignments_project_id;
CREATE INDEX idx_assignments_project_id ON corporate_hr.employee_project_assignments (project_id);

DROP INDEX IF EXISTS corporate_hr.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON corporate_hr.audit_log (table_name);

-- =========================================================================
-- GRANTS / PERMISSIONS
-- =========================================================================

GRANT USAGE ON SCHEMA corporate_hr TO hr_admin_user, hr_readonly_user, hr_writer_user, hr_service_account, hr_reporting_group;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO hr_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO hr_reporting_group;

GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.departments TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.job_positions TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO hr_writer_user;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employee_project_assignments TO hr_writer_user;
GRANT SELECT, INSERT ON corporate_hr.employee_salary_history TO hr_writer_user;
GRANT SELECT, INSERT ON corporate_hr.department_budget TO hr_writer_user;

GRANT SELECT, INSERT ON corporate_hr.audit_log TO hr_service_account;
GRANT SELECT ON corporate_hr.employees TO hr_service_account;
GRANT SELECT ON corporate_hr.departments TO hr_service_account;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_writer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_service_account;

REVOKE ALL PRIVILEGES ON corporate_hr.employee_salary_history FROM hr_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_hr FROM hr_readonly_user;

GRANT hr_reporting_group TO hr_readonly_user;