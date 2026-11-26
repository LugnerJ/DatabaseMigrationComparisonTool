DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(20) DEFAULT 'member',
    failed_login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(10) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(15) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_by_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(100),
    project_code VARCHAR(20) UNIQUE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    task_status VARCHAR(20) DEFAULT 'todo',
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id),
    difficulty_score INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_description TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_assigned VARCHAR(50),
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE users ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE users ADD COLUMN sync_id UUID;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@sys.com', 'admin');
INSERT INTO projects (project_name, start_date, project_code) VALUES ('Migration Alpha', '2023-01-01', 'MA-001');
INSERT INTO project_tasks (task_name, project_id) VALUES ('Initial Setup', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration script initialized');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');

UPDATE users SET account_status = 'verified' WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_code = 'MA-001';
UPDATE project_tasks SET task_status = 'in_progress' WHERE task_name = 'Initial Setup';

GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO developer_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;