DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_settings;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS file_metadata;
DROP TABLE IF EXISTS resource_usage;
DROP TABLE IF EXISTS category_mapping;
DROP TABLE IF EXISTS user_sessions;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500)
);

CREATE TABLE system_parameters (
    param_id INTEGER PRIMARY KEY,
    param_name VARCHAR(100),
    param_value VARCHAR(100)
);

CREATE TABLE file_metadata (
    file_id INTEGER PRIMARY KEY,
    file_name VARCHAR(255),
    file_size INTEGER,
    upload_date TIMESTAMP
);

CREATE TABLE resource_usage (
    resource_id INTEGER PRIMARY KEY,
    resource_name VARCHAR(100),
    usage_metric INTEGER
);

CREATE TABLE category_mapping (
    map_id INTEGER PRIMARY KEY,
    source_cat VARCHAR(50),
    target_cat VARCHAR(50)
);

CREATE TABLE user_sessions (
    session_id VARCHAR(100) PRIMARY KEY,
    user_id INTEGER,
    login_time TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) 
VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) 
VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) 
VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000, 'HR Manager');

INSERT INTO projects (project_id, project_name, budget, manager_id) VALUES (500, 'Cloud Migration', 500000, 101);
INSERT INTO projects (project_id, project_name, budget, manager_id) VALUES (501, 'Mobile App', 250000, 102);

INSERT INTO tasks (task_id, project_id, task_description, priority, status) VALUES (1000, 500, 'Setup Infrastructure', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, task_description, priority, status) VALUES (1001, 500, 'Database Schema', 2, 'Pending');
INSERT INTO tasks (task_id, project_id, task_description, priority, status) VALUES (1002, 501, 'UI Design', 1, 'Completed');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE company_settings ADD COLUMN description TEXT;
ALTER TABLE system_parameters ADD COLUMN is_readonly BOOLEAN;
ALTER TABLE file_metadata ADD COLUMN uploader_id INTEGER;
ALTER TABLE resource_usage ADD COLUMN capacity INTEGER;
ALTER TABLE category_mapping ADD COLUMN active_flag BOOLEAN;
ALTER TABLE user_sessions ADD COLUMN device_info VARCHAR(200);