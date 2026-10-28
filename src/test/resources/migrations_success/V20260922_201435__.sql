DROP TABLE IF EXISTS hr_management.employee_projects;
DROP TABLE IF EXISTS hr_management.audit_log;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.departments;
DROP SCHEMA IF EXISTS hr_management;

CREATE SCHEMA hr_management;

CREATE TABLE hr_management.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_location VARCHAR(200),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE hr_management.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    manager_id BIGINT,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_management.employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE hr_management.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE hr_management.employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr_management.departments (department_id);

ALTER TABLE hr_management.employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr_management.employees (employee_id);

ALTER TABLE hr_management.projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES hr_management.departments (department_id);

ALTER TABLE hr_management.employee_projects ADD CONSTRAINT fk_empproj_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees (employee_id);

ALTER TABLE hr_management.employee_projects ADD CONSTRAINT fk_empproj_project FOREIGN KEY (project_id) REFERENCES hr_management.projects (project_id);

DROP INDEX IF EXISTS hr_management.idx_employees_department;
CREATE INDEX idx_employees_department ON hr_management.employees (department_id);

DROP INDEX IF EXISTS hr_management.idx_employees_manager;
CREATE INDEX idx_employees_manager ON hr_management.employees (manager_id);

DROP INDEX IF EXISTS hr_management.idx_projects_department;
CREATE INDEX idx_projects_department ON hr_management.projects (department_id);

DROP INDEX IF EXISTS hr_management.idx_employee_projects_employee;
CREATE INDEX idx_employee_projects_employee ON hr_management.employee_projects (employee_id);

DROP INDEX IF EXISTS hr_management.idx_employee_projects_project;
CREATE INDEX idx_employee_projects_project ON hr_management.employee_projects (project_id);

DROP INDEX IF EXISTS hr_management.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON hr_management.audit_log (table_name);

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readwrite;
CREATE ROLE hr_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA hr_management TO hr_admin;
GRANT USAGE ON SCHEMA hr_management TO hr_readonly;
GRANT USAGE ON SCHEMA hr_management TO hr_readwrite;
GRANT USAGE ON SCHEMA hr_management TO hr_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin;

GRANT SELECT ON hr_management.departments TO hr_readonly;
GRANT SELECT ON hr_management.employees TO hr_readonly;
GRANT SELECT ON hr_management.projects TO hr_readonly;
GRANT SELECT ON hr_management.employee_projects TO hr_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.departments TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.employees TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.projects TO hr_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.employee_projects TO hr_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_readwrite;

GRANT SELECT ON hr_management.audit_log TO hr_auditor;
GRANT INSERT ON hr_management.audit_log TO hr_readwrite;
GRANT INSERT ON hr_management.audit_log TO hr_admin;

REVOKE ALL PRIVILEGES ON hr_management.audit_log FROM hr_readonly;
REVOKE INSERT, UPDATE, DELETE ON hr_management.audit_log FROM hr_auditor;