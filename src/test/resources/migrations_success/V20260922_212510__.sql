DROP TABLE IF EXISTS corporate_hr.employee_projects;
DROP TABLE IF EXISTS corporate_hr.audit_log;
DROP TABLE IF EXISTS corporate_hr.projects;
DROP TABLE IF EXISTS corporate_hr.employees;
DROP TABLE IF EXISTS corporate_hr.departments;
DROP SCHEMA IF EXISTS corporate_hr;

CREATE SCHEMA corporate_hr;

CREATE TABLE corporate_hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL,
    department_description TEXT,
    cost_center_reference VARCHAR(50),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE corporate_hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    termination_date DATE,
    salary NUMERIC(12,2) NOT NULL,
    department_id INTEGER,
    manager_id INTEGER,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE corporate_hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2),
    department_id INTEGER,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE corporate_hr.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate_hr.audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES corporate_hr.departments (department_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES corporate_hr.employees (employee_id);

ALTER TABLE corporate_hr.employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id)
    REFERENCES corporate_hr.projects (project_id);

CREATE INDEX idx_employees_department_id ON corporate_hr.employees (department_id);
CREATE INDEX idx_employees_manager_id ON corporate_hr.employees (manager_id);
CREATE INDEX idx_projects_department_id ON corporate_hr.projects (department_id);
CREATE INDEX idx_employee_projects_project_id ON corporate_hr.employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON corporate_hr.audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON corporate_hr.audit_log (changed_at);

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER CREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS hr_readonly_user;
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS hr_app_service;
CREATE ROLE hr_app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS hr_auditor_user;
CREATE ROLE hr_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

GRANT USAGE ON SCHEMA corporate_hr TO hr_admin_user;
GRANT USAGE ON SCHEMA corporate_hr TO hr_readonly_user;
GRANT USAGE ON SCHEMA corporate_hr TO hr_app_service;
GRANT USAGE ON SCHEMA corporate_hr TO hr_auditor_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_hr TO hr_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_hr TO hr_readonly_user;

GRANT SELECT, INSERT, UPDATE ON corporate_hr.employees TO hr_app_service;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.projects TO hr_app_service;
GRANT SELECT, INSERT, UPDATE ON corporate_hr.employee_projects TO hr_app_service;
GRANT SELECT, INSERT ON corporate_hr.audit_log TO hr_app_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_hr TO hr_app_service;

GRANT SELECT ON corporate_hr.audit_log TO hr_auditor_user;
GRANT SELECT ON corporate_hr.employees TO hr_auditor_user;
GRANT SELECT ON corporate_hr.projects TO hr_auditor_user;
GRANT SELECT ON corporate_hr.employee_projects TO hr_auditor_user;
GRANT SELECT ON corporate_hr.departments TO hr_auditor_user;

REVOKE ALL PRIVILEGES ON corporate_hr.audit_log FROM hr_readonly_user;
REVOKE ALL PRIVILEGES ON corporate_hr.employees FROM hr_readonly_user;
REVOKE INSERT, UPDATE, DELETE ON corporate_hr.employees FROM hr_readonly_user;

INSERT INTO corporate_hr.departments (department_name, department_code, department_description, cost_center_reference)
VALUES
    ('Human Resources', 'HR001', 'Handles all employee relations and recruitment', 'CC-1001'),
    ('Engineering', 'ENG002', 'Software and infrastructure development team', 'CC-2002'),
    ('Finance', 'FIN003', 'Manages budgeting, accounting and payroll', 'CC-3003'),
    ('Marketing', 'MKT004', 'Brand strategy and customer outreach', 'CC-4004');

INSERT INTO corporate_hr.employees (first_name, last_name, email, hire_date, salary, department_id, employment_status)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@example.com', '2020-03-15', 95000.00, 2, 'ACTIVE'),
    ('Bob', 'Smith', 'bob.smith@example.com', '2019-07-01', 87000.00, 3, 'ACTIVE'),
    ('Carol', 'Williams', 'carol.williams@example.com', '2021-01-10', 72000.00, 1, 'ACTIVE'),
    ('David', 'Brown', 'david.brown@example.com', '2018-11-20', 105000.00, 2, 'ACTIVE'),
    ('Eva', 'Davis', 'eva.davis@example.com', '2022-05-05', 68000.00, 4, 'ACTIVE');

INSERT INTO corporate_hr.projects (project_name, project_description, start_date, end_date, budget, department_id, status)
VALUES
    ('Platform Migration', 'Migrate legacy systems to cloud infrastructure', '2023-01-01', '2023-12-31', 500000.00, 2, 'IN_PROGRESS'),
    ('Annual Budget Review', 'Comprehensive financial audit and planning', '2023-02-01', '2023-06-30', 120000.00, 3, 'IN_PROGRESS'),
    ('Recruitment Drive', 'Large scale hiring initiative for Q3', '2023-04-01', NULL, 80000.00, 1, 'PLANNING'),
    ('Brand Refresh Campaign', 'Company-wide rebranding and marketing push', '2023-03-01', '2023-09-30', 250000.00, 4, 'IN_PROGRESS');

INSERT INTO corporate_hr.employee_projects (employee_id, project_id, role_in_project, allocation_percentage)
VALUES
    (1, 1, 'Lead Developer', 80.00),
    (4, 1, 'Systems Architect', 100.00),
    (2, 2, 'Financial Analyst', 60.00),
    (3, 3, 'Recruitment Coordinator', 100.00),
    (5, 4, 'Marketing Specialist', 90.00);

INSERT INTO corporate_hr.audit_log (table_name, operation, changed_by, old_data, new_data)
VALUES
    ('employees', 'INSERT', 'hr_admin_user', NULL, 'Initial employee records loaded'),
    ('departments', 'INSERT', 'hr_admin_user', NULL, 'Initial department records loaded'),
    ('projects', 'INSERT', 'hr_admin_user', NULL, 'Initial project records loaded');