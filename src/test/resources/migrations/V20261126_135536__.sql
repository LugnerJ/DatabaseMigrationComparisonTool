DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS application_configurations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE application_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) NOT NULL,
    config_value VARCHAR(255),
    environment VARCHAR(50),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    severity_level VARCHAR(20),
    event_description TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50),
    client_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    meta_id INTEGER NOT NULL,
    role_type VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (meta_id) REFERENCES project_metadata(meta_id)
);
CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    meta_id INTEGER NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    phase_name VARCHAR(100),
    FOREIGN KEY (meta_id) REFERENCES project_metadata(meta_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    detail_id INTEGER NOT NULL,
    task_name VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER,
    FOREIGN KEY (detail_id) REFERENCES project_details(detail_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    hours_allocated INTEGER,
    completion_status VARCHAR(50),
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT ON system_audit_logs TO service_app_user;
GRANT SELECT ON application_configurations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@internal.corp');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@internal.corp');
INSERT INTO application_configurations (config_key, config_value, environment) VALUES ('max_connections', '100', 'production');
INSERT INTO application_configurations (config_key, config_value, environment) VALUES ('timeout_ms', '5000', 'production');
INSERT INTO application_configurations (config_key, config_value, environment) VALUES ('debug_mode', 'false', 'production');
INSERT INTO application_configurations (config_key, config_value, environment) VALUES ('encryption_key', 'super_secret', 'production');
INSERT INTO project_metadata (project_code, client_name, budget_limit) VALUES ('PRJ-001', 'Acme Corp', 50000.00);
INSERT INTO project_metadata (project_code, client_name, budget_limit) VALUES ('PRJ-002', 'Globex', 75000.50);
INSERT INTO project_details (meta_id, project_description, phase_name) VALUES (1, 'Cloud Migration Phase 1', 'Initiation');
INSERT INTO project_details (meta_id, project_description, phase_name) VALUES (2, 'Database Optimization', 'Planning');
INSERT INTO project_tasks (detail_id, task_name, priority_level, assigned_to) VALUES (1, 'Refactor DB schema', 1, 2);
INSERT INTO project_tasks (detail_id, task_name, priority_level, assigned_to) VALUES (2, 'Index Tuning', 2, 2);
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('DB_INIT', 'INFO', 'Initial system structure created successfully');
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('USER_CREATE', 'INFO', 'Service account created');
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('PERM_GRANT', 'INFO', 'Permissions applied to service account');
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('CONFIG_LOAD', 'INFO', 'Environment configurations loaded');
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('TABLE_SYNC', 'INFO', 'Metadata tables verified');
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('TASK_ASSIGN', 'INFO', 'Developer assigned to task 1');
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('TASK_ASSIGN', 'INFO', 'Developer assigned to task 2');
INSERT INTO system_audit_logs (event_type, severity_level, event_description) VALUES ('DB_READY', 'INFO', 'System migration complete');