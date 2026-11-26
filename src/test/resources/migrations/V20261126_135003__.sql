DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS configuration_settings;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    industry VARCHAR(100)
);

CREATE TABLE categories (
    cat_id SERIAL PRIMARY KEY,
    cat_name VARCHAR(100) NOT NULL,
    priority_level INTEGER DEFAULT 0,
    parent_cat_id INTEGER
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_metadata (
    meta_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    theme_preference VARCHAR(50),
    notification_enabled BOOLEAN DEFAULT TRUE,
    preferred_language VARCHAR(10),
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    owner_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE system_logs (
    log_id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_data TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER
);

CREATE TABLE audit_trails (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    actor_id INTEGER,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    updated_by INTEGER,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_metadata TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT ON system_logs TO app_admin;
GRANT SELECT ON audit_trails TO app_admin;
GRANT SELECT, INSERT, UPDATE ON configuration_settings TO app_admin;

GRANT SELECT ON organizations TO app_user;
GRANT SELECT ON categories TO app_user;
GRANT SELECT ON user_profiles TO app_user;
GRANT SELECT, UPDATE ON users_metadata TO app_user;
GRANT SELECT, INSERT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT, UPDATE ON project_tasks TO app_user;

INSERT INTO organizations (org_name, region, industry) VALUES ('Global Tech', 'North America', 'Software');
INSERT INTO categories (cat_name, priority_level) VALUES ('Development', 1);
INSERT INTO categories (cat_name, priority_level) VALUES ('Design', 2);
INSERT INTO categories (cat_name, priority_level) VALUES ('Management', 3);
INSERT INTO configuration_settings (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('timeout_ms', '5000');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('env', 'production');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('version', '1.0.0');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('maintenance_mode', 'false');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('retry_count', '3');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('debug', 'false');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('default_timezone', 'UTC');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('logging_level', 'INFO');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('cache_enabled', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('db_pool_size', '20');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('encryption', 'AES256');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('session_timeout', '3600');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('api_key', 'hidden');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('max_upload_size', '10MB');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('cdn_url', 'https://cdn.example.com');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('mail_server', 'smtp.example.com');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('app_name', 'EnterpriseCore');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('force_ssl', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('password_min_length', '12');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('allow_registration', 'false');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('rate_limit', '1000');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('proxy_enabled', 'false');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('metrics_enabled', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('webhook_url', 'https://hooks.example.com');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('audit_enabled', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('token_expiry', '86400');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('backup_path', '/var/backups/pg');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('cluster_id', 'prod-01');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('replication_mode', 'async');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('read_replica_count', '2');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('failover_policy', 'auto');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('schema_version', '16.0');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('shard_count', '4');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('isolation_level', 'read committed');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('deadlock_timeout', '1000');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('log_min_duration', '250');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('max_wal_size', '1GB');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('autovacuum', 'on');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('track_counts', 'on');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('client_encoding', 'UTF8');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('lc_collate', 'en_US.UTF-8');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('lc_ctype', 'en_US.UTF-8');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('timezone', 'UTC');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('integer_datetimes', 'on');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('row_security', 'on')