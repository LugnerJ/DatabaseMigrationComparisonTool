-- ============================================================
-- COMPLEX MULTI-DATABASE MIGRATION SCRIPT
-- ============================================================

DROP DATABASE IF EXISTS corporate_platform;
CREATE DATABASE corporate_platform;

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_editor;
CREATE ROLE hr_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_viewer;
CREATE ROLE hr_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.salary_history;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.departments;

CREATE TABLE corporate.departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    department_code      VARCHAR(20) NOT NULL UNIQUE,
    cost_center          VARCHAR(50),
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    established_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.employees (
    employee_id           BIGSERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    email                   VARCHAR(255) NOT NULL UNIQUE,
    phone_number            VARCHAR(30),
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title               VARCHAR(150) NOT NULL,
    base_salary             NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id           BIGINT,
    manager_id               BIGINT,
    employment_status        VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at               TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.projects (
    project_id             BIGSERIAL PRIMARY KEY,
    project_name             VARCHAR(200) NOT NULL,
    project_code              VARCHAR(30) NOT NULL UNIQUE,
    description                TEXT,
    start_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                    DATE,
    budget_allocated             NUMERIC(14,2) NOT NULL DEFAULT 0,
    project_status               VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    lead_department_id            BIGINT,
    created_at                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.employee_projects (
    employee_project_id      BIGSERIAL PRIMARY KEY,
    employee_id                BIGINT NOT NULL,
    project_id                  BIGINT NOT NULL,
    role_on_project              VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage         NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    unassigned_at                    TIMESTAMP
);

CREATE TABLE corporate.salary_history (
    salary_history_id         BIGSERIAL PRIMARY KEY,
    employee_id                  BIGINT NOT NULL,
    previous_salary                NUMERIC(12,2) NOT NULL,
    new_salary                      NUMERIC(12,2) NOT NULL,
    change_reason                    VARCHAR(255),
    effective_date                    DATE NOT NULL DEFAULT CURRENT_DATE,
    recorded_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.audit_log (
    audit_id                    BIGSERIAL PRIMARY KEY,
    table_name                     VARCHAR(100) NOT NULL,
    operation_type                  VARCHAR(20) NOT NULL,
    performed_by                     VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    record_identifier                 BIGINT,
    change_details                     TEXT,
    performed_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE corporate.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corporate.departments (department_id) ON DELETE RESTRICT;

ALTER TABLE corporate.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES corporate.employees (employee_id) ON DELETE RESTRICT;

ALTER TABLE corporate.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (lead_department_id) REFERENCES corporate.departments (department_id) ON DELETE RESTRICT;

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES corporate.employees (employee_id) ON DELETE RESTRICT;

ALTER TABLE corporate.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES corporate.projects (project_id) ON DELETE RESTRICT;

ALTER TABLE corporate.salary_history
    ADD CONSTRAINT fk_salaryhist_employee
    FOREIGN KEY (employee_id) REFERENCES corporate.employees (employee_id) ON DELETE RESTRICT;

ALTER TABLE corporate.employees
    ADD COLUMN remote_work_flag BOOLEAN NOT NULL DEFAULT FALSE;

ALTER TABLE corporate.projects
    ADD COLUMN priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM';

ALTER TABLE corporate.departments
    ADD COLUMN region_code VARCHAR(10) NOT NULL DEFAULT 'GLOBAL';

GRANT ALL PRIVILEGES ON SCHEMA corporate TO hr_admin;
GRANT USAGE ON SCHEMA corporate TO hr_editor;
GRANT USAGE ON SCHEMA corporate TO hr_viewer;
GRANT USAGE ON SCHEMA corporate TO hr_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON corporate.departments TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON corporate.employees TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON corporate.projects TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON corporate.employee_projects TO hr_editor;
GRANT SELECT ON corporate.salary_history TO hr_editor;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA corporate TO hr_editor;

GRANT SELECT ON corporate.departments TO hr_viewer;
GRANT SELECT ON corporate.employees TO hr_viewer;
GRANT SELECT ON corporate.projects TO hr_viewer;
GRANT SELECT ON corporate.employee_projects TO hr_viewer;

GRANT SELECT ON corporate.audit_log TO hr_auditor;
GRANT SELECT ON corporate.salary_history TO hr_auditor;
GRANT INSERT ON corporate.audit_log TO hr_auditor;

REVOKE DELETE ON corporate.employees FROM hr_editor;
REVOKE DELETE ON corporate.departments FROM hr_editor;
REVOKE ALL PRIVILEGES ON corporate.salary_history FROM hr_viewer;
REVOKE ALL PRIVILEGES ON corporate.audit_log FROM hr_viewer;
REVOKE ALL PRIVILEGES ON corporate.audit_log FROM hr_editor;