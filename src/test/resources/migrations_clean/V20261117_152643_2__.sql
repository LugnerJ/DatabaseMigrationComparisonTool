DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    category VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    creator_id INTEGER NOT NULL REFERENCES app_users(user_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    task_status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20) DEFAULT 'normal',
    task_type VARCHAR(50),
    external_ref_id VARCHAR(100),
    version_id INTEGER DEFAULT 1
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;

GRANT SELECT ON TABLE app_users TO reporting_user;
GRANT SELECT ON TABLE user_profiles TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS oauth_provider VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS oauth_id VARCHAR(255);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS profile_color_code VARCHAR(7);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocked_by_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notify_on_change BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log_ref_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER DEFAULT 0;

INSERT INTO app_users (username, email, password_hash) VALUES ('admin', 'admin@system.local', 'initial_hash_val');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Initial System Migration', 10000.00);
INSERT INTO project_tasks (project_id, creator_id, task_title) VALUES (1, 1, 'Setup Database Structure');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

UPDATE project_tasks SET task_description = 'Migrate tables and security' WHERE task_title = 'Setup Database Structure';
UPDATE projects SET status = 'active' WHERE project_name = 'Initial System Migration';
UPDATE app_users SET is_active = TRUE WHERE username = 'admin';

DELETE FROM project_tasks WHERE task_id = 9999;
DELETE FROM project_members WHERE member_id = 9999;
DELETE FROM user_profiles WHERE profile_id = 9999;
DELETE FROM projects WHERE project_id = 9999;
DELETE FROM app_users WHERE user_id = 9999;

COMMIT;