DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS inventory_clerk;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);
CREATE TABLE company_assets (
    asset_id INTEGER PRIMARY KEY,
    asset_name VARCHAR(100),
    asset_type VARCHAR(50),
    purchase_date DATE,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    asset_id INTEGER REFERENCES company_assets(asset_id),
    change_date TIMESTAMP,
    change_type VARCHAR(50),
    details VARCHAR(255)
);
CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    evaluation_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON company_assets TO inventory_clerk;
GRANT SELECT, INSERT ON inventory_logs TO inventory_clerk;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Chicago', 1500000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 105000, 'Active');
INSERT INTO company_assets (asset_id, asset_name, asset_type, purchase_date, status, assigned_to) VALUES (5001, 'Laptop Pro 15', 'Hardware', '2022-05-10', 'In Use', 101);
INSERT INTO company_assets (asset_id, asset_name, asset_type, purchase_date, status, assigned_to) VALUES (5002, 'Monitor 27', 'Hardware', '2022-06-12', 'In Use', 102);
INSERT INTO employee_performance (emp_id, evaluation_date, rating, comments) VALUES (101, '2023-12-01', 5, 'Exceeds expectations');
INSERT INTO employee_performance (emp_id, evaluation_date, rating, comments) VALUES (102, '2023-12-01', 4, 'Meets expectations');
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated) VALUES (101, 'Cloud Migration', '2024-01-01', '2024-06-30', 800);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated) VALUES (102, 'Security Audit', '2024-02-01', '2024-04-30', 400);
INSERT INTO inventory_logs (asset_id, change_date, change_type, details) VALUES (5001, CURRENT_TIMESTAMP, 'ASSIGNED', 'Assigned to John Doe');
INSERT INTO inventory_logs (asset_id, change_date, change_type, details) VALUES (5002, CURRENT_TIMESTAMP, 'ASSIGNED', 'Assigned to Jane Smith');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN replacement_cost NUMERIC(10, 2);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_alignment INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE company_assets ALTER COLUMN status SET DEFAULT 'Available';
ALTER TABLE inventory_logs ALTER COLUMN change_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_performance ALTER COLUMN evaluation_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN priority_level SET DEFAULT 'Medium';
ALTER TABLE employees RENAME COLUMN middle_name TO mname;
ALTER TABLE employees RENAME COLUMN phone_number TO phone;
ALTER TABLE employees RENAME COLUMN street_address TO addr_street;
ALTER TABLE employees RENAME COLUMN city TO addr_city;
ALTER TABLE employees RENAME COLUMN zip_code TO addr_zip;
ALTER TABLE company_assets RENAME COLUMN serial_number TO serial_no;
ALTER TABLE company_assets RENAME COLUMN vendor_name TO vendor;
ALTER TABLE company_assets RENAME COLUMN replacement_cost TO cost;
ALTER TABLE employee_performance RENAME COLUMN reviewer_id TO rev_id;
ALTER TABLE employee_performance RENAME COLUMN goal_alignment TO goal_score;
ALTER TABLE project_assignments RENAME COLUMN project_lead_id TO lead_id;
ALTER TABLE project_assignments RENAME COLUMN client_name TO client;
ALTER TABLE project_assignments RENAME COLUMN budget_estimate TO est_budget;