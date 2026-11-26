DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS reporting_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_start_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT analyst_role TO reporting_user;

INSERT INTO departments (dept_name, dept_location, budget_allocated) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, dept_location, budget_allocated) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_name, dept_location, budget_allocated) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_name, dept_location, budget_allocated) VALUES ('Finance', 'Boston', 300000.00);
INSERT INTO departments (dept_name, dept_location, budget_allocated) VALUES ('Operations', 'Austin', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, '2019-03-22', 88000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Johnson', 'ajohnson@example.com', 1, '2021-06-10', 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bbrown@example.com', 3, '2018-11-05', 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'cdavis@example.com', 4, '2022-02-14', 98000);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('New Website', '2023-05-01', '2023-11-01', 'Planning');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Security Audit', '2023-08-01', '2023-09-01', 'Active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Internal Portal', '2023-03-15', '2023-08-15', 'Completed');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Brand Refresh', '2023-09-01', '2024-03-01', 'Not Started');

INSERT INTO tasks (project_id, assigned_to, task_description, priority_level, estimated_hours, actual_hours, due_date) VALUES (1, 1, 'Setup cloud environment', 1, 40, 35, '2023-02-01');
INSERT INTO tasks (project_id, assigned_to, task_description, priority_level, estimated_hours, actual_hours, due_date) VALUES (1, 3, 'Database schema migration', 1, 80, 90, '2023-03-01');
INSERT INTO tasks (project_id, assigned_to, task_description, priority_level, estimated_hours, actual_hours, due_date) VALUES (2, 2, 'UI/UX design phase', 2, 60, 50, '2023-06-01');
INSERT INTO tasks (project_id, assigned_to, task_description, priority_level, estimated_hours, actual_hours, due_date) VALUES (3, 5, 'Run penetration tests', 1, 20, 20, '2023-08-15');
INSERT INTO tasks (project_id, assigned_to, task_description, priority_level, estimated_hours, actual_hours, due_date) VALUES (4, 4, 'User documentation', 3, 30, 25, '2023-07-30');

INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start_date) VALUES (1, 3, 'Backend Engineer', '2023-01-05');
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start_date) VALUES (2, 2, 'Product Manager', '2023-05-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start_date) VALUES (3, 5, 'Security Specialist', '2023-08-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, assignment_start_date) VALUES (4, 4, 'HR Liaison', '2023-03-15');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Environment set up successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Running into constraints on index migration.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Designs are ready for review.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 5, 'Vulnerabilities identified in module X.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 4, 'Final documentation draft pending approval.');

ALTER TABLE employees ADD COLUMN seniority_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;

UPDATE employees SET seniority_rank = 3 WHERE salary > 90000;
UPDATE employees SET seniority_rank = 2 WHERE salary BETWEEN 80000 AND 90000;
UPDATE projects SET department_id = 1 WHERE project_id IN (1, 3);
UPDATE projects SET department_id = 2 WHERE project_id = 2;
UPDATE tasks SET is_urgent = TRUE WHERE priority_level = 1;

ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;

UPDATE projects SET risk_level = 1 WHERE status = 'Completed';
UPDATE projects SET risk_level = 2 WHERE status = 'In Progress';
UPDATE projects SET risk_level = 3 WHERE status = 'Not Started';
UPDATE project_assignments SET is_lead = TRUE WHERE role_description LIKE '%Lead%';
UPDATE departments SET head_of_dept_id = 1 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;

SELECT * FROM employees WHERE salary > 80000 ORDER BY salary DESC;
SELECT d.dept_name, COUNT(e.emp_id) FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.dept_name;
SELECT p.project_name, t.task_description FROM projects p JOIN tasks t ON p.project_id = t.project_id WHERE p.status = 'In Progress';
SELECT e.first_name, e.last_name, pa.role_description FROM employees e JOIN project_assignments pa ON e.emp_id = pa.emp_id WHERE pa.is_lead = TRUE;
SELECT t.task_description, c.comment_text FROM tasks t JOIN task_comments c ON t.task_id = c.task_id WHERE t.priority_level = 1;

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, seniority_rank) VALUES ('David', 'Wilson', 'dwilson@example.com', 5, '2023-05-20', 85000, 2);
INSERT INTO projects (project_name, start_date, end_date, status, risk_level) VALUES ('Legacy Sunset', '2023-10-01', '2024-06-01', 'Planning', 2);
INSERT INTO tasks (project_id, assigned_to, task_description, priority_level, estimated_hours) VALUES (6, 6, 'Decommission old servers', 2, 100);
INSERT INTO departments (dept_name, dept_location, budget_allocated) VALUES ('R&D', 'Seattle', 600000.00);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Initial setup verified.');

VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE departments;
VACUUM ANALYZE project_assignments;