DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS api_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    author_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);
CREATE TABLE user_permissions (
    perm_id INTEGER PRIMARY KEY,
    username VARCHAR(50),
    can_read BOOLEAN,
    can_write BOOLEAN,
    can_delete BOOLEAN
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP,
    event_type VARCHAR(50),
    description TEXT
);
CREATE USER api_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO api_user;
GRANT SELECT, INSERT ON task_comments TO api_user;
GRANT SELECT, INSERT, UPDATE ON projects TO api_user;
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'HR', 100000.00, 'Chicago');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'Sales', 250000.00, 'San Francisco');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'Marketing', 150000.00, 'Austin');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (5, 'Legal', 300000.00, 'Washington');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Wilson', 'david@company.com', 3, '2022-09-01', 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, '2023-01-12', 70000.00);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (501, 'Migration V1', '2024-01-01', '2024-06-01', 'Active');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (502, 'Data Warehouse', '2024-02-01', '2024-12-01', 'Planning');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (503, 'Mobile App', '2024-03-01', '2025-01-01', 'Active');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (504, 'Cloud Infrastructure', '2024-04-01', '2024-09-01', 'On Hold');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (505, 'Security Audit', '2024-05-01', '2024-07-01', 'Completed');
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to) VALUES (1001, 501, 'Setup Database', 1, 101);
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to) VALUES (1002, 501, 'API Endpoints', 2, 102);
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to) VALUES (1003, 502, 'Data Modeling', 1, 101);
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to) VALUES (1004, 503, 'UI Design', 3, 105);
INSERT INTO tasks (task_id, proj_id, title, priority, assigned_to) VALUES (1005, 504, 'Server Migration', 2, 102);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9001, 1001, 'Initial setup complete', 101);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9002, 1002, 'Need more time for testing', 102);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9003, 1003, 'Modeling looks good', 101);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9004, 1004, 'Colors need adjustment', 105);
INSERT INTO task_comments (comment_id, task_id, content, author_id) VALUES (9005, 1005, 'Servers are ready', 102);
INSERT INTO team_members (member_id, proj_id, emp_id) VALUES (2001, 501, 101);
INSERT INTO team_members (member_id, proj_id, emp_id) VALUES (2002, 501, 102);
INSERT INTO team_members (member_id, proj_id, emp_id) VALUES (2003, 502, 101);
INSERT INTO team_members (member_id, proj_id, emp_id) VALUES (2004, 503, 105);
INSERT INTO team_members (member_id, proj_id, emp_id) VALUES (2005, 504, 102);
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (3001, 501, 101, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (3002, 501, 102, 'Backend Dev');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (3003, 502, 101, 'Architect');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (3004, 503, 105, 'UX Designer');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role) VALUES (3005, 504, 102, 'DevOps');
INSERT INTO user_permissions (perm_id, username, can_read, can_write, can_delete) VALUES (1, 'api_user', TRUE, TRUE, FALSE);
INSERT INTO user_permissions (perm_id, username, can_read, can_write, can_delete) VALUES (2, 'analyst_user', TRUE, FALSE, FALSE);
INSERT INTO system_logs (event_time, event_type, description) VALUES (CURRENT_TIMESTAMP, 'INIT', 'Migration script completed');
INSERT INTO system_logs (event_time, event_type, description) VALUES (CURRENT_TIMESTAMP, 'DATA_LOAD', 'Departments loaded');
INSERT INTO system_logs (event_time, event_type, description) VALUES (CURRENT_TIMESTAMP, 'DATA_LOAD', 'Employees loaded');
INSERT INTO system_logs (event_time, event_type, description) VALUES (CURRENT_TIMESTAMP, 'DATA_LOAD', 'Projects loaded');
INSERT INTO system_logs (event_time, event_type, description) VALUES (CURRENT_TIMESTAMP, 'USER_SETUP', 'User roles configured');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE team_members ADD COLUMN join_date DATE;
ALTER TABLE user_permissions ADD COLUMN description TEXT;
ALTER TABLE system_logs ADD COLUMN severity VARCHAR(20);
INSERT INTO system_logs (event_time, event_type, description, severity) VALUES (CURRENT_TIMESTAMP, 'SCHEMA_CHANGE', 'Added columns', 'INFO');
INSERT INTO system_logs (event_time, event_type, description, severity) VALUES (CURRENT_TIMESTAMP, 'SCHEMA_CHANGE', 'Applied primary indexes', 'INFO');
INSERT INTO system_logs (event_time, event_type, description, severity) VALUES (CURRENT_TIMESTAMP, 'SCHEMA_CHANGE', 'Validated constraints', 'INFO');
INSERT INTO system_logs (event_time, event_type, description, severity) VALUES (CURRENT_TIMESTAMP, 'SCHEMA_CHANGE', 'Updated permissions', 'INFO');
INSERT INTO system_logs (event_time, event_type, description, severity) VALUES (CURRENT_TIMESTAMP, 'SCHEMA_CHANGE', 'Cleaned up metadata', 'INFO');
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET priority_level = 1 WHERE proj_id = 501;
UPDATE projects SET priority_level = 2 WHERE proj_id = 502;
UPDATE tasks SET estimated_hours = 40.00 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 20.00 WHERE task_id = 1002;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-02' WHERE dept_id = 2;
UPDATE system_logs SET severity = 'CRITICAL' WHERE event_type = 'INIT';
UPDATE system_logs SET severity = 'WARNING' WHERE event_type = 'USER_SETUP';