DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO users (username, email) VALUES ('admin_account', 'admin@internal.com');
INSERT INTO projects (name, description, budget) VALUES ('Main System Migration', 'Refactoring internal DB schemas', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Schema setup', 10);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@internal.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@internal.com');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Code Review', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Documentation', 'in-progress');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting the implementation');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'QA Engineer');

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT now();
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT now();
ALTER TABLE users ALTER COLUMN login_count SET DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE projects ADD COLUMN kpi_data TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN locale VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN bio_short VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE users ADD COLUMN salt VARCHAR(128);
ALTER TABLE tasks ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN password_changed_at TIMESTAMP;
ALTER TABLE users ADD COLUMN otp_secret VARCHAR(100);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);