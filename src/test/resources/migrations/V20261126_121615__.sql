DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50),
    region_code VARCHAR(10)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    member_name VARCHAR(255),
    role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    avatar_url VARCHAR(500)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    actor_id INTEGER,
    target_table VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_alpha;
GRANT SELECT ON user_profiles TO service_user_alpha;
GRANT SELECT, INSERT ON audit_logs TO service_user_alpha;

GRANT SELECT ON organizations TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user_beta;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_beta;

ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN fallback_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_office VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN description TEXT;

INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('MAX_CONN', '100', 'PRODUCTION', 'Max connection limit');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('TIMEOUT', '300', 'PRODUCTION', 'Global request timeout');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('LOG_LEVEL', 'INFO', 'GLOBAL', 'System wide log level');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('MAINTENANCE', 'FALSE', 'GLOBAL', 'Maintenance mode flag');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('API_VERSION', '2.1', 'GLOBAL', 'Version of current API');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('RETRY_LIMIT', '3', 'PRODUCTION', 'Task retry limit');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('ENCRYPTION_KEY', 'AES256-GCM', 'SECURE', 'Encryption algorithm');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('CACHE_TTL', '3600', 'PRODUCTION', 'Cache time to live');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('CLUSTER_NAME', 'DB_PROD_01', 'INFRA', 'Cluster identifier');
INSERT INTO system_settings (setting_key, setting_value, environment_scope, description) VALUES ('DATA_RETENTION', '365', 'COMPLIANCE', 'Days to keep data');

CREATE INDEX idx_projects_org_id ON projects(org_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_audit_logs_event_type ON audit_logs(event_type);
CREATE INDEX idx_user_profiles_username ON user_profiles(username);
CREATE INDEX idx_org_tax_id ON organizations(tax_id);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_audit_logs_performed_at ON audit_logs(performed_at);
CREATE INDEX idx_settings_key ON system_settings(setting_key);
CREATE INDEX idx_user_email ON user_profiles(email);