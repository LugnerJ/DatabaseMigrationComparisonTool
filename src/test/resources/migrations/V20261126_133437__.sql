DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_viewer;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences_data TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES system_users(user_id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Core Infrastructure', 50000.00, 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Database Schema Setup', 10);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'User Auth Implementation', 9);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'API Integration', 8);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Frontend Layout', 7);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Testing phase', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Documentation', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Deployment script', 6);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Security Audit', 10);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'John', 'Doe');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Jane', 'Smith');
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS due_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS department_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS temp_token VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS auth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS comment_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_rank INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS subscription_plan VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS password_reset_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS display_name VARCHAR(150);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS financial_account_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_notes TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_clearance INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_cost NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone_offset VARCHAR(10);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS referral_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS session_timeout_mins INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS closure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS template_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bio_summary TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sequence_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS audit_version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contact_person_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address_line_one VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS user_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS status_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS organization_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS owner_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address_line_two VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS payroll_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS profile_lock BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS template_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tag_list TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS start_milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS end_milestone_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20)