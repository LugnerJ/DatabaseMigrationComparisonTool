DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporter_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    record_id INTEGER
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    severity INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporter_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'abrown@example.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Wilson', 'bwilson@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@example.com', 4, 110000);

INSERT INTO projects (title, budget, manager_id, client_name, region) VALUES ('Database Migration', 50000, 1, 'TechCorp', 'North America');
INSERT INTO projects (title, budget, manager_id, client_name, region) VALUES ('Marketing Overhaul', 30000, 2, 'GlobalAd', 'Europe');
INSERT INTO projects (title, budget, manager_id, client_name, region) VALUES ('HR Portal', 20000, 3, 'Internal', 'Global');
INSERT INTO projects (title, budget, manager_id, client_name, region) VALUES ('Legacy Cleanup', 15000, 4, 'LegacyCo', 'Asia');
INSERT INTO projects (title, budget, manager_id, client_name, region) VALUES ('Audit Compliance', 25000, 5, 'FinanceCo', 'North America');

INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Schema Design', 'Create core tables', 1, 'in-progress');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Data Migration', 'Move data to new tables', 2, 'pending');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'Campaign Setup', 'Configure ad units', 1, 'open');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (3, 'Employee Forms', 'Digitize paper forms', 3, 'open');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (5, 'Audit Logging', 'Implement audit trails', 1, 'in-progress');

INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, employee_id) VALUES (2, 4);
INSERT INTO task_assignments (task_id, employee_id) VALUES (3, 2);
INSERT INTO task_assignments (task_id, employee_id) VALUES (4, 3);
INSERT INTO task_assignments (task_id, employee_id) VALUES (5, 5);

INSERT INTO audit_trails (table_name, action_type, changed_by, record_id) VALUES ('employees', 'INSERT', 'admin', 1);
INSERT INTO audit_trails (table_name, action_type, changed_by, record_id) VALUES ('employees', 'INSERT', 'admin', 2);
INSERT INTO audit_trails (table_name, action_type, changed_by, record_id) VALUES ('employees', 'INSERT', 'admin', 3);
INSERT INTO audit_trails (table_name, action_type, changed_by, record_id) VALUES ('employees', 'INSERT', 'admin', 4);
INSERT INTO audit_trails (table_name, action_type, changed_by, record_id) VALUES ('employees', 'INSERT', 'admin', 5);

INSERT INTO project_logs (project_id, log_entry, severity) VALUES (1, 'Initialization started', 1);
INSERT INTO project_logs (project_id, log_entry, severity) VALUES (1, 'Schema deployed successfully', 1);
INSERT INTO project_logs (project_id, log_entry, severity) VALUES (2, 'Budget approval pending', 2);
INSERT INTO project_logs (project_id, log_entry, severity) VALUES (3, 'Development phase initiated', 1);
INSERT INTO project_logs (project_id, log_entry, severity) VALUES (5, 'Audit structure created', 1);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE tasks SET status = 'completed' WHERE id = 1;
UPDATE projects SET budget = budget + 5000 WHERE id = 1;
UPDATE departments SET name = 'Corporate Engineering' WHERE code = 'ENG';
UPDATE projects SET is_confidential = TRUE WHERE id = 5;

DELETE FROM project_logs WHERE severity > 5;
DELETE FROM audit_trails WHERE action_type = 'DELETE';
DELETE FROM task_assignments WHERE id > 10;
DELETE FROM tasks WHERE priority > 10;
DELETE FROM employees WHERE id > 100;

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN client_app VARCHAR(100);

ALTER TABLE project_logs ADD COLUMN log_type VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(20);