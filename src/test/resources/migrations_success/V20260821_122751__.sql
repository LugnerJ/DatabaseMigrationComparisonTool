DROP DATABASE IF EXISTS corporate_hr_db;
CREATE DATABASE corporate_hr_db;
COMMIT;

DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_manager_role;
CREATE ROLE hr_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly_role;
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_service_role;
CREATE ROLE hr_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor_role;
CREATE ROLE hr_auditor_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
COMMIT;

DROP SCHEMA IF EXISTS hr_schema;
CREATE SCHEMA hr_schema;
COMMIT;

DROP TABLE IF EXISTS hr_schema.employee_projects;
DROP TABLE IF EXISTS hr_schema.salary_history;
DROP TABLE IF EXISTS hr_schema.audit_log;
DROP TABLE IF EXISTS hr_schema.employees;
DROP TABLE IF EXISTS hr_schema.projects;
DROP TABLE IF EXISTS hr_schema.departments;
COMMIT;

CREATE TABLE hr_schema.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location VARCHAR(200),
    budget_amount NUMERIC(14,2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'PLANNED',
    total_budget NUMERIC(14,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    job_title VARCHAR(150),
    department_id INTEGER,
    manager_id INTEGER,
    base_salary NUMERIC(12,2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.employee_projects (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    unassigned_date DATE
);

CREATE TABLE hr_schema.salary_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    old_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2),
    change_reason VARCHAR(255),
    changed_by VARCHAR(150),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr_schema.audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    performed_by VARCHAR(150),
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);
COMMIT;

ALTER TABLE hr_schema.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES hr_schema.departments (department_id);

ALTER TABLE hr_schema.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES hr_schema.departments (department_id);

ALTER TABLE hr_schema.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES hr_schema.employees (employee_id);

ALTER TABLE hr_schema.employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES hr_schema.employees (employee_id);

ALTER TABLE hr_schema.employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES hr_schema.projects (project_id);

ALTER TABLE hr_schema.salary_history
    ADD CONSTRAINT fk_salaryhist_employee
    FOREIGN KEY (employee_id) REFERENCES hr_schema.employees (employee_id);
COMMIT;

CREATE INDEX idx_employees_department ON hr_schema.employees (department_id);
CREATE INDEX idx_employees_manager ON hr_schema.employees (manager_id);
CREATE INDEX idx_employees_email ON hr_schema.employees (email);
CREATE INDEX idx_projects_department ON hr_schema.projects (department_id);
CREATE INDEX idx_empproj_employee ON hr_schema.employee_projects (employee_id);
CREATE INDEX idx_empproj_project ON hr_schema.employee_projects (project_id);
CREATE INDEX idx_salaryhist_employee ON hr_schema.salary_history (employee_id);
CREATE INDEX idx_auditlog_tablename ON hr_schema.audit_log (table_name);
COMMIT;

GRANT USAGE ON SCHEMA hr_schema TO hr_admin_role;
GRANT USAGE ON SCHEMA hr_schema TO hr_manager_role;
GRANT USAGE ON SCHEMA hr_schema TO hr_readonly_role;
GRANT USAGE ON SCHEMA hr_schema TO hr_service_role;
GRANT USAGE ON SCHEMA hr_schema TO hr_auditor_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_schema TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_admin_role;

GRANT SELECT, INSERT, UPDATE ON hr_schema.departments TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_schema.employees TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_schema.projects TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_schema.employee_projects TO hr_manager_role;
GRANT SELECT, INSERT ON hr_schema.salary_history TO hr_manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_manager_role;

GRANT SELECT ON hr_schema.departments TO hr_readonly_role;
GRANT SELECT ON hr_schema.employees TO hr_readonly_role;
GRANT SELECT ON hr_schema.projects TO hr_readonly_role;
GRANT SELECT ON hr_schema.employee_projects TO hr_readonly_role;
GRANT SELECT ON hr_schema.salary_history TO hr_readonly_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON hr_schema.employee_projects TO hr_service_role;
GRANT SELECT, INSERT ON hr_schema.audit_log TO hr_service_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_schema TO hr_service_role;

GRANT SELECT ON hr_schema.audit_log TO hr_auditor_role;
GRANT SELECT ON hr_schema.salary_history TO hr_auditor_role;

REVOKE ALL PRIVILEGES ON hr_schema.audit_log FROM hr_readonly_role;
REVOKE ALL PRIVILEGES ON hr_schema.salary_history FROM hr_service_role;
COMMIT;

INSERT INTO hr_schema.departments (department_name, department_code, location, budget_amount)
VALUES
    ('Human Resources', 'HR001', 'Building A - Floor 2', 500000.00),
    ('Engineering', 'ENG001', 'Building B - Floor 3', 2500000.00),
    ('Finance', 'FIN001', 'Building A - Floor 1', 800000.00),
    ('Marketing', 'MKT001', 'Building C - Floor 1', 600000.00);
COMMIT;

INSERT INTO hr_schema.employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, base_salary)
VALUES
    ('John', 'Smith', 'john.smith@corporate.example.com', '555-0101', '2018-03-15', 'HR Director', 1, 95000.00),
    ('Jane', 'Doe', 'jane.doe@corporate.example.com', '555-0102', '2019-06-01', 'Senior Software Engineer', 2, 110000.00),
    ('Robert', 'Johnson', 'robert.johnson@corporate.example.com', '555-0103', '2020-01-10', 'Financial Analyst', 3, 75000.00),
    ('Emily', 'Davis', 'emily.davis@corporate.example.com', '555-0104', '2021-09-20', 'Marketing Specialist', 4, 68000.00);
COMMIT;