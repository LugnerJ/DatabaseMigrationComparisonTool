DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP,
    bio TEXT,
    metadata_info TEXT,
    phone_number VARCHAR(20),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(id),
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(id),
    deadline TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_details TEXT,
    is_critical BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    remarks TEXT
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('jdoe', 'john@example.com', 1, 'Senior Developer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('asmith', 'alice@example.com', 2, 'Marketing Lead');

INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Alpha Phase', 50000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Beta Release', 75000.00, '2023-06-01', 2);

INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (1, 'Database Design', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (1, 'API Implementation', 1, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, title, assigned_to, deadline) VALUES (2, 'Ad Campaign', 2, '2023-07-01 17:00:00');

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'NORMAL';

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, table_name, performed_by) VALUES ('INIT', 'ALL', 'admin');
INSERT INTO audit_log (action_type, table_name, performed_by) VALUES ('INSERT', 'departments', 'admin');
INSERT INTO audit_log (action_type, table_name, performed_by) VALUES ('INSERT', 'user_profiles', 'admin');
INSERT INTO audit_log (action_type, table_name, performed_by) VALUES ('INSERT', 'projects', 'admin');

CREATE TABLE system_config (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_config VALUES ('max_connections', '100');
INSERT INTO system_config VALUES ('timeout_ms', '5000');
INSERT INTO system_config VALUES ('maintenance_mode', 'false');

CREATE TABLE feature_toggles (
    feature_name VARCHAR(100) PRIMARY KEY,
    is_enabled BOOLEAN
);

INSERT INTO feature_toggles VALUES ('beta_mode', false);
INSERT INTO feature_toggles VALUES ('new_ui', true);

CREATE TABLE notification_queue (
    id SERIAL PRIMARY KEY,
    recipient_email VARCHAR(255),
    message_content TEXT,
    status VARCHAR(20) DEFAULT 'PENDING'
);

ALTER TABLE notification_queue ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE notification_queue ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO notification_queue (recipient_email, message_content) VALUES ('admin@example.com', 'System Migration Completed');

CREATE TABLE session_data (
    session_id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER,
    data_payload TEXT,
    expiry_time TIMESTAMP
);

INSERT INTO session_data VALUES ('sess_001', 1, 'active', '2024-12-31 23:59:59');
INSERT INTO session_data VALUES ('sess_002', 2, 'active', '2024-12-31 23:59:59');

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP;

CREATE TABLE tags (
    id SERIAL PRIMARY KEY,
    label VARCHAR(50) UNIQUE
);

INSERT INTO tags (label) VALUES ('urgent'), ('backlog'), ('feature'), ('bug');