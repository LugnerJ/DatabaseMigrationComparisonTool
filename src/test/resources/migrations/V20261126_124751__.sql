DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    biography TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferences_theme TEXT DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    metadata_info TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    tags TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT ON users TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON project_members TO report_user;
INSERT INTO users (username, email, biography) VALUES ('admin', 'admin@system.local', 'System Administrator account');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Database migration tasks', 10000.00);
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Initialize DB', 'Initial schema creation');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Create Users', 'Create application and report users');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Set Permissions', 'Grant necessary privileges');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Seed Data', 'Insert initial system records');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Verify Constraints', 'Check relational integrity');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Testing', 'Run integration tests');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Documentation', 'Update technical specs');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Cleanup', 'Remove temporary migration artifacts');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Deployment', 'Release to production');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Monitoring', 'Configure log alerts');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN postal_code TEXT;
ALTER TABLE users ADD COLUMN country TEXT;
ALTER TABLE users ADD COLUMN company TEXT;
ALTER TABLE projects ADD COLUMN version_major INTEGER;
ALTER TABLE projects ADD COLUMN version_minor INTEGER;
ALTER TABLE projects ADD COLUMN version_patch INTEGER;
ALTER TABLE projects ADD COLUMN is_private BOOLEAN;
ALTER TABLE projects ADD COLUMN visibility_scope TEXT;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE tasks ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN reference_link TEXT;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_members ADD COLUMN invitation_sent_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN approved_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_members ADD COLUMN permission_level INTEGER;
ALTER TABLE project_members ADD COLUMN access_key TEXT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE users RENAME COLUMN biography TO bio;
ALTER TABLE projects RENAME COLUMN name TO title;
ALTER TABLE tasks RENAME COLUMN tags TO labels;
ALTER TABLE project_members RENAME COLUMN role_name TO job_title;
INSERT INTO users (username, email, bio) VALUES ('user01', 'u1@sys.com', 'Dev 1');
INSERT INTO users (username, email, bio) VALUES ('user02', 'u2@sys.com', 'Dev 2');
INSERT INTO users (username, email, bio) VALUES ('user03', 'u3@sys.com', 'Dev 3');
INSERT INTO users (username, email, bio) VALUES ('user04', 'u4@sys.com', 'Dev 4');
INSERT INTO users (username, email, bio) VALUES ('user05', 'u5@sys.com', 'Dev 5');
INSERT INTO users (username, email, bio) VALUES ('user06', 'u6@sys.com', 'Dev 6');
INSERT INTO users (username, email, bio) VALUES ('user07', 'u7@sys.com', 'Dev 7');
INSERT INTO users (username, email, bio) VALUES ('user08', 'u8@sys.com', 'Dev 8');
INSERT INTO users (username, email, bio) VALUES ('user09', 'u9@sys.com', 'Dev 9');
INSERT INTO users (username, email, bio) VALUES ('user10', 'u10@sys.com', 'Dev 10');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 4, 'Designer');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 5, 'QA');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 6, 'DevOps');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 7, 'Analyst');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 8, 'Architect');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 9, 'Security');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 10, 'Support');
INSERT INTO project_members (project_id, user_id, job_title) VALUES (1, 11, 'Manager');
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 1', 'fix 1', 2);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 2', 'fix 2', 3);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 3', 'fix 3', 4);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 4', 'fix 4', 5);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 5', 'fix 5', 6);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 6', 'fix 6', 7);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 7', 'fix 7', 8);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 8', 'fix 8', 9);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 9', 'fix 9', 10);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Patch 10', 'fix 10', 11);