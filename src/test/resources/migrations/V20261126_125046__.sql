DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    failed_login_count INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE,
    preferences_settings TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    status_label VARCHAR(50),
    owner_id INTEGER REFERENCES application_users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id INTEGER REFERENCES application_users(user_id),
    login_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address_string VARCHAR(45),
    user_agent_string TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    action_type VARCHAR(50),
    timestamp_recorded TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER,
    details_summary TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE application_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE application_users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN social_link_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN session_token VARCHAR(256);
ALTER TABLE user_sessions ADD COLUMN expiry_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_sessions ADD COLUMN is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN device_fingerprint VARCHAR(256);
ALTER TABLE user_sessions ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN environment_info VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN platform_source VARCHAR(50);
INSERT INTO application_users (username, email_address) VALUES ('admin_system', 'admin@internal.local');
INSERT INTO projects (project_name, owner_id) VALUES ('Core Migration Task', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('database', 'init', 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO application_users (username, email_address) VALUES ('user_one', 'user1@example.com');
INSERT INTO application_users (username, email_address) VALUES ('user_two', 'user2@example.com');
INSERT INTO application_users (username, email_address) VALUES ('user_three', 'user3@example.com');
INSERT INTO application_users (username, email_address) VALUES ('user_four', 'user4@example.com');
INSERT INTO application_users (username, email_address) VALUES ('user_five', 'user5@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Legacy Cleanup', 2);
INSERT INTO projects (project_name, owner_id) VALUES ('Frontend Redesign', 3);
INSERT INTO projects (project_name, owner_id) VALUES ('Backend Scaling', 4);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 4, 'Engineer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 5, 'QA');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'QA');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 5, 'QA');
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('project_members', 'add', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('project_members', 'add', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('project_members', 'add', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('project_members', 'add', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('project_members', 'add', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('project_members', 'add', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1);
INSERT INTO audit_logs (entity_name, action_type, actor_id) VALUES ('audit_logs', 'cleanup', 1)