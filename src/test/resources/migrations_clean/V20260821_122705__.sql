DROP DATABASE IF EXISTS corporate_analytics_db;
CREATE DATABASE corporate_analytics_db;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS corp_schema;
CREATE SCHEMA corp_schema;

BEGIN;

DROP TABLE IF EXISTS corp_schema.departments;
CREATE TABLE corp_schema.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(18,2) DEFAULT 0.00 CHECK (budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corp_schema.employees;
CREATE TABLE corp_schema.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    department_id BIGINT,
    manager_id BIGINT,
    salary NUMERIC(14,2) NOT NULL CHECK (salary >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

BEGIN;

DROP TABLE IF EXISTS corp_schema.projects;
CREATE TABLE corp_schema.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(18,2) DEFAULT 0.00 CHECK (budget >= 0),
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    department_id BIGINT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corp_schema.project_assignments;
CREATE TABLE corp_schema.project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    role_on_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00 CHECK (allocation_percentage BETWEEN 0 AND 100),
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

BEGIN;

DROP TABLE IF EXISTS corp_schema.salary_history;
CREATE TABLE corp_schema.salary_history (
    history_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    previous_salary NUMERIC(14,2) NOT NULL,
    new_salary NUMERIC(14,2) NOT NULL,
    change_reason VARCHAR(255),
    changed_by VARCHAR(150),
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS corp_schema.audit_log;
CREATE TABLE corp_schema.audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT,
    performed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

COMMIT;

ALTER TABLE corp_schema.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES corp_schema.departments (department_id);

ALTER TABLE corp_schema.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES corp_schema.employees (employee_id);

ALTER TABLE corp_schema.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES corp_schema.departments (department_id);

ALTER TABLE corp_schema.project_assignments
    ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES corp_schema.projects (project_id);

ALTER TABLE corp_schema.project_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES corp_schema.employees (employee_id);

ALTER TABLE corp_schema.salary_history
    ADD CONSTRAINT fk_salary_history_employee
    FOREIGN KEY (employee_id) REFERENCES corp_schema.employees (employee_id);

CREATE INDEX IF NOT EXISTS idx_employees_department_id ON corp_schema.employees (department_id);
CREATE INDEX IF NOT EXISTS idx_employees_manager_id ON corp_schema.employees (manager_id);
CREATE INDEX IF NOT EXISTS idx_projects_department_id ON corp_schema.projects (department_id);
CREATE INDEX IF NOT EXISTS idx_assignments_project_id ON corp_schema.project_assignments (project_id);
CREATE INDEX IF NOT EXISTS idx_assignments_employee_id ON corp_schema.project_assignments (employee_id);
CREATE INDEX IF NOT EXISTS idx_salary_history_employee_id ON corp_schema.salary_history (employee_id);
CREATE INDEX IF NOT EXISTS idx_audit_log_table_name ON corp_schema.audit_log (table_name);

GRANT USAGE ON SCHEMA corp_schema TO app_admin, app_writer, app_readonly, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corp_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corp_schema TO app_admin;

GRANT SELECT, INSERT, UPDATE ON corp_schema.departments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp_schema.employees TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp_schema.projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON corp_schema.project_assignments TO app_writer;
GRANT SELECT, INSERT ON corp_schema.salary_history TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corp_schema TO app_writer;

GRANT SELECT ON corp_schema.departments TO app_readonly;
GRANT SELECT ON corp_schema.employees TO app_readonly;
GRANT SELECT ON corp_schema.projects TO app_readonly;
GRANT SELECT ON corp_schema.project_assignments TO app_readonly;
GRANT SELECT ON corp_schema.salary_history TO app_readonly;

GRANT SELECT ON corp_schema.audit_log TO app_auditor;
GRANT INSERT ON corp_schema.audit_log TO app_writer;
GRANT INSERT ON corp_schema.audit_log TO app_admin;

REVOKE ALL PRIVILEGES ON corp_schema.audit_log FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON corp_schema.departments FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON corp_schema.employees FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON corp_schema.projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON corp_schema.project_assignments FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON corp_schema.salary_history FROM app_readonly;