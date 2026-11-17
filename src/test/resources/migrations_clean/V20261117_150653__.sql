DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS system_configs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS data_shards;
DROP TABLE IF EXISTS resource_queues;
DROP USER IF EXISTS app_service_user;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL,
    account_status INTEGER DEFAULT 1,
    last_login_timestamp TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    security_level INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    password_hash VARCHAR(512),
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    owner_user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE,
    preferred_language VARCHAR(10),
    time_zone_identifier VARCHAR(50),
    profile_image_path VARCHAR(500),
    last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES app_users(user_id),
    budget_total NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50),
    priority_rank INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    parent_project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES app_users(user_id),
    task_description TEXT,
    deadline_date TIMESTAMP WITH TIME ZONE,
    task_status VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    created_by_user_id INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE organization_metadata (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255),
    tax_identifier VARCHAR(50),
    headquarters_address VARCHAR(500),
    contact_phone VARCHAR(30),
    website_url VARCHAR(255),
    employee_count INTEGER,
    industry_segment VARCHAR(100),
    registration_date DATE,
    is_verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    ip_address_v4 VARCHAR(15),
    request_path VARCHAR(2048),
    http_method VARCHAR(10),
    response_code INTEGER,
    latency_ms INTEGER,
    user_agent_string TEXT,
    access_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_successful BOOLEAN DEFAULT TRUE
);
CREATE TABLE system_configs (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    config_description TEXT,
    last_modified_by VARCHAR(100),
    is_read_only BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    affected_row_id INTEGER,
    old_data_snapshot TEXT,
    new_data_snapshot TEXT,
    performed_by_user_id INTEGER REFERENCES app_users(user_id),
    operation_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    application_module VARCHAR(50)
);
CREATE TABLE data_shards (
    shard_id SERIAL PRIMARY KEY,
    shard_identifier VARCHAR(50),
    server_host_address VARCHAR(255),
    max_capacity_bytes BIGINT,
    current_load_percentage INTEGER,
    is_online BOOLEAN DEFAULT TRUE,
    last_heartbeat_check TIMESTAMP WITH TIME ZONE
);
CREATE TABLE resource_queues (
    queue_id SERIAL PRIMARY KEY,
    queue_name VARCHAR(100),
    max_retries INTEGER DEFAULT 3,
    processing_strategy VARCHAR(50),
    timeout_threshold_seconds INTEGER,
    is_paused BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON app_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_service_user;
GRANT SELECT ON organization_metadata TO app_service_user;
GRANT INSERT ON access_logs TO app_service_user;
GRANT SELECT ON system_configs TO app_service_user;
GRANT INSERT ON audit_trails TO app_service_user;
GRANT SELECT ON data_shards TO app_service_user;
GRANT SELECT, INSERT ON resource_queues TO app_service_user;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS session_token VARCHAR(255);
ALTER TABLE organization_metadata ADD COLUMN IF NOT EXISTS fiscal_year_start VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_media_link VARCHAR(255);
ALTER TABLE system_configs ADD COLUMN IF NOT EXISTS env_context VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS client_id VARCHAR(50);
ALTER TABLE data_shards ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE resource_queues ADD COLUMN IF NOT EXISTS priority_level INTEGER;