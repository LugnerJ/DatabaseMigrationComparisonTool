DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(200),
    manager_id INTEGER
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER,
    employee_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(18, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    milestone_name VARCHAR(255),
    due_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    description TEXT,
    priority INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255)
);
CREATE TABLE user_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO user_roles (role_id, role_name) VALUES (1, 'Admin');
INSERT INTO user_roles (role_id, role_name) VALUES (2, 'Manager');
INSERT INTO user_roles (role_id, role_name) VALUES (3, 'Developer');
INSERT INTO user_roles (role_id, role_name) VALUES (4, 'Analyst');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-01', 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2021-05-15', 95000);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (1, 'Engineering', 'New York', 102);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (2, 'Data Science', 'San Francisco', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000, 'In Progress');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (1, 5001, 'Infrastructure Setup', '2023-03-31');
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date) VALUES (2, 5001, 'Data Sync', '2023-06-30');
INSERT INTO project_tasks (task_id, project_id, assigned_to, description, priority) VALUES (9001, 5001, 101, 'Configure VPC', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, description, priority) VALUES (9002, 5001, 102, 'Setup Databases', 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (1, 9001, 101, 'Initial configuration complete', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 5001, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 5001, 102, 'Project Manager');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE user_roles ADD COLUMN permissions TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_milestones ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN dept_name TO name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_tasks RENAME COLUMN description TO details;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE projects RENAME COLUMN budget TO total_budget;
ALTER TABLE department_members RENAME COLUMN member_id TO id;
ALTER TABLE project_milestones RENAME COLUMN milestone_name TO phase;
ALTER TABLE user_roles RENAME COLUMN role_name TO name;