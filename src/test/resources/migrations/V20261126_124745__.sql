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
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Sales', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'UK-LON');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 72000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 65000.00, 1);

INSERT INTO projects (project_id, project_name, start_date, budget, status) VALUES (501, 'Cloud Migration', '2023-01-01', 500000.00, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, budget, status) VALUES (502, 'Marketing Expansion', '2023-02-15', 250000.00, 'PLANNING');

INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1001, 501, 101, 'Setup VPC', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority) VALUES (1002, 501, 103, 'Data Sync', 2);

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Initial setup complete', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9002, 1002, 'Awaiting database access', 103);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2001, 501, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (2002, 501, 103, 'Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN created_at TIMESTAMP;
ALTER TABLE projects ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocked_status BOOLEAN;