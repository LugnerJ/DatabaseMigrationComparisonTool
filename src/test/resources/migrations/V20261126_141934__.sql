DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 98000, 'Tech Lead');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed, assigned_to) VALUES (1, 1, 'Setup VPC', '2023-02-01', TRUE, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, due_date, is_completed, assigned_to) VALUES (2, 1, 'Database Schema', '2023-03-01', FALSE, 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 2, 'VPC Setup complete.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 2, 1, 'Working on schema normalization.');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (2, 1, 2, 'Project Manager');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, assignment_date) VALUES (1, 1, 1, 40, '2023-01-05');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, assignment_date) VALUES (2, 1, 2, 20, '2023-01-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);