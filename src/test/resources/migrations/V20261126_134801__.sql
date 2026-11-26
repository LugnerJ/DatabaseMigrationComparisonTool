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
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200),
    description TEXT,
    status VARCHAR(20),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE departments ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_notes TEXT;

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;

ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;

INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('Engineering', 'New York', 5000000.00, TRUE);
INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('Sales', 'Chicago', 2000000.00, TRUE);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2023-01-10', 90000, 'Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2022-05-15', 95000, 'Architect');
INSERT INTO projects (proj_name, start_date, end_date, priority, manager_id) VALUES ('Migration A', '2024-01-01', '2024-12-31', 'High', 1);
INSERT INTO tasks (proj_id, title, description, status, due_date) VALUES (1, 'Schema Creation', 'Define core tables', 'In Progress', '2024-02-01');
INSERT INTO task_comments (task_id, author_id, content, created_at) VALUES (1, 1, 'Initial setup looks good', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (proj_id, emp_id, role_description) VALUES (1, 2, 'Lead Developer');

UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Developer';
UPDATE tasks SET status = 'Completed' WHERE task_id = 1;
UPDATE projects SET risk_level = 'Low' WHERE priority = 'High';
UPDATE task_comments SET sentiment_score = 10 WHERE content LIKE '%good%';

DELETE FROM task_comments WHERE is_flagged = TRUE;
DELETE FROM project_assignments WHERE allocation_percentage = 0;
DELETE FROM tasks WHERE status = 'Archived';
DELETE FROM projects WHERE end_date < '2020-01-01';
DELETE FROM employees WHERE status = 'Terminated';