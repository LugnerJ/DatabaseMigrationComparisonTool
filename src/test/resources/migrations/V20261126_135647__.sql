DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_worker;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences_data TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_worker;
GRANT SELECT, INSERT ON task_comments TO application_worker;
GRANT SELECT ON projects TO application_worker;

CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_username ON system_users(username);

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('worker_user', 'worker@example.com');

INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Beta', 75000.00, 'planned');

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup Permissions', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Index Creation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'API Integration', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Frontend Mockup', 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting primary migration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Migration script executed.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Permissions applied correctly.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Review pending.');

ALTER TABLE system_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20) DEFAULT 'v1.0';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);

UPDATE system_users SET is_verified = TRUE WHERE username = 'admin_user';
UPDATE projects SET version_tag = 'v1.1' WHERE status = 'active';
UPDATE project_tasks SET estimated_hours = 10 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 5 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 3;

CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_projects_version ON projects(version_tag);

INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 3);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 4);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 5);