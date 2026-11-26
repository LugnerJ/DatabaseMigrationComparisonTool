DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_audit_logs;
DROP TABLE IF EXISTS settings;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_performed TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_members, project_tasks TO app_user;
GRANT SELECT ON departments, employees, projects, project_members, project_tasks, user_audit_logs TO analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Lead Architect');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 70000, 'HR Manager');
INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('Migration Alpha', 'Database cloud migration project', '2023-01-01', 1, 'active');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Schema Design', 1, 40, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Data Import', 2, 20, 1);
INSERT INTO settings (setting_key, setting_value) VALUES ('theme', 'dark');
INSERT INTO settings (setting_key, setting_value) VALUES ('timezone', 'UTC');
INSERT INTO settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO user_audit_logs (username, action_performed, ip_address) VALUES ('admin', 'Created schema structure', '192.168.1.1');
INSERT INTO user_audit_logs (username, action_performed, ip_address) VALUES ('system', 'Initial data seeding', '127.0.0.1');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE user_audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE settings ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO user_audit_logs (username, action_performed, severity_level) VALUES ('admin', 'Executed post-migration alter table operations', 1);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('maintenance_mode', 'false', TRUE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('api_rate_limit', '500', TRUE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('logging_level', 'info', FALSE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('backup_enabled', 'true', TRUE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('session_timeout', '3600', TRUE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('allow_public_signup', 'false', TRUE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('default_language', 'en', FALSE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('notify_email', 'admin@corp.com', TRUE);
INSERT INTO settings (setting_key, setting_value, is_locked) VALUES ('version', '1.0.4', TRUE);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, complexity_score) VALUES (1, 'Write Documentation', 3, 2, '2024-12-31', 5);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, complexity_score) VALUES (1, 'Refactor Legacy Code', 1, 1, '2024-06-30', 9);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, complexity_score) VALUES (1, 'Unit Testing', 2, 1, '2024-07-15', 7);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, complexity_score) VALUES (1, 'QA Integration', 2, 2, '2024-08-01', 6);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, complexity_score) VALUES (1, 'Deployment Prep', 1, 2, '2024-08-15', 4);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, complexity_score) VALUES (1, 'Security Audit', 1, 1, '2024-09-01', 8);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, job_title, phone_number) VALUES ('Bob', 'Wilson', 'bob.w@corp.com', 3, '2022-05-10', 'Marketing Specialist', '555-0101');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, job_title, phone_number) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 3, '2022-06-15', 'Graphic Designer', '555-0102');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, job_title, phone_number) VALUES ('Diana', 'Evans', 'diana.e@corp.com', 2, '2023-01-20', 'Recruiter', '555-0103');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, job_title, phone_number) VALUES ('Evan', 'Foster', 'evan.f@corp.com', 1, '2023-02-14', 'Junior Dev', '555-0104');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, job_title, phone_number) VALUES ('Fiona', 'Green', 'fiona.g@corp.com', 1, '2023-04-01', 'QA Engineer', '555-0105');

INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 3, 'Consultant', 10);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 4, 'Editor', 20);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 5, 'Reviewer', 15);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 6, 'Developer', 100);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 7, 'QA Lead', 80);