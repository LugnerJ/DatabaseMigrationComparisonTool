DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS maintenance_schedules;
DROP TABLE IF EXISTS external_integrations;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS security_policies;
DROP TABLE IF EXISTS notification_settings;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_order INTEGER
);
CREATE TABLE user_projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES system_users(user_id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    title VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    comment_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    name VARCHAR(255),
    deadline DATE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_id INTEGER REFERENCES user_projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    meta_key VARCHAR(100),
    meta_value TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    details TEXT,
    actor_id INTEGER REFERENCES system_users(user_id),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_configurations (
    config_key VARCHAR(255) PRIMARY KEY,
    config_value VARCHAR(255),
    is_editable BOOLEAN
);
CREATE TABLE maintenance_schedules (
    schedule_id SERIAL PRIMARY KEY,
    service_name VARCHAR(255),
    next_run TIMESTAMP,
    is_enabled BOOLEAN
);
CREATE TABLE external_integrations (
    integration_id SERIAL PRIMARY KEY,
    provider_name VARCHAR(100),
    api_endpoint VARCHAR(500),
    connection_timeout INTEGER
);
CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES system_users(user_id),
    secret_key VARCHAR(255),
    revoked BOOLEAN DEFAULT FALSE
);
CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_group VARCHAR(100),
    setting_name VARCHAR(100),
    value_string VARCHAR(255)
);
CREATE TABLE security_policies (
    policy_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    enforced BOOLEAN,
    max_retries INTEGER
);
CREATE TABLE notification_settings (
    setting_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    email_enabled BOOLEAN,
    sms_enabled BOOLEAN
);
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE user_projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN is_achieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_configurations ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE maintenance_schedules ADD COLUMN log_level VARCHAR(20);
ALTER TABLE external_integrations ADD COLUMN auth_token VARCHAR(500);
ALTER TABLE api_keys ADD COLUMN expires_at TIMESTAMP;
ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE security_policies ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE notification_settings ADD COLUMN push_enabled BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;