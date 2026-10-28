DROP DATABASE IF EXISTS corporate_db;
CREATE DATABASE corporate_db;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(150),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    budget NUMERIC(14,2) DEFAULT 0.00,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    budget NUMERIC(14,2) DEFAULT 0.00,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    amount NUMERIC(12,2) NOT NULL,
    currency VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON salaries FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON salaries TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON salaries TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON salaries TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON employees TO app_auditor;
GRANT SELECT ON salaries TO app_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS termination_date DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;

CREATE INDEX IF NOT EXISTS idx_employees_department_id ON employees(department_id);
CREATE INDEX IF NOT EXISTS idx_projects_department_id ON projects(department_id);
CREATE INDEX IF NOT EXISTS idx_salaries_employee_id ON salaries(employee_id);
CREATE INDEX IF NOT EXISTS idx_audit_log_table_name ON audit_log(table_name);