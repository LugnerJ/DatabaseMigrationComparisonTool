DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS report_reader;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(12, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    priority_rank INTEGER,
    deadline_timestamp TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(100),
    performed_by INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT
);
CREATE TABLE system_configurations (
    config_key VARCHAR(255) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP
);
CREATE TABLE category_definitions (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255),
    parent_category_id INTEGER
);
CREATE TABLE notifications (
    notification_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    message_body TEXT,
    read_status BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE file_references (
    file_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    file_path VARCHAR(1024),
    file_type VARCHAR(50),
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tags (
    tag_id SERIAL PRIMARY KEY,
    tag_label VARCHAR(100) UNIQUE
);
CREATE TABLE task_tags (
    mapping_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    tag_id INTEGER REFERENCES tags(tag_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_reader;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_value INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_members ADD COLUMN is_project_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE notifications ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE file_references ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE tags ADD COLUMN color_code VARCHAR(7);
ALTER TABLE system_configurations ADD COLUMN description_text TEXT;
ALTER TABLE category_definitions ADD COLUMN is_active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(600);
ALTER TABLE audit_logs ALTER COLUMN action_type SET DATA TYPE VARCHAR(150);
ALTER TABLE notifications ALTER COLUMN message_body SET DATA TYPE VARCHAR(2000);
ALTER TABLE file_references ALTER COLUMN file_path SET DATA TYPE VARCHAR(2048);
ALTER TABLE tags ALTER COLUMN tag_label SET DATA TYPE VARCHAR(150);
ALTER TABLE system_configurations ALTER COLUMN config_value SET DATA TYPE VARCHAR(1024);
ALTER TABLE category_definitions ALTER COLUMN category_name SET DATA TYPE VARCHAR(300);
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE notifications ADD COLUMN delivery_type VARCHAR(50);
ALTER TABLE file_references ADD COLUMN checksum_hash VARCHAR(128);
ALTER TABLE tags ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE system_configurations ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE category_definitions ADD COLUMN display_order INTEGER;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE notifications ADD COLUMN trigger_event VARCHAR(100);
ALTER TABLE file_references ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tags ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN created_by_id INTEGER;
ALTER TABLE category_definitions ADD COLUMN slug_string VARCHAR(100);
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN recurrence_end_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE notifications ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE file_references ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE tags ADD COLUMN usage_count INTEGER DEFAULT 0;
ALTER TABLE system_configurations ADD COLUMN encryption_version VARCHAR(20);
ALTER TABLE category_definitions ADD COLUMN icon_reference VARCHAR(255);
ALTER TABLE users ADD COLUMN password_hash_v2 VARCHAR(512);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(50);
ALTER TABLE notifications ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE file_references ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tags ADD COLUMN category_reference VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN validation_regex VARCHAR(512);
ALTER TABLE category_definitions ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE notifications ADD COLUMN channel_id VARCHAR(50);
ALTER TABLE file_references ADD COLUMN owner_id INTEGER;
ALTER TABLE tags ADD COLUMN short_description VARCHAR(255);
ALTER TABLE system_configurations ADD COLUMN sensitive_data_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE category_definitions ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN MFA_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN branding_template VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_origin_ip VARCHAR(45);
ALTER TABLE notifications ADD COLUMN notification_group VARCHAR(100);
ALTER TABLE file_references ADD COLUMN storage_location_bucket VARCHAR(255);
ALTER TABLE tags ADD COLUMN default_color_palette VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN configuration_group VARCHAR(100);
ALTER TABLE category_definitions ADD COLUMN migration_status VARCHAR(50)