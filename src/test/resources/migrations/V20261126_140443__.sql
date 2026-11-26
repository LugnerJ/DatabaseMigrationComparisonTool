DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_resources;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS hr_manager;
DROP USER IF EXISTS data_user_01;
DROP USER IF EXISTS hr_user_01;

CREATE ROLE analyst_role;
CREATE ROLE hr_manager;

CREATE USER data_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO data_user_01;
GRANT hr_manager TO hr_user_01;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INT,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20),
    last_updated TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_code VARCHAR(20),
    role_name VARCHAR(50),
    hours_allocated INT,
    start_date DATE,
    end_date DATE,
    priority_level INT
);

CREATE TABLE employee_performance_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    evaluation_date DATE,
    rating INT,
    reviewer_comments TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    audit_id UUID DEFAULT gen_random_uuid()
);

CREATE TABLE company_resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    resource_type VARCHAR(50),
    quantity_available INT,
    maintenance_interval_days INT,
    last_serviced DATE,
    storage_facility_id INT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON departments, employees, project_assignments, employee_performance_logs, company_resources TO hr_manager;

INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Marketing', 'Building D', 200000.00);
INSERT INTO departments (name, office_location, budget_allocation) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, '2019-03-22', 1);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000, '2021-06-10', 2);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 65000, '2022-09-01', 3);
INSERT INTO employees (first_name, last_name, email, salary, hire_date, department_id) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 70000, '2023-02-15', 4);

INSERT INTO project_assignments (employee_id, project_code, role_name, hours_allocated, start_date, priority_level) VALUES (1, 'PRJ001', 'Lead', 40, '2023-01-01', 1);
INSERT INTO project_assignments (employee_id, project_code, role_name, hours_allocated, start_date, priority_level) VALUES (2, 'PRJ001', 'Support', 20, '2023-01-01', 2);
INSERT INTO project_assignments (employee_id, project_code, role_name, hours_allocated, start_date, priority_level) VALUES (3, 'PRJ002', 'Coordinator', 30, '2023-04-01', 1);
INSERT INTO project_assignments (employee_id, project_code, role_name, hours_allocated, start_date, priority_level) VALUES (4, 'PRJ003', 'Analyst', 25, '2023-06-01', 3);
INSERT INTO project_assignments (employee_id, project_code, role_name, hours_allocated, start_date, priority_level) VALUES (5, 'PRJ004', 'Specialist', 35, '2023-08-01', 2);

INSERT INTO employee_performance_logs (employee_id, evaluation_date, rating, reviewer_comments) VALUES (1, '2023-12-01', 5, 'Excellent performance.');
INSERT INTO employee_performance_logs (employee_id, evaluation_date, rating, reviewer_comments) VALUES (2, '2023-12-01', 4, 'Very good contribution.');
INSERT INTO employee_performance_logs (employee_id, evaluation_date, rating, reviewer_comments) VALUES (3, '2023-12-01', 3, 'Meeting expectations.');
INSERT INTO employee_performance_logs (employee_id, evaluation_date, rating, reviewer_comments) VALUES (4, '2023-12-01', 4, 'Good analytical skills.');
INSERT INTO employee_performance_logs (employee_id, evaluation_date, rating, reviewer_comments) VALUES (5, '2023-12-01', 5, 'Exceptional marketing results.');

INSERT INTO company_resources (resource_name, resource_type, quantity_available, maintenance_interval_days) VALUES ('Laptop M1', 'Hardware', 50, 365);
INSERT INTO company_resources (resource_name, resource_type, quantity_available, maintenance_interval_days) VALUES ('Desk Chair', 'Furniture', 100, 730);
INSERT INTO company_resources (resource_name, resource_type, quantity_available, maintenance_interval_days) VALUES ('Monitor 27in', 'Hardware', 75, 365);
INSERT INTO company_resources (resource_name, resource_type, quantity_available, maintenance_interval_days) VALUES ('Conference Phone', 'Communication', 10, 180);
INSERT INTO company_resources (resource_name, resource_type, quantity_available, maintenance_interval_days) VALUES ('Printer Pro', 'Office Equipment', 5, 90);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN milestone_count INT;
ALTER TABLE company_resources ADD COLUMN serial_number VARCHAR(50);