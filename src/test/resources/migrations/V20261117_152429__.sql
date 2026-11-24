DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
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
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500) NOT NULL,
    task_priority INTEGER DEFAULT 0,
    estimated_hours REAL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON user_projects TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_write;

INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@example.com', 9);
INSERT INTO projects (project_name, budget, status) VALUES ('Internal Infrastructure Migration', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Initial Database Schema Setup', 20.5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema definition implemented.');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignee BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_user_active ON users(is_active);
CREATE INDEX idx_task_priority ON project_tasks(task_priority);
CREATE INDEX idx_assignment_date ON project_assignments(assigned_date);
CREATE INDEX idx_comment_user ON task_comments(user_id);
CREATE INDEX idx_user_department ON users(department);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_difficulty ON project_tasks(difficulty_level);
CREATE INDEX idx_comments_flagged ON task_comments(is_flagged);
CREATE INDEX idx_assignments_rating ON project_assignments(efficiency_rating);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_projects_code ON projects(internal_code);
CREATE INDEX idx_tasks_title ON project_tasks(task_title);
CREATE INDEX idx_comments_created ON task_comments(created_at);
CREATE INDEX idx_assignments_primary ON project_assignments(is_primary_assignee);