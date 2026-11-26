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
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'US-TX');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_id, project_name, budget, start_date) VALUES (500, 'Cloud Migration', 500000.00, '2023-01-01');
INSERT INTO projects (project_id, project_name, budget, start_date) VALUES (501, 'Website Redesign', 150000.00, '2023-03-15');

INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, status) VALUES (1, 500, 101, 'Database Schema Design', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, status) VALUES (2, 500, 102, 'Server Provisioning', 2, 'Pending');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, priority, status) VALUES (3, 501, 103, 'UI Mockups', 1, 'Completed');

INSERT INTO project_assignments (emp_id, project_id, role_name, hours_allocated) VALUES (101, 500, 'Lead Architect', 120);
INSERT INTO project_assignments (emp_id, project_id, role_name, hours_allocated) VALUES (102, 500, 'DevOps Engineer', 100);
INSERT INTO project_assignments (emp_id, project_id, role_name, hours_allocated) VALUES (103, 501, 'Designer', 80);

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Waiting for hardware approval.');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Blocked by network config.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_label VARCHAR(30);
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN user_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(30);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN milestone_marker VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_date DATE;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN signature_hash TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;