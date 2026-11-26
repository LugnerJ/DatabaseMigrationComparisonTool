DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS dev_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO analyst_user;
GRANT developer_role TO dev_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    client_name VARCHAR(100),
    priority_level SMALLINT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_type VARCHAR(50),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Engineering', 'New York', 500000.00, 'Alice Smith');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('HR', 'Chicago', 150000.00, 'Bob Jones');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Marketing', 'San Francisco', 300000.00, 'Charlie Day');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Sales', 'Austin', 250000.00, 'Diana Prince');
INSERT INTO departments (dept_name, location, budget, manager_name) VALUES ('Finance', 'Boston', 400000.00, 'Evan Wright');

INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john@company.com', 85000, 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane@company.com', 92000, 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Mike', 'Brown', 'mike@company.com', 60000, 2, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Sara', 'Wilson', 'sara@company.com', 75000, 3, 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, job_title) VALUES ('Tom', 'Davis', 'tom@company.com', 80000, 4, 'Sales Rep');

INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha System', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta Migration', 'Planning', 2);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Gamma Web', 'Completed', 3);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Delta API', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Epsilon Data', 'On Hold', 2);

INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 'Initialize database schema', 1, 10);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Develop Auth', 'Implement OIDC', 2, 40);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (2, 'Cleanup Logs', 'Remove old files', 3, 5);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (3, 'Patch UI', 'Fix CSS bugs', 1, 15);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (4, 'Unit Tests', 'Write unit tests', 2, 25);

INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 2, 'Good work on initial setup');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 1, 'Starting on the OIDC module');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (3, 3, 'Logs cleaned successfully');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (4, 1, 'CSS fix deployed to stage');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (5, 2, 'Waiting for code review');

INSERT INTO task_history (task_id, change_type, changed_by, old_value, new_value) VALUES (1, 'UPDATE', 'Admin', 'Pending', 'In Progress');
INSERT INTO task_history (task_id, change_type, changed_by, old_value, new_value) VALUES (2, 'CREATE', 'Admin', NULL, 'New Task');
INSERT INTO task_history (task_id, change_type, changed_by, old_value, new_value) VALUES (3, 'DELETE', 'Admin', 'Old Task', NULL);
INSERT INTO task_history (task_id, change_type, changed_by, old_value, new_value) VALUES (4, 'UPDATE', 'Admin', 'Low', 'High');
INSERT INTO task_history (task_id, change_type, changed_by, old_value, new_value) VALUES (5, 'UPDATE', 'Admin', 'Review', 'Approved');

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 3, 'Project Coordinator');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (3, 4, 'Marketing Lead');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (4, 5, 'Sales Liaison');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_history ADD COLUMN severity_level VARCHAR(20);

ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN content TYPE TEXT;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

INSERT INTO employees (first_name, last_name, salary, job_title) VALUES ('Extra', 'Person', 50000, 'Intern');
INSERT INTO projects (project_name) VALUES ('Temporary Research');
INSERT INTO tasks (title, project_id) VALUES ('Research task', 1);
INSERT INTO task_comments (task_id, content) VALUES (1, 'Additional comment added');
INSERT INTO task_history (task_id, change_type) VALUES (1, 'Audit');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Archived';
UPDATE tasks SET is_completed = TRUE WHERE due_date < CURRENT_DATE;
UPDATE departments SET budget = budget + 1000 WHERE location = 'New York';
UPDATE task_comments SET is_read = TRUE WHERE created_at < CURRENT_TIMESTAMP - INTERVAL '1 day';

DELETE FROM task_history WHERE change_timestamp < CURRENT_TIMESTAMP - INTERVAL '30 days';
DELETE FROM task_comments WHERE content IS NULL;
DELETE FROM employees WHERE is_active = FALSE AND hire_date < '2020-01-01';
DELETE FROM projects WHERE status = 'Cancelled';
DELETE FROM project_assignments WHERE assigned_date < '2022-01-01';