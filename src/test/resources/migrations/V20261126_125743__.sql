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
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'A1', 500000.00);
INSERT INTO departments VALUES (2, 'Sales', 'B2', 250000.00);
INSERT INTO employees VALUES (101, 'John', 'Doe', 1, 'john.doe@corp.com', '2023-01-01', TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 2, 'jane.smith@corp.com', '2023-02-15', TRUE);
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 1);
INSERT INTO tasks VALUES (9001, 5001, 'Database Schema Setup', 101, '2024-03-01 17:00:00', 'IN_PROGRESS');
INSERT INTO tasks VALUES (9002, 5001, 'API Documentation', 102, '2024-03-15 17:00:00', 'PENDING');
INSERT INTO task_comments (task_id, comment_text) VALUES (9001, 'Initial setup complete');
INSERT INTO task_comments (task_id, comment_text) VALUES (9002, 'Review pending');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5001, 101, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5001, 102, 'Analyst');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, internal_code) VALUES (3, 'Marketing', 'C3', 100000.00, 'MKT-001');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, phone_number, address) VALUES (103, 'Alice', 'Brown', 3, 'alice.b@corp.com', '555-0101', '123 Pine St');
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_emp_id, priority_level, budget_allocated, category) VALUES (5002, 'Q1 Campaign', '2024-04-01', '2024-06-30', 103, 2, 50000.00, 'Marketing');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, status, estimated_hours, difficulty_rating) VALUES (9003, 5002, 'Social Media Blast', 103, '2024-04-15 12:00:00', 'PLANNED', 40, 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (9003, 'Needs approval', 103);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (5002, 103, 'Manager', 100);

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10) DEFAULT 'OPEN';
ALTER TABLE projects ADD COLUMN owner_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;

UPDATE employees SET secondary_email = 'alt.' || email;
UPDATE projects SET status_code = 'ACTIVE' WHERE priority_level < 2;
UPDATE tasks SET priority_label = 'HIGH' WHERE difficulty_rating > 2;
UPDATE tasks SET severity_level = 'CRITICAL' WHERE status = 'IN_PROGRESS';
UPDATE task_comments SET importance_score = 5 WHERE is_public = TRUE;
UPDATE project_assignments SET is_primary_project = FALSE WHERE allocation_percentage < 50;

GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM analyst_user;

CREATE TABLE IF NOT EXISTS audit_logs (log_id SERIAL PRIMARY KEY, log_message TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE IF NOT EXISTS system_config (config_key VARCHAR(50) PRIMARY KEY, config_value TEXT);
CREATE TABLE IF NOT EXISTS session_data (session_id VARCHAR(64) PRIMARY KEY, user_id INTEGER, login_time TIMESTAMP);
CREATE TABLE IF NOT EXISTS feature_flags (flag_name VARCHAR(50) PRIMARY KEY, is_enabled BOOLEAN DEFAULT FALSE);
CREATE TABLE IF NOT EXISTS notification_settings (user_id INTEGER PRIMARY KEY, email_enabled BOOLEAN, push_enabled BOOLEAN);

INSERT INTO system_config VALUES ('VERSION', '1.0.0'), ('ENV', 'PROD'), ('RETENTION_DAYS', '30');
INSERT INTO feature_flags VALUES ('BETA_UI', TRUE), ('ENABLE_API', TRUE), ('LOGGING', TRUE);
INSERT INTO notification_settings VALUES (101, TRUE, TRUE), (102, FALSE, TRUE), (103, TRUE, FALSE);

ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE system_config ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE session_data ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE feature_flags ADD COLUMN description TEXT;
ALTER TABLE notification_settings ADD COLUMN sms_enabled BOOLEAN DEFAULT FALSE;