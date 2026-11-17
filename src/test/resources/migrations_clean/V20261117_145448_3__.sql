DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS project_allocations;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE employee_departments (
    emp_id INTEGER REFERENCES employees(emp_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    assignment_date DATE,
    role_title VARCHAR(100),
    PRIMARY KEY (emp_id, dept_id)
);
CREATE TABLE project_allocations (
    allocation_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_per_week INTEGER,
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_location, budget_allocation) VALUES (3, 'HR', 'Chicago', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 85000, 'active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 92000, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (501, 'Brand Refresh', '2023-06-01', '2023-12-31', 2);
INSERT INTO employee_departments (emp_id, dept_id, assignment_date, role_title) VALUES (101, 1, '2020-01-15', 'Lead Dev');
INSERT INTO employee_departments (emp_id, dept_id, assignment_date, role_title) VALUES (102, 2, '2021-03-22', 'Specialist');
INSERT INTO employee_departments (emp_id, dept_id, assignment_date, role_title) VALUES (103, 1, '2019-11-05', 'Architect');
INSERT INTO project_allocations (allocation_id, project_id, emp_id, hours_per_week, role_description) VALUES (1001, 500, 101, 40, 'Backend Development');
INSERT INTO project_allocations (allocation_id, project_id, emp_id, hours_per_week, role_description) VALUES (1002, 500, 103, 35, 'System Design');
INSERT INTO project_allocations (allocation_id, project_id, emp_id, hours_per_week, role_description) VALUES (1003, 501, 102, 20, 'Content Strategy');
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed) VALUES (9001, 500, 'Database Schema', 'Normalize tables', 101, '2023-05-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed) VALUES (9002, 500, 'API Auth', 'Implement OAuth2', 101, '2023-06-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, is_completed) VALUES (9003, 501, 'Logo Design', 'Rebrand assets', 102, '2023-08-01', FALSE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20) DEFAULT NULL;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100) DEFAULT NULL;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255) DEFAULT 'Internal';
ALTER TABLE projects ADD COLUMN budget_total INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER DEFAULT NULL;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5) DEFAULT 'A0000';
ALTER TABLE departments ADD COLUMN office_floor INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(10) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE employee_departments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_departments ADD COLUMN probation_end_date DATE DEFAULT NULL;
ALTER TABLE employee_departments ADD COLUMN supervisor_id INTEGER DEFAULT NULL;
ALTER TABLE project_allocations ADD COLUMN is_billable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_allocations ADD COLUMN rate_per_hour INTEGER DEFAULT 0;
ALTER TABLE project_allocations ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';