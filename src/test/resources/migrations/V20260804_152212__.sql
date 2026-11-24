DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user_account;

CREATE USER service_user_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    cost_center_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(15, 2),
    hire_date DATE,
    work_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_details(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO service_user_account;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_user_account;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_account;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_account;

INSERT INTO departments (dept_id, dept_name, cost_center_code) VALUES (1, 'Engineering', 'CC-101');
INSERT INTO departments (dept_id, dept_name, cost_center_code) VALUES (2, 'Human Resources', 'CC-102');
INSERT INTO departments (dept_id, dept_name, cost_center_code) VALUES (3, 'Marketing', 'CC-103');
INSERT INTO departments (dept_id, dept_name, cost_center_code) VALUES (4, 'Finance', 'CC-104');
INSERT INTO departments (dept_id, dept_name, cost_center_code) VALUES (5, 'Operations', 'CC-105');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN job_title VARCHAR(150);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    modified_by VARCHAR(100)
);

INSERT INTO system_settings VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings VALUES ('max_connections', '100', 'admin');
INSERT INTO system_settings VALUES ('default_region', 'US-EAST', 'admin');
INSERT INTO system_settings VALUES ('enable_logging', 'true', 'admin');
INSERT INTO system_settings VALUES ('session_timeout', '3600', 'admin');

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE system_settings ADD COLUMN category VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN is_read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE system_settings ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN version_number INTEGER DEFAULT 1;

CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    reporter_id INTEGER REFERENCES employee_details(emp_id),
    issue_summary VARCHAR(255),
    full_description TEXT,
    severity VARCHAR(20),
    status VARCHAR(20),
    assigned_technician INTEGER REFERENCES employee_details(emp_id)
);

ALTER TABLE support_tickets ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE support_tickets ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE support_tickets ADD COLUMN resolution_notes TEXT;
ALTER TABLE support_tickets ADD COLUMN reopen_count INTEGER DEFAULT 0;
ALTER TABLE support_tickets ADD COLUMN feedback_rating INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_user_account;
GRANT SELECT, INSERT, UPDATE ON system_settings TO service_user_account;
GRANT SELECT, INSERT, UPDATE ON support_tickets TO service_user_account;

CREATE TABLE department_stats (
    stat_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    total_budget NUMERIC(15, 2),
    total_employees INTEGER,
    average_salary NUMERIC(15, 2),
    quarter_year VARCHAR(10)
);

ALTER TABLE department_stats ADD COLUMN efficiency_score NUMERIC(5, 2);
ALTER TABLE department_stats ADD COLUMN growth_rate NUMERIC(5, 2);
ALTER TABLE department_stats ADD COLUMN performance_rating INTEGER;
ALTER TABLE department_stats ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE department_stats ADD COLUMN report_date DATE;

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN assigned_manager_id INTEGER REFERENCES employee_details(emp_id);
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN last_status_update TIMESTAMP;