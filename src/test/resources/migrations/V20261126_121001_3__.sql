DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS data_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    allocated_hours INTEGER,
    priority_level INTEGER
);
CREATE TABLE employee_performance (
    review_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    reviewer_id INTEGER,
    comments TEXT,
    metric_a INTEGER,
    metric_b INTEGER,
    metric_c INTEGER,
    total_score INTEGER,
    archive_status VARCHAR(20)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_type VARCHAR(100),
    quantity INTEGER,
    acquired_date DATE,
    maintenance_date DATE,
    depreciation_rate NUMERIC(5, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    changed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER data_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_role;
GRANT analyst_role TO data_user;
INSERT INTO departments (dept_id, dept_name, budget, location, manager_id) VALUES (1, 'Engineering', 500000.00, 'New York', 101);
INSERT INTO departments (dept_id, dept_name, budget, location, manager_id) VALUES (2, 'Sales', 300000.00, 'Chicago', 102);
INSERT INTO departments (dept_id, dept_name, budget, location, manager_id) VALUES (3, 'HR', 150000.00, 'Remote', 103);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15', 1, 'Full-time', 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 85000, '2021-03-22', 2, 'Full-time', 'Sales Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, dept_id, status, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 75000, '2019-11-05', 3, 'Full-time', 'HR Specialist');
INSERT INTO project_assignments (emp_id, project_name, start_date, role_description, allocated_hours, priority_level) VALUES (101, 'Cloud Migration', '2023-01-01', 'Architect', 40, 1);
INSERT INTO project_assignments (emp_id, project_name, start_date, role_description, allocated_hours, priority_level) VALUES (102, 'Regional Expansion', '2023-02-01', 'Lead', 35, 2);
INSERT INTO project_assignments (emp_id, project_name, start_date, role_description, allocated_hours, priority_level) VALUES (103, 'Training Portal', '2023-04-10', 'Coordinator', 20, 3);
INSERT INTO employee_performance (emp_id, review_date, reviewer_id, comments, metric_a, metric_b, metric_c, total_score) VALUES (101, '2023-12-01', 999, 'Excellent performance', 9, 8, 9, 26);
INSERT INTO employee_performance (emp_id, review_date, reviewer_id, comments, metric_a, metric_b, metric_c, total_score) VALUES (102, '2023-12-05', 999, 'Good progress', 7, 7, 8, 22);
INSERT INTO employee_performance (emp_id, review_date, reviewer_id, comments, metric_a, metric_b, metric_c, total_score) VALUES (103, '2023-12-10', 999, 'Consistent', 8, 8, 8, 24);
INSERT INTO department_resources (dept_id, resource_type, quantity, acquired_date, maintenance_date, depreciation_rate) VALUES (1, 'Server Rack', 5, '2022-01-01', '2024-01-01', 0.15);
INSERT INTO department_resources (dept_id, resource_type, quantity, acquired_date, maintenance_date, depreciation_rate) VALUES (2, 'Laptop', 20, '2022-06-01', '2024-06-01', 0.20);
INSERT INTO department_resources (dept_id, resource_type, quantity, acquired_date, maintenance_date, depreciation_rate) VALUES (3, 'Office Chair', 15, '2021-09-01', '2024-09-01', 0.10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN client_contact VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN documentation_link TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN training_requirements TEXT;
ALTER TABLE employee_performance ADD COLUMN career_goals TEXT;
ALTER TABLE employee_performance ADD COLUMN mentor_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE department_resources ADD COLUMN vendor_name VARCHAR(200);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE department_resources ADD COLUMN location_room VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN current_status VARCHAR(50);