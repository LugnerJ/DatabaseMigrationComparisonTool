DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE TABLE task_status_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    status_code VARCHAR(20),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_status_history TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON system_users TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT, INSERT ON tasks TO app_user;
GRANT SELECT, INSERT ON task_comments TO app_user;
GRANT SELECT ON project_assignments TO app_user;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferences TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS metadata TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS assigned_to INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;

INSERT INTO user_roles (role_name, description) VALUES ('ADMIN', 'Full system access');
INSERT INTO user_roles (role_name, description) VALUES ('USER', 'Standard functional access');
INSERT INTO user_roles (role_name, description) VALUES ('GUEST', 'Limited view access');
INSERT INTO user_roles (role_name, description) VALUES ('MANAGER', 'Project oversight role');
INSERT INTO user_roles (role_name, description) VALUES ('AUDITOR', 'Read-only logging access');

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@corp.com');

INSERT INTO projects (project_name, budget, priority_level) VALUES ('Alpha Migration', 50000.00, 1);
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Beta Refactor', 25000.00, 2);

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Design', 10);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'User Auth', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'API Integration', 15);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase setup');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Starting auth logic');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);