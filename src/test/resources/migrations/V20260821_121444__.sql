DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_readwrite;
DROP ROLE IF EXISTS hr_readonly;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS hr_core CASCADE;
CREATE SCHEMA hr_core;

DROP TABLE IF EXISTS hr_core.departments;
CREATE TABLE hr_core.departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(6) NOT NULL,
    annual_budget NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS hr_core.employees;
CREATE TABLE hr_core.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id BIGINT,
    manager_id BIGINT,
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS hr_core.projects;
CREATE TABLE hr_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id BIGINT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_allocated NUMERIC(14,2) DEFAULT 0.00,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED'
);

DROP TABLE IF EXISTS hr_core.project_assignments;
CREATE TABLE hr_core.project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    role_on_project VARCHAR(100) NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated INTEGER NOT NULL DEFAULT 0
);

DROP TABLE IF EXISTS hr_core.audit_log;
CREATE TABLE hr_core.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE hr_core.employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr_core.departments(department_id);
ALTER TABLE hr_core.employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr_core.employees(employee_id);
ALTER TABLE hr_core.projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES hr_core.departments(department_id);
ALTER TABLE hr_core.project_assignments ADD CONSTRAINT fk_assignments_project FOREIGN KEY (project_id) REFERENCES hr_core.projects(project_id);
ALTER TABLE hr_core.project_assignments ADD CONSTRAINT fk_assignments_employee FOREIGN KEY (employee_id) REFERENCES hr_core.employees(employee_id);

DROP INDEX IF EXISTS hr_core.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON hr_core.employees(department_id);

DROP INDEX IF EXISTS hr_core.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON hr_core.employees(manager_id);

DROP INDEX IF EXISTS hr_core.idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON hr_core.projects(department_id);

DROP INDEX IF EXISTS hr_core.idx_assignments_project_id;
CREATE INDEX idx_assignments_project_id ON hr_core.project_assignments(project_id);

DROP INDEX IF EXISTS hr_core.idx_assignments_employee_id;
CREATE INDEX idx_assignments_employee_id ON hr_core.project_assignments(employee_id);

DROP INDEX IF EXISTS hr_core.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON hr_core.audit_log(table_name);

GRANT USAGE ON SCHEMA hr_core TO hr_admin, hr_readwrite, hr_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_core TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_core TO hr_readwrite;
GRANT SELECT ON ALL TABLES IN SCHEMA hr_core TO hr_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_core TO hr_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_core TO hr_admin;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr_core FROM hr_readonly;

INSERT INTO hr_core.departments (department_name, department_code, annual_budget) VALUES
('Engineering', 'ENG001', 5000000.00),
('Human Resources', 'HR0001', 750000.00),
('Sales', 'SLS001', 3200000.00),
('Marketing', 'MKT001', 1800000.00),
('Finance', 'FIN001', 2200000.00);

INSERT INTO hr_core.employees (first_name, last_name, email, hire_date, salary, department_id, manager_id, employment_status) VALUES
('Alice', 'Johnson', 'alice.johnson@example.com', '2015-03-12', 145000.00, 1, NULL, 'ACTIVE'),
('Bob', 'Smith', 'bob.smith@example.com', '2017-06-01', 98000.00, 1, 1, 'ACTIVE'),
('Carol', 'Davis', 'carol.davis@example.com', '2018-09-23', 87000.00, 2, NULL, 'ACTIVE'),
('David', 'Wilson', 'david.wilson@example.com', '2019-01-15', 76000.00, 3, NULL, 'ACTIVE'),
('Eva', 'Brown', 'eva.brown@example.com', '2020-11-30', 82000.00, 4, NULL, 'ACTIVE');

INSERT INTO hr_core.projects (project_name, department_id, start_date, end_date, budget_allocated, project_status) VALUES
('Next Gen Platform', 1, '2023-01-01', '2023-12-31', 1200000.00, 'IN_PROGRESS'),
('HR System Overhaul', 2, '2023-03-01', NULL, 350000.00, 'PLANNED'),
('Q4 Sales Push', 3, '2023-10-01', '2023-12-31', 500000.00, 'PLANNED');

INSERT INTO hr_core.project_assignments (project_id, employee_id, role_on_project, hours_allocated) VALUES
(1, 1, 'Lead Architect', 400),
(1, 2, 'Developer', 350),
(2, 3, 'Project Manager', 200),
(3, 4, 'Sales Strategist', 150);