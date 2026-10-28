DROP DATABASE IF EXISTS corporate_platform;
CREATE DATABASE corporate_platform;

DROP ROLE IF EXISTS corp_admin;
CREATE ROLE corp_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS corp_writer;
CREATE ROLE corp_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS corp_reader;
CREATE ROLE corp_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS corp_auditor;
CREATE ROLE corp_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.salary_history;
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;
DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

CREATE TABLE corporate.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_location VARCHAR(200) NOT NULL DEFAULT 'HEADQUARTERS',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE corporate.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER,
    manager_id INTEGER,
    base_salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED'
);

CREATE TABLE corporate.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_on DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate.salary_history (
    salary_history_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    old_salary NUMERIC(12,2) NOT NULL,
    new_salary NUMERIC(12,2) NOT NULL,
    change_reason VARCHAR(255),
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER
);

CREATE TABLE corporate.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    old_data_description TEXT,
    new_data_description TEXT,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE corporate.employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES corporate.departments(department_id);
ALTER TABLE corporate.employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES corporate.employees(employee_id);
ALTER TABLE corporate.projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES corporate.departments(department_id);
ALTER TABLE corporate.employee_projects ADD CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES corporate.employees(employee_id);
ALTER TABLE corporate.employee_projects ADD CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES corporate.projects(project_id);
ALTER TABLE corporate.salary_history ADD CONSTRAINT fk_salary_employee FOREIGN KEY (employee_id) REFERENCES corporate.employees(employee_id);

CREATE INDEX idx_employees_department_id ON corporate.employees(department_id);
CREATE INDEX idx_employees_manager_id ON corporate.employees(manager_id);
CREATE INDEX idx_employees_email ON corporate.employees(email);
CREATE INDEX idx_projects_department_id ON corporate.projects(department_id);
CREATE INDEX idx_projects_status ON corporate.projects(project_status);
CREATE INDEX idx_salary_history_employee_id ON corporate.salary_history(employee_id);
CREATE INDEX idx_audit_log_table_name ON corporate.audit_log(table_name);
CREATE INDEX idx_audit_log_performed_at ON corporate.audit_log(performed_at);

GRANT USAGE ON SCHEMA corporate TO corp_admin;
GRANT USAGE ON SCHEMA corporate TO corp_writer;
GRANT USAGE ON SCHEMA corporate TO corp_reader;
GRANT USAGE ON SCHEMA corporate TO corp_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO corp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate TO corp_admin;

GRANT SELECT, INSERT, UPDATE ON corporate.departments TO corp_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.employees TO corp_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.projects TO corp_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON corporate.employee_projects TO corp_writer;
GRANT SELECT, INSERT ON corporate.salary_history TO corp_writer;
GRANT INSERT ON corporate.audit_log TO corp_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO corp_writer;

GRANT SELECT ON corporate.departments TO corp_reader;
GRANT SELECT ON corporate.employees TO corp_reader;
GRANT SELECT ON corporate.projects TO corp_reader;
GRANT SELECT ON corporate.employee_projects TO corp_reader;
GRANT SELECT ON corporate.salary_history TO corp_reader;

GRANT SELECT ON corporate.audit_log TO corp_auditor;
GRANT SELECT ON corporate.salary_history TO corp_auditor;
GRANT INSERT ON corporate.audit_log TO corp_admin;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA corporate FROM PUBLIC;