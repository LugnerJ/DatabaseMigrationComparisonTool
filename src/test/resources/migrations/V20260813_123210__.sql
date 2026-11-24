DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS department_config;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS category_lookup;
DROP TABLE IF EXISTS session_tokens;
DROP TABLE IF EXISTS access_control_list;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE department_config (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    dept_id INTEGER REFERENCES department_config(dept_id)
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    user_id INTEGER UNIQUE REFERENCES user_profiles(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    priority SMALLINT DEFAULT 1
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    executed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255)
);

CREATE TABLE category_lookup (
    cat_code VARCHAR(10) PRIMARY KEY,
    description TEXT
);

CREATE TABLE session_tokens (
    token_id UUID PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    expires_at TIMESTAMP
);

CREATE TABLE access_control_list (
    acl_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    permission_level VARCHAR(20)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, audit_logs TO service_app_user;
GRANT SELECT ON department_config, employee_records, user_profiles TO reporting_analyst;

ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN lead_engineer_id INTEGER;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];

ALTER TABLE employee_records ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_records ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_records ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN medical_clearance BOOLEAN;
ALTER TABLE employee_records ADD COLUMN base_hours_per_week INTEGER;
ALTER TABLE employee_records ADD COLUMN current_project_count INTEGER;
ALTER TABLE employee_records ADD COLUMN technical_skill_set TEXT;

ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN profile_bio TEXT;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN security_question_hash VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN attachments_path VARCHAR(1000);

ALTER TABLE audit_logs ADD COLUMN request_origin VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id UUID;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN affected_table VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN affected_row_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN response_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN previous_state TEXT;
ALTER TABLE audit_logs ADD COLUMN new_state TEXT;

ALTER TABLE department_config ADD COLUMN manager_user_id INTEGER;
ALTER TABLE department_config ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE department_config ADD COLUMN office_floor INTEGER;
ALTER TABLE department_config ADD COLUMN regional_hub_id INTEGER;
ALTER TABLE department_config ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE department_config ADD COLUMN operating_hours_start TIME;
ALTER TABLE department_config ADD COLUMN operating_hours_end TIME;
ALTER TABLE department_config ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE department_config ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE department_config ADD COLUMN internal_memo TEXT;

ALTER TABLE system_settings ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN environment_scope VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN is_read_only BOOLEAN;
ALTER TABLE system_settings ADD COLUMN validation_regex VARCHAR(500);
ALTER TABLE system_settings ADD COLUMN default_value VARCHAR(255);
ALTER TABLE system_settings ADD COLUMN help_text TEXT;
ALTER TABLE system_settings ADD COLUMN category_group VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN override_order INTEGER;
ALTER TABLE system_settings ADD COLUMN sync_required BOOLEAN;
ALTER TABLE system_settings ADD COLUMN version_tag VARCHAR(20);