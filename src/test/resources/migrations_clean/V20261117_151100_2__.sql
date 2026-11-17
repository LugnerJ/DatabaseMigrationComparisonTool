DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS notification_settings;
DROP TABLE IF EXISTS feature_flags;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS report_viewer_user;

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_units (
    id SERIAL PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    parent_unit_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    unit_id INT REFERENCES organization_units(id),
    status_code VARCHAR(50),
    version_id INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    owner_email VARCHAR(255)
);

CREATE TABLE project_teams (
    id SERIAL PRIMARY KEY,
    team_name VARCHAR(255) NOT NULL,
    project_id INT REFERENCES projects(id),
    manager_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    email VARCHAR(255),
    team_id INT REFERENCES project_teams(id),
    last_login TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    task_title VARCHAR(500),
    project_id INT REFERENCES projects(id),
    assigned_user_id INT REFERENCES user_profiles(id),
    priority INT,
    estimated_hours INT,
    completion_percentage INT DEFAULT 0,
    due_date TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    actor_id INT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    severity_level INT
);

CREATE TABLE category_metadata (
    id SERIAL PRIMARY KEY,
    category_key VARCHAR(100),
    category_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_logs (
    id SERIAL PRIMARY KEY,
    resource_id INT,
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    request_type VARCHAR(10)
);

CREATE TABLE notification_settings (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES user_profiles(id),
    email_enabled BOOLEAN DEFAULT TRUE,
    sms_enabled BOOLEAN DEFAULT FALSE,
    alert_threshold INT
);

CREATE TABLE feature_flags (
    id SERIAL PRIMARY KEY,
    feature_name VARCHAR(100),
    is_enabled BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer_user;

INSERT INTO organization_units (unit_name, region_code) VALUES ('Global Tech', 'US-E');
INSERT INTO organization_units (unit_name, region_code) VALUES ('European Ops', 'EU-W');

INSERT INTO projects (name, budget, status_code) VALUES ('Migration Project', 50000.00, 'in_progress');
INSERT INTO projects (name, budget, status_code) VALUES ('Security Audit', 12000.50, 'planned');

INSERT INTO project_teams (team_name, project_id, manager_name) VALUES ('Core Engineering', 1, 'John Doe');
INSERT INTO project_teams (team_name, project_id, manager_name) VALUES ('Infra Team', 2, 'Jane Smith');

INSERT INTO user_profiles (username, full_name, team_id) VALUES ('jdoe', 'John Doe', 1);
INSERT INTO user_profiles (username, full_name, team_id) VALUES ('asmith', 'Alice Smith', 2);

INSERT INTO project_tasks (task_title, project_id, assigned_user_id, priority) VALUES ('Init Migration', 1, 1, 1);
INSERT INTO project_tasks (task_title, project_id, assigned_user_id, priority) VALUES ('Cloud Setup', 1, 1, 2);

INSERT INTO system_audit_logs (event_name, severity_level) VALUES ('DB_INIT', 1);
INSERT INTO category_metadata (category_key, category_value) VALUES ('ENV', 'PROD');
INSERT INTO feature_flags (feature_name, is_enabled) VALUES ('NEW_UI', TRUE);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INT;
ALTER TABLE project_teams ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE notification_settings ADD COLUMN IF NOT EXISTS push_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE category_metadata ADD COLUMN IF NOT EXISTS created_by VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS contact_person VARCHAR(255);