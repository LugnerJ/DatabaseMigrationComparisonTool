DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    complexity_level INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE analyst_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT ON project_assignments TO analyst_role;
GRANT analyst_role TO intern_user;
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('John', 'Doe', 'j.doe@company.com', 75000.00, '2022-01-15', 1, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Jane', 'Smith', 'j.smith@company.com', 82000.00, '2021-03-22', 1, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Alice', 'Brown', 'a.brown@company.com', 68000.00, '2023-06-01', 2, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Bob', 'Wilson', 'b.wilson@company.com', 95000.00, '2020-11-10', 3, 'Active');
INSERT INTO employees (first_name, last_name, email, salary, hire_date, dept_id, status) VALUES ('Charlie', 'Davis', 'c.davis@company.com', 55000.00, '2024-02-14', 4, 'Active');
INSERT INTO projects (title, budget, start_date, end_date, owner_id, priority, description) VALUES ('Cloud Migration', 50000.00, '2024-01-01', '2024-12-31', 1, 1, 'Migrate all servers to AWS');
INSERT INTO projects (title, budget, start_date, end_date, owner_id, priority, description) VALUES ('Marketing Launch', 25000.00, '2024-03-01', '2024-09-01', 3, 2, 'New seasonal campaign launch');
INSERT INTO projects (title, budget, start_date, end_date, owner_id, priority, description) VALUES ('Audit Compliance', 15000.00, '2024-04-01', '2024-06-01', 4, 3, 'Prepare documentation for internal audit');
INSERT INTO project_tasks (proj_id, task_name, assigned_to, complexity_level, estimated_hours) VALUES (1, 'Server Setup', 1, 5, 40);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, complexity_level, estimated_hours) VALUES (1, 'Data Backup', 2, 3, 20);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, complexity_level, estimated_hours) VALUES (2, 'Ad Creative', 3, 4, 30);
INSERT INTO project_tasks (proj_id, task_name, assigned_to, complexity_level, estimated_hours) VALUES (3, 'Review Logs', 4, 2, 15);
INSERT INTO project_milestones (proj_id, milestone_name, due_date, is_completed) VALUES (1, 'Phase 1 Complete', '2024-06-01', TRUE);
INSERT INTO project_milestones (proj_id, milestone_name, due_date, is_completed) VALUES (1, 'Phase 2 Complete', '2024-12-01', FALSE);
INSERT INTO project_milestones (proj_id, milestone_name, due_date, is_completed) VALUES (2, 'Campaign Launch', '2024-07-01', FALSE);
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (2, 1, 'Data Engineer');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (3, 2, 'Graphic Designer');
INSERT INTO project_assignments (emp_id, proj_id, role_name) VALUES (4, 3, 'Auditor');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
UPDATE employees SET phone_number = '555-0101', address = '123 Pine St' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Maple Rd' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '321 Birch Ln' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '654 Cedar Ct' WHERE emp_id = 5;
UPDATE projects SET status = 'In Progress' WHERE proj_id = 1;
UPDATE projects SET status = 'Planning' WHERE proj_id = 2;
UPDATE projects SET status = 'Review' WHERE proj_id = 3;
UPDATE project_tasks SET status = 'Open' WHERE task_id > 0;
UPDATE departments SET budget_limit = 500000.00 WHERE dept_id = 1;
UPDATE departments SET budget_limit = 200000.00 WHERE dept_id = 2;
UPDATE departments SET budget_limit = 300000.00 WHERE dept_id = 3;
UPDATE departments SET budget_limit = 100000.00 WHERE dept_id = 4;
UPDATE departments SET budget_limit = 400000.00 WHERE dept_id = 5;
CREATE TABLE logs (log_id SERIAL PRIMARY KEY, event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP, message TEXT, severity VARCHAR(20));
INSERT INTO logs (message, severity) VALUES ('System initialization', 'INFO');
INSERT INTO logs (message, severity) VALUES ('User role created', 'INFO');
INSERT INTO logs (message, severity) VALUES ('Database schema migrated', 'INFO');
INSERT INTO logs (message, severity) VALUES ('Sample data populated', 'INFO');
INSERT INTO logs (message, severity) VALUES ('Permissions updated', 'INFO');
UPDATE logs SET severity = 'CRITICAL' WHERE log_id = 1;
DELETE FROM logs WHERE log_id = 2;
INSERT INTO logs (message, severity) VALUES ('Cleanup task performed', 'WARNING');
CREATE TABLE audit_trail (audit_id SERIAL PRIMARY KEY, action VARCHAR(50), performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, user_email VARCHAR(255));
INSERT INTO audit_trail (action, user_email) VALUES ('CREATE TABLE', 'admin@db.local');
INSERT INTO audit_trail (action, user_email) VALUES ('GRANT ROLE', 'admin@db.local');
INSERT INTO audit_trail (action, user_email) VALUES ('INSERT INTO', 'admin@db.local');
INSERT INTO audit_trail (action, user_email) VALUES ('ALTER TABLE', 'admin@db.local');
INSERT INTO audit_trail (action, user_email) VALUES ('UPDATE', 'admin@db.local');
ALTER TABLE audit_trail ADD COLUMN table_name VARCHAR(100);
UPDATE audit_trail SET table_name = 'departments' WHERE audit_id = 1;
UPDATE audit_trail SET table_name = 'roles' WHERE audit_id = 2;
UPDATE audit_trail SET table_name = 'employees' WHERE audit_id = 3;
UPDATE audit_trail SET table_name = 'employees' WHERE audit_id = 4;
UPDATE audit_trail SET table_name = 'employees' WHERE audit_id = 5;
CREATE TABLE app_configs (config_key VARCHAR(100) PRIMARY KEY, config_value VARCHAR(255));
INSERT INTO app_configs (config_key, config_value) VALUES ('version', '1.0.0');
INSERT INTO app_configs (config_key, config_value) VALUES ('environment', 'production');
INSERT INTO app_configs (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO app_configs (config_key, config_value) VALUES ('enable_cache', 'true');
INSERT INTO app_configs (config_key, config_value) VALUES ('maintenance_mode', 'false');
DELETE FROM app_configs WHERE config_key = 'maintenance_mode';
UPDATE app_configs SET config_value = '1.0.1' WHERE config_key = 'version';
INSERT INTO app_configs (config_key, config_value) VALUES ('retry_attempts', '3');
INSERT INTO app_configs (config_key, config_value) VALUES ('timeout', '30');
INSERT INTO app_configs (config_key, config_value) VALUES ('log_level', 'ERROR');
INSERT INTO app_configs (config_key, config_value) VALUES ('backup_interval', '24h');
INSERT INTO app_configs (config_key, config_value) VALUES ('enable_metrics', 'true');
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100);
UPDATE projects SET created_by = 'admin' WHERE proj_id > 0;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE projects SET last_updated_at = CURRENT_TIMESTAMP WHERE proj_id > 0;
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
UPDATE employees SET active_flag = TRUE WHERE status = 'Active';
ALTER TABLE employees ADD COLUMN internal_id VARCHAR(50);
UPDATE employees SET internal_id = 'E00' || emp_id::TEXT WHERE emp_id > 0;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_urgent = TRUE WHERE complexity_level > 4;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
UPDATE project_tasks SET priority_score = (complexity_level * estimated_hours) / 10;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
UPDATE project_milestones SET description = 'Default milestone description' WHERE milestone_id > 0;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
UPDATE project_milestones SET owner_id = 1 WHERE milestone_id > 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id > 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
UPDATE project_assignments SET start_date = '2024-01-01' WHERE assignment_id > 0;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE project_assignments SET end_date = '2024-12-31' WHERE assignment_id > 0;
CREATE TABLE access_log (access_id SERIAL PRIMARY KEY, user_name VARCHAR(100), access_time TIMESTAMP, resource_accessed VARCHAR(100));
INSERT INTO access_log (user_name, access_time, resource_accessed) VALUES ('admin', CURRENT_TIMESTAMP, 'employees');
INSERT INTO access_log (user_name, access_time, resource_accessed) VALUES ('intern', CURRENT_TIMESTAMP, 'projects');
INSERT INTO access_log (user_name, access_time, resource_accessed) VALUES ('manager', CURRENT_TIMESTAMP, 'departments');
INSERT INTO access_log (user_name, access_time, resource_accessed) VALUES ('admin', CURRENT_TIMESTAMP, 'logs');
INSERT INTO access_log (user_name, access_time, resource_accessed) VALUES ('intern', CURRENT_TIMESTAMP, 'tasks');
ALTER TABLE access_log ADD COLUMN ip_address VARCHAR(45);
UPDATE access_log SET ip_address = '192.168.1.1' WHERE access_id = 1;
UPDATE access_log SET ip_address = '192.168.1.2' WHERE access_id = 2;
UPDATE access_log SET ip_address = '192.168.1.3' WHERE access_id = 3;
UPDATE access_log SET ip_address = '192.168.1.4' WHERE access_id = 4;
UPDATE access_log SET ip_address = '192.168.1.5' WHERE access_id = 5;