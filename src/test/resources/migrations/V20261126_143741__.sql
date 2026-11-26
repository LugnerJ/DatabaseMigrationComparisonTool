DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS metadata_tags;
DROP TABLE IF EXISTS attachment_files;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    established_date DATE,
    employee_count INT,
    revenue_range TEXT,
    contact_email TEXT,
    website_url TEXT,
    region TEXT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    username TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT,
    role_type TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    manager_id INT REFERENCES user_profiles(user_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT,
    priority TEXT,
    description TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    joined_date DATE,
    access_level TEXT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES user_profiles(user_id),
    title TEXT,
    description TEXT,
    due_date TIMESTAMP,
    status TEXT,
    effort_estimate INT,
    actual_effort INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    log_id INT PRIMARY KEY,
    log_level TEXT,
    event_message TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_component TEXT,
    user_id INT REFERENCES user_profiles(user_id),
    ip_address TEXT
);
CREATE TABLE audit_trails (
    trail_id INT PRIMARY KEY,
    table_name TEXT,
    record_id INT,
    action_type TEXT,
    changed_by INT REFERENCES user_profiles(user_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE TABLE system_configurations (
    config_key TEXT PRIMARY KEY,
    config_value TEXT,
    category TEXT,
    is_sensitive BOOLEAN,
    version_num INT
);
CREATE TABLE metadata_tags (
    tag_id INT PRIMARY KEY,
    tag_name TEXT,
    category TEXT,
    scope TEXT,
    created_by INT REFERENCES user_profiles(user_id)
);
CREATE TABLE attachment_files (
    file_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    file_name TEXT,
    file_path TEXT,
    file_size_kb INT,
    uploader_id INT REFERENCES user_profiles(user_id),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
ALTER TABLE organizations ADD COLUMN internal_code TEXT;
ALTER TABLE organizations ADD COLUMN audit_stamp TIMESTAMP;
ALTER TABLE organizations ADD COLUMN last_updated_by TEXT;
ALTER TABLE organizations ADD COLUMN security_clearance_level INT;
ALTER TABLE organizations ADD COLUMN billing_cycle TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE user_profiles ADD COLUMN password_hash TEXT;
ALTER TABLE user_profiles ADD COLUMN theme_preference TEXT;
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN delivery_phase TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN label_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE system_logs ADD COLUMN request_id TEXT;
ALTER TABLE system_logs ADD COLUMN session_id TEXT;
ALTER TABLE system_logs ADD COLUMN latency_ms INT;
ALTER TABLE system_logs ADD COLUMN trace_id TEXT;
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_trails ADD COLUMN transaction_id TEXT;
ALTER TABLE audit_trails ADD COLUMN host_name TEXT;
ALTER TABLE audit_trails ADD COLUMN module_name TEXT;
ALTER TABLE audit_trails ADD COLUMN severity_score INT;
ALTER TABLE audit_trails ADD COLUMN environment_info TEXT;
ALTER TABLE metadata_tags ADD COLUMN color_code TEXT;
ALTER TABLE metadata_tags ADD COLUMN display_order INT;
ALTER TABLE metadata_tags ADD COLUMN is_locked BOOLEAN;
ALTER TABLE metadata_tags ADD COLUMN usage_count INT;
ALTER TABLE metadata_tags ADD COLUMN default_value TEXT;
ALTER TABLE attachment_files ADD COLUMN mime_type TEXT;
ALTER TABLE attachment_files ADD COLUMN checksum_value TEXT;
ALTER TABLE attachment_files ADD COLUMN storage_bucket TEXT;
ALTER TABLE attachment_files ADD COLUMN access_count INT;
ALTER TABLE attachment_files ADD COLUMN retention_days INT;