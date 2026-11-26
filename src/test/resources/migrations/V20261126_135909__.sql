DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS service_user_admin;
DROP USER IF EXISTS service_user_reader;
CREATE USER service_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(18, 2) DEFAULT 0.00,
    start_date DATE,
    end_date DATE,
    tags TEXT[],
    metadata_data JSON
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_user_reader;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(5, 4);
ALTER TABLE project_tasks ADD COLUMN difficulty_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
INSERT INTO user_profiles (username, email) VALUES ('admin_root', 'admin@internal.system');
INSERT INTO projects (name, description, owner_id) VALUES ('Initial Migration Project', 'Setup core database structure', 1);
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('INIT', 'schema', 0, 'system_init');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initialize DB', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Set Permissions', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Create Audit Log', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Finalize Config', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Audit', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load Initial Data', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Review Constraints', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Optimize Queries', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Test Migration', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cleanup', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Roles Config', 9);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Index Creation', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Logging Setup', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema Hardening', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Monitoring', 6);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup Strategy', 8);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Profile Sync', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Project Member Mapping', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Audit Trail Verification', 7);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Internal Code Migration', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Theme Preference Update', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Budget Calculation', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Risk Factor Calculation', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Reference Link Validation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Metadata Injection', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Priority Level Assessment', 6);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Difficulty Index Mapping', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Email Format Check', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Account Balance Init', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Tag Array Populating', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Service User Access Revocation', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Public Schema Locking', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Dependency Resolution', 8);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Integrity Audit', 9);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Migration Summary', 1);
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('DATA_INSERT', 'project_tasks', 1, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('DATA_INSERT', 'user_profiles', 1, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('DATA_INSERT', 'projects', 1, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('PERMISSION_GRANT', 'service_user_admin', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('PERMISSION_GRANT', 'service_user_reader', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('ALTER_TABLE', 'user_profiles', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('ALTER_TABLE', 'projects', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('ALTER_TABLE', 'project_tasks', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('USER_CREATE', 'service_user_admin', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('USER_CREATE', 'service_user_reader', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('TABLE_CREATE', 'user_profiles', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('TABLE_CREATE', 'projects', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('TABLE_CREATE', 'project_members', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('TABLE_CREATE', 'project_tasks', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('TABLE_CREATE', 'system_audit_logs', 0, 'system_init');
INSERT INTO system_audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('MIGRATION_COMPLETE', 'system', 0, 'system_init')