DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_guest;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    preferences_theme VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES app_users(user_id),
    login_attempts INTEGER DEFAULT 0,
    last_ip_address VARCHAR(45),
    security_question_hash VARCHAR(255),
    preferences_notifications BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_name VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES app_users(user_id),
    task_title VARCHAR(200) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_guest;

INSERT INTO app_users (username, email, account_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO app_users (username, email, account_level) VALUES ('guest_user', 'guest@example.com', 1);

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'Super', 'Admin', 'Primary System Administrator');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'John', 'Doe', 'System Guest Account');

INSERT INTO projects (owner_id, project_name, description, budget, status) VALUES (1, 'Alpha Project', 'Core Infrastructure migration', 50000.00, 'active');
INSERT INTO projects (owner_id, project_name, description, budget, status) VALUES (1, 'Beta Project', 'Research and Development', 25000.00, 'planning');

INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, priority) VALUES (1, 1, 'Database Initialization', 'Initial schema creation and permission mapping', 5);
INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, priority) VALUES (1, 2, 'Validation', 'Verify data integrity after migration', 3);

INSERT INTO users_metadata (user_id, last_ip_address) VALUES (1, '127.0.0.1');
INSERT INTO users_metadata (user_id, last_ip_address) VALUES (2, '192.168.1.1');

ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;

UPDATE app_users SET account_level = 5 WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';
UPDATE project_tasks SET progress_percentage = 100 WHERE task_title = 'Database Initialization';

CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_metadata_user ON users_metadata(user_id);

COMMENT ON TABLE app_users IS 'Core authentication table';
COMMENT ON TABLE projects IS 'Project management container';
COMMENT ON TABLE project_tasks IS 'Task tracking per project';

DELETE FROM project_tasks WHERE progress_percentage < 0;
DELETE FROM projects WHERE budget <= 0;

INSERT INTO project_members (project_id, user_id, role_name) SELECT project_id, owner_id, 'Owner' FROM projects;

SELECT 1 FROM app_users WHERE username = 'admin_user';
SELECT project_name, budget FROM projects WHERE status = 'active';
SELECT task_title, priority FROM project_tasks WHERE priority > 3;

ALTER TABLE app_users RENAME COLUMN account_level TO access_rank;
ALTER TABLE project_tasks RENAME TO task_queue;
ALTER TABLE task_queue RENAME COLUMN task_title TO title;
ALTER TABLE task_queue RENAME COLUMN task_description TO description;

UPDATE app_users SET access_rank = 10 WHERE username = 'admin_user';
UPDATE task_queue SET priority = 10 WHERE title = 'Database Initialization';

SELECT * FROM app_users;
SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM task_queue;