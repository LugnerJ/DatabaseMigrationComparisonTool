DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_editor;
DROP ROLE IF EXISTS hr_readonly;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE USER hr_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS company_hr;
CREATE SCHEMA company_hr;

DROP TABLE IF EXISTS company_hr.audit_log;
DROP TABLE IF EXISTS company_hr.employee_projects;
DROP TABLE IF EXISTS company_hr.salaries;
DROP TABLE IF EXISTS company_hr.employees;
DROP TABLE IF EXISTS company_hr.projects;
DROP TABLE IF EXISTS company_hr.departments;

CREATE TABLE company_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL UNIQUE,
    location VARCHAR(200),
    budget NUMERIC(14,2) DEFAULT 0.00,
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120) NOT NULL,
    department_id INTEGER REFERENCES company_hr.departments(department_id),
    manager_id INTEGER,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    annual_leave_balance NUMERIC(5,2) DEFAULT 20.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES company_hr.employees(employee_id)
);

CREATE TABLE company_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES company_hr.departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(14,2) DEFAULT 0.00,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    priority_level INTEGER DEFAULT 3,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_hr.employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES company_hr.employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES company_hr.projects(project_id),
    role_in_project VARCHAR(100),
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    completion_percentage NUMERIC(5,2) DEFAULT 0.00,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE company_hr.salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES company_hr.employees(employee_id),
    base_salary NUMERIC(12,2) NOT NULL,
    bonus NUMERIC(12,2) DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    approved_by VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_hr.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    remarks VARCHAR(500)
);

ALTER TABLE company_hr.employees ADD COLUMN notes TEXT;
ALTER TABLE company_hr.departments ADD COLUMN region VARCHAR(100);
ALTER TABLE company_hr.projects ADD COLUMN external_client VARCHAR(150);
ALTER TABLE company_hr.salaries ADD COLUMN grade_level VARCHAR(20);

GRANT USAGE ON SCHEMA company_hr TO hr_admin;
GRANT USAGE ON SCHEMA company_hr TO hr_editor;
GRANT USAGE ON SCHEMA company_hr TO hr_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA company_hr TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA company_hr TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON company_hr.departments TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON company_hr.employees TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON company_hr.projects TO hr_editor;
GRANT SELECT, INSERT, UPDATE ON company_hr.employee_projects TO hr_editor;
GRANT SELECT ON company_hr.salaries TO hr_editor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA company_hr TO hr_editor;

GRANT SELECT ON company_hr.departments TO hr_readonly;
GRANT SELECT ON company_hr.employees TO hr_readonly;
GRANT SELECT ON company_hr.projects TO hr_readonly;
GRANT SELECT ON company_hr.employee_projects TO hr_readonly;
GRANT SELECT ON company_hr.audit_log TO hr_readonly;

REVOKE ALL PRIVILEGES ON company_hr.salaries FROM hr_readonly;
REVOKE ALL PRIVILEGES ON company_hr.audit_log FROM hr_editor;

GRANT INSERT ON company_hr.audit_log TO hr_admin;
GRANT INSERT ON company_hr.audit_log TO hr_editor;