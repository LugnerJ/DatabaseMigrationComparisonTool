DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS server_nodes;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS session_tokens;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reporter;
DROP ROLE IF EXISTS app_guest;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporter WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_guest WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status_code INTEGER DEFAULT 1,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_tier TEXT DEFAULT 'free',
    bio TEXT,
    phone_number TEXT,
    region_code TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    priority_level INTEGER DEFAULT 0,
    project_type TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES user_profiles(user_id),
    role_name TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1,
    status_flag TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    completion_status BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category TEXT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity_level TEXT,
    message_content TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_component TEXT,
    node_id TEXT,
    error_code INTEGER
);
CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE,
    parent_id INTEGER,
    is_visible BOOLEAN DEFAULT TRUE,
    display_order INTEGER,
    icon_name TEXT
);
CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_performed TEXT,
    target_table TEXT,
    target_id INTEGER,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address TEXT
);
CREATE TABLE server_nodes (
    node_id SERIAL PRIMARY KEY,
    hostname TEXT UNIQUE,
    ip_address_text TEXT,
    cpu_cores INTEGER,
    ram_gb INTEGER,
    is_online BOOLEAN DEFAULT TRUE,
    datacenter_location TEXT,
    maintenance_mode BOOLEAN DEFAULT FALSE
);
CREATE TABLE resource_allocation (
    allocation_id SERIAL PRIMARY KEY,
    node_id INTEGER REFERENCES server_nodes(node_id),
    project_id INTEGER REFERENCES projects(project_id),
    cpu_reserved INTEGER,
    ram_reserved INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    key_secret TEXT NOT NULL,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_revoked BOOLEAN DEFAULT FALSE,
    scopes_allowed TEXT
);
CREATE TABLE session_tokens (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    token_string TEXT NOT NULL,
    expires_at TIMESTAMP,
    client_browser TEXT,
    last_accessed TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT ON user_profiles TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT ON projects TO app_guest;
GRANT SELECT ON project_tasks TO app_guest;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_ip_address TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS user_triggered INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS stack_trace TEXT;
ALTER TABLE server_nodes ADD COLUMN IF NOT EXISTS os_version TEXT;
ALTER TABLE server_nodes ADD COLUMN IF NOT EXISTS last_reboot TIMESTAMP;