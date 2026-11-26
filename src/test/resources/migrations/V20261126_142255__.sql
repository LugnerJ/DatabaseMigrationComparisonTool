DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS activity_log;
DROP TABLE IF EXISTS configuration_data;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS archive_files;
DROP TABLE IF EXISTS external_references;
DROP TABLE IF EXISTS session_states;
DROP TABLE IF EXISTS temporary_buffers;
DROP TABLE IF EXISTS system_metrics;
DROP TABLE IF EXISTS internal_mappings;
DROP TABLE IF EXISTS global_registry;
DROP TABLE IF EXISTS resource_usage;
DROP USER IF EXISTS admin_svc;
DROP USER IF EXISTS report_svc;

CREATE USER admin_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE,
    actor_id INTEGER,
    target_table VARCHAR(100),
    target_id INTEGER,
    details TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    description TEXT,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE activity_log (
    id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action VARCHAR(255),
    ip_address VARCHAR(45),
    user_agent TEXT
);

CREATE TABLE configuration_data (
    config_id SERIAL PRIMARY KEY,
    config_name VARCHAR(100),
    config_content TEXT,
    version_number INTEGER
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    parent_id INTEGER,
    depth INTEGER
);

CREATE TABLE archive_files (
    file_id SERIAL PRIMARY KEY,
    filename VARCHAR(500),
    file_path TEXT,
    file_size BIGINT,
    checksum VARCHAR(128)
);

CREATE TABLE external_references (
    ref_id SERIAL PRIMARY KEY,
    source_name VARCHAR(100),
    external_key VARCHAR(255),
    local_id INTEGER
);

CREATE TABLE session_states (
    session_id VARCHAR(128) PRIMARY KEY,
    user_id INTEGER,
    data_payload TEXT,
    expires_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE temporary_buffers (
    buffer_id SERIAL PRIMARY KEY,
    data_chunk TEXT,
    created_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE system_metrics (
    metric_id SERIAL PRIMARY KEY,
    metric_name VARCHAR(100),
    metric_value NUMERIC(20, 4),
    recorded_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE internal_mappings (
    map_id SERIAL PRIMARY KEY,
    source_type VARCHAR(50),
    source_val VARCHAR(255),
    target_type VARCHAR(50),
    target_val VARCHAR(255)
);

CREATE TABLE global_registry (
    key_name VARCHAR(255) PRIMARY KEY,
    key_value TEXT,
    is_protected BOOLEAN
);

CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    resource_type VARCHAR(50),
    amount INTEGER,
    timestamp TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_svc;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE system_settings ALTER COLUMN setting_key SET NOT NULL;
ALTER TABLE activity_log ALTER COLUMN action SET NOT NULL;
ALTER TABLE configuration_data ALTER COLUMN config_name SET NOT NULL;
ALTER TABLE category_metadata ALTER COLUMN name SET NOT NULL;
ALTER TABLE archive_files ALTER COLUMN filename SET NOT NULL;
ALTER TABLE external_references ALTER COLUMN source_name SET NOT NULL;
ALTER TABLE session_states ALTER COLUMN session_id SET NOT NULL;
ALTER TABLE temporary_buffers ALTER COLUMN data_chunk SET NOT NULL;
ALTER TABLE system_metrics ALTER COLUMN metric_name SET NOT NULL;
ALTER TABLE internal_mappings ALTER COLUMN source_type SET NOT NULL;
ALTER TABLE global_registry ALTER COLUMN key_name SET NOT NULL;
ALTER TABLE resource_usage ALTER COLUMN resource_type SET NOT NULL;