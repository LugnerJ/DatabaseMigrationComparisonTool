DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-01', 70000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority) VALUES (11, 'Website Redesign', '2023-06-01', '2023-09-01', 'Planned', 2);
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1001, 10, 'Database Schema Setup', 'Define tables and relations', 101, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1002, 10, 'API Integration', 'Connect internal services', 102, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date) VALUES (1003, 11, 'Logo Design', 'Update branding assets', 103, '2023-07-01');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5001, 1001, 102, 'The schema design looks solid.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5002, 1001, 101, 'Thanks, let me know if any updates are needed.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5003, 1002, 101, 'API documentation is ready.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (9001, 10, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (9002, 10, 102, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (9003, 11, 103, 'Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN total_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
UPDATE employees SET phone_number = '555-0101', address = '123 Pine St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Elm St' WHERE emp_id = 103;
UPDATE projects SET manager_id = 101, total_cost = 50000.00 WHERE project_id = 10;
UPDATE projects SET manager_id = 103, total_cost = 15000.00 WHERE project_id = 11;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1003;
UPDATE task_comments SET is_internal = TRUE WHERE comment_id = 5001;
UPDATE project_assignments SET hourly_rate = 150.00 WHERE assignment_id = 9001;
UPDATE project_assignments SET hourly_rate = 100.00 WHERE assignment_id = 9002;
UPDATE project_assignments SET hourly_rate = 80.00 WHERE assignment_id = 9003;
INSERT INTO departments (dept_id, dept_name, office_location, budget, parent_dept_id) VALUES (4, 'Cloud Infrastructure', 'Building A', 100000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, address) VALUES (104, 'David', 'Miller', 'david@company.com', 4, '2023-01-01', 90000, '555-0104', '321 Birch St');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id, total_cost) VALUES (12, 'Security Audit', '2023-08-01', '2023-10-01', 'Active', 1, 104, 25000.00);
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1004, 12, 'Network Scan', 'Perform vulnerability scan', 104, '2023-08-15', 30);
INSERT INTO task_comments (comment_id, task_id, author_id, content, is_internal) VALUES (5004, 1004, 104, 'Started scanning phase.', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hourly_rate) VALUES (9004, 12, 104, 'Security Lead', 180.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget, parent_dept_id) VALUES (5, 'DevOps', 'Building A', 80000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number, address) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 5, '2023-02-01', 92000, '555-0105', '654 Cedar St');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1005, 10, 'CI/CD Pipeline', 'Implement GitLab runners', 105, '2023-04-01', 50);
INSERT INTO task_comments (comment_id, task_id, author_id, content, is_internal) VALUES (5005, 1005, 105, 'Initial runners deployed.', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hourly_rate) VALUES (9005, 10, 105, 'DevOps Engineer', 120.00);
SELECT * FROM employees WHERE salary > 80000;
SELECT project_name, status FROM projects WHERE status = 'Active';
SELECT dept_name, budget FROM departments WHERE budget > 200000;
SELECT title, due_date FROM project_tasks WHERE assigned_to = 101;
SELECT author_id, content FROM task_comments WHERE is_internal = FALSE;
SELECT * FROM project_assignments WHERE hourly_rate > 100;