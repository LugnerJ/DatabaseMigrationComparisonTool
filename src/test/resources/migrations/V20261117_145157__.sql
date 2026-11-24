DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS department_settings;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_settings (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES department_settings(dept_id),
    status VARCHAR(50),
    preferences TEXT,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(500),
    task_details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(100),
    user_ref INTEGER,
    module_name VARCHAR(100),
    log_message TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON department_settings TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT ON system_logs TO service_app_user;

GRANT SELECT ON department_settings TO reporting_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON system_logs TO reporting_user;

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(30);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT DEFAULT 0.0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;

ALTER TABLE department_settings ADD COLUMN office_location VARCHAR(255);
ALTER TABLE department_settings ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE department_settings ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE department_settings ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE department_settings ADD COLUMN security_clearance_level INTEGER DEFAULT 1;

ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN severity_score INTEGER;

ALTER TABLE project_members ADD COLUMN authorization_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN effective_start_date DATE;
ALTER TABLE project_members ADD COLUMN effective_end_date DATE;
ALTER TABLE project_members ADD COLUMN access_level_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;

INSERT INTO department_settings (dept_id, dept_name, budget_limit, office_location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO department_settings (dept_id, dept_name, budget_limit, office_location) VALUES (2, 'Operations', 250000.00, 'Building B');
INSERT INTO department_settings (dept_id, dept_name, budget_limit, office_location) VALUES (3, 'Sales', 300000.00, 'Building C');