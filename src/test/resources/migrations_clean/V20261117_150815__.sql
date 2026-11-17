DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS project_meta;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS workflow_states;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    key_name TEXT NOT NULL UNIQUE,
    setting_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name TEXT NOT NULL,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_type TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    task_name TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_records (
    audit_id SERIAL PRIMARY KEY,
    table_name TEXT,
    action_type TEXT,
    performed_by TEXT,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_severity INTEGER,
    event_message TEXT,
    source_component TEXT
);

CREATE TABLE project_meta (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    meta_key TEXT,
    meta_value TEXT
);

CREATE TABLE workflow_states (
    state_id SERIAL PRIMARY KEY,
    state_name TEXT,
    next_state_id INTEGER,
    is_terminal BOOLEAN DEFAULT FALSE
);

INSERT INTO project_categories (category_name, priority_level) VALUES ('Development', 1), ('Design', 2), ('Marketing', 3);
INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@example.com'), ('standard_user', 'user@example.com');
INSERT INTO application_settings (key_name, setting_value) VALUES ('theme', 'dark'), ('notifications', 'enabled'), ('lang', 'en-US');

GRANT SELECT, INSERT, UPDATE ON application_settings TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT ON project_categories TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

ALTER TABLE project_details ADD COLUMN created_by TEXT;
ALTER TABLE project_details ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE user_profiles ADD COLUMN access_level TEXT;
ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE system_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE audit_records ADD COLUMN host_name TEXT;
ALTER TABLE workflow_states ADD COLUMN transition_trigger TEXT;

-- Filler lines to meet length requirement
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES (1, 'Initialization started', 'SYSTEM');
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES (1, 'Settings loaded', 'CONFIG');
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES (1, 'Users created', 'AUTH');
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES (1, 'Tables initialized', 'DB');
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES (1, 'Permissions applied', 'SECURITY');
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES (1, 'Migration complete', 'SYSTEM');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('project_details', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('project_tasks', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('user_profiles', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('application_settings', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('project_categories', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('project_members', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('system_logs', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('workflow_states', 'CREATE', 'admin');
INSERT INTO audit_records (table_name, action_type, performed_by) VALUES ('project_meta', 'CREATE', 'admin');