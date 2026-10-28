DROP DATABASE IF EXISTS corporate_management_db;
CREATE DATABASE corporate_management_db;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS hr;
CREATE SCHEMA hr;

DROP SCHEMA IF EXISTS finance;
CREATE SCHEMA finance;

DROP TABLE IF EXISTS hr.departments;
CREATE TABLE hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(120) NOT NULL,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    location VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

DROP TABLE IF EXISTS hr.employees;
CREATE TABLE hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    department_id INTEGER,
    manager_id INTEGER,
    base_salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS hr.projects;
CREATE TABLE hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS hr.employee_projects;
CREATE TABLE hr.employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS finance.salaries;
CREATE TABLE finance.salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    salary_amount NUMERIC(12,2) NOT NULL,
    currency VARCHAR(10) NOT NULL DEFAULT 'USD',
    effective_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS finance.audit_log;
CREATE TABLE finance.audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr.departments (department_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

ALTER TABLE hr.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES hr.projects (project_id);

ALTER TABLE finance.salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES hr.employees (employee_id);

GRANT CONNECT ON DATABASE corporate_management_db TO app_admin, app_writer, app_readonly, app_auditor;

GRANT USAGE ON SCHEMA hr TO app_admin, app_writer, app_readonly, app_auditor;
GRANT USAGE ON SCHEMA finance TO app_admin, app_writer, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA finance TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA finance TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON hr.departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employee_projects TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO app_writer;

GRANT SELECT ON hr.departments TO app_readonly;
GRANT SELECT ON hr.employees TO app_readonly;
GRANT SELECT ON hr.projects TO app_readonly;
GRANT SELECT ON hr.employee_projects TO app_readonly;

GRANT SELECT ON finance.audit_log TO app_auditor;
GRANT SELECT ON finance.salaries TO app_auditor;
GRANT INSERT ON finance.audit_log TO app_auditor;

REVOKE ALL ON finance.salaries FROM app_readonly;
REVOKE ALL ON finance.audit_log FROM app_readonly;
REVOKE ALL ON finance.salaries FROM app_writer;

INSERT INTO hr.departments (department_name, department_code, location)
VALUES
    ('Human Resources', 'HR001', 'Building A, Floor 1'),
    ('Finance', 'FIN001', 'Building B, Floor 3'),
    ('Engineering', 'ENG001', 'Building C, Floor 2'),
    ('Marketing', 'MKT001', 'Building A, Floor 2');

INSERT INTO hr.employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, base_salary)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '555-0101', '2020-01-15', 'HR Manager', 1, 75000.00),
    ('Bob', 'Smith', 'bob.smith@example.com', '555-0102', '2019-03-22', 'Finance Director', 2, 95000.00),
    ('Carol', 'Williams', 'carol.williams@example.com', '555-0103', '2021-06-01', 'Software Engineer', 3, 85000.00),
    ('David', 'Brown', 'david.brown@example.com', '555-0104', '2018-11-10', 'Marketing Lead', 4, 70000.00);

INSERT INTO hr.projects (project_name, project_description, start_date, end_date, budget, department_id, status)
VALUES
    ('Employee Portal Revamp', 'Redesign the internal employee portal system', '2023-01-01', '2023-12-31', 150000.00, 3, 'IN_PROGRESS'),
    ('Q4 Marketing Campaign', 'Nationwide marketing campaign for Q4 product launch', '2023-09-01', '2023-12-15', 200000.00, 4, 'PLANNED');

INSERT INTO hr.employee_projects (employee_id, project_id, role_in_project, allocation_percentage)
VALUES
    (3, 1, 'LEAD_DEVELOPER', 80.00),
    (4, 2, 'CAMPAIGN_MANAGER', 60.00);

INSERT INTO finance.salaries (employee_id, salary_amount, currency, effective_date)
VALUES
    (1, 75000.00, 'USD', '2020-01-15'),
    (2, 95000.00, 'USD', '2019-03-22'),
    (3, 85000.00, 'USD', '2021-06-01'),
    (4, 70000.00, 'USD', '2018-11-10');