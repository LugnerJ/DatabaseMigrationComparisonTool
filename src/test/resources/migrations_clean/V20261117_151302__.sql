DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_memberships;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS application_roles;
DROP TABLE IF EXISTS user_credentials;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE TABLE user_credentials (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    hashed_password TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE application_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(30) UNIQUE NOT NULL,
    description TEXT
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    location_code VARCHAR(10)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES user_credentials(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    phone_number VARCHAR(20),
    hire_date DATE
);
CREATE TABLE department_memberships (
    membership_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_credentials(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    assigned_role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES user_credentials(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_credentials(user_id),
    allocation_percentage INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    executed_by VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
INSERT INTO application_roles (role_name, description) VALUES ('SUPER_USER', 'Full access');
INSERT INTO application_roles (role_name, description) VALUES ('MANAGER', 'Department level access');
INSERT INTO application_roles (role_name, description) VALUES ('VIEWER', 'Read only access');
INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO departments (dept_name, location_code) VALUES ('HR', 'HR-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Sales', 'SAL-01');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'IN_PROGRESS');
INSERT INTO projects (project_name, status) VALUES ('System Audit', 'PLANNED');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('MAX_CONN', '100');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('TIMEZONE', 'UTC');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('ENV', 'PROD');
INSERT INTO audit_logs (action_type, target_table, executed_by) VALUES ('INIT', 'ALL', 'SYSTEM');
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS salt TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_user_id INTEGER;
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS zip_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE application_roles ADD COLUMN IF NOT EXISTS permissions_json TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS start_date DATE;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS temp_password_token VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS phone_ext VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_duration_ms INTEGER;
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS end_date DATE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS MFA_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_message TEXT;
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS is_readonly BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS role_in_project VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS password_reset_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reporter_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reactions_json TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10,2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linked_in_url TEXT;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS security_question_1 VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags_list TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS display_order INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_role_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS security_answer_1 VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sequence_number INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legacy_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS parent_dept_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS environment VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS value_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS comment_internal TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(50);
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS linked_tasks_ids TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_count_limit INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_method VARCHAR(10);
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS version_number INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS time_spent_total INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_lang VARCHAR(5);
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS account_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fiscal_year_start VARCHAR(5);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS endpoint_url TEXT;
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS min_version_required VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS signature_hash TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS vacation_days_left INTEGER;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS temporary_login_token TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS mailing_address TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_id UUID;
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS cache_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skype_id VARCHAR(50);
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS force_pwd_change BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS icebox_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS kpi_target NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS gl_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS query_text TEXT;
ALTER TABLE system_settings ADD COLUMN IF NOT EXISTS environment_flags TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS author_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20)