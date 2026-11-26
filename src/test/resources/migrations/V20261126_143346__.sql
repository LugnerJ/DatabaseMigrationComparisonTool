DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS organization_structure;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS service_account_viewer;

CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    key_name TEXT NOT NULL,
    key_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    version_number INTEGER DEFAULT 1
);

CREATE TABLE organization_structure (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    parent_org_id INTEGER,
    level_depth INTEGER,
    manager_id INTEGER,
    region_code TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name TEXT NOT NULL,
    asset_type TEXT,
    purchase_date DATE,
    value_amount NUMERIC(15, 2),
    assigned_org_id INTEGER REFERENCES organization_structure(org_id),
    status_code TEXT
);

CREATE TABLE users_metadata (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_estimate NUMERIC(18, 2),
    created_by INTEGER REFERENCES users_metadata(user_id),
    priority_level INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_metadata(user_id),
    role_assigned TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_metadata(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(6, 2),
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_message TEXT,
    severity_level INTEGER,
    originating_node TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name TEXT,
    record_id INTEGER,
    action_performed TEXT,
    actor_id INTEGER REFERENCES users_metadata(user_id),
    change_details TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name TEXT,
    can_read BOOLEAN,
    can_write BOOLEAN,
    can_execute BOOLEAN,
    can_delete BOOLEAN,
    resource_path TEXT
);

CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_viewer;

INSERT INTO application_settings (key_name, key_value) VALUES ('env', 'production');
INSERT INTO application_settings (key_name, key_value) VALUES ('timeout', '300');
INSERT INTO application_settings (key_name, key_value) VALUES ('max_retries', '5');
INSERT INTO application_settings (key_name, key_value) VALUES ('debug_mode', 'false');
INSERT INTO application_settings (key_name, key_value) VALUES ('auth_provider', 'ldap');

INSERT INTO organization_structure (org_name, level_depth) VALUES ('HQ', 1);
INSERT INTO organization_structure (org_name, parent_org_id, level_depth) VALUES ('Operations', 1, 2);
INSERT INTO organization_structure (org_name, parent_org_id, level_depth) VALUES ('Engineering', 1, 2);
INSERT INTO organization_structure (org_name, parent_org_id, level_depth) VALUES ('Marketing', 1, 2);

INSERT INTO role_permissions (role_name, can_read, can_write, can_execute, can_delete, resource_path) VALUES ('admin', TRUE, TRUE, TRUE, TRUE, '/api/v1/*');
INSERT INTO role_permissions (role_name, can_read, can_write, can_execute, can_delete, resource_path) VALUES ('editor', TRUE, TRUE, FALSE, FALSE, '/api/v1/content');
INSERT INTO role_permissions (role_name, can_read, can_write, can_execute, can_delete, resource_path) VALUES ('guest', TRUE, FALSE, FALSE, FALSE, '/api/v1/public');

ALTER TABLE projects ADD COLUMN project_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE users_metadata ADD COLUMN internal_code TEXT;
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE department_assets ADD COLUMN depreciation_rate NUMERIC(5, 4);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_structure ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_trails ADD COLUMN ip_address TEXT;
ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE role_permissions ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 0;