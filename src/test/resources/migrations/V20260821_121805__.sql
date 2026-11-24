DROP DATABASE IF EXISTS corporate_hr_platform;

CREATE DATABASE corporate_hr_platform;

COMMIT;

DROP ROLE IF EXISTS hr_admin;

CREATE ROLE hr_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;

CREATE ROLE hr_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_app;

CREATE ROLE hr_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;

CREATE ROLE hr_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

DROP TABLE IF EXISTS employee_projects;

DROP TABLE IF EXISTS salaries;

DROP TABLE IF EXISTS audit_log;

DROP TABLE IF EXISTS projects;

DROP TABLE IF EXISTS employees;

DROP TABLE IF EXISTS departments;

COMMIT;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    location VARCHAR(200),
    cost_center_code VARCHAR(50),
    established_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    job_title VARCHAR(150),
    department_id INTEGER,
    manager_id INTEGER,
    base_salary NUMERIC(12,2),
    employment_status VARCHAR(30) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(14,2),
    department_id INTEGER,
    project_status VARCHAR(30) DEFAULT 'PLANNED',
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    project_role VARCHAR(100),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    currency_code VARCHAR(10) DEFAULT 'USD',
    effective_date DATE NOT NULL,
    end_date DATE,
    approved_by VARCHAR(150),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    changed_at TIMESTAMP DEFAULT NOW(),
    old_data_snapshot TEXT,
    new_data_snapshot TEXT
);

COMMIT;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employees
    ADD COLUMN termination_date DATE;

ALTER TABLE employees
    ADD COLUMN emergency_contact_name VARCHAR(150);

ALTER TABLE employees
    ADD COLUMN emergency_contact_phone VARCHAR(30);

ALTER TABLE departments
    ADD COLUMN annual_budget NUMERIC(14,2);

ALTER TABLE projects
    ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';

COMMIT;

CREATE INDEX idx_employees_department_id ON employees (department_id);

CREATE INDEX idx_employees_manager_id ON employees (manager_id);

CREATE INDEX idx_projects_department_id ON projects (department_id);

CREATE INDEX idx_salaries_employee_id ON salaries (employee_id);

CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

COMMIT;

GRANT USAGE ON SCHEMA public TO hr_admin;

GRANT USAGE ON SCHEMA public TO hr_readonly;

GRANT USAGE ON SCHEMA public TO hr_app;

GRANT USAGE ON SCHEMA public TO hr_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO hr_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO hr_app;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_app;

GRANT SELECT, INSERT, UPDATE ON projects TO hr_app;

GRANT SELECT, INSERT, UPDATE ON employee_projects TO hr_app;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_app;

GRANT SELECT ON audit_log TO hr_auditor;

GRANT SELECT ON salaries TO hr_auditor;

REVOKE DELETE ON employees FROM hr_app;

REVOKE DELETE ON departments FROM hr_app;

REVOKE DELETE ON projects FROM hr_app;

REVOKE ALL PRIVILEGES ON salaries FROM hr_readonly;

REVOKE ALL PRIVILEGES ON audit_log FROM hr_app;

COMMIT;

INSERT INTO departments (department_name, location, cost_center_code, annual_budget) VALUES
    ('Human Resources', 'New York', 'CC-HR-001', 500000.00),
    ('Engineering', 'San Francisco', 'CC-ENG-002', 2500000.00),
    ('Finance', 'Chicago', 'CC-FIN-003', 800000.00),
    ('Marketing', 'Austin', 'CC-MKT-004', 650000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, base_salary) VALUES
    ('Alice', 'Johnson', 'alice.johnson@corporate.com', '2020-03-15', 'HR Manager', 1, 95000.00),
    ('Bob', 'Smith', 'bob.smith@corporate.com', '2019-06-01', 'Senior Engineer', 2, 120000.00),
    ('Carol', 'Williams', 'carol.williams@corporate.com', '2021-01-10', 'Financial Analyst', 3, 85000.00),
    ('David', 'Brown', 'david.brown@corporate.com', '2018-11-20', 'Marketing Director', 4, 110000.00);

INSERT INTO projects (project_name, project_description, start_date, budget, department_id) VALUES
    ('Payroll System Upgrade', 'Modernize internal payroll processing system', '2024-01-01', 300000.00, 1),
    ('Cloud Migration Initiative', 'Migrate on-prem infrastructure to cloud', '2024-02-01', 750000.00, 2),
    ('Q3 Budget Analysis', 'Comprehensive quarterly budget review', '2024-07-01', 50000.00, 3);

COMMIT;