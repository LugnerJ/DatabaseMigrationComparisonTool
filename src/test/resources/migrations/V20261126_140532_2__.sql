DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_task_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_sessions;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'OPEN'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_task_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    changed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_email VARCHAR(255),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO departments (name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, location) VALUES ('HR', 'Building B');
INSERT INTO departments (name, location) VALUES ('Sales', 'Building C');
INSERT INTO departments (name, location) VALUES ('Finance', 'Building D');
INSERT INTO departments (name, location) VALUES ('Marketing', 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob.brown@corp.com', 2, 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Davis', 'alice.davis@corp.com', 3, 72000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Wilson', 'charlie.wilson@corp.com', 4, 78000.00);

INSERT INTO projects (project_name, budget, manager_id) VALUES ('Migration Alpha', 500000.00, 1);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('System Overhaul', 750000.00, 2);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Cloud Sync', 300000.00, 1);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Data Analytics', 450000.00, 5);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Security Audit', 200000.00, 2);

INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Configure Cluster', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Frontend Dev', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Backend Dev', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Testing', 3);

INSERT INTO system_configurations (config_key, config_value) VALUES ('MAX_CONN', '100');
INSERT INTO system_configurations (config_key, config_value) VALUES ('TIMEOUT', '300');
INSERT INTO system_configurations (config_key, config_value) VALUES ('ENV', 'PROD');
INSERT INTO system_configurations (config_key, config_value) VALUES ('VERSION', '1.0.0');
INSERT INTO system_configurations (config_key, config_value) VALUES ('LOG_LEVEL', 'INFO');

INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INSERT', 'departments', 'system');
INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INSERT', 'employees', 'system');
INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INSERT', 'projects', 'system');
INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INSERT', 'tasks', 'system');
INSERT INTO audit_logs (event_type, table_name, changed_by) VALUES ('INSERT', 'system_configurations', 'system');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;

ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);