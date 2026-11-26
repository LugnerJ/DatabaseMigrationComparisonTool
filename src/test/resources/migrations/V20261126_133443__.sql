DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS application_roles;
DROP TABLE IF EXISTS login_attempts;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_generator;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    preferences TEXT,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned',
    version_number INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_profiles(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100)
);

CREATE TABLE configuration_settings (
    key VARCHAR(100) PRIMARY KEY,
    value_string VARCHAR(255),
    value_int INTEGER,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    old_value TEXT,
    new_value TEXT,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    status_change VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    tags TEXT,
    sort_order INTEGER DEFAULT 0
);

CREATE TABLE application_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) UNIQUE,
    access_level INTEGER
);

CREATE TABLE login_attempts (
    attempt_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    attempt_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    status VARCHAR(20)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG-01'), ('Marketing', 'MKT-02'), ('Human Resources', 'HR-03');
INSERT INTO application_roles (role_name, access_level) VALUES ('Admin', 10), ('Manager', 5), ('Staff', 1);
INSERT INTO configuration_settings (key, value_string, value_int) VALUES ('maintenance_mode', 'false', 0), ('max_retries', '3', 3), ('theme', 'dark', 1);
INSERT INTO projects (title, department_id) VALUES ('Initial Project', 1);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Setup Database');

ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS mobile_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location_city VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE category_metadata ADD COLUMN IF NOT EXISTS icon_path TEXT;
ALTER TABLE login_attempts ADD COLUMN IF NOT EXISTS browser_info TEXT;

UPDATE configuration_settings SET value_string = 'true' WHERE key = 'maintenance_mode';
UPDATE projects SET budget = 1000.00 WHERE status = 'planned';
UPDATE project_tasks SET priority = 5 WHERE is_completed = FALSE;
UPDATE departments SET name = 'Software Development' WHERE code = 'ENG-01';
UPDATE application_roles SET access_level = 11 WHERE role_name = 'Admin';
UPDATE category_metadata SET sort_order = 1 WHERE category_name = 'General';
UPDATE system_logs SET log_level = 'INFO' WHERE log_level IS NULL;
UPDATE projects SET version_number = version_number + 1;

INSERT INTO system_logs (log_level, message, source_module) VALUES ('INFO', 'Migration complete', 'System');
INSERT INTO audit_trail (table_name, operation_type, performed_by) VALUES ('projects', 'UPDATE', 'SystemAdmin');
INSERT INTO task_history (task_id, status_change) VALUES (1, 'Initial Setup');
INSERT INTO category_metadata (category_name, tags) VALUES ('Internal', 'private,system');