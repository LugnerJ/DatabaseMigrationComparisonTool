DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INT,
    status VARCHAR(50),
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP,
    created_by INT REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated INT,
    allocation_start DATE,
    allocation_end DATE
);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000.00, TRUE, 'Manager');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 60000.00, TRUE, 'Analyst');
INSERT INTO departments VALUES (10, 'Development', 'New York', 1);
INSERT INTO projects VALUES (100, 'Cloud Migration', '2023-01-01', '2024-01-01', 500000.00, 10);
INSERT INTO project_tasks VALUES (1, 100, 'Database Setup', 'Initialize PostgreSQL clusters', 1, 'In Progress', 2);
INSERT INTO task_comments VALUES (1, 1, 'Initial setup complete', '2023-01-05 10:00:00', 2);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT, INSERT ON task_comments TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT manager_role TO worker_user;
GRANT analyst_role TO worker_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN complexity_level INT;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance INT;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN primary_contact BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN phase_id INT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;