CREATE SCHEMA IF NOT EXISTS hr_schema;

DROP TABLE IF EXISTS hr_schema.department_budget_history;
DROP TABLE IF EXISTS hr_schema.audit_logs;
DROP TABLE IF EXISTS hr_schema.employee_projects;
DROP TABLE IF EXISTS hr_schema.projects;
DROP TABLE IF EXISTS hr_schema.employees;
DROP TABLE IF EXISTS hr_schema.departments;

DROP SCHEMA IF EXISTS hr_schema;

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_writer;
DROP ROLE IF EXISTS hr_readonly;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA hr_schema;

CREATE TABLE hr_schema.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(14,2) DEFAULT 0.00 CHECK (budget >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id INTEGER REFERENCES hr_schema.departments(department_id),
    manager_id BIGINT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES hr_schema.employees(employee_id)
);

CREATE TABLE hr_schema.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES hr_schema.departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','ACTIVE','COMPLETED','CANCELLED')),
    total_budget NUMERIC(14,2) DEFAULT 0.00,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE hr_schema.employee_projects (
    employee_id BIGINT NOT NULL REFERENCES hr_schema.employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES hr_schema.projects(project_id),
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    allocation_percentage SMALLINT NOT NULL DEFAULT 100 CHECK (allocation_percentage BETWEEN 1 AND 100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE hr_schema.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES hr_schema.employees(employee_id),
    action_type VARCHAR(50) NOT NULL,
    action_description TEXT,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE hr_schema.department_budget_history (
    history_id BIGSERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES hr_schema.departments(department_id),
    previous_budget NUMERIC(14,2) NOT NULL,
    new_budget NUMERIC(14,2) NOT NULL,
    changed_by VARCHAR(150),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_budget_values CHECK (previous_budget >= 0 AND new_budget >= 0)
);

DROP INDEX IF EXISTS hr_schema.idx_employees_department;
CREATE INDEX idx_employees_department ON hr_schema.employees(department_id);

DROP INDEX IF EXISTS hr_schema.idx_employees_manager;
CREATE INDEX idx_employees_manager ON hr_schema.employees(manager_id);

DROP INDEX IF EXISTS hr_schema.idx_employees_email;
CREATE INDEX idx_employees_email ON hr_schema.employees(email);

DROP INDEX IF EXISTS hr_schema.idx_projects_department;
CREATE INDEX idx_projects_department ON hr_schema.projects(department_id);

DROP INDEX IF EXISTS hr_schema.idx_projects_status;
CREATE INDEX idx_projects_status ON hr_schema.projects(status);

DROP INDEX IF EXISTS hr_schema.idx_audit_employee;
CREATE INDEX idx_audit_employee ON hr_schema.audit_logs(employee_id);

DROP INDEX IF EXISTS hr_schema.idx_audit_action_type;
CREATE INDEX idx_audit_action_type ON hr_schema.audit_logs(action_type);

DROP INDEX IF EXISTS hr_schema.idx_budget_history_department;
CREATE INDEX idx_budget_history_department ON hr_schema.department_budget_history(department_id);

ALTER TABLE hr_schema.departments OWNER TO hr_admin;
ALTER TABLE hr_schema.employees OWNER TO hr_admin;
ALTER TABLE hr_schema.projects OWNER TO hr_admin;
ALTER TABLE hr_schema.employee_projects OWNER TO hr_admin;
ALTER TABLE hr_schema.audit_logs OWNER TO hr_admin;
ALTER TABLE hr_schema.department_budget_history OWNER TO hr_admin;

GRANT USAGE ON SCHEMA hr_schema TO hr_admin;
GRANT USAGE ON SCHEMA hr_schema TO hr_writer;
GRANT USAGE ON SCHEMA hr_schema TO hr_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_schema TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON hr_schema.departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON hr_schema.employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON hr_schema.projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_schema.employee_projects TO hr_writer;
GRANT SELECT, INSERT ON hr_schema.audit_logs TO hr_writer;
GRANT SELECT, INSERT ON hr_schema.department_budget_history TO hr_writer;

GRANT SELECT ON hr_schema.departments TO hr_readonly;
GRANT SELECT ON hr_schema.employees TO hr_readonly;
GRANT SELECT ON hr_schema.projects TO hr_readonly;
GRANT SELECT ON hr_schema.employee_projects TO hr_readonly;
GRANT SELECT ON hr_schema.audit_logs TO hr_readonly;
GRANT SELECT ON hr_schema.department_budget_history TO hr_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_writer;

REVOKE INSERT, UPDATE, DELETE ON hr_schema.departments FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON hr_schema.employees FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON hr_schema.projects FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON hr_schema.employee_projects FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON hr_schema.audit_logs FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON hr_schema.department_budget_history FROM hr_readonly;