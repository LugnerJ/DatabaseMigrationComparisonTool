DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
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

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(50),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'London', 150000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Chicago', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Finance', 'Boston', 400000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title, salary) VALUES (101, 'Alice', 'Smith', 'alice@corp.com', 1, 'Software Engineer', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title, salary) VALUES (102, 'Bob', 'Jones', 'bob@corp.com', 1, 'DevOps Engineer', 105000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title, salary) VALUES (103, 'Charlie', 'Davis', 'charlie@corp.com', 2, 'Marketing Manager', 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title, salary) VALUES (104, 'Diana', 'Evans', 'diana@corp.com', 3, 'HR Coordinator', 60000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, job_title, salary) VALUES (105, 'Eve', 'Foster', 'eve@corp.com', 4, 'Sales Associate', 72000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-06-01', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (502, 'Brand Refresh', '2024-02-01', '2024-05-01', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (503, 'Internal Audit', '2024-03-01', '2024-04-01', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (504, 'Global Sales Expansion', '2024-04-01', '2024-10-01', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (505, 'Compliance Update', '2024-05-01', '2024-07-01', 2);

INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (1001, 501, 101, 'Setup AWS', 'Initial VPC setup', '2024-01-15', 100);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (1002, 501, 102, 'Deploy K8s', 'Kubernetes cluster deployment', '2024-02-01', 80);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (1003, 502, 103, 'Design Assets', 'Update logo and color scheme', '2024-03-01', 50);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (1004, 503, 104, 'Review Policies', 'Annual HR audit', '2024-03-15', 20);
INSERT INTO tasks (task_id, project_id, assigned_to, title, description, due_date, completion_percentage) VALUES (1005, 504, 105, 'Contact Leads', 'Follow up with EU clients', '2024-05-01', 0);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Completed on time');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1002, 102, 'Running into latency issues');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1003, 103, 'Waiting for design approval');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (4, 1004, 104, 'Need more documentation');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (5, 1005, 105, 'Sales pipeline looks promising');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (901, 501, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (902, 501, 102, 'Support');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (903, 502, 103, 'Coordinator');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (904, 503, 104, 'Reviewer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (905, 504, 105, 'Sales Lead');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_system BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE projects SET sponsor = 'Board of Directors' WHERE priority_level = 1;
UPDATE projects SET sponsor = 'Executive Team' WHERE priority_level > 1;
UPDATE departments SET phone_number = '555-0101' WHERE dept_id = 1;
UPDATE departments SET phone_number = '555-0102' WHERE dept_id = 2;
UPDATE departments SET phone_number = '555-0103' WHERE dept_id = 3;
UPDATE departments SET phone_number = '555-0104' WHERE dept_id = 4;
UPDATE departments SET phone_number = '555-0105' WHERE dept_id = 5;
UPDATE tasks SET severity = 3 WHERE completion_percentage < 20;
UPDATE project_assignments SET estimated_hours = 120 WHERE role_description = 'Lead';
UPDATE project_assignments SET estimated_hours = 80 WHERE role_description = 'Coordinator';
UPDATE project_assignments SET estimated_hours = 40 WHERE role_description = 'Support';
UPDATE employees SET office_address = '123 Main St, NY' WHERE dept_id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 501;
UPDATE departments SET region = 'NA' WHERE dept_id IN (1, 2, 4, 5);
UPDATE departments SET region = 'EMEA' WHERE dept_id = 3;
UPDATE task_comments SET is_internal = FALSE WHERE comment_id = 5;

-- End of Migration Script
-- Verification check
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;