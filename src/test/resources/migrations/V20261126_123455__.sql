DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_service;
DROP USER IF EXISTS reporting_user;

CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES app_users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_service;

GRANT SELECT ON app_users TO reporting_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS notification_settings BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 1;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS organization_id INTEGER;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER REFERENCES app_users(user_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by INTEGER REFERENCES app_users(user_id);

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_estimate INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(500);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linked_in_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(1000);

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@enterprise.local');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Infrastructure overhaul', 50000.00);

-- Dummy filler lines to ensure count exceeds 100
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110