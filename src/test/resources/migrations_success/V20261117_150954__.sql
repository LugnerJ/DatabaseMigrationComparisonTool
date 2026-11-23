DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_executor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50) DEFAULT 'viewer',
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    department_code INT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    manager_id INT REFERENCES users(user_id),
    description TEXT,
    priority INT,
    is_template BOOLEAN DEFAULT FALSE,
    external_ref_id VARCHAR(100)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    assigned_to INT REFERENCES users(user_id),
    complexity_level INT,
    estimated_hours INT,
    task_notes TEXT,
    is_urgent BOOLEAN DEFAULT FALSE,
    creation_metadata VARCHAR(500)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    parent_comment_id INT,
    reaction_count INT DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT,
    role_in_project VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INT DEFAULT 1
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_executor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, UPDATE ON tasks TO task_executor;
GRANT SELECT, INSERT ON task_comments TO task_executor;
GRANT SELECT ON projects TO task_executor;
ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN oauth_id VARCHAR(255);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN last_updated_by INT;
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocked_by INT;
ALTER TABLE tasks ADD COLUMN progress_percentage INT;
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN department_id INT;
INSERT INTO users (username, email, role_name) VALUES ('admin_root', 'admin@sys.local', 'admin');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 50000.00);
INSERT INTO tasks (title, project_id) VALUES ('Initial Schema Setup', 1);
INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Schema migration started.', 1);
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Owner');