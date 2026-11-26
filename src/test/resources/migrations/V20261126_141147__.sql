DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_code INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'pending',
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    security_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    linkedin_url VARCHAR(255),
    twitter_url VARCHAR(255),
    github_url VARCHAR(255),
    portfolio_url VARCHAR(255),
    work_experience_years INTEGER,
    highest_education VARCHAR(100),
    certification_status VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    start_date DATE,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    completion_percentage INTEGER DEFAULT 0,
    category VARCHAR(50),
    tags TEXT[],
    created_by VARCHAR(50),
    comments TEXT,
    audit_log TEXT,
    version_number INTEGER DEFAULT 1
);

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN IF NOT EXISTS two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS api_key_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS account_lockout_time TIMESTAMP;
ALTER TABLE users ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN IF NOT EXISTS referral_code VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reminder_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS file_size_bytes BIGINT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS status_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS stakeholder_emails TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS jira_ticket_id VARCHAR(50);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

UPDATE departments SET budget = 1000000.00 WHERE code = 'ENG';
UPDATE departments SET budget = 500000.00 WHERE code = 'HR';
UPDATE departments SET budget = 750000.00 WHERE code = 'FIN';
UPDATE departments SET budget = 600000.00 WHERE code = 'MKT';
UPDATE departments SET budget = 400000.00 WHERE code = 'OPS';

INSERT INTO users (username, email, department_id, is_admin) VALUES ('admin', 'admin@example.com', 1, TRUE);
INSERT INTO users (username, email, department_id, is_admin) VALUES ('analyst', 'analyst@example.com', 3, FALSE);

UPDATE users SET bio = 'System administrator' WHERE username = 'admin';
UPDATE users SET bio = 'Data processing analyst' WHERE username = 'analyst';

INSERT INTO user_profiles (user_id, first_name, last_name, country) VALUES (1, 'Super', 'Admin', 'USA');
INSERT INTO user_profiles (user_id, first_name, last_name, country) VALUES (2, 'Data', 'Analyst', 'Canada');

INSERT INTO project_tasks (task_name, description, assigned_to) VALUES ('Database Migration', 'Migrate schemas to V2', 1);
INSERT INTO project_tasks (task_name, description, assigned_to) VALUES ('Quarterly Report', 'Generate revenue analytics', 2);

-- Finalizing structural integrity
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS department_head_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS is_remote_worker BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS session_token VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_external BOOLEAN DEFAULT FALSE;