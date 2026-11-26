DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_projects (
    link_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    user_identifier VARCHAR(255),
    event_description TEXT,
    ip_address VARCHAR(45),
    request_id VARCHAR(100)
);

ALTER TABLE user_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN preferences TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN bio TEXT;

ALTER TABLE project_metadata ADD COLUMN manager_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN category VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN tags TEXT[];
ALTER TABLE project_metadata ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN is_public BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;

GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user_alpha;
GRANT SELECT, INSERT ON project_metadata TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_alpha;
GRANT SELECT ON system_logs TO service_user_alpha;

GRANT SELECT ON user_profiles TO service_user_beta;
GRANT SELECT ON project_metadata TO service_user_beta;
GRANT SELECT ON user_projects TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;
GRANT INSERT ON system_logs TO service_user_beta;

INSERT INTO user_profiles (username, email, first_name, last_name, region) VALUES ('admin_user', 'admin@internal.local', 'System', 'Admin', 'Global');
INSERT INTO project_metadata (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'In Progress');
INSERT INTO project_tasks (task_name, is_completed) VALUES ('Initialize Database', FALSE);
INSERT INTO system_logs (event_type, event_description) VALUES ('INIT', 'System tables initialized successfully');
INSERT INTO user_profiles (username, email, first_name, last_name, region) VALUES ('dev_user', 'dev@internal.local', 'John', 'Developer', 'EMEA');
INSERT INTO project_metadata (project_name, budget, status) VALUES ('Legacy Cleanup', 12000.00, 'Pending');
INSERT INTO project_tasks (task_name, is_completed) VALUES ('Audit Schema', TRUE);
INSERT INTO system_logs (event_type, event_description) VALUES ('AUDIT', 'Schema audit completed');
INSERT INTO user_profiles (username, email, first_name, last_name, region) VALUES ('manager_user', 'manager@internal.local', 'Sarah', 'Manager', 'APAC');
INSERT INTO project_metadata (project_name, budget, status) VALUES ('Data Migration', 85000.00, 'Active');
INSERT INTO project_tasks (task_name, is_completed) VALUES ('Verify Constraints', FALSE);
INSERT INTO system_logs (event_type, event_description) VALUES ('SYNC', 'Constraint validation triggered');
INSERT INTO user_profiles (username, email, first_name, last_name, region) VALUES ('support_user', 'support@internal.local', 'Bob', 'Support', 'AMER');
INSERT INTO project_metadata (project_name, budget, status) VALUES ('Security Patch', 5000.00, 'Critical');
INSERT INTO project_tasks (task_name, is_completed) VALUES ('Update Permissions', TRUE);
INSERT INTO system_logs (event_type, event_description) VALUES ('AUTH', 'Permissions updated');
INSERT INTO user_profiles (username, email, first_name, last_name, region) VALUES ('guest_user', 'guest@external.local', 'Visitor', 'User', 'N/A');
INSERT INTO project_metadata (project_name, budget, status) VALUES ('Public Docs', 0.00, 'Archive');
INSERT INTO project_tasks (task_name, is_completed) VALUES ('Draft README', TRUE);
INSERT INTO system_logs (event_type, event_description) VALUES ('DOCS', 'Documentation updated');