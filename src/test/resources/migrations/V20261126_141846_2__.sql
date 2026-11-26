DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_attempt_count INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    biography TEXT,
    date_of_birth DATE,
    department_code VARCHAR(20),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    budget_amount NUMERIC(15, 2),
    priority_level INTEGER,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_user_id INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status_code VARCHAR(10)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON system_users TO report_viewer;
GRANT SELECT ON users_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

INSERT INTO system_users (username, email_address) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email_address) VALUES ('task_user', 'task@example.com');
INSERT INTO projects (project_name, start_date, budget_amount) VALUES ('Alpha Migration', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget_amount) VALUES ('Beta Integration', '2023-02-01', 75000.00);

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE system_users ADD COLUMN home_address TEXT;
ALTER TABLE system_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE system_users ADD COLUMN employee_status VARCHAR(20);
ALTER TABLE system_users ADD COLUMN hire_date DATE;
ALTER TABLE system_users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE system_users ADD COLUMN manager_id INTEGER;
ALTER TABLE system_users ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE system_users ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE system_users ADD COLUMN internal_notes TEXT;
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE system_users ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE system_users ADD COLUMN Slack_handle VARCHAR(100);
ALTER TABLE system_users ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE system_users ADD COLUMN date_last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE system_users ADD COLUMN record_version INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN archiving_status VARCHAR(20);
ALTER TABLE system_users ADD COLUMN last_backup_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN password_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN account_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE system_users ADD COLUMN oauth_uid VARCHAR(255);
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN bio_summary TEXT;
ALTER TABLE system_users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN date_format_pref VARCHAR(20);
ALTER TABLE system_users ADD COLUMN currency_pref VARCHAR(10);
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE system_users ADD COLUMN notification_pref_email BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN notification_pref_sms BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN data_sharing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN gdpr_consent_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN ip_address_last_login VARCHAR(45);
ALTER TABLE system_users ADD COLUMN browser_agent_string TEXT;
ALTER TABLE system_users ADD COLUMN os_platform VARCHAR(50);
ALTER TABLE system_users ADD COLUMN device_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN session_id_last VARCHAR(255);
ALTER TABLE system_users ADD COLUMN fail_count_limit INTEGER DEFAULT 5;
ALTER TABLE system_users ADD COLUMN lock_duration_minutes INTEGER DEFAULT 30;
ALTER TABLE system_users ADD COLUMN auto_logout_idle_seconds INTEGER DEFAULT 3600;
ALTER TABLE system_users ADD COLUMN requires_password_change BOOLEAN DEFAULT FALSE;