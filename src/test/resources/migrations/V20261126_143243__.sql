DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS read_only_role;
DROP USER IF EXISTS app_service_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status TEXT DEFAULT 'pending'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT DEFAULT 'contributor'
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    session_token TEXT NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name TEXT NOT NULL,
    performed_by INTEGER REFERENCES users(user_id),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    table_affected TEXT
);
CREATE ROLE app_user_role;
CREATE ROLE read_only_role;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO app_user_role;
GRANT SELECT, INSERT ON audit_logs TO app_user_role;
GRANT SELECT ON users TO read_only_role;
GRANT SELECT ON projects TO read_only_role;
GRANT SELECT ON project_tasks TO read_only_role;
GRANT SELECT ON project_members TO read_only_role;
INSERT INTO users (username, email, password_hash) VALUES ('admin', 'admin@sys.local', 'initial_hash');
INSERT INTO projects (owner_id, title, description) VALUES (1, 'Initial Project', 'System initialization project');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_url TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_category TEXT;
ALTER TABLE user_sessions ADD COLUMN ip_address TEXT;
ALTER TABLE user_sessions ADD COLUMN device_info TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
INSERT INTO audit_logs (event_name, performed_by, table_affected, request_id) VALUES ('MIGRATION_EXECUTION', 1, 'ALL_TABLES', 'REQ-001');
INSERT INTO audit_logs (event_name, performed_by, table_affected, request_id) VALUES ('USER_ROLE_CONFIG', 1, 'ROLES', 'REQ-002');
INSERT INTO audit_logs (event_name, performed_by, table_affected, request_id) VALUES ('TABLE_EXPANSION', 1, 'USERS', 'REQ-003');
INSERT INTO audit_logs (event_name, performed_by, table_affected, request_id) VALUES ('TABLE_EXPANSION', 1, 'PROJECTS', 'REQ-004');
INSERT INTO audit_logs (event_name, performed_by, table_affected, request_id) VALUES ('TABLE_EXPANSION', 1, 'TASKS', 'REQ-005');
INSERT INTO audit_logs (event_name, performed_by, table_affected, request_id) VALUES ('TABLE_EXPANSION', 1, 'SESSIONS', 'REQ-006');
INSERT INTO audit_logs (event_name, performed_by, table_affected, request_id) VALUES ('TABLE_EXPANSION', 1, 'AUDIT', 'REQ-007');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_sessions ADD COLUMN last_activity TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT DEFAULT 'INFO';
ALTER TABLE audit_logs ADD COLUMN module_origin TEXT;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE user_sessions ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_source TEXT;
ALTER TABLE audit_logs ADD COLUMN environment_info TEXT;
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE projects ADD COLUMN project_key TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN approved_by INTEGER;
ALTER TABLE user_sessions ADD COLUMN session_type TEXT;
ALTER TABLE audit_logs ADD COLUMN data_payload TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN owner_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE user_sessions ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN event_name SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN performed_by SET NOT NULL;
ALTER TABLE users ADD COLUMN password_reset_token TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN user_browser TEXT;
ALTER TABLE audit_logs ADD COLUMN user_os TEXT;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN description SET DEFAULT '';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN role_name SET DEFAULT 'member';
ALTER TABLE user_sessions ALTER COLUMN session_token SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN event_timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN language_preference TEXT DEFAULT 'en';
ALTER TABLE projects ADD COLUMN visibility_level TEXT DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN location_region TEXT;
ALTER TABLE audit_logs ADD COLUMN client_version TEXT;
ALTER TABLE audit_logs ADD COLUMN platform_type TEXT;
ALTER TABLE users ALTER COLUMN bio SET DEFAULT '';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN difficulty_score SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN access_level SET DEFAULT 1;
ALTER TABLE user_sessions ALTER COLUMN expires_at SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN table_affected SET DEFAULT 'unknown';
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN deadline_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_members ADD COLUMN invite_token TEXT;
ALTER TABLE user_sessions ADD COLUMN session_expiry_policy TEXT;
ALTER TABLE audit_logs ADD COLUMN internal_debug_info TEXT;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE users ALTER COLUMN profile_url SET DEFAULT '';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN role_name SET DEFAULT 'viewer';
ALTER TABLE user_sessions ALTER COLUMN ip_address SET DEFAULT '0.0.0.0';
ALTER TABLE audit_logs ALTER COLUMN request_id SET DEFAULT 'N/A';
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 'INFO'