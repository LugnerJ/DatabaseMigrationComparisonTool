DROP DATABASE IF EXISTS analytics_platform;

CREATE DATABASE analytics_platform;

COMMIT;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

DROP SCHEMA IF EXISTS corporate_hr;
CREATE SCHEMA corporate_hr;

COMMIT;

DROP TABLE IF EXISTS corporate_hr.employee_projects;
DROP TABLE IF EXISTS corporate_hr.salaries;
DROP TABLE IF EXISTS corporate_hr.audit_log;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.departments;

COMMIT;

CREATE TABLE corporate_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL,
    location VARCHAR(200),
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget NUMERIC(14,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    department_id INTEGER,
    manager_id INTEGER,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    date_of_birth DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    department_id INTEGER,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_budget NUMERIC(14,2) DEFAULT 0.00,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNING',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE corporate_hr.salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    base_salary NUMERIC(12,2) NOT NULL,
    bonus NUMERIC(12,2) DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_hr.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

COMMIT;

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES corporate_hr.projects (project_id);

ALTER TABLE corporate_hr.salaries
    ADD CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES corporate_hr.employees (employee_id);

COMMIT;

DROP INDEX IF EXISTS corporate_hr.idx_employees_department;
CREATE INDEX idx_employees_department ON corporate_hr.employees (department_id);

DROP INDEX IF EXISTS corporate_hr.idx_employees_manager;
CREATE INDEX idx_employees_manager ON corporate_hr.employees (manager_id);

DROP INDEX IF EXISTS corporate_hr.idx_salaries_employee;
CREATE INDEX idx_salaries_employee ON corporate_hr.salaries (employee_id);

DROP INDEX IF EXISTS corporate_hr.idx_projects_department;
CREATE INDEX idx_projects_department ON corporate_hr.projects (department_id);

DROP INDEX IF EXISTS corporate_hr.idx_employee_projects_project;
CREATE INDEX idx_employee_projects_project ON corporate_hr.employee_projects (project_id);

COMMIT;

GRANT USAGE ON SCHEMA corporate_hr TO app_admin, app_readonly, app_readwrite;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_hr TO app_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO app_admin;

REVOKE ALL PRIVILEGES ON corporate_hr.audit_log FROM app_readwrite;

GRANT SELECT ON corporate_hr.audit_log TO app_readwrite;

REVOKE ALL PRIVILEGES ON corporate_hr.salaries FROM app_readonly;

GRANT SELECT (employee_id, effective_date, currency_code) ON corporate_hr.salaries TO app_readonly;

COMMIT;

INSERT INTO corporate_hr.departments (department_name, department_code, location, annual_budget) VALUES
('Engineering', 'ENG01', 'Building A, Floor 3', 2500000.00),
('Human Resources', 'HR001', 'Building B, Floor 1', 850000.00),
('Sales and Marketing', 'SALM1', 'Building C, Floor 2', 1750000.00),
('Finance', 'FIN01', 'Building A, Floor 1', 1200000.00);

INSERT INTO corporate_hr.employees (first_name, last_name, email, job_title, department_id, employment_status) VALUES
('Alice', 'Johnson', 'alice.johnson@example.com', 'Senior Software Engineer', 1, 'ACTIVE'),
('Brian', 'Smith', 'brian.smith@example.com', 'HR Manager', 2, 'ACTIVE'),
('Catherine', 'Lopez', 'catherine.lopez@example.com', 'Sales Director', 3, 'ACTIVE'),
('David', 'Wu', 'david.wu@example.com', 'Financial Analyst', 4, 'ACTIVE');

INSERT INTO corporate_hr.projects (project_name, project_code, department_id, project_budget, project_status) VALUES
('Cloud Migration Initiative', 'PRJ-001', 1, 500000.00, 'IN_PROGRESS'),
('Employee Wellness Program', 'PRJ-002', 2, 120000.00, 'PLANNING'),
('Global Marketing Expansion', 'PRJ-003', 3, 780000.00, 'IN_PROGRESS');

INSERT INTO corporate_hr.employee_projects (employee_id, project_id, role_on_project, allocation_percentage) VALUES
(1, 1, 'Lead Developer', 80.00),
(2, 2, 'Program Owner', 50.00),
(3, 3, 'Project Sponsor', 30.00);

INSERT INTO corporate_hr.salaries (employee_id, base_salary, bonus, currency_code) VALUES
(1, 125000.00, 8000.00, 'USD'),
(2, 95000.00, 4000.00, 'USD'),
(3, 110000.00, 6000.00, 'USD'),
(4, 88000.00, 3000.00, 'USD');

COMMIT;