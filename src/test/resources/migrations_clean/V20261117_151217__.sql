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
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    comment_text TEXT,
    author_id INTEGER,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role_description VARCHAR(100),
    assigned_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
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
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_timestamp TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'Finance', 300000.00, 'Building D');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (5, 'Legal', 150000.00, 'Building E');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active) VALUES (1, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-10', 85000.00, TRUE);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active) VALUES (2, 1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-15', 92000.00, TRUE);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active) VALUES (3, 2, 'Alice', 'Brown', 'abrown@corp.com', '2019-07-22', 78000.00, TRUE);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active) VALUES (4, 3, 'Bob', 'White', 'bwhite@corp.com', '2022-05-01', 65000.00, TRUE);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, active) VALUES (5, 4, 'Charlie', 'Green', 'cgreen@corp.com', '2018-11-12', 95000.00, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (102, 'Brand Refresh', '2023-02-01', '2023-06-01', 'Complete', 3);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date, estimated_hours) VALUES (1, 101, 1, 'Setup Server', 1, '2023-02-01 10:00:00', 40);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date, estimated_hours) VALUES (2, 101, 2, 'Data Sync', 2, '2023-03-01 10:00:00', 80);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, due_date, estimated_hours) VALUES (3, 102, 3, 'Design Assets', 1, '2023-03-15 10:00:00', 20);
GRANT manager_role TO analyst_user;