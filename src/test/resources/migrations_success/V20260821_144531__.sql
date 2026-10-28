-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a fresh database, roles/users, tables and permissions
-- Safe to re-run: existing entities are dropped before creation
-- ============================================================

-- ------------------------------------------------------------
-- 1. DATABASE CREATION
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_management;
CREATE DATABASE corporate_management;

-- ------------------------------------------------------------
-- 2. ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS finance_readonly_user;
CREATE ROLE finance_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS project_manager_user;
CREATE ROLE project_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_inspector_user;
CREATE ROLE audit_inspector_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS application_service_user;
CREATE ROLE application_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 3. SCHEMA-LEVEL TABLE DEFINITIONS
-- ------------------------------------------------------------

DROP TABLE IF EXISTS employee_department_assignments CASCADE;
DROP TABLE IF EXISTS project_task_assignments CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS salary_history CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS company_locations CASCADE;
DROP TABLE IF EXISTS vendor_contracts CASCADE;

CREATE TABLE company_locations (
    location_id            BIGSERIAL PRIMARY KEY,
    location_name          VARCHAR(150) NOT NULL,
    address_line_one       VARCHAR(255) NOT NULL,
    address_line_two       VARCHAR(255),
    city_name              VARCHAR(100) NOT NULL,
    state_or_province      VARCHAR(100),
    postal_code             VARCHAR(20),
    country_name            VARCHAR(100) NOT NULL,
    is_headquarters          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at_timestamp      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id             BIGSERIAL PRIMARY KEY,
    department_name             VARCHAR(150) NOT NULL UNIQUE,
    department_description       TEXT,
    location_id                  BIGINT REFERENCES company_locations(location_id),
    annual_budget_amount           NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    is_active_department              BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id                    BIGSERIAL PRIMARY KEY,
    first_name                      VARCHAR(100) NOT NULL,
    last_name                       VARCHAR(100) NOT NULL,
    email_address                    VARCHAR(255) NOT NULL UNIQUE,
    phone_number_contact               VARCHAR(30),
    hire_date_value                     DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title_description                 VARCHAR(150),
    current_salary_amount                   NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_employee_id                        BIGINT REFERENCES employees(employee_id),
    department_id                               BIGINT REFERENCES departments(department_id),
    is_currently_employed                          BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp                              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_department_assignments (
    assignment_id                  BIGSERIAL PRIMARY KEY,
    employee_id                     BIGINT NOT NULL REFERENCES employees(employee_id),
    department_id                    BIGINT NOT NULL REFERENCES departments(department_id),
    assignment_start_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    assignment_end_date                  DATE,
    is_primary_assignment                   BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_history (
    salary_history_id             BIGSERIAL PRIMARY KEY,
    employee_id                     BIGINT NOT NULL REFERENCES employees(employee_id),
    previous_salary_amount              NUMERIC(12,2) NOT NULL,
    new_salary_amount                     NUMERIC(12,2) NOT NULL,
    change_reason_description               VARCHAR(255),
    changed_by_user_name                       VARCHAR(150),
    change_effective_date                        DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at_timestamp                            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id                     BIGSERIAL PRIMARY KEY,
    project_name                    VARCHAR(200) NOT NULL,
    project_description                TEXT,
    project_start_date                    DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date                         DATE,
    project_budget_amount                       NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    project_status_description                    VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    lead_employee_id                                 BIGINT REFERENCES employees(employee_id),
    department_id                                       BIGINT REFERENCES departments(department_id),
    created_at_timestamp                                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id                         BIGSERIAL PRIMARY KEY,
    project_id                       BIGINT NOT NULL REFERENCES projects(project_id),
    task_title_description              VARCHAR(255) NOT NULL,
    task_detailed_description               TEXT,
    task_priority_level                       INTEGER NOT NULL DEFAULT 3,
    task_status_description                      VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    estimated_hours_amount                          NUMERIC(8,2) DEFAULT 0.00,
    actual_hours_amount                                NUMERIC(8,2) DEFAULT 0.00,
    due_date_value                                        DATE,
    created_at_timestamp                                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_task_assignments (
    assignment_id                   BIGSERIAL PRIMARY KEY,
    task_id                          BIGINT NOT NULL REFERENCES tasks(task_id),
    employee_id                        BIGINT NOT NULL REFERENCES employees(employee_id),
    assigned_role_description             VARCHAR(100),
    assignment_created_at_timestamp          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vendor_contracts (
    contract_id                    BIGSERIAL PRIMARY KEY,
    vendor_company_name              VARCHAR(200) NOT NULL,
    contract_start_date_value            DATE NOT NULL DEFAULT CURRENT_DATE,
    contract_end_date_value                 DATE,
    contract_total_value_amount                NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    responsible_department_id                     BIGINT REFERENCES departments(department_id),
    contract_status_description                      VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    created_at_timestamp                                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_log_id                    BIGSERIAL PRIMARY KEY,
    affected_table_name               VARCHAR(150) NOT NULL,
    affected_record_id_value             BIGINT,
    action_performed_description           VARCHAR(50) NOT NULL,
    performed_by_user_name                    VARCHAR(150),
    action_details_text                          TEXT,
    action_timestamp_value                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 4. ALTER TABLE STATEMENTS (added constraints/columns, autocommit)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD COLUMN IF NOT EXISTS employee_notes_text TEXT;

ALTER TABLE projects
    ADD COLUMN IF NOT EXISTS project_priority_level INTEGER NOT NULL DEFAULT 5;

ALTER TABLE vendor_contracts
    ADD COLUMN IF NOT EXISTS renewal_notice_period_days INTEGER NOT NULL DEFAULT 30;

-- ------------------------------------------------------------
-- 5. PERMISSION MANAGEMENT
-- ------------------------------------------------------------

GRANT CONNECT ON DATABASE corporate_management TO hr_admin_user, finance_readonly_user, project_manager_user, audit_inspector_user, application_service_user;

GRANT USAGE ON SCHEMA public TO hr_admin_user, finance_readonly_user, project_manager_user, audit_inspector_user, application_service_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

GRANT SELECT ON salary_history, employees, departments, vendor_contracts TO finance_readonly_user;

GRANT SELECT, INSERT, UPDATE ON projects, tasks, project_task_assignments TO project_manager_user;
GRANT SELECT ON employees, departments TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE project_task_assignments_assignment_id_seq TO project_manager_user;

GRANT SELECT ON audit_log, salary_history, employee_department_assignments TO audit_inspector_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees, departments, projects, tasks, salary_history, audit_log, company_locations, vendor_contracts, employee_department_assignments, project_task_assignments TO application_service_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service_user;

REVOKE ALL PRIVILEGES ON salary_history FROM project_manager_user;
REVOKE ALL PRIVILEGES ON vendor_contracts FROM project_manager_user;
REVOKE INSERT, UPDATE, DELETE ON employees, departments FROM project_manager_user;

-- ------------------------------------------------------------
-- 6. SAMPLE DATA INSERTS
-- ------------------------------------------------------------

INSERT INTO company_locations (location_name, address_line_one, city_name, country_name, is_headquarters)
VALUES
    ('Main Headquarters', '123 Corporate Boulevard', 'Metropolis', 'United States', TRUE),
    ('European Branch Office', '45 Business Park Way', 'Berlin', 'Germany', FALSE);

INSERT INTO departments (department_name, department_description, location_id, annual_budget_amount)
VALUES
    ('Human Resources Department', 'Handles all personnel matters', 1, 500000.00),
    ('Engineering Department', 'Software and infrastructure development', 1, 2500000.00),
    ('Finance Department', 'Manages company financial operations', 2, 750000.00);

INSERT INTO employees (first_name, last_name, email_address, hire_date_value, job_title_description, current_salary_amount, department_id)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '2020-01-15', 'Chief Engineer', 145000.00, 2),
    ('Bob', 'Williams', 'bob.williams@example.com', '2019-06-01', 'HR Director', 120000.00, 1),
    ('Carol', 'Davis', 'carol.davis@example.com', '2021-03-10', 'Finance Analyst', 95000.00, 3);

-- ------------------------------------------------------------
-- 7. FINAL COMMIT
-- ------------------------------------------------------------
COMMIT;