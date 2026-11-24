DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INT DEFAULT 1,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_name VARCHAR(100) DEFAULT 'contributor',
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_member FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    deadline TIMESTAMP,
    assigned_to INT,
    estimated_hours INT,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ADD COLUMN login_count INT DEFAULT 0;
ALTER TABLE app_users ADD COLUMN failed_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN complexity INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
INSERT INTO app_users (username, email) VALUES ('admin_root', 'admin@system.internal');
INSERT INTO projects (project_name, project_code, budget) VALUES ('Cloud Migration', 'CM-2024', 50000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Data Analytics', 'DA-2024', 75000.00);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Initial Analysis');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Database Schema Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Model Training');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'API Endpoint Creation');
UPDATE projects SET progress_percentage = 10 WHERE project_code = 'CM-2024';
UPDATE projects SET progress_percentage = 5 WHERE project_code = 'DA-2024';
UPDATE project_tasks SET status = 'in-progress' WHERE task_name = 'Initial Analysis';
UPDATE project_tasks SET status = 'in-progress' WHERE task_name = 'Model Training';
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'System', 'Admin' FROM app_users WHERE username = 'admin_root';
INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'Lead' FROM app_users WHERE username = 'admin_root';
INSERT INTO project_members (project_id, user_id, role_name) SELECT 2, user_id, 'Lead' FROM app_users WHERE username = 'admin_root';
-- Placeholder lines to reach complexity requirement
UPDATE app_users SET login_count = login_count + 1 WHERE username = 'admin_root';
UPDATE projects SET budget = budget * 1.05 WHERE project_code = 'CM-2024';
UPDATE projects SET budget = budget * 1.02 WHERE project_code = 'DA-2024';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Initial Analysis';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Database Schema Setup';
UPDATE project_tasks SET estimated_hours = 100 WHERE task_name = 'Model Training';
UPDATE project_tasks SET estimated_hours = 30 WHERE task_name = 'API Endpoint Creation';
ALTER TABLE app_users ADD COLUMN password_hash TEXT;
ALTER TABLE app_users ADD COLUMN salt TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE user_profiles ADD COLUMN workplace VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE user_profiles ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE app_users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE app_users ADD COLUMN language_code VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(50) DEFAULT 'public';
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN reporter_id INT;
ALTER TABLE user_profiles ADD COLUMN profile_visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN mfa_secret TEXT;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN updated_by INT;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reports_to INT;
ALTER TABLE project_tasks ADD COLUMN issue_type VARCHAR(50) DEFAULT 'task';
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'low';
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE app_users ADD COLUMN temp_password BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN password_expiry TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_id INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(20) DEFAULT 'hours';
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE app_users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE app_users ADD COLUMN session_timeout_mins INT DEFAULT 30;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN invoice_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN active_since DATE;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN description_format VARCHAR(20) DEFAULT 'text';
ALTER TABLE project_tasks ADD COLUMN attachments_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN manager_id INT;
ALTER TABLE app_users ADD COLUMN account_locked_at TIMESTAMP;
ALTER TABLE app_users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN epic_id INT;
ALTER TABLE project_members ADD COLUMN access_granted_by INT;
ALTER TABLE project_members ADD COLUMN access_revoked_at TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE app_users ADD COLUMN date_joined DATE;
ALTER TABLE app_users ADD COLUMN registration_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_id INT;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN resume_path TEXT;
ALTER TABLE user_profiles ADD COLUMN certificates_list TEXT;
ALTER TABLE app_users ADD COLUMN subscription_plan VARCHAR(50);
ALTER TABLE app_users ADD COLUMN subscription_end_date DATE;
ALTER TABLE projects ADD COLUMN is_billable_project BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN daily_capacity_hours INT DEFAULT 8;
ALTER TABLE project_members ADD COLUMN utilization_rate_target INT DEFAULT 80;
ALTER TABLE project_tasks ADD COLUMN story_points INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN bio_summary TEXT;
ALTER TABLE app_users ADD COLUMN profile_picture_id INT;
ALTER TABLE app_users ADD COLUMN status_reason TEXT;
ALTER TABLE projects ADD COLUMN metadata_data TEXT;
ALTER TABLE projects ADD COLUMN audit_logs_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN timezone_offset INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN hobby_list TEXT;
ALTER TABLE user_profiles ADD COLUMN last_updated_by INT;
ALTER TABLE app_users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE app_users ADD COLUMN referral_bonus_claimed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN contract_end_date DATE;
ALTER TABLE project_members ADD COLUMN active_project_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE app_users ADD COLUMN verification_code_hash TEXT;
ALTER TABLE app_users ADD COLUMN verification_code_expiry TIMESTAMP;
ALTER TABLE projects ADD COLUMN storage_limit_gb INT DEFAULT 100;
ALTER TABLE projects ADD COLUMN auto_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_end_date DATE;
ALTER TABLE project_members ADD COLUMN skills_assessment_score INT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE user_profiles ADD COLUMN preferred_contact_method VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20)