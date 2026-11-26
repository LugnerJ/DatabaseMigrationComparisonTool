DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_id INTEGER,
    dept_head_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_level INTEGER,
    status VARCHAR(20),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    is_lead BOOLEAN
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks TO manager_role;
GRANT manager_role TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_history TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'US-NY', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'HR', 'US-CA', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 92000, 1);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (500, 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO tasks (task_id, project_id, task_description, completion_percentage) VALUES (1001, 500, 'Setup Infrastructure', 50);
INSERT INTO tasks (task_id, project_id, task_description, completion_percentage) VALUES (1002, 500, 'Database Schema', 20);
INSERT INTO tasks (task_id, project_id, task_description, completion_percentage) VALUES (1003, 500, 'Security Audit', 0);
INSERT INTO tasks (task_id, project_id, task_description, completion_percentage) VALUES (1004, 500, 'Deployment Pipeline', 10);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (9001, 1001, 'Started work on infra', 101);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (9002, 1001, 'Blocked by hardware', 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5001, 500, 101, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (5002, 500, 102, 'DevOps Engineer');

UPDATE departments SET budget_limit = 550000.00 WHERE dept_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE tasks SET completion_percentage = 100 WHERE task_id = 1001;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 500 AND priority_level = 1;
UPDATE task_comments SET comment_body = 'Resolved: Infrastructure ready' WHERE comment_id = 9001;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 5001;
UPDATE employees SET status = 'ACTIVE' WHERE emp_id = 101;
UPDATE employees SET status = 'ACTIVE' WHERE emp_id = 102;
UPDATE departments SET is_active = TRUE WHERE dept_id = 1;
UPDATE departments SET is_active = TRUE WHERE dept_id = 2;
UPDATE tasks SET actual_hours = 40 WHERE task_id = 1001;
UPDATE tasks SET actual_hours = 20 WHERE task_id = 1002;
UPDATE tasks SET actual_hours = 10 WHERE task_id = 1003;
UPDATE tasks SET actual_hours = 5 WHERE task_id = 1004;
UPDATE project_assignments SET hours_allocated = 120 WHERE assignment_id = 5001;
UPDATE project_assignments SET hours_allocated = 80 WHERE assignment_id = 5002;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 500;
UPDATE projects SET project_manager_id = 102 WHERE project_id = 500;
UPDATE tasks SET severity_score = 5 WHERE task_id = 1001;
UPDATE tasks SET severity_score = 3 WHERE task_id = 1002;
UPDATE tasks SET severity_score = 4 WHERE task_id = 1003;
UPDATE tasks SET severity_score = 2 WHERE task_id = 1004;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 9001;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 9002;