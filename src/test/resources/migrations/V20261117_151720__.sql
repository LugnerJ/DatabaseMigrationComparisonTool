DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_user;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by INT REFERENCES users_app(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES users_app(id),
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES users_app(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_app(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users_app (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users_app (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha', 'Core Platform', 50000.00, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial migration setup completed.');

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN department VARCHAR(100);
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_app ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN meeting_url TEXT;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;

COMMENT ON TABLE users_app IS 'Stores information about system users';
COMMENT ON TABLE projects IS 'Stores high-level project data';
COMMENT ON TABLE tasks IS 'Individual work items assigned to users';
COMMENT ON TABLE task_comments IS 'Communication thread for tasks';
COMMENT ON TABLE project_assignments IS 'Relational mapping for project team members';

CREATE INDEX idx_users_username ON users_app(username);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_assignments_project_id ON project_assignments(project_id);

INSERT INTO users_app (username, email, bio, department) VALUES ('ghost', 'ghost@void.com', 'A test user', 'IT');
UPDATE tasks SET status = 'in-progress' WHERE title = 'Initialize Database';
UPDATE projects SET progress_percentage = 10 WHERE name = 'Alpha';
DELETE FROM task_comments WHERE comment_body = 'temp';
DELETE FROM project_assignments WHERE id < 0;