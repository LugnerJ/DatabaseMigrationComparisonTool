DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS settings;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INT REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    status VARCHAR(20)
);
CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    bio TEXT,
    skills VARCHAR(200),
    emergency_contact VARCHAR(100),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE team_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_assigned VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(emp_id),
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    resource_id INT,
    allocation_percentage NUMERIC(5, 2),
    start_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_by VARCHAR(50),
    change_time TIMESTAMP
);
CREATE TABLE settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT manager_role TO project_admin;
GRANT analyst_role TO data_analyst;
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Human Resources', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Finance', 'UK-LON');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (4, 'Marketing', 'US-TX');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (5, 'Operations', 'DE-BER');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary) VALUES (101, 'Alice', 'Smith', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary) VALUES (102, 'Bob', 'Jones', 1, 88000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 2, 75000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary) VALUES (104, 'Diana', 'Prince', 3, 120000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary) VALUES (105, 'Edward', 'Norton', 4, 92000);
INSERT INTO projects (project_id, project_name, budget) VALUES (1, 'Cloud Migration', 500000);
INSERT INTO projects (project_id, project_name, budget) VALUES (2, 'New Website', 150000);
INSERT INTO projects (project_id, project_name, budget) VALUES (3, 'Security Audit', 75000);
INSERT INTO projects (project_id, project_name, budget) VALUES (4, 'Payroll Update', 200000);
INSERT INTO projects (project_id, project_name, budget) VALUES (5, 'Office Expansion', 300000);
INSERT INTO tasks (task_id, project_id, task_description, completed) VALUES (1, 1, 'Analyze existing infra', TRUE);
INSERT INTO tasks (task_id, project_id, task_description, completed) VALUES (2, 1, 'Move DB to cloud', FALSE);
INSERT INTO tasks (task_id, project_id, task_description, completed) VALUES (3, 2, 'Design mockups', TRUE);
INSERT INTO tasks (task_id, project_id, task_description, completed) VALUES (4, 3, 'Patch vulnerabilities', FALSE);
INSERT INTO tasks (task_id, project_id, task_description, completed) VALUES (5, 4, 'Update tax rates', FALSE);
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO settings (setting_key, setting_value) VALUES ('theme', 'dark');
INSERT INTO settings (setting_key, setting_value) VALUES ('notifications', 'enabled');
INSERT INTO settings (setting_key, setting_value) VALUES ('language', 'en-US');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE tasks ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE settings ADD COLUMN is_read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INT;
ALTER TABLE team_members ADD COLUMN join_date DATE;