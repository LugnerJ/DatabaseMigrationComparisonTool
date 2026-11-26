DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS security_credentials;
DROP USER IF EXISTS migration_svc;
CREATE USER migration_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10) DEFAULT 'US-EAST',
    contact_email VARCHAR(255),
    billing_cycle_days INTEGER DEFAULT 30
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'draft',
    budget_limit DECIMAL(15, 2) DEFAULT 0.00,
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    owner_uid INTEGER,
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_id INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 1
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    actor_id INTEGER,
    target_table VARCHAR(100),
    target_id INTEGER,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    raw_payload TEXT
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    is_suspended BOOLEAN DEFAULT FALSE
);
CREATE TABLE security_credentials (
    cred_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    hash_algorithm VARCHAR(50) DEFAULT 'sha256',
    rotation_required BOOLEAN DEFAULT TRUE,
    last_password_change TIMESTAMP WITH TIME ZONE
);
INSERT INTO organizations (org_id, org_name, contact_email) VALUES (1, 'Alpha Corp', 'admin@alpha.com');
INSERT INTO organizations (org_id, org_name, contact_email) VALUES (2, 'Beta Tech', 'contact@beta.io');
INSERT INTO projects (project_id, org_id, project_name, budget_limit) VALUES (101, 1, 'Migration Alpha', 50000.00);
INSERT INTO projects (project_id, org_id, project_name, budget_limit) VALUES (102, 2, 'Cloud Sync', 75000.50);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO migration_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO migration_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO migration_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE security_credentials TO migration_svc;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS metadata_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_uid INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_theme VARCHAR(50);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS support_tier VARCHAR(20);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS slack_channel_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_ip VARCHAR(50);
ALTER TABLE security_credentials ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE security_credentials ADD COLUMN IF NOT EXISTS recovery_code_hash VARCHAR(255);
INSERT INTO audit_logs (event_type, actor_id, target_table, target_id) VALUES ('INITIALIZE_SCHEMA', 0, 'ALL', 0);
INSERT INTO audit_logs (event_type, actor_id, target_table, target_id) VALUES ('USER_CREATED', 0, 'migration_svc', 1);
INSERT INTO user_profiles (user_id, username, full_name) VALUES (1001, 'admin_user', 'System Administrator');
INSERT INTO user_profiles (user_id, username, full_name) VALUES (1002, 'dev_user', 'Senior Developer');
INSERT INTO security_credentials (user_id, hash_algorithm) VALUES (1001, 'sha256');
INSERT INTO security_credentials (user_id, hash_algorithm) VALUES (1002, 'sha256');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (101, 1001, 'OWNER');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (102, 1002, 'CONTRIBUTOR');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (101, 'Database schema setup', 8);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (101, 'Validation logic', 4);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (102, 'Integration testing', 12);
UPDATE user_profiles SET department = 'IT' WHERE user_id = 1001;
UPDATE projects SET status = 'active' WHERE project_id = 101;
UPDATE organizations SET support_tier = 'PLATINUM' WHERE org_id = 1;
UPDATE organizations SET support_tier = 'GOLD' WHERE org_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 3;
UPDATE audit_logs SET event_type = 'MIGRATION_STEP_1' WHERE log_id = 1;
UPDATE audit_logs SET event_type = 'MIGRATION_STEP_2' WHERE log_id = 2;