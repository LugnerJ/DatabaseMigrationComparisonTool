DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50) DEFAULT 'draft',
    created_by_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    completed_at TIMESTAMP
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    log_level VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN temp_token VARCHAR(255);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(50) DEFAULT 'light';
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(50) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_logs ADD COLUMN user_triggered_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_memberships ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE project_memberships ADD COLUMN invite_token VARCHAR(255);
ALTER TABLE project_memberships ADD COLUMN status VARCHAR(50) DEFAULT 'active';
ALTER TABLE project_memberships ADD COLUMN last_access_time TIMESTAMP;
ALTER TABLE project_memberships ADD COLUMN comment_field TEXT;
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, owner_id) VALUES ('Initial Project', 1);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Initial Task');
INSERT INTO project_logs (project_id, log_message) VALUES (1, 'System initialized');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_log_created_at ON project_logs(created_at);
CREATE INDEX idx_membership_user_id ON project_memberships(user_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_logs_project_id ON project_logs(project_id);
CREATE INDEX idx_memberships_project_id ON project_memberships(project_id);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_tasks_completed ON project_tasks(is_completed);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_logs_level ON project_logs(log_level);
CREATE INDEX idx_memberships_status ON project_memberships(status);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_projects_budget ON projects(budget);