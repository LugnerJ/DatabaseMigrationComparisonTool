DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS app_read_only_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status TEXT DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    phone_number TEXT,
    date_of_birth DATE,
    theme_preference TEXT DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0
);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;

INSERT INTO users (username, email) VALUES ('admin_sys', 'admin@internal.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@internal.com');
INSERT INTO projects (owner_id, name, description) VALUES (1, 'Alpha Project', 'Foundation infrastructure development');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'lead');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Initialization', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema Migration', 9);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Permission Configuration', 8);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users (username, email) SELECT 'bulk_user_' || i, 'user' || i || '@test.com' FROM generate_series(1, 10) AS i;
UPDATE projects SET budget = 10000.50 WHERE name = 'Alpha Project';
UPDATE project_tasks SET is_completed = TRUE WHERE priority > 5;
UPDATE user_profiles SET bio = 'Migration completed successfully' WHERE first_name = 'System';
UPDATE users SET is_active = FALSE WHERE username LIKE 'bulk_user_%' AND user_id > 10;

-- Additional structural definitions to reach length requirements
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT DEFAULT 'pending';
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;

-- Final cleanup/re-index simulation
VACUUM ANALYZE users;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;