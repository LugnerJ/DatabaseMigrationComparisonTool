DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(200),
    start_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 2000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Berlin', 1000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Tokyo', 3500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Research', 'Paris', 4500000.00);
INSERT INTO employee_details (emp_id, dept_id, full_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice Smith', 'alice@company.com', '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employee_details (emp_id, dept_id, full_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob Jones', 'bob@company.com', '2021-03-22', 88000, 'Developer');
INSERT INTO employee_details (emp_id, dept_id, full_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Charlie Brown', 'charlie@company.com', '2019-11-05', 72000, 'Manager');
INSERT INTO employee_details (emp_id, dept_id, full_name, email, hire_date, salary, job_title) VALUES (104, 3, 'Diana Prince', 'diana@company.com', '2022-06-10', 65000, 'Recruiter');
INSERT INTO employee_details (emp_id, dept_id, full_name, email, hire_date, salary, job_title) VALUES (105, 4, 'Evan Wright', 'evan@company.com', '2018-08-30', 78000, 'Sales Rep');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority) VALUES (1001, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority) VALUES (1002, 2, 'Q4 Campaign', '2023-09-01', '2023-12-15', 'Planned', 2);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority) VALUES (1003, 5, 'AI Research', '2023-05-01', '2024-05-01', 'Active', 1);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority) VALUES (1004, 4, 'Global Expansion', '2023-02-01', '2023-11-01', 'On Hold', 3);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority) VALUES (1005, 1, 'System Patching', '2023-10-01', '2023-10-31', 'Started', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5001, 1001, 'Review Architecture', 101, '2023-10-15', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5002, 1001, 'Data Migration', 102, '2023-11-01', 80);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5003, 1002, 'Create Creative Assets', 103, '2023-10-20', 20);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5004, 1005, 'Testing', 101, '2023-10-25', 15);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5005, 1003, 'Literature Review', 103, '2023-11-30', 50);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date) VALUES (9001, 1001, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date) VALUES (9002, 1001, 102, 'Support', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date) VALUES (9003, 1002, 103, 'Manager', '2023-09-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date) VALUES (9004, 1005, 101, 'Lead', '2023-10-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, start_date) VALUES (9005, 1003, 102, 'Researcher', '2023-05-01');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code INTEGER;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN address TEXT;
ALTER TABLE employee_details ADD COLUMN city VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN comment TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50)