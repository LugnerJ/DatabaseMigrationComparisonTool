DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES application_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES application_users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE application_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_admin;
GRANT SELECT ON TABLE application_users TO app_reporter;
GRANT SELECT ON TABLE user_profiles TO app_reporter;
GRANT SELECT ON TABLE projects TO app_reporter;
GRANT SELECT ON TABLE project_members TO app_reporter;
GRANT SELECT ON TABLE project_tasks TO app_reporter;
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO projects (project_name, budget) VALUES ('Migration Beta', 75000.00);
INSERT INTO projects (project_name, budget) VALUES ('Migration Gamma', 120000.00);
INSERT INTO projects (project_name, budget) VALUES ('Migration Delta', 25000.00);
INSERT INTO projects (project_name, budget) VALUES ('Migration Epsilon', 95000.00);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Schema Design', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Table Setup', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'API Integration', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Security Audit', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Documentation', 1);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_major INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_minor INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100)[];
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE application_users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 5;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE application_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_logged INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE application_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE project_members ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE application_users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE application_users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dev_notes TEXT;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN lockout_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN bug_reference VARCHAR(50);
ALTER TABLE application_users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_rating INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN performance_metric_score INT;
ALTER TABLE application_users ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN birth_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500)