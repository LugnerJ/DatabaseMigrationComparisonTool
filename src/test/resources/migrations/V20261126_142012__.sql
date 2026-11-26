DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    budget_allocated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    hours_per_week INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('Engineering', 'New York', 500000, TRUE);
INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('Marketing', 'London', 250000, TRUE);
INSERT INTO departments (dept_name, location, budget, is_active) VALUES ('Human Resources', 'Paris', 150000, TRUE);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-05-20', 1, 85000, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2021-03-10', 2, 70000, 'Content Strategist');

INSERT INTO projects (project_name, start_date, deadline, budget_allocated, status) VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 100000, 'In Progress');
INSERT INTO projects (project_name, start_date, deadline, budget_allocated, status) VALUES ('Global Launch', '2023-06-01', '2023-12-01', 50000, 'Planning');

INSERT INTO project_members (project_id, emp_id, role_assigned, hours_per_week) VALUES (1, 1, 'Lead', 40);
INSERT INTO project_members (project_id, emp_id, role_assigned, hours_per_week) VALUES (1, 2, 'Engineer', 30);
INSERT INTO project_members (project_id, emp_id, role_assigned, hours_per_week) VALUES (2, 3, 'Lead', 20);

INSERT INTO project_tasks (project_id, task_description, priority, completed, assigned_to) VALUES (1, 'Set up AWS VPC', 1, FALSE, 2);
INSERT INTO project_tasks (project_id, task_description, priority, completed, assigned_to) VALUES (1, 'Refactor Auth Module', 2, FALSE, 1);
INSERT INTO project_tasks (project_id, task_description, priority, completed, assigned_to) VALUES (2, 'Draft Social Media Plan', 3, TRUE, 3);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT ON projects TO guest_user;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE company_metadata ADD COLUMN version_major INTEGER;
ALTER TABLE company_metadata ADD COLUMN version_minor INTEGER;
ALTER TABLE company_metadata ADD COLUMN patch_number INTEGER;
ALTER TABLE company_metadata ADD COLUMN release_branch VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN build_environment VARCHAR(50);

INSERT INTO company_metadata (key_name, key_value, version_major, version_minor, patch_number, release_branch, build_environment) VALUES ('db_schema', 'production', 1, 0, 0, 'main', 'aws_us_east');

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE resource_allocations (
    allocation_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    total_quantity INTEGER,
    available_quantity INTEGER,
    usage_rate NUMERIC(5, 2)
);

CREATE TABLE system_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(100),
    setting_value TEXT,
    is_enabled BOOLEAN,
    category VARCHAR(50)
);

CREATE TABLE training_programs (
    program_id SERIAL PRIMARY KEY,
    program_name VARCHAR(200),
    max_attendees INTEGER,
    is_mandatory BOOLEAN,
    required_level INTEGER
);

CREATE TABLE employee_trainings (
    id SERIAL PRIMARY KEY,
    emp_id INTEGER,
    program_id INTEGER,
    completion_date DATE,
    score INTEGER
);