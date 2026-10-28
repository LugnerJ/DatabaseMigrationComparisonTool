DROP DATABASE IF EXISTS corporate_management_db;
CREATE DATABASE corporate_management_db;

DROP SCHEMA IF EXISTS hr_operations CASCADE;
CREATE SCHEMA hr_operations;

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly_user;
CREATE ROLE hr_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readwrite_user;
CREATE ROLE hr_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_audit_user;
CREATE ROLE hr_audit_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS hr_operations.employee_projects;
DROP TABLE IF EXISTS hr_operations.salary_history;
DROP TABLE IF EXISTS hr_operations.audit_log;
DROP TABLE IF EXISTS hr_operations.projects;
DROP TABLE IF EXISTS hr_operations.employees;
DROP TABLE IF EXISTS hr_operations.departments;

CREATE TABLE hr_operations.departments (
    department_id BIGINT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    department_budget NUMERIC(14,2) DEFAULT 0.00,
    department_location VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_operations.employees (
    employee_id BIGINT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    job_title VARCHAR(150),
    department_id BIGINT,
    manager_id BIGINT,
    base_salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employment_status VARCHAR(30) DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_operations.projects (
    project_id BIGINT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_budget NUMERIC(14,2) DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(30) DEFAULT 'PLANNED',
    lead_employee_id BIGINT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_operations.employee_projects (
    employee_project_id BIGINT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    assigned_role VARCHAR(100),
    hours_allocated NUMERIC(6,2) DEFAULT 0.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    unassigned_date DATE
);

CREATE TABLE hr_operations.salary_history (
    salary_history_id BIGINT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    previous_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2) NOT NULL,
    change_reason VARCHAR(255),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_operations.audit_log (
    audit_log_id BIGINT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    performed_by VARCHAR(150),
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    record_identifier VARCHAR(100),
    additional_notes TEXT
);

ALTER TABLE hr_operations.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES hr_operations.departments (department_id)
    ON DELETE RESTRICT;

ALTER TABLE hr_operations.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES hr_operations.employees (employee_id)
    ON DELETE RESTRICT;

ALTER TABLE hr_operations.projects
    ADD CONSTRAINT fk_projects_lead_employee
    FOREIGN KEY (lead_employee_id)
    REFERENCES hr_operations.employees (employee_id)
    ON DELETE RESTRICT;

ALTER TABLE hr_operations.employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES hr_operations.employees (employee_id)
    ON DELETE CASCADE;

ALTER TABLE hr_operations.employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id)
    REFERENCES hr_operations.projects (project_id)
    ON DELETE CASCADE;

ALTER TABLE hr_operations.salary_history
    ADD CONSTRAINT fk_salary_history_employee
    FOREIGN KEY (employee_id)
    REFERENCES hr_operations.employees (employee_id)
    ON DELETE CASCADE;

CREATE INDEX idx_employees_department_id ON hr_operations.employees (department_id);
CREATE INDEX idx_employees_manager_id ON hr_operations.employees (manager_id);
CREATE INDEX idx_employee_projects_employee_id ON hr_operations.employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON hr_operations.employee_projects (project_id);
CREATE INDEX idx_salary_history_employee_id ON hr_operations.salary_history (employee_id);
CREATE INDEX idx_projects_lead_employee_id ON hr_operations.projects (lead_employee_id);
CREATE INDEX idx_audit_log_table_name ON hr_operations.audit_log (table_name);

GRANT USAGE ON SCHEMA hr_operations TO hr_admin_user, hr_readonly_user, hr_readwrite_user, hr_audit_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_operations TO hr_admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA hr_operations TO hr_readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_operations.departments TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_operations.employees TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_operations.projects TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_operations.employee_projects TO hr_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_operations.salary_history TO hr_readwrite_user;
GRANT SELECT, INSERT ON hr_operations.audit_log TO hr_readwrite_user;
GRANT SELECT ON hr_operations.audit_log TO hr_audit_user;
GRANT INSERT ON hr_operations.audit_log TO hr_audit_user;

REVOKE ALL PRIVILEGES ON hr_operations.salary_history FROM hr_readonly_user;
REVOKE ALL PRIVILEGES ON hr_operations.audit_log FROM hr_readonly_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_operations TO hr_admin_user, hr_readwrite_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA hr_operations TO hr_readonly_user;

INSERT INTO hr_operations.departments (department_id, department_name, department_code, department_budget, department_location)
VALUES
    (1, 'Human Resources', 'HR001', 250000.00, 'Building A - Floor 2'),
    (2, 'Engineering', 'ENG001', 1500000.00, 'Building B - Floor 3'),
    (3, 'Finance', 'FIN001', 750000.00, 'Building A - Floor 1'),
    (4, 'Marketing', 'MKT001', 500000.00, 'Building C - Floor 1');

INSERT INTO hr_operations.employees (employee_id, first_name, last_name, email_address, phone_number, hire_date, job_title, department_id, manager_id, base_salary)
VALUES
    (1, 'Alice', 'Johnson', 'alice.johnson@corporate.com', '555-0101', '2018-03-15', 'HR Director', 1, NULL, 95000.00),
    (2, 'Bob', 'Smith', 'bob.smith@corporate.com', '555-0102', '2019-06-01', 'Senior Engineer', 2, NULL, 110000.00),
    (3, 'Carol', 'Williams', 'carol.williams@corporate.com', '555-0103', '2020-01-20', 'Financial Analyst', 3, NULL, 85000.00),
    (4, 'David', 'Brown', 'david.brown@corporate.com', '555-0104', '2021-09-10', 'Marketing Manager', 4, NULL, 90000.00);