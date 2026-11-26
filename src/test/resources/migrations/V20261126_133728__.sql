DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name TEXT,
    priority INT,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    user_name VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value TEXT,
    updated_by VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, full_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, full_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob Johnson', 'bob@company.com', '2021-03-22', 70000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Database Schema Setup', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, deadline) VALUES (1, 'Load Testing', 2, '2023-03-01 17:00:00');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('log_level', 'info', 'admin');

GRANT SELECT, INSERT, UPDATE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON system_settings TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN assigned_to INT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE system_settings ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN certification_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN category VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN validation_regex TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(200);
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE audit_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE system_settings ADD COLUMN fallback_value TEXT;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN leave_balance INT;
ALTER TABLE departments ADD COLUMN room_capacity INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN latency_ms INT;
ALTER TABLE audit_logs ADD COLUMN status_code INT;
ALTER TABLE system_settings ADD COLUMN environment VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE audit_logs ADD COLUMN request_path TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_settings ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN client_priority INT;
ALTER TABLE projects ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE departments ADD COLUMN entry_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE system_settings ADD COLUMN min_value INT;
ALTER TABLE system_settings ADD COLUMN max_value INT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_info TEXT;
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_estimate INT;
ALTER TABLE project_tasks ADD COLUMN actual_effort INT;
ALTER TABLE audit_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN forwarded_for VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE system_settings ADD COLUMN config_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN flag_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN sub_module_name VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN refresh_rate_seconds INT;
ALTER TABLE system_settings ADD COLUMN cache_enabled BOOLEAN DEFAULT TRUE