DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_account;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_account;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_account;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account;

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN address_street VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN address_city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN social_link_twitter VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_link_github VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verified_by INTEGER;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_members_project ON project_members(project_id);

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@internal.corp', 10);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO projects (owner_id, title, budget) VALUES (1, 'Migration Project', 50000.00);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE title = 'Migration Project';
UPDATE project_tasks SET priority = 5 WHERE title LIKE 'Task%';

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO service_account;