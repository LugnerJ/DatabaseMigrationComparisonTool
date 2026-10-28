DROP DATABASE IF EXISTS corporate_platform;
CREATE DATABASE corporate_platform;

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_editor;
CREATE ROLE hr_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_viewer;
CREATE ROLE hr_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS reporting_service;
CREATE ROLE reporting_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

COMMIT;

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(6) NOT NULL,
    location VARCHAR(200),
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES departments (department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    manager_id BIGINT,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'ON_LEAVE', 'TERMINATED', 'RETIRED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id BIGINT NOT NULL REFERENCES departments (department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    project_status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id),
    project_id BIGINT NOT NULL REFERENCES projects (project_id),
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage BETWEEN 0 AND 100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id BIGINT,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

COMMIT;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS termination_date DATE;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM hr_viewer;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM hr_editor;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM reporting_service;

GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO hr_editor;
GRANT USAGE ON SCHEMA public TO hr_viewer;
GRANT USAGE ON SCHEMA public TO reporting_service;

GRANT ALL PRIVILEGES ON TABLE departments TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO hr_editor;
GRANT SELECT ON TABLE audit_log TO hr_editor;

GRANT SELECT ON TABLE departments TO hr_viewer;
GRANT SELECT ON TABLE employees TO hr_viewer;
GRANT SELECT ON TABLE projects TO hr_viewer;
GRANT SELECT ON TABLE employee_projects TO hr_viewer;
GRANT SELECT ON TABLE audit_log TO hr_viewer;

GRANT SELECT ON TABLE departments TO reporting_service;
GRANT SELECT ON TABLE employees TO reporting_service;
GRANT SELECT ON TABLE projects TO reporting_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_editor;

COMMIT;

CREATE INDEX IF NOT EXISTS idx_employees_department_id ON employees (department_id);
CREATE INDEX IF NOT EXISTS idx_employees_manager_id ON employees (manager_id);
CREATE INDEX IF NOT EXISTS idx_projects_department_id ON projects (department_id);
CREATE INDEX IF NOT EXISTS idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX IF NOT EXISTS idx_audit_log_table_name ON audit_log (table_name);

COMMIT;