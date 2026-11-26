DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INT,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_svc;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Database Refactoring', 50000.00);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status VARCHAR(20) DEFAULT 'open';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS status VARCHAR(15) DEFAULT 'pending';
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS priority_score INT DEFAULT 0;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS permissions_level INT DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score REAL;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS account_type VARCHAR(20) DEFAULT 'standard';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS fiscal_year INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS workload_capacity INT DEFAULT 100;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS flag_color VARCHAR(10);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contact_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skills_list TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_secret VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_date DATE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS internal_ref_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS password_expiry DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor REAL;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(15);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_end_date DATE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);