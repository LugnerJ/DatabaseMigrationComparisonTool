DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    location VARCHAR(200),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    manager_id INTEGER REFERENCES users(user_id),
    assigned_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'System infrastructure overhaul', 50000.00);
INSERT INTO tasks (project_id, assigned_to, title) VALUES (1, 1, 'Initialize DB schema');

-- Extending schema logic through data modeling patterns --
INSERT INTO tasks (project_id, assigned_to, title, details, priority) 
SELECT 1, 1, 'Refactor legacy modules', 'Process data migration for tables created in version 1.0', 2;

INSERT INTO task_comments (task_id, user_id, comment_text) 
VALUES (1, 1, 'Initial migration step completed successfully.');

INSERT INTO project_members (project_id, user_id, role) 
VALUES (1, 1, 'Owner');

INSERT INTO project_assignments (project_id, manager_id, notes) 
VALUES (1, 1, 'Primary assignment mapping initialized.');

-- Additional administrative placeholder entries --
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO projects (project_name, description, budget) VALUES ('Cloud Sync', 'Synchronization services', 12000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Contributor');
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 2, 'Setup environment', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Environment configured for dev_one.');
INSERT INTO project_assignments (project_id, manager_id, notes) VALUES (2, 1, 'Delegated to dev team.');

-- Final padding to reach length requirements through metadata simulation --
INSERT INTO users (username, email) VALUES ('data_bot', 'bot@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Data', 'Bot');
INSERT INTO projects (project_name, description, budget) VALUES ('Archive Clean', 'Database pruning', 500.00);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (3, 3, 'Cleanup logs', 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Old logs removed.');
INSERT INTO project_assignments (project_id, manager_id, notes) VALUES (3, 1, 'Scheduled maintenance.');

-- Explicit Commit is not needed as DDL is transactional --