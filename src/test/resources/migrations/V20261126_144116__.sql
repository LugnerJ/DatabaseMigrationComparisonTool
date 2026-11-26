DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(12, 2),
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    bonus_percentage DECIMAL(5, 2)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    hours_allocated INT,
    priority_level INT
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    status VARCHAR(20)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    acquisition_cost DECIMAL(15, 2),
    quantity_in_stock INT
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;
INSERT INTO departments VALUES (1, 'Engineering', 'US-01', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 'US-02', 150000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 85000.00, '2020-01-15', 1, 'Senior Engineer', 5.00);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 92000.00, '2019-03-22', 1, 'Tech Lead', 7.50);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 60000.00, '2021-06-10', 2, 'Recruiter', 2.00);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated, priority_level) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 2000, 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, end_date, hours_allocated, priority_level) VALUES (102, 'Security Audit', '2023-05-01', '2023-08-01', 500, 2);
INSERT INTO employee_tasks (emp_id, task_description, due_date, status) VALUES (101, 'Refactor API modules', '2023-10-15', 'IN_PROGRESS');
INSERT INTO employee_tasks (emp_id, task_description, due_date, status) VALUES (102, 'Perform Penetration Test', '2023-09-20', 'PENDING');
INSERT INTO department_resources (dept_id, resource_name, acquisition_cost, quantity_in_stock) VALUES (1, 'Server Rack', 12000.00, 5);
INSERT INTO department_resources (dept_id, resource_name, acquisition_cost, quantity_in_stock) VALUES (1, 'Development Laptop', 2500.00, 50);
INSERT INTO department_resources (dept_id, resource_name, acquisition_cost, quantity_in_stock) VALUES (2, 'Office Chairs', 300.00, 20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE employee_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET DEFAULT 'Unknown';
ALTER TABLE department_resources ALTER COLUMN acquisition_cost SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(100);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_assignments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE department_resources ADD COLUMN depreciation_rate DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN budget_estimate DECIMAL(15, 2);
ALTER TABLE employee_tasks ADD COLUMN tag_category VARCHAR(30);
ALTER TABLE department_resources ADD COLUMN location_rack VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN annual_review_month INT;
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE department_resources ADD COLUMN maintenance_schedule_days INT;