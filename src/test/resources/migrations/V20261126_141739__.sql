DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user_read;
DROP ROLE IF EXISTS app_user_write;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id),
    budget NUMERIC(15, 2),
    location_city VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_description VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title VARCHAR(200),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER,
    affected_table VARCHAR(50),
    record_id INTEGER
);

CREATE TABLE configuration_settings (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) NOT NULL,
    config_value VARCHAR(255),
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE app_user_read;
CREATE ROLE app_user_write;

CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON system_users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON company_departments TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_user_write;

GRANT analyst_role TO report_viewer;
GRANT app_user_read TO analyst_role;
GRANT app_user_write TO data_entry;

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE company_departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE configuration_settings ADD COLUMN environment_scope VARCHAR(20);
ALTER TABLE system_users ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN raw_data_snapshot TEXT;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE configuration_settings ADD COLUMN last_updated_by INTEGER;
ALTER TABLE system_users ADD COLUMN temporary_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN min_salary_threshold NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN validation_regex VARCHAR(255);
ALTER TABLE system_users ADD COLUMN password_expiry_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE company_departments ADD COLUMN performance_metric_score NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE configuration_settings ADD COLUMN retry_policy VARCHAR(50);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN home_address TEXT;
ALTER TABLE configuration_settings ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE project_tasks ADD COLUMN predecessor_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE project_members ADD COLUMN bonus_tier INTEGER;
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE configuration_settings ADD COLUMN log_level_severity VARCHAR(10);
ALTER TABLE system_users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN ip_origin VARCHAR(45);
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent_string TEXT;
ALTER TABLE project_members ADD COLUMN access_rights_scope VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN identity_card_number VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN feature_flag_group VARCHAR(50);
ALTER TABLE system_users ADD COLUMN global_admin_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN deleted_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE audit_logs ADD COLUMN server_node_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN seniority_date DATE;
ALTER TABLE users_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE configuration_settings ADD COLUMN deployment_env VARCHAR(20)