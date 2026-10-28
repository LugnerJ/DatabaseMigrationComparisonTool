DROP DATABASE IF EXISTS analytics_reporting_db;
CREATE DATABASE analytics_reporting_db;

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    NOSUPERUSER;

DROP ROLE IF EXISTS hr_editor_user;
CREATE ROLE hr_editor_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER;

DROP ROLE IF EXISTS hr_readonly_user;
CREATE ROLE hr_readonly_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER;

DROP TABLE IF EXISTS corporate_employee_projects;
DROP TABLE IF EXISTS corporate_salary_history;
DROP TABLE IF EXISTS corporate_audit_log;
DROP TABLE IF EXISTS corporate_employees;
DROP TABLE IF EXISTS corporate_projects;
DROP TABLE IF EXISTS corporate_departments;

DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

CREATE TABLE corporate.departments (
    department_id           BIGSERIAL PRIMARY KEY,
    department_name         VARCHAR(150) NOT NULL,
    department_location     VARCHAR(200),
    department_budget       NUMERIC(14,2) DEFAULT 0.00 CHECK (department_budget >= 0),
    department_created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_is_active     BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE corporate.projects (
    project_id               BIGSERIAL PRIMARY KEY,
    project_name              VARCHAR(200) NOT NULL,
    project_description       TEXT,
    project_start_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date          DATE,
    project_budget            NUMERIC(16,2) DEFAULT 0.00 CHECK (project_budget >= 0),
    project_status            VARCHAR(50) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','ACTIVE','COMPLETED','CANCELLED')),
    CONSTRAINT chk_project_dates CHECK (project_end_date IS NULL OR project_end_date >= project_start_date)
);

CREATE TABLE corporate.employees (
    employee_id                BIGSERIAL PRIMARY KEY,
    first_name                  VARCHAR(100) NOT NULL,
    last_name                   VARCHAR(100) NOT NULL,
    email_address                VARCHAR(255) NOT NULL UNIQUE,
    phone_number                 VARCHAR(30),
    hire_date                    DATE NOT NULL DEFAULT CURRENT_DATE,
    current_salary                NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (current_salary >= 0),
    department_id                 BIGINT REFERENCES corporate.departments(department_id),
    employment_status              VARCHAR(30) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    created_at                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.employee_projects (
    employee_id                  BIGINT NOT NULL REFERENCES corporate.employees(employee_id),
    project_id                    BIGINT NOT NULL REFERENCES corporate.projects(project_id),
    assigned_role                  VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date                   DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated_per_week          NUMERIC(5,2) DEFAULT 0.00 CHECK (hours_allocated_per_week >= 0),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate.salary_history (
    history_id                    BIGSERIAL PRIMARY KEY,
    employee_id                    BIGINT NOT NULL REFERENCES corporate.employees(employee_id),
    old_salary                      NUMERIC(12,2) NOT NULL,
    new_salary                      NUMERIC(12,2) NOT NULL,
    change_reason                    VARCHAR(255),
    changed_at                       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary_change CHECK (new_salary >= 0 AND old_salary >= 0)
);

CREATE TABLE corporate.audit_log (
    log_id                          BIGSERIAL PRIMARY KEY,
    affected_table_name               VARCHAR(150) NOT NULL,
    action_performed                   VARCHAR(50) NOT NULL CHECK (action_performed IN ('INSERT','UPDATE','DELETE')),
    performed_by                        VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    performed_at                         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    additional_details                    TEXT
);

ALTER TABLE corporate.employees
    ADD COLUMN manager_id BIGINT REFERENCES corporate.employees(employee_id);

ALTER TABLE corporate.projects
    ADD COLUMN project_priority INTEGER NOT NULL DEFAULT 3;

INSERT INTO corporate.departments (department_name, department_location, department_budget)
VALUES
    ('Engineering', 'Berlin Office', 500000.00),
    ('Human Resources', 'Munich Office', 150000.00),
    ('Finance', 'Frankfurt Office', 250000.00),
    ('Sales', 'Hamburg Office', 300000.00);

INSERT INTO corporate.projects (project_name, project_description, project_start_date, project_budget, project_status)
VALUES
    ('Cloud Migration Initiative', 'Migrate legacy systems to cloud infrastructure', '2024-01-15', 120000.00, 'ACTIVE'),
    ('Employee Portal Redesign', 'Redesign internal employee self-service portal', '2024-03-01', 75000.00, 'PLANNED'),
    ('Q3 Financial Audit', 'Comprehensive quarterly financial audit', '2024-07-01', 40000.00, 'PLANNED');

REVOKE ALL PRIVILEGES ON SCHEMA corporate FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate FROM PUBLIC;

GRANT USAGE ON SCHEMA corporate TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate TO hr_admin_user;

GRANT USAGE ON SCHEMA corporate TO hr_editor_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA corporate TO hr_editor_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA corporate TO hr_editor_user;

GRANT USAGE ON SCHEMA corporate TO hr_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO hr_readonly_user;

GRANT CONNECT ON DATABASE analytics_reporting_db TO hr_admin_user;
GRANT CONNECT ON DATABASE analytics_reporting_db TO hr_editor_user;
GRANT CONNECT ON DATABASE analytics_reporting_db TO hr_readonly_user;