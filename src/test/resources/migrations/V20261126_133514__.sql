DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_config;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    headcount_limit INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    is_editable BOOLEAN DEFAULT TRUE,
    description TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;

INSERT INTO departments (name, location, budget, headcount_limit) VALUES ('Engineering', 'New York', 5000000.00, 50);
INSERT INTO departments (name, location, budget, headcount_limit) VALUES ('Marketing', 'San Francisco', 2000000.00, 20);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 105000, 'Lead Engineer');
INSERT INTO projects (name, start_date, end_date, status, priority, budget_allocated, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 500000, 2);
INSERT INTO project_tasks (proj_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network architecture', 1, '2023-02-01', 40);
INSERT INTO project_tasks (proj_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Migrate DB', 'Move data to RDS', 2, '2023-03-01', 80);
INSERT INTO project_assignments (emp_id, proj_id, role_description, allocation_percentage) VALUES (1, 1, 'Developer', 100);
INSERT INTO project_assignments (emp_id, proj_id, role_description, allocation_percentage) VALUES (2, 1, 'Manager', 100);
INSERT INTO system_config (config_key, config_value, description) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Global system maintenance toggle');
INSERT INTO system_config (config_key, config_value, description) VALUES ('RETRY_LIMIT', '3', 'Max login attempts');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('projects', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('employees', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('employees', 2, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('departments', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('departments', 2, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('project_tasks', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('project_tasks', 2, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('project_assignments', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('project_assignments', 2, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('system_config', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('system_config', 2, 'INSERT', 'admin');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);