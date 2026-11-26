DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_entities;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS service_analyst;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status_code INTEGER DEFAULT 1,
    is_verified BOOLEAN DEFAULT FALSE,
    display_name VARCHAR(255),
    login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_entities (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 3
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_entities(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_entities(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated NUMERIC(5, 2)
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    actor_id INTEGER,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    record_id INTEGER,
    change_summary TEXT
);
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_entities ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_analyst;
GRANT SELECT, INSERT ON project_entities TO service_analyst;
GRANT SELECT ON project_members TO service_analyst;
GRANT SELECT, UPDATE ON project_tasks TO service_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_audit_logs TO migration_admin;
INSERT INTO user_profiles (user_id, username, email, display_name) VALUES (1, 'admin_user', 'admin@internal.corp', 'System Administrator');
INSERT INTO project_entities (project_name, description, budget_limit, owner_id) VALUES ('Alpha Migration', 'Core database migration project', 50000.00, 1);
INSERT INTO project_members (project_id, user_id, role_title, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Schema Initialization', 1, 40);
INSERT INTO project_assignments (task_id, member_id, hours_allocated) VALUES (1, 1, 12.5);
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('CREATE_TABLE', 1, 'user_profiles', 1, 'Initial schema deployment');
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('USER_ASSIGN', 1, 'project_members', 1, 'Assigned user to project alpha');
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('TASK_CREATE', 1, 'project_tasks', 1, 'Added system init task');
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('GRANT_PERMISSION', 1, 'project_assignments', NULL, 'Granted admin access to service_analyst');
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('CONFIG_UPDATE', 1, 'project_entities', 1, 'Updated budget constraints');
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('USER_CREATE', 1, 'users', 2, 'Created service_analyst account');
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('MIGRATION_STEP', 1, 'system_audit_logs', 7, 'Finalized audit entries');
INSERT INTO system_audit_logs (event_type, actor_id, affected_table, record_id, change_summary) VALUES ('SCHEMA_LOCK', 1, 'public', NULL, 'Locked production schemas');