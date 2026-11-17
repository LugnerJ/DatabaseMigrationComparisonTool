DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    description TEXT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_title VARCHAR(255),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    proj_id INT REFERENCES projects(proj_id),
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (1, 'Engineering', 'New York', 500000.00, 'Alice');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (2, 'Marketing', 'San Francisco', 250000.00, 'Bob');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (3, 'HR', 'Chicago', 150000.00, 'Charlie');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (4, 'Sales', 'Austin', 300000.00, 'David');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (5, 'Legal', 'Seattle', 200000.00, 'Eve');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (101, 1, 'John', 'Doe', 'john.doe@example.com', 95000, '2020-01-15');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@example.com', 98000, '2020-02-20');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (103, 2, 'Mike', 'Brown', 'mike.brown@example.com', 85000, '2021-03-10');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (104, 3, 'Sarah', 'Davis', 'sarah.davis@example.com', 75000, '2021-06-05');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (105, 4, 'Chris', 'Wilson', 'chris.wilson@example.com', 80000, '2022-01-12');

INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level, description) VALUES (501, 'Alpha', '2023-01-01', '2023-12-31', 'In Progress', 1, 'Core Infrastructure');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level, description) VALUES (502, 'Beta', '2023-02-01', '2023-11-30', 'Planning', 2, 'Marketing Campaign');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level, description) VALUES (503, 'Gamma', '2023-03-01', '2023-09-30', 'Completed', 3, 'Internal Tools');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level, description) VALUES (504, 'Delta', '2023-04-01', '2024-03-31', 'Active', 1, 'New Market Expansion');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level, description) VALUES (505, 'Epsilon', '2023-05-01', '2023-10-31', 'Active', 2, 'Product Upgrade');

INSERT INTO tasks (task_id, proj_id, assigned_to, task_title, deadline, estimated_hours) VALUES (1001, 501, 101, 'Setup Server', '2023-06-01 17:00:00', 20);
INSERT INTO tasks (task_id, proj_id, assigned_to, task_title, deadline, estimated_hours) VALUES (1002, 501, 102, 'Database Migration', '2023-06-15 17:00:00', 40);
INSERT INTO tasks (task_id, proj_id, assigned_to, task_title, deadline, estimated_hours) VALUES (1003, 502, 103, 'Social Media Post', '2023-07-01 12:00:00', 5);
INSERT INTO tasks (task_id, proj_id, assigned_to, task_title, deadline, estimated_hours) VALUES (1004, 503, 104, 'Training Session', '2023-07-15 10:00:00', 10);
INSERT INTO tasks (task_id, proj_id, assigned_to, task_title, deadline, estimated_hours) VALUES (1005, 504, 105, 'Lead Qualification', '2023-08-01 09:00:00', 15);

INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (1, 1001, 101, 'Infrastructure ready.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (2, 1002, 102, 'Almost finished.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (3, 1003, 103, 'Reviewing content.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (4, 1004, 104, 'Scheduling meetings.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (5, 1005, 105, 'Awaiting approvals.');

INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_description, assignment_date) VALUES (1, 101, 501, 'Lead Dev', '2023-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_description, assignment_date) VALUES (2, 102, 501, 'Backend Dev', '2023-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_description, assignment_date) VALUES (3, 103, 502, 'Marketing Lead', '2023-02-01');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_description, assignment_date) VALUES (4, 104, 503, 'HR Coordinator', '2023-03-01');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_description, assignment_date) VALUES (5, 105, 504, 'Sales Associate', '2023-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number FLOAT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN severity_level INT;
ALTER TABLE task_comments ADD COLUMN resolved_by INT;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN view_count INT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;