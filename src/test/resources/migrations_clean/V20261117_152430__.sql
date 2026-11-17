DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS user_preferences;
DROP TABLE IF EXISTS session_tokens;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name TEXT NOT NULL,
    industry_sector TEXT,
    headquarters_country TEXT,
    founded_year INTEGER,
    tax_id_number TEXT
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email_address TEXT NOT NULL,
    first_name TEXT,
    last_name TEXT,
    org_id INTEGER REFERENCES organizations(org_id),
    account_status TEXT,
    created_at TIMESTAMP,
    last_login_date TIMESTAMP
);

CREATE TABLE project_metadata (
    project_id INTEGER PRIMARY KEY,
    project_title TEXT NOT NULL,
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    internal_code_reference TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    deadline TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name TEXT,
    assignment_date DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_severity TEXT,
    log_message TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_component TEXT
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    actor_id INTEGER REFERENCES user_profiles(user_id),
    action_type TEXT,
    target_table TEXT,
    target_id INTEGER,
    changed_data TEXT
);

CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    resource_name TEXT,
    permission_mask INTEGER,
    group_identifier TEXT
);

CREATE TABLE user_preferences (
    pref_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    theme_setting TEXT,
    language_code TEXT,
    notification_enabled BOOLEAN
);

CREATE TABLE session_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    token_hash TEXT,
    expiration_date TIMESTAMP
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO app_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON system_logs TO app_manager;
GRANT SELECT, INSERT, UPDATE ON audit_trails TO app_manager;
GRANT SELECT, INSERT, UPDATE ON access_control_lists TO app_manager;
GRANT SELECT, INSERT, UPDATE ON user_preferences TO app_manager;
GRANT SELECT, INSERT, UPDATE ON session_tokens TO app_manager;

GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON project_metadata TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_trails TO data_analyst;

ALTER TABLE user_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number TEXT;
ALTER TABLE user_profiles ADD COLUMN department_name TEXT;
ALTER TABLE user_profiles ADD COLUMN region_code TEXT;
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER;

ALTER TABLE project_metadata ADD COLUMN manager_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE project_metadata ADD COLUMN client_contact_name TEXT;
ALTER TABLE project_metadata ADD COLUMN client_contact_email TEXT;
ALTER TABLE project_metadata ADD COLUMN objective_description TEXT;
ALTER TABLE project_metadata ADD COLUMN phase_identifier TEXT;

ALTER TABLE project_tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_status TEXT;

ALTER TABLE organizations ADD COLUMN street_address TEXT;
ALTER TABLE organizations ADD COLUMN city_name TEXT;
ALTER TABLE organizations ADD COLUMN postal_code_string TEXT;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organizations ADD COLUMN contact_email_address TEXT;

INSERT INTO organizations (org_id, org_name, industry_sector, headquarters_country, founded_year, tax_id_number) VALUES (1, 'Global Tech Solutions', 'Software Development', 'USA', 2010, 'TX-99887766');
INSERT INTO user_profiles (user_id, username, email_address, org_id) VALUES (101, 'admin_user', 'admin@techsolutions.example', 1);
INSERT INTO project_metadata (project_id, project_title, budget_allocated, priority_level) VALUES (5001, 'Cloud Migration Alpha', 150000.00, 1);
INSERT INTO system_logs (log_severity, log_message, source_component) VALUES ('INFO', 'System initialized successfully', 'CoreModule');
INSERT INTO access_control_lists (resource_name, permission_mask, group_identifier) VALUES ('PROD_DB', 7, 'DBA_GROUP');