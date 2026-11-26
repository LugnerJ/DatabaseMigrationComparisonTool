DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget_code VARCHAR(50),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_level INTEGER,
    email_address VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    status_code VARCHAR(10)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(200),
    priority_level INTEGER,
    deadline_date DATE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    task_description TEXT
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity_count INTEGER,
    purchase_date DATE,
    depreciation_rate NUMERIC(5, 2),
    is_serviced BOOLEAN
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    emergency_contact VARCHAR(100),
    address_line_one VARCHAR(200),
    zip_postal_code VARCHAR(20),
    country_code VARCHAR(5),
    blood_type VARCHAR(5),
    notes TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date DATE,
    completion_status VARCHAR(20),
    role_assigned VARCHAR(50),
    bonus_eligible BOOLEAN
);
CREATE ROLE manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_role;
INSERT INTO departments (dept_id, name, budget_code, location_code, manager_name) VALUES (1, 'Engineering', 'B-100', 101, 'John Doe');
INSERT INTO departments (dept_id, name, budget_code, location_code, manager_name) VALUES (2, 'HR', 'B-200', 102, 'Jane Smith');
INSERT INTO departments (dept_id, name, budget_code, location_code, manager_name) VALUES (3, 'Finance', 'B-300', 103, 'Bob Brown');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary_level, email_address, status_code) VALUES (101, 'Alice', 'White', 1, '2020-01-15', 5, 'alice@company.com', 'A');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary_level, email_address, status_code) VALUES (102, 'Charlie', 'Black', 2, '2021-03-22', 4, 'charlie@company.com', 'A');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary_level, email_address, status_code) VALUES (103, 'David', 'Green', 3, '2019-11-10', 6, 'david@company.com', 'A');
INSERT INTO project_tasks (task_id, task_name, priority_level, deadline_date, estimated_hours, actual_hours, task_description) VALUES (501, 'Refactor DB', 1, '2024-12-31', 40.0, 35.5, 'Code cleanup');
INSERT INTO project_tasks (task_id, task_name, priority_level, deadline_date, estimated_hours, actual_hours, task_description) VALUES (502, 'Audit Files', 2, '2024-11-30', 20.0, 22.0, 'Compliance check');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assignment_date, completion_status, role_assigned, bonus_eligible) VALUES (901, 101, 501, '2024-01-10', 'IN_PROGRESS', 'Lead Dev', TRUE);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assignment_date, completion_status, role_assigned, bonus_eligible) VALUES (902, 103, 502, '2024-02-15', 'COMPLETED', 'Auditor', FALSE);
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity_count, purchase_date, depreciation_rate, is_serviced) VALUES (701, 1, 'Laptop', 50, '2023-05-20', 20.0, TRUE);
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity_count, purchase_date, depreciation_rate, is_serviced) VALUES (702, 2, 'Printer', 5, '2022-08-10', 10.0, FALSE);
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line_one, zip_postal_code, country_code, blood_type, notes) VALUES (1001, 101, 'Emergency 1', 'Street 1', '12345', 'US', 'O+', 'None');
INSERT INTO employee_details (detail_id, emp_id, emergency_contact, address_line_one, zip_postal_code, country_code, blood_type, notes) VALUES (1002, 102, 'Emergency 2', 'Street 2', '67890', 'US', 'A-', 'None');
ALTER TABLE employees ADD COLUMN seniority_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN internal_rank VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_index NUMERIC(3, 1) DEFAULT 1.0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_identifier INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(15);
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN lease_expiry_date DATE;
ALTER TABLE employee_details ADD COLUMN medical_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);