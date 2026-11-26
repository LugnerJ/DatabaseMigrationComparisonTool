DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_user;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE user_projects (
    user_project_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    project_id INT NOT NULL REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    actual_hours INT,
    task_status VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT, INSERT, UPDATE ON users, projects, user_projects, project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('admin_root', 'root@company.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 10000.00, 'active');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 1 Completion');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Database Schema Setup');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup complete.');
UPDATE users SET is_active = TRUE WHERE username = 'admin_root';
UPDATE projects SET status = 'in_progress' WHERE project_name = 'Migration Alpha';
INSERT INTO user_projects (user_id, project_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_title SET DATA TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE VARCHAR(4000);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_user_projects_uid ON user_projects(user_id);
CREATE INDEX idx_user_projects_pid ON user_projects(project_id);
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO user_projects (user_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Implement API endpoints', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on the base controller.');
UPDATE projects SET budget = 15000.00 WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;
UPDATE project_tasks SET task_status = 'completed' WHERE task_id = 1;
UPDATE project_milestones SET is_completed = TRUE WHERE milestone_name = 'Phase 1 Completion';
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE projects ALTER COLUMN internal_code SET DEFAULT 'N/A';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
UPDATE users SET department = 'IT' WHERE username = 'admin_root';
UPDATE users SET department = 'Engineering' WHERE username = 'dev_user';
UPDATE projects SET client_name = 'Global Logistics' WHERE project_id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 2;
INSERT INTO task_comments (task_id, user_id, comment_text, is_read) VALUES (1, 2, 'Added index migration.', TRUE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_read) VALUES (2, 1, 'Code review pending.', FALSE);
ALTER TABLE project_assignments ADD COLUMN note VARCHAR(255);
ALTER TABLE user_projects ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;