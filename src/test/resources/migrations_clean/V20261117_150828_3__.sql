DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_user_id INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tags (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    color_code VARCHAR(7)
);
CREATE TABLE task_tags (
    task_id INTEGER REFERENCES tasks(id),
    tag_id INTEGER REFERENCES tags(id),
    PRIMARY KEY (task_id, tag_id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50)
);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, owner_id, budget) VALUES ('Migration Project', 1, 50000.00);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup Database', 'Perform initial migration script.', 3);
INSERT INTO tags (name, color_code) VALUES ('urgent', '#FF0000');
INSERT INTO tags (name, color_code) VALUES ('backend', '#0000FF');
INSERT INTO task_tags (task_id, tag_id) VALUES (1, 1);
INSERT INTO task_tags (task_id, tag_id) VALUES (1, 2);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Started the database setup phase.');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects RENAME COLUMN budget TO funding;
ALTER TABLE users RENAME TO system_users;
ALTER TABLE system_users RENAME COLUMN username TO login_name;
INSERT INTO system_users (login_name, email, nickname) VALUES ('dev_user', 'dev@example.com', 'developer');
INSERT INTO projects (name, owner_id, funding, status) VALUES ('Secondary Project', 2, 25000.00, 'active');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Design Architecture', 5, 40);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Design phase initiated.');
UPDATE system_users SET is_active = TRUE WHERE login_name = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE name = 'Migration Project';
UPDATE tasks SET priority = 2 WHERE title = 'Setup Database';
ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(2048);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tags ADD COLUMN description TEXT;
ALTER TABLE tags ADD COLUMN created_by INTEGER REFERENCES system_users(id);
INSERT INTO tags (name, color_code, description) VALUES ('documentation', '#FFFF00', 'Docs related tasks');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
UPDATE system_users SET bio = 'System administrator account' WHERE login_name = 'admin_user';
UPDATE system_users SET bio = 'Application developer' WHERE login_name = 'dev_user';
UPDATE tasks SET complexity_score = 5 WHERE title = 'Setup Database';
UPDATE tasks SET is_blocked = FALSE WHERE title = 'Design Architecture';
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_app;
SELECT count(*) FROM system_users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM tags;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;