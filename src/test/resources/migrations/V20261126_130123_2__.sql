DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    full_name VARCHAR(100),
    bio_text TEXT,
    preferred_theme VARCHAR(20) DEFAULT 'light',
    notification_preference VARCHAR(20) DEFAULT 'email'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    created_by INTEGER REFERENCES application_users(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    due_date DATE,
    completed_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_user_id INTEGER REFERENCES application_users(user_id)
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(50),
    join_date DATE
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON application_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO service_app_user;
GRANT SELECT ON application_users TO analyst_user;
GRANT SELECT ON users_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_memberships TO analyst_user;
INSERT INTO application_users (username, email_address) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO users_profiles (user_id, full_name, bio_text) VALUES (1, 'System Administrator', 'Initial system account');
INSERT INTO projects (project_name, description, budget_amount) VALUES ('Core System Upgrade', 'Refactoring legacy architecture', 50000.00);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Database Schema Redesign', '2025-12-31');
INSERT INTO project_tasks (milestone_id, task_description, priority_level) VALUES (1, 'Optimize Indexing', 1);
INSERT INTO project_tasks (milestone_id, task_description, priority_level) VALUES (1, 'Normalize Table Relations', 2);
INSERT INTO project_tasks (milestone_id, task_description, priority_level) VALUES (1, 'Remove Legacy Constraints', 3);
INSERT INTO project_tasks (milestone_id, task_description, priority_level) VALUES (1, 'Update Security Policies', 1);
INSERT INTO project_memberships (project_id, user_id, role_name, join_date) VALUES (1, 1, 'Owner', CURRENT_DATE);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status_tag VARCHAR(30);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE project_memberships ADD COLUMN IF NOT EXISTS is_lead BOOLEAN;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS auth_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS timezone_offset VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS owner_group VARCHAR(50);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS failed_login_attempts INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_memberships ADD COLUMN IF NOT EXISTS access_level_bits INTEGER;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS due_timestamp TIMESTAMP;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS account_expiry_date DATE;
ALTER TABLE project_memberships ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS public_display_name BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_recurring BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS sequence_index INTEGER;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS label_id INTEGER;
ALTER TABLE project_memberships ADD COLUMN IF NOT EXISTS team_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS work_location VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS phase_name VARCHAR(50);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS signup_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocking_task_id INTEGER;
ALTER TABLE project_memberships ADD COLUMN IF NOT EXISTS primary_contact_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS governance_level INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS social_profile_link VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(20);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS temp_password_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automation_script_path VARCHAR(255);
ALTER TABLE project_memberships ADD COLUMN IF NOT EXISTS work_shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_score INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS performance_metric_id INTEGER;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS session_timeout_seconds INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE project_memberships ADD COLUMN IF NOT EXISTS skill_level_rating INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS office_extension_number VARCHAR(10);