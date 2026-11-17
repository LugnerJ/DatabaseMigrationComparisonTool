DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_guest;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_attempts INTEGER DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    website_url VARCHAR(255),
    preferences_theme VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (owner_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_guest;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('guest_user', 'guest@example.com');

INSERT INTO user_profiles (user_id, first_name, last_name, bio) 
SELECT user_id, 'System', 'Administrator', 'High level access' 
FROM app_users WHERE username = 'admin_user';

INSERT INTO projects (owner_id, title, budget, status) 
VALUES ((SELECT user_id FROM app_users WHERE username = 'admin_user'), 'Alpha Migration Project', 50000.00, 'active');

INSERT INTO project_tasks (project_id, title, priority) 
VALUES ((SELECT project_id FROM projects WHERE title = 'Alpha Migration Project'), 'Initialize Database', 5);

INSERT INTO project_tasks (project_id, title, priority) 
VALUES ((SELECT project_id FROM projects WHERE title = 'Alpha Migration Project'), 'Setup Permissions', 4);

INSERT INTO project_tasks (project_id, title, priority) 
VALUES ((SELECT project_id FROM projects WHERE title = 'Alpha Migration Project'), 'Migrate Data', 3);

INSERT INTO project_tasks (project_id, title, priority) 
VALUES ((SELECT project_id FROM projects WHERE title = 'Alpha Migration Project'), 'Validate Constraints', 2);

INSERT INTO project_tasks (project_id, title, priority) 
VALUES ((SELECT project_id FROM projects WHERE title = 'Alpha Migration Project'), 'Finalize Migration', 1);

INSERT INTO project_members (project_id, user_id, role) 
VALUES ((SELECT project_id FROM projects WHERE title = 'Alpha Migration Project'), (SELECT user_id FROM app_users WHERE username = 'admin_user'), 'Lead');

INSERT INTO project_members (project_id, user_id, role) 
VALUES ((SELECT project_id FROM projects WHERE title = 'Alpha Migration Project'), (SELECT user_id FROM app_users WHERE username = 'guest_user'), 'Viewer');

ALTER TABLE app_users ADD COLUMN extra_metadata TEXT;
ALTER TABLE app_users ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE app_users ADD COLUMN audit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_worked NUMERIC(10, 2);
ALTER TABLE app_users ADD COLUMN login_ip VARCHAR(45);
ALTER TABLE app_users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE app_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN location_code VARCHAR(10);
ALTER TABLE app_users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN lockout_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contribution_ratio NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE app_users ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE app_users ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE app_users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE app_users ADD COLUMN otp_secret VARCHAR(128);
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE app_users ADD COLUMN temporary_access_key VARCHAR(255);
ALTER TABLE app_users ADD COLUMN access_key_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN company_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN workspace_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE app_users ADD COLUMN custom_theme_json VARCHAR(1000);
ALTER TABLE app_users ADD COLUMN data_usage_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permissions_set VARCHAR(50);