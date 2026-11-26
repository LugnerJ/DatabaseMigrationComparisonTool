DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    login_count INT DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    tags VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT,
    action_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INT,
    change_payload TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_user;
GRANT SELECT, INSERT ON project_members TO service_user;
GRANT INSERT ON audit_logs TO service_user;
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@system.local', 'Primary system administrator');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'in-progress');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Setup', 10);
INSERT INTO audit_logs (user_id, action_type, target_table) VALUES (1, 'INSERT', 'projects');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN sensitivity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(100);
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_members ADD COLUMN permissions_mask INT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assignee ON tasks(assignee_id);
CREATE INDEX idx_logs_created ON audit_logs(created_at);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_logs_user ON audit_logs(user_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_completed ON tasks(is_completed);
CREATE INDEX idx_audit_table ON audit_logs(target_table);
CREATE INDEX idx_users_dept ON users(department);
CREATE INDEX idx_projects_date ON projects(start_date);
CREATE INDEX idx_tasks_priority ON tasks(severity_level);