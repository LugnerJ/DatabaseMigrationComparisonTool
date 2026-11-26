DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Marketing', 250000);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (3, 'Human Resources', 100000);

INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-15', 90000, 'Active');
INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Active');
INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, status) VALUES (103, 'Charlie Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'On Leave');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (501, 'Infrastructure Upgrade', '2023-06-01', '2023-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (502, 'Brand Relaunch', '2024-01-10', '2024-06-30', 2, 103);

INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (1001, 501, 101, 'Project Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (1002, 501, 102, 'Backend Developer');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (1003, 502, 103, 'Marketing Coordinator');

INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (9001, 501, 'Server Config', 40, 35, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (9002, 501, 'Database Migration', 80, 85, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed) VALUES (9003, 502, 'Market Research', 60, 55, FALSE);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

ALTER TABLE departments ADD COLUMN department_location VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN assigned_date DATE;

UPDATE departments SET department_location = 'New York' WHERE dept_id = 1;
UPDATE departments SET department_location = 'London' WHERE dept_id = 2;
UPDATE departments SET department_location = 'Berlin' WHERE dept_id = 3;

UPDATE employee_details SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employee_details SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET project_status = 'In Progress' WHERE project_id = 501;
UPDATE projects SET project_status = 'Planned' WHERE project_id = 502;

UPDATE project_tasks SET due_date = '2023-12-31' WHERE task_id = 9001;
UPDATE project_tasks SET due_date = '2024-01-15' WHERE task_id = 9002;
UPDATE project_tasks SET due_date = '2024-06-30' WHERE task_id = 9003;

UPDATE project_members SET assigned_date = '2023-06-01' WHERE member_id = 1001;
UPDATE project_members SET assigned_date = '2023-06-01' WHERE member_id = 1002;
UPDATE project_members SET assigned_date = '2024-01-10' WHERE member_id = 1003;