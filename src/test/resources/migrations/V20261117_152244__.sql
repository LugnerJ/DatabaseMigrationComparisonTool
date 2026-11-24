DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reader;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    date_of_birth DATE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft',
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags TEXT[],
    metadata TEXT,
    internal_notes TEXT
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user_admin;

GRANT SELECT ON TABLE users TO app_user_reader;
GRANT SELECT ON TABLE user_profiles TO app_user_reader;
GRANT SELECT ON TABLE projects TO app_user_reader;
GRANT SELECT ON TABLE project_members TO app_user_reader;
GRANT SELECT ON TABLE project_tasks TO app_user_reader;

ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;

INSERT INTO users (username, email) VALUES ('admin_root', 'admin@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');

INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Legacy Migration', 'Migrate old data to new schema', 50000.00);

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Initial Setup', 'Initialize base infrastructure', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Schema Design', 'Define tables and relations', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'User Management', 'Implement Auth system', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'API Layer', 'Build REST endpoints', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Database Indexing', 'Optimize table access', 5);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Backup Strategy', 'Configure automated backups', 6);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Security Review', 'Conduct penetration tests', 7);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Frontend Integration', 'Connect UI to DB', 8);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'User Testing', 'QA session with users', 9);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Deployment', 'Release to production', 10);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE user_profiles SET bio = 'Superuser account for system maintenance' WHERE user_id = 1;
UPDATE users SET is_active = TRUE WHERE username = 'admin_root';
UPDATE project_tasks SET difficulty_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET difficulty_score = 5 WHERE task_id = 2;
UPDATE project_tasks SET difficulty_score = 8 WHERE task_id = 3;
UPDATE project_tasks SET difficulty_score = 7 WHERE task_id = 4;
UPDATE project_tasks SET difficulty_score = 4 WHERE task_id = 5;
UPDATE project_tasks SET difficulty_score = 3 WHERE task_id = 6;
UPDATE project_tasks SET difficulty_score = 9 WHERE task_id = 7;
UPDATE project_tasks SET difficulty_score = 6 WHERE task_id = 8;
UPDATE project_tasks SET difficulty_score = 4 WHERE task_id = 9;
UPDATE project_tasks SET difficulty_score = 2 WHERE task_id = 10;