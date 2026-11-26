DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(255),
    birth_date DATE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;
ALTER TABLE users ADD COLUMN external_id VARCHAR(50);
ALTER TABLE users ADD COLUMN preferences_data TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget DECIMAL(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO users (username, email) VALUES ('manager', 'manager@system.local');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Initial Project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup environment', 3);
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'System Administrator');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Project Manager');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting the implementation phase');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@system.local');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Migration', 2);
INSERT INTO projects (project_name, owner_id) VALUES ('Maintenance', 2);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Migration script reviewed');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Developer');
INSERT INTO user_profiles (user_id, bio) VALUES (2, 'Project Manager with 10 years experience');
INSERT INTO user_profiles (user_id, bio) VALUES (3, 'Junior Developer');
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE project_tasks SET actual_hours = 10.5 WHERE task_id = 1;
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE project_assignments SET role_name = 'Lead Developer' WHERE user_id = 3;
UPDATE user_profiles SET location = 'New York' WHERE user_id = 1;
UPDATE user_profiles SET location = 'London' WHERE user_id = 2;
UPDATE user_profiles SET location = 'Berlin' WHERE user_id = 3;
INSERT INTO users (username, email) VALUES ('test_user_4', 'test4@example.com');
INSERT INTO users (username, email) VALUES ('test_user_5', 'test5@example.com');
INSERT INTO users (username, email) VALUES ('test_user_6', 'test6@example.com');
INSERT INTO users (username, email) VALUES ('test_user_7', 'test7@example.com');
INSERT INTO users (username, email) VALUES ('test_user_8', 'test8@example.com');
INSERT INTO users (username, email) VALUES ('test_user_9', 'test9@example.com');
INSERT INTO users (username, email) VALUES ('test_user_10', 'test10@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Task Force A', 1);
INSERT INTO projects (project_name, owner_id) VALUES ('Task Force B', 2);
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Documentation');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Testing');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Deployment');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Security Audit');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 4, 'Consultant');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 5, 'Security Engineer');
INSERT INTO user_profiles (user_id, bio) VALUES (4, 'Senior Consultant');
INSERT INTO user_profiles (user_id, bio) VALUES (5, 'Cloud Architect');
UPDATE users SET preferences_data = '{"theme": "dark"}' WHERE user_id = 1;
UPDATE users SET preferences_data = '{"theme": "light"}' WHERE user_id = 2;
UPDATE users SET preferences_data = '{"theme": "dark"}' WHERE user_id = 3;
UPDATE project_tasks SET category = 'DevOps' WHERE task_id = 1;
UPDATE project_tasks SET category = 'Database' WHERE task_id = 2;
UPDATE project_tasks SET category = 'Docs' WHERE task_id = 3;
UPDATE project_tasks SET category = 'Testing' WHERE task_id = 4;
UPDATE project_tasks SET category = 'Infrastructure' WHERE task_id = 5;
UPDATE project_tasks SET category = 'Audit' WHERE task_id = 6;
UPDATE projects SET budget = 10000.00 WHERE project_id = 3;
UPDATE projects SET budget = 25000.00 WHERE project_id = 4;
UPDATE projects SET currency = 'USD' WHERE project_id = 3;
UPDATE projects SET currency = 'EUR' WHERE project_id = 4;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 4, 'Documentation updated');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 4, 'Unit tests passed');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (5, 5, 'Deployment scheduled');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (6, 5, 'Security review ongoing');
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'todo';
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES users(user_id);
UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 1;
UPDATE project_tasks SET status = 'done' WHERE task_id = 2;
UPDATE project_tasks SET status = 'todo' WHERE task_id = 3;
UPDATE project_tasks SET status = 'todo' WHERE task_id = 4;
UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 5;
UPDATE project_tasks SET status = 'done' WHERE task_id = 6;
UPDATE projects SET is_public = TRUE WHERE project_id = 2;
UPDATE projects SET is_public = FALSE WHERE project_id = 3;
UPDATE projects SET is_public = FALSE WHERE project_id = 4;