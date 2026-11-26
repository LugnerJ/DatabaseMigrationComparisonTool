DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS payroll_history;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(20),
    capacity INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_metadata (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE payroll_history (
    payroll_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    payment_date DATE,
    gross_amount NUMERIC(15, 2),
    tax_withholding NUMERIC(15, 2),
    net_amount NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    work_date DATE,
    hours_worked NUMERIC(5, 2),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON payroll_history TO hr_manager;
GRANT SELECT ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
GRANT SELECT, INSERT, UPDATE ON work_logs TO project_lead;
GRANT SELECT ON employees TO project_lead;
INSERT INTO office_locations (name, address, city, state, zip_code, capacity) VALUES ('HQ', '123 Main St', 'New York', 'NY', '10001', 500);
INSERT INTO office_locations (name, address, city, state, zip_code, capacity) VALUES ('Branch A', '456 Oak St', 'San Francisco', 'CA', '94105', 200);
INSERT INTO office_locations (name, address, city, state, zip_code, capacity) VALUES ('Branch B', '789 Pine St', 'Austin', 'TX', '73301', 150);
INSERT INTO departments (department_name, budget) VALUES ('Engineering', 5000000.00);
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 1000000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 2000000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Project Alpha', 'In Progress', 500000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Project Beta', 'Planning', 300000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('Project Gamma', 'Completed', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 120000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 1, 130000.00);
INSERT INTO employee_roles (employee_id, role_name) VALUES (1, 'Lead Developer');
INSERT INTO employee_roles (employee_id, role_name) VALUES (2, 'HR Specialist');
INSERT INTO employee_roles (employee_id, role_name) VALUES (3, 'Senior Engineer');
INSERT INTO payroll_history (employee_id, payment_date, gross_amount, tax_withholding, net_amount) VALUES (1, '2023-10-01', 10000.00, 2500.00, 7500.00);
INSERT INTO payroll_history (employee_id, payment_date, gross_amount, tax_withholding, net_amount) VALUES (2, '2023-10-01', 8000.00, 2000.00, 6000.00);
INSERT INTO payroll_history (employee_id, payment_date, gross_amount, tax_withholding, net_amount) VALUES (3, '2023-10-01', 11000.00, 2800.00, 8200.00);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Technical Lead', 400);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Backend Developer', 300);
INSERT INTO work_logs (employee_id, project_id, work_date, hours_worked, description) VALUES (1, 1, '2023-10-02', 8.0, 'API Integration');
INSERT INTO work_logs (employee_id, project_id, work_date, hours_worked, description) VALUES (3, 2, '2023-10-02', 7.5, 'Database Schema');
INSERT INTO work_logs (employee_id, project_id, work_date, hours_worked, description) VALUES (1, 1, '2023-10-03', 8.0, 'Code Review');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('company_name', 'Global Tech Solutions');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('version', '1.0.4');
INSERT INTO company_metadata (meta_key, meta_value) VALUES ('environment', 'production');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE work_logs ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE payroll_history ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE company_metadata ADD COLUMN category VARCHAR(50);
COMMIT;