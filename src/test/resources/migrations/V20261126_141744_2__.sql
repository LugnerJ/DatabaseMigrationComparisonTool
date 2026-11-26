DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    full_name TEXT,
    bio TEXT
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    avatar_url TEXT,
    phone_number TEXT,
    address_line1 TEXT,
    city TEXT,
    postal_code TEXT,
    country TEXT,
    date_of_birth DATE,
    emergency_contact TEXT,
    security_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    status TEXT DEFAULT 'open',
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    task_sequence INTEGER,
    tags TEXT[],
    category TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;

GRANT SELECT ON TABLE users TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT ON TABLE project_members TO developer_user;
GRANT SELECT, UPDATE(actual_hours, completed_at, status) ON TABLE project_tasks TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@sys.local', 'Developer One');

INSERT INTO projects (name, description, status, manager_id) VALUES ('Alpha', 'Primary Project', 'active', 1);

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Setup', 10.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Design', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Frontend Setup', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Testing Phase', 40.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Review', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Bug Fixes', 30.0);

INSERT INTO user_profiles (user_id, city, country) VALUES (1, 'New York', 'USA');
INSERT INTO user_profiles (user_id, city, country) VALUES (2, 'Berlin', 'Germany');

ALTER TABLE users ADD COLUMN last_updated_by TEXT;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN authentication_token TEXT;
ALTER TABLE projects ADD COLUMN department TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_department_id INTEGER;

SELECT * FROM users;
SELECT * FROM projects WHERE status = 'active';
SELECT * FROM project_tasks WHERE estimated_hours > 10;