DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS app_configs;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reader;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code TEXT
);

CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    manager_name TEXT,
    budget_limit NUMERIC(15,2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_type TEXT,
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status_flag INTEGER
);

CREATE TABLE system_logs (
    log_id INTEGER PRIMARY KEY,
    log_level TEXT,
    message_text TEXT,
    event_time TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_trails (
    audit_id INTEGER PRIMARY KEY,
    table_name TEXT,
    operation_type TEXT,
    changed_by TEXT,
    change_timestamp TIMESTAMP WITH TIME ZONE
);

CREATE TABLE app_configs (
    config_key TEXT PRIMARY KEY,
    config_value TEXT,
    is_encrypted BOOLEAN,
    environment_name TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO organizations VALUES (1, 'TechCorp', CURRENT_TIMESTAMP, TRUE, 'US-EAST');
INSERT INTO organizations VALUES (2, 'BioGen', CURRENT_TIMESTAMP, TRUE, 'EU-WEST');
INSERT INTO organization_departments VALUES (101, 1, 'Engineering', 'Alice', 500000.00);
INSERT INTO organization_departments VALUES (102, 1, 'Operations', 'Bob', 250000.00);
INSERT INTO projects VALUES (1001, 1, 'Cloud Migration', '2023-01-01', '2024-01-01', 1);
INSERT INTO user_profiles VALUES (501, 'jsmith', 'jsmith@example.com', 'Senior Dev', CURRENT_TIMESTAMP);
INSERT INTO user_profiles VALUES (502, 'dwhite', 'dwhite@example.com', 'Manager', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (901, 1001, 501, 'Developer', '2023-01-05');
INSERT INTO project_members VALUES (902, 1001, 502, 'Lead', '2023-01-05');
INSERT INTO project_tasks VALUES (7001, 1001, 'Setup Database', 501, CURRENT_TIMESTAMP + INTERVAL '7 days', 0);
INSERT INTO project_tasks VALUES (7002, 1001, 'Configure Networking', 501, CURRENT_TIMESTAMP + INTERVAL '14 days', 0);
INSERT INTO system_logs VALUES (1, 'INFO', 'System Startup', CURRENT_TIMESTAMP);
INSERT INTO audit_trails VALUES (1, 'projects', 'INSERT', 'admin', CURRENT_TIMESTAMP);
INSERT INTO app_configs VALUES ('API_TIMEOUT', '3000', FALSE, 'PROD');
INSERT INTO app_configs VALUES ('RETRIES', '3', FALSE, 'PROD');

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_id INTEGER;
ALTER TABLE system_logs ADD COLUMN source_ip TEXT;
ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE app_configs ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE organization_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE organizations ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN account_status TEXT;
ALTER TABLE system_logs ADD COLUMN request_id TEXT;
ALTER TABLE audit_trails ADD COLUMN context_info TEXT;
ALTER TABLE app_configs ADD COLUMN owner_team TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE organization_departments ADD COLUMN office_code TEXT;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE organizations ADD COLUMN parent_org_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_trails ADD COLUMN session_id TEXT;
ALTER TABLE app_configs ADD COLUMN version_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE organization_departments ADD COLUMN contact_email TEXT;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE organizations ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN tags_array TEXT;
ALTER TABLE user_profiles ADD COLUMN recovery_email TEXT;
ALTER TABLE system_logs ADD COLUMN response_time INTEGER;
ALTER TABLE audit_trails ADD COLUMN transaction_id TEXT;
ALTER TABLE app_configs ADD COLUMN read_only BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN tags_list TEXT;
ALTER TABLE organization_departments ADD COLUMN building_name TEXT;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE organizations ADD COLUMN industry_type TEXT;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE system_logs ADD COLUMN error_code INTEGER;
ALTER TABLE audit_trails ADD COLUMN user_id INTEGER;
ALTER TABLE app_configs ADD COLUMN description_text TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE organization_departments ADD COLUMN city_name TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE organizations ADD COLUMN founding_year INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE user_profiles ADD COLUMN language_pref TEXT;
ALTER TABLE system_logs ADD COLUMN severity_score INTEGER;
ALTER TABLE audit_trails ADD COLUMN app_version TEXT;
ALTER TABLE app_configs ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE organization_departments ADD COLUMN phone_number TEXT;
ALTER TABLE project_members ADD COLUMN start_shift_time TIME;
ALTER TABLE organizations ADD COLUMN web_site TEXT;
ALTER TABLE projects ADD COLUMN git_branch TEXT;
ALTER TABLE user_profiles ADD COLUMN time_zone TEXT;
ALTER TABLE system_logs ADD COLUMN node_name TEXT;
ALTER TABLE audit_trails ADD COLUMN client_ip TEXT;
ALTER TABLE app_configs ADD COLUMN is_deprecated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10,2)