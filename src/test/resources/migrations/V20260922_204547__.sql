-- ============================================================
-- COMPLEX MIGRATION: Corporate Management System
-- Creates roles/users, schemas, tables, constraints and grants
-- Idempotent: existing objects are dropped before creation
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DROP EXISTING TABLES (in dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employee_documents CASCADE;
DROP TABLE IF EXISTS salaries CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS app_users CASCADE;

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS project_manager_user;
DROP ROLE IF EXISTS readonly_reporting_user;
DROP ROLE IF EXISTS application_service_user;

-- ------------------------------------------------------------
-- SECTION 3: CREATE ROLES / USERS WITH LOGIN
-- ------------------------------------------------------------
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEROLE;
CREATE ROLE project_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 4: CREATE CORE TABLE - DEPARTMENTS
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id           BIGSERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL UNIQUE,
    department_code         VARCHAR(20) NOT NULL UNIQUE,
    department_description  TEXT,
    is_active_department    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 5: CREATE CORE TABLE - EMPLOYEES
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id              BIGSERIAL PRIMARY KEY,
    first_name               VARCHAR(100) NOT NULL,
    last_name                VARCHAR(100) NOT NULL,
    email_address             VARCHAR(255) NOT NULL UNIQUE,
    phone_number              VARCHAR(30),
    hire_date_value            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title_description     VARCHAR(150),
    department_id            BIGINT REFERENCES departments (department_id),
    manager_employee_id       BIGINT REFERENCES employees (employee_id),
    employment_status_value   VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at_timestamp       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 6: CREATE TABLE - SALARIES
-- ------------------------------------------------------------
CREATE TABLE salaries (
    salary_id                 BIGSERIAL PRIMARY KEY,
    employee_id                BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    base_salary_amount          NUMERIC(14,2) NOT NULL,
    bonus_amount                NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code                VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_from_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    effective_to_date            DATE,
    created_at_timestamp          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 7: CREATE TABLE - EMPLOYEE DOCUMENTS
-- ------------------------------------------------------------
CREATE TABLE employee_documents (
    document_id                BIGSERIAL PRIMARY KEY,
    employee_id                 BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    document_title               VARCHAR(255) NOT NULL,
    document_type_value           VARCHAR(50) NOT NULL DEFAULT 'GENERAL',
    document_uploaded_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    document_storage_reference      VARCHAR(500) NOT NULL
);

-- ------------------------------------------------------------
-- SECTION 8: CREATE TABLE - PROJECTS
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id                 BIGSERIAL PRIMARY KEY,
    project_name                 VARCHAR(200) NOT NULL,
    project_code                  VARCHAR(30) NOT NULL UNIQUE,
    project_description            TEXT,
    department_id                 BIGINT REFERENCES departments (department_id),
    project_owner_employee_id       BIGINT REFERENCES employees (employee_id),
    project_start_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date                 DATE,
    project_status_value              VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at_timestamp                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 9: CREATE TABLE - PROJECT MEMBERS
-- ------------------------------------------------------------
CREATE TABLE project_members (
    project_member_id            BIGSERIAL PRIMARY KEY,
    project_id                    BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    employee_id                    BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    role_on_project_value            VARCHAR(60) NOT NULL DEFAULT 'CONTRIBUTOR',
    joined_project_at_timestamp       TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, employee_id)
);

-- ------------------------------------------------------------
-- SECTION 10: CREATE TABLE - TASKS
-- ------------------------------------------------------------
CREATE TABLE tasks (
    task_id                       BIGSERIAL PRIMARY KEY,
    project_id                     BIGINT NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    task_title                      VARCHAR(255) NOT NULL,
    task_description                  TEXT,
    task_priority_value                VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    task_status_value                   VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    due_date_value                        DATE,
    created_by_employee_id                 BIGINT REFERENCES employees (employee_id),
    created_at_timestamp                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at_timestamp                     TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 11: CREATE TABLE - TASK ASSIGNMENTS
-- ------------------------------------------------------------
CREATE TABLE task_assignments (
    task_assignment_id             BIGSERIAL PRIMARY KEY,
    task_id                          BIGINT NOT NULL REFERENCES tasks (task_id) ON DELETE CASCADE,
    employee_id                       BIGINT NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    assigned_at_timestamp               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assignment_completed_flag             BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (task_id, employee_id)
);

-- ------------------------------------------------------------
-- SECTION 12: CREATE TABLE - AUDIT LOGS
-- ------------------------------------------------------------
CREATE TABLE audit_logs (
    audit_log_id                    BIGSERIAL PRIMARY KEY,
    performed_by_username             VARCHAR(150) NOT NULL,
    action_performed_description        VARCHAR(500) NOT NULL,
    affected_table_name                   VARCHAR(150),
    affected_record_id                      BIGINT,
    action_timestamp_value                    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 13: CREATE TABLE - APPLICATION USERS
-- ------------------------------------------------------------
CREATE TABLE app_users (
    app_user_id                       BIGSERIAL PRIMARY KEY,
    login_username                       VARCHAR(150) NOT NULL UNIQUE,
    login_email_address                    VARCHAR(255) NOT NULL UNIQUE,
    linked_employee_id                       BIGINT REFERENCES employees (employee_id),
    account_is_active_flag                     BOOLEAN NOT NULL DEFAULT TRUE,
    account_created_at_timestamp                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at_timestamp                       TIMESTAMP WITHOUT TIME ZONE
);

-- ------------------------------------------------------------
-- SECTION 14: GRANT SCHEMA USAGE TO ALL ROLES
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin_user;
GRANT USAGE ON SCHEMA public TO project_manager_user;
GRANT USAGE ON SCHEMA public TO readonly_reporting_user;
GRANT USAGE ON SCHEMA public TO application_service_user;

-- ------------------------------------------------------------
-- SECTION 15: GRANT PERMISSIONS - HR ADMIN (full control on HR data)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_documents TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO hr_admin_user;
GRANT SELECT, INSERT ON audit_logs TO hr_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;

-- ------------------------------------------------------------
-- SECTION 16: GRANT PERMISSIONS - PROJECT MANAGER (project data)
-- ------------------------------------------------------------
GRANT SELECT ON departments TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_user;
GRANT SELECT, INSERT ON audit_logs TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_project_member_id_seq TO project_manager_user;
GRANT USAGE, SELECT ON SEQUENCE task_assignments_task_assignment_id_seq TO project_manager_user;

-- ------------------------------------------------------------
-- SECTION 17: GRANT PERMISSIONS - READONLY REPORTING (SELECT only)
-- ------------------------------------------------------------
GRANT SELECT ON departments TO readonly_reporting_user;
GRANT SELECT ON employees TO readonly_reporting_user;
GRANT SELECT ON salaries TO readonly_reporting_user;
GRANT SELECT ON projects TO readonly_reporting_user;
GRANT SELECT ON project_members TO readonly_reporting_user;
GRANT SELECT ON tasks TO readonly_reporting_user;
GRANT SELECT ON task_assignments TO readonly_reporting_user;
GRANT SELECT ON audit_logs TO readonly_reporting_user;

-- ------------------------------------------------------------
-- SECTION 18: GRANT PERMISSIONS - APPLICATION SERVICE USER (full access)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_documents TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO application_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service_user;

-- ------------------------------------------------------------
-- SECTION 19: REVOKE DEFAULT PUBLIC PRIVILEGES FOR SAFETY
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON salaries FROM PUBLIC;
REVOKE ALL ON employee_documents FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON project_members FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON task_assignments FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;
REVOKE ALL ON app_users FROM PUBLIC;