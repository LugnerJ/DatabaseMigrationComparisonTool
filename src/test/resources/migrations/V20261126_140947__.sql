DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    head_count_limit INTEGER DEFAULT 100
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    affected_id INTEGER,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_config (
    id SERIAL PRIMARY KEY,
    key VARCHAR(100) UNIQUE,
    value VARCHAR(255)
);
CREATE TABLE archive_table (
    id SERIAL PRIMARY KEY,
    original_id INTEGER,
    archive_data TEXT,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE notification_queue (
    id SERIAL PRIMARY KEY,
    recipient_email VARCHAR(255),
    message_body TEXT,
    sent_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE error_reports (
    id SERIAL PRIMARY KEY,
    error_code VARCHAR(50),
    error_message TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO editor_user;
GRANT SELECT, INSERT, UPDATE ON projects TO editor_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO editor_user;
GRANT SELECT, INSERT ON task_comments TO editor_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building_floor INTEGER;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_config ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE system_config ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE archive_table ADD COLUMN reason_code VARCHAR(50);
ALTER TABLE archive_table ADD COLUMN processed_by VARCHAR(100);
ALTER TABLE notification_queue ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE notification_queue ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE error_reports ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE error_reports ADD COLUMN stack_trace TEXT;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 400000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 85000);
INSERT INTO projects (title, description, budget_allocated, manager_id) VALUES ('Migration Alpha', 'Database upgrade', 50000, 1);
INSERT INTO projects (title, description, budget_allocated, manager_id) VALUES ('Frontend Redesign', 'UI overhaul', 75000, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Data Import', 2, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial review completed');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Engineer');
INSERT INTO system_config (key, value) VALUES ('max_connections', '100');
INSERT INTO system_config (key, value) VALUES ('timeout_ms', '5000');
INSERT INTO system_config (key, value) VALUES ('enable_notifications', 'true');
INSERT INTO notification_queue (recipient_email, message_body) VALUES ('admin@corp.com', 'System alert: High memory usage');
INSERT INTO error_reports (error_code, error_message) VALUES ('ERR_001', 'Database connection timeout');
INSERT INTO audit_logs (action_type, table_name, affected_id) VALUES ('INSERT', 'employees', 1);
INSERT INTO audit_logs (action_type, table_name, affected_id) VALUES ('INSERT', 'employees', 2);
INSERT INTO audit_logs (action_type, table_name, affected_id) VALUES ('INSERT', 'employees', 3);
INSERT INTO audit_logs (action_type, table_name, affected_id) VALUES ('INSERT', 'projects', 1);
INSERT INTO audit_logs (action_type, table_name, affected_id) VALUES ('INSERT', 'projects', 2);
INSERT INTO audit_logs (action_type, table_name, affected_id) VALUES ('INSERT', 'project_tasks', 1);
INSERT INTO audit_logs (action_type, table_name, affected_id) VALUES ('INSERT', 'project_tasks', 2);