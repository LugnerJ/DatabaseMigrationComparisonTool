DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS logs_archive;
DROP TABLE IF EXISTS category_metadata;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    preferences JSON
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER,
    details TEXT
);
CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE logs_archive (
    archive_id SERIAL PRIMARY KEY,
    original_id INTEGER,
    log_data TEXT,
    archived_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE category_metadata (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    metadata_value TEXT,
    version_tag VARCHAR(20)
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO users (username, password_hash, department_id, email) VALUES ('admin_user', 'hash1', 1, 'admin@corp.com');
INSERT INTO users (username, password_hash, department_id, email) VALUES ('dev_user', 'hash2', 1, 'dev@corp.com');
INSERT INTO projects (title, description, start_date, end_date, budget) VALUES ('Migration Project', 'Database migration', '2023-01-01', '2023-12-31', 50000.00);
INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('theme', 'dark');
INSERT INTO category_metadata (category_name, metadata_value, version_tag) VALUES ('security', 'level_1', 'v1.0');
INSERT INTO audit_logs (event_name, user_id, details) VALUES ('LOGIN', 1, 'Admin logged in');
INSERT INTO audit_logs (event_name, user_id, details) VALUES ('CREATE_TABLE', 1, 'Created user table');
INSERT INTO project_tasks (project_id, title, assigned_to, status, priority) VALUES (1, 'Setup DB', 2, 'OPEN', 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
INSERT INTO category_metadata (category_name, metadata_value, version_tag) VALUES ('performance', 'enabled', 'v1.1');
INSERT INTO audit_logs (event_name, user_id, details) VALUES ('SCHEMA_UPDATE', 1, 'Added column to users');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO logs_archive (original_id, log_data) VALUES (1, 'Initial migration log');
INSERT INTO projects (title, description, start_date, end_date, budget) VALUES ('Cloud Infra', 'Cloud setup', '2024-01-01', '2024-06-01', 100000.00);
INSERT INTO users (username, password_hash, department_id, email) VALUES ('finance_lead', 'hash3', 3, 'finance@corp.com');
INSERT INTO users (username, password_hash, department_id, email) VALUES ('hr_lead', 'hash4', 2, 'hr@corp.com');
INSERT INTO users (username, password_hash, department_id, email) VALUES ('mkt_lead', 'hash5', 4, 'mkt@corp.com');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO departments (name, code) VALUES ('Research', 'RES');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('retention_days', '30');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('default_language', 'en');
INSERT INTO audit_logs (event_name, user_id, details) VALUES ('INSERT', 1, 'Added new departments');
INSERT INTO project_tasks (project_id, title, assigned_to, status, priority) VALUES (1, 'Refactor code', 2, 'IN_PROGRESS', 2);
INSERT INTO category_metadata (category_name, metadata_value, version_tag) VALUES ('logging', 'verbose', 'v2.0');
ALTER TABLE audit_logs ADD COLUMN severity INTEGER;
ALTER TABLE system_settings ADD COLUMN created_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(50);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO logs_archive (original_id, log_data) VALUES (2, 'Task update log');
INSERT INTO audit_logs (event_name, user_id, details) VALUES ('UPDATE', 1, 'Schema finalization');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('api_key', 'xyz123');
INSERT INTO project_tasks (project_id, title, assigned_to, status, priority) VALUES (1, 'Testing', 2, 'WAITING', 3)