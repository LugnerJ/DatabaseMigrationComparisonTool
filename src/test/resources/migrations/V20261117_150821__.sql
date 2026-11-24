DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE,
    role_in_project VARCHAR(100),
    hours_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, manager_id) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 'In Progress', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, severity_level) VALUES (1, 1, 'Setup VPC', 'Configure network layers', 102, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, severity_level) VALUES (2, 1, 'Database Migration', 'Move data to RDS', 102, 3);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN payroll_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(50);
UPDATE employees SET office_number = 'A-101' WHERE emp_id = 101;
UPDATE projects SET version_number = 1 WHERE project_id = 1;
UPDATE departments SET internal_phone_ext = '4455' WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_members SET contract_type = 'Full-Time' WHERE member_id = 1;
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (3, 1, 'Cleanup', 'Delete artifacts', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (4, 1, 'Logging', 'Enable cloudwatch', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (5, 1, 'Permissions', 'IAM roles setup', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (6, 1, 'Documentation', 'Write API docs', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (7, 1, 'Testing', 'QA phase', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (8, 1, 'Deployment', 'Production push', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (9, 1, 'Rollback', 'DR plan', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (10, 1, 'Monitoring', 'Alerting dashboard', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (11, 1, 'Security', 'Penetration test', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (12, 1, 'Scaling', 'Auto-scaling group', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (13, 1, 'LoadTest', 'Performance verify', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (14, 1, 'Review', 'Peer code review', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, description, severity_level) VALUES (15, 1, 'Archive', 'Backup project', 3);