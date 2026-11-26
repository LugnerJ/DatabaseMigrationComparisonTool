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
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(emp_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Building B', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 80000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 2, 70000, 'Sales Rep');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (5002, 'Data Analytics', '2023-02-15', '2023-11-30', 101, 'Planning');

INSERT INTO tasks (task_id, project_id, title, priority, due_date, assigned_to) VALUES (1, 5001, 'Setup Servers', 1, '2023-02-01', 102);
INSERT INTO tasks (task_id, project_id, title, priority, due_date, assigned_to) VALUES (2, 5001, 'Configure Networking', 2, '2023-03-01', 102);
INSERT INTO tasks (task_id, project_id, title, priority, due_date, assigned_to) VALUES (3, 5002, 'Clean Data', 1, '2023-03-15', 102);

INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (1, 1, 'Initial setup complete.', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2, 1, 'Looks good, proceed to networking.', 101);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (1, 5001, 102, 'Backend', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (2, 5002, 102, 'Analyst', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role_name SET DATA TYPE VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees RENAME COLUMN middle_name TO second_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN location TO building_wing;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE task_comments RENAME COLUMN timestamp TO posted_at;
ALTER TABLE project_assignments RENAME COLUMN role_name TO functional_role;
ALTER TABLE employees ALTER COLUMN second_name DROP NOT NULL;
ALTER TABLE projects ALTER COLUMN status DROP DEFAULT;
ALTER TABLE tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN end_date DROP NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN due_date SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN commenter_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET NOT NULL;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN likes INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;