DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_app(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON users_app TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT ALL PRIVILEGES ON users_app TO app_user_admin;
GRANT ALL PRIVILEGES ON projects TO app_user_admin;
GRANT ALL PRIVILEGES ON tasks TO app_user_admin;
GRANT ALL PRIVILEGES ON project_members TO app_user_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
INSERT INTO users_app (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_app (username, email) VALUES ('regular_user', 'user@example.com');
INSERT INTO projects (project_name, owner_id, budget, start_date) VALUES ('Alpha Project', 1, 50000.00, '2023-01-01');
INSERT INTO projects (project_name, owner_id, budget, start_date) VALUES ('Beta Project', 1, 75000.00, '2023-06-01');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Initial Setup', 2, 'completed');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Design Phase', 1, 'in-progress');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (2, 'API Documentation', 2, 'pending');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'lead');
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_notified BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE project_members ADD COLUMN last_access TIMESTAMP;
INSERT INTO users_app (username, email, bio) VALUES ('dev_one', 'dev1@dev.com', 'Backend specialist');
INSERT INTO users_app (username, email, bio) VALUES ('dev_two', 'dev2@dev.com', 'Frontend specialist');
INSERT INTO users_app (username, email, bio) VALUES ('manager_one', 'mgr1@dev.com', 'Project manager');
INSERT INTO projects (project_name, owner_id, budget, start_date, client_name) VALUES ('Gamma', 3, 12000.00, '2024-01-01', 'Acme Corp');
INSERT INTO tasks (project_id, title, status, severity) VALUES (3, 'Refactoring', 'pending', 'high');
INSERT INTO tasks (project_id, title, status, severity) VALUES (3, 'Testing', 'pending', 'medium');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'contributor');
UPDATE users_app SET timezone = 'UTC' WHERE timezone IS NULL;
UPDATE projects SET complexity_score = 5 WHERE complexity_score IS NULL;
UPDATE tasks SET environment = 'production' WHERE environment IS NULL;
UPDATE project_members SET permissions_level = 'standard' WHERE permissions_level IS NULL;
DELETE FROM tasks WHERE title = 'Cleanup';
DELETE FROM projects WHERE project_name = 'Deleted Project';
COMMIT;