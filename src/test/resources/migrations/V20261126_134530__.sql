DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS category_mapping;
DROP TABLE IF EXISTS contact_info;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    full_name TEXT,
    bio TEXT,
    avatar_url TEXT,
    location TEXT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning',
    priority_level INTEGER DEFAULT 5
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_member FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assignee_id INTEGER,
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status TEXT DEFAULT 'todo',
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assignee_id) REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comment_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_comment_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_billable BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_assignment_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_assignment_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_message TEXT,
    severity INTEGER,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_settings (
    setting_key TEXT PRIMARY KEY,
    setting_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation_type TEXT,
    changed_by TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE category_mapping (
    mapping_id SERIAL PRIMARY KEY,
    source_cat TEXT,
    target_cat TEXT,
    is_default BOOLEAN DEFAULT FALSE
);

CREATE TABLE contact_info (
    contact_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE,
    phone_number TEXT,
    emergency_contact TEXT,
    address_line_1 TEXT,
    city TEXT,
    country TEXT,
    CONSTRAINT fk_contact_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

ALTER TABLE users ADD COLUMN external_id TEXT;
ALTER TABLE projects ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE profiles ADD COLUMN preferences_data TEXT;
ALTER TABLE system_logs ADD COLUMN node_id TEXT;
ALTER TABLE contact_info ADD COLUMN postal_code TEXT;
ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE projects ADD COLUMN visibility_mode TEXT;
ALTER TABLE profiles ADD COLUMN social_link_x TEXT;
ALTER TABLE profiles ADD COLUMN social_link_linkedin TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE audit_trails ADD COLUMN old_value TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value TEXT;
ALTER TABLE category_mapping ADD COLUMN version INTEGER;
ALTER TABLE users ADD COLUMN security_pin TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_code TEXT;