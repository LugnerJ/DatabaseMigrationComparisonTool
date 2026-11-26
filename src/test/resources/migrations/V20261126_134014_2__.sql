DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS access_control_list;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS organization_hierarchy;
DROP TABLE IF EXISTS department_details;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_details (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dept_code VARCHAR(10) UNIQUE,
    head_of_dept TEXT,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE organization_hierarchy (
    node_id SERIAL PRIMARY KEY,
    parent_node_id INTEGER REFERENCES organization_hierarchy(node_id),
    name VARCHAR(255) NOT NULL,
    rank_level INTEGER,
    status_flag CHAR(1)
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES department_details(dept_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    priority_level INTEGER,
    estimated_cost NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    task_status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    notes TEXT,
    complexity_score INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);

CREATE TABLE access_control_list (
    acl_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    permission_type VARCHAR(20),
    user_id INTEGER REFERENCES users_profiles(user_id),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_affected VARCHAR(100),
    operation_performed VARCHAR(20),
    old_data TEXT,
    new_data TEXT,
    changed_by INTEGER REFERENCES users_profiles(user_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    description TEXT,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_only;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN internal_phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE department_details ADD COLUMN region_code VARCHAR(5);
ALTER TABLE audit_trails ADD COLUMN transaction_id UUID DEFAULT gen_random_uuid();
ALTER TABLE configuration_settings ADD COLUMN environment VARCHAR(20) DEFAULT 'production';
ALTER TABLE organization_hierarchy ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE access_control_list ADD COLUMN is_recursive BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO department_details (dept_name, dept_code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO department_details (dept_name, dept_code, budget_limit) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO configuration_settings (config_key, config_value) VALUES ('maintenance_mode', 'false');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('session_timeout', '3600');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('api_version', 'v1.0');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('logging_level', 'info');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('retention_days', '30');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('smtp_host', 'localhost');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('encryption_enabled', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('cache_enabled', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('default_timezone', 'UTC');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('app_name', 'MigrationSystem');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('admin_email', 'admin@local');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('max_upload_size', '10MB');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('db_pool_size', '20');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('worker_threads', '4');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('theme', 'dark');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('language', 'en');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('date_format', 'YYYY-MM-DD');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('report_path', '/reports');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('backup_enabled', 'true');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('timeout_ms', '5000');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('retry_attempts', '3');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('proxy_enabled', 'false');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('debug_mode', 'false');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('version_major', '1');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('version_minor', '0');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('version_patch', '0');
INSERT INTO configuration_settings (config_key, config_value) VALUES ('release_date', '2023-10-01');