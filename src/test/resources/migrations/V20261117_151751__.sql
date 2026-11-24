DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS log_audit_entries;
DROP USER IF EXISTS api_service_user;
DROP USER IF EXISTS report_viewer;
CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    value_data TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    budget_allocation NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email_address VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    internal_rank INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    status_indicator VARCHAR(20) DEFAULT 'PLANNING'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255),
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline_ts TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(512),
    mime_type VARCHAR(100),
    uploaded_by INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE log_audit_entries (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER,
    operation_type VARCHAR(20),
    affected_table VARCHAR(64),
    record_id INTEGER,
    details_summary TEXT
);
CREATE USER api_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO api_service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO organization_metadata (key_name, value_data) VALUES ('APP_VERSION', '1.2.0');
INSERT INTO organization_metadata (key_name, value_data) VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO organization_metadata (key_name, value_data) VALUES ('REGION_PRIMARY', 'EU-WEST-1');
INSERT INTO organization_metadata (key_name, value_data) VALUES ('DEPLOY_DATE', '2023-10-27');
INSERT INTO departments (dept_name, budget_allocation, location_code) VALUES ('Engineering', 500000.00, 'LON-01');
INSERT INTO departments (dept_name, budget_allocation, location_code) VALUES ('Marketing', 250000.00, 'NY-05');
INSERT INTO departments (dept_name, budget_allocation, location_code) VALUES ('Research', 750000.00, 'BER-02');
INSERT INTO users_profiles (username, email_address, dept_id) VALUES ('admin_sys', 'admin@corp.internal', 1);
INSERT INTO users_profiles (username, email_address, dept_id) VALUES ('dev_user', 'dev@corp.internal', 1);
INSERT INTO projects (project_code, title, owner_id) VALUES ('PRJ-001', 'Cloud Migration', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority_level) VALUES (1, 2, 'Setup Infrastructure', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the migration process.');
INSERT INTO log_audit_entries (actor_id, operation_type, affected_table, record_id, details_summary) VALUES (1, 'CREATE', 'projects', 1, 'Initialized project PRJ-001');
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_weight FLOAT8 DEFAULT 1.0;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE task_attachments ADD COLUMN file_size_bytes INTEGER;
ALTER TABLE organization_metadata ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE log_audit_entries ADD COLUMN system_node_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN permissions_mask INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE organization_metadata ADD COLUMN encrypted_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE log_audit_entries ADD COLUMN trace_id VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN checksum_hash VARCHAR(64);
ALTER TABLE users_profiles ADD COLUMN password_hash_string VARCHAR(256);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE organization_metadata ADD COLUMN config_version INTEGER DEFAULT 1;
ALTER TABLE log_audit_entries ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN notes_field TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_attachments ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN reset_token_code VARCHAR(128);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE organization_metadata ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE log_audit_entries ADD COLUMN client_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE projects ADD COLUMN internal_category VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN retention_days INTEGER;
ALTER TABLE users_profiles ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE organization_metadata ADD COLUMN provider_name VARCHAR(100);
ALTER TABLE log_audit_entries ADD COLUMN user_agent_string TEXT;
ALTER TABLE project_assignments ADD COLUMN last_modified_by INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE organization_metadata ADD COLUMN refresh_interval INTEGER;
ALTER TABLE log_audit_entries ADD COLUMN request_duration_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE tasks ADD COLUMN blockers_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE task_attachments ADD COLUMN compression_algorithm VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE organization_metadata ADD COLUMN custom_tags VARCHAR(255);
ALTER TABLE log_audit_entries ADD COLUMN error_code_str VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN time_zone_offset VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE organization_metadata ADD COLUMN last_sync_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE log_audit_entries ADD COLUMN server_hostname VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE tasks ADD COLUMN effort_estimate_days FLOAT8;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE organization_metadata ADD COLUMN fallback_url VARCHAR(512);
ALTER TABLE log_audit_entries ADD COLUMN batch_id VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags_array_data TEXT;
ALTER TABLE projects ADD COLUMN quality_score FLOAT8;
ALTER TABLE task_attachments ADD COLUMN deletion_ts TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE organization_metadata ADD COLUMN feature_flags_json TEXT;
ALTER TABLE log_audit_entries ADD COLUMN transaction_id_hex VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN status_log TEXT;
ALTER TABLE tasks ADD COLUMN flow_status VARCHAR(30);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE task_attachments ADD COLUMN original_filename VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE organization_metadata ADD COLUMN support_email VARCHAR(255);
ALTER TABLE log_audit_entries ADD COLUMN raw_payload_data TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_cost_rate NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN author_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN recovery_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE organization_metadata ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE log_audit_entries ADD COLUMN request_path VARCHAR(512);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE task_attachments ADD COLUMN download_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN access_level_required INTEGER;
ALTER TABLE organization_metadata ADD COLUMN heartbeat_interval INTEGER;
ALTER TABLE log_audit_entries ADD COLUMN referer_url VARCHAR(512);
ALTER TABLE project_assignments ADD COLUMN manager_approval_ts TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN acceptance_criteria_text TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN license_info VARCHAR(200);
ALTER TABLE users_profiles ADD COLUMN bio_summary_text VARCHAR(500);
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE organization_metadata ADD COLUMN api_limit_per_hour INTEGER;
ALTER TABLE log_audit_entries ADD COLUMN session_token_hash VARCHAR(128);
ALTER TABLE project_assignments ADD COLUMN assignment_priority INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN last_review_ts TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN force_pw_reset BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN printer_group_id INTEGER;
ALTER TABLE organization_metadata ADD COLUMN auto_backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE log_audit_entries ADD COLUMN user_agent_device_type VARCHAR(50)