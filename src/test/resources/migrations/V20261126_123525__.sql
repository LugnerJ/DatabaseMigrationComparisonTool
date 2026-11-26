DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_audit_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    changed_by INT REFERENCES users(user_id),
    change_type VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    capacity_percentage INT DEFAULT 100,
    allocation_start DATE,
    allocation_end DATE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_audit_logs TO developer_user;
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO projects (project_name, budget) VALUES ('Alpha Project', 50000.00);
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 75000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Database Schema', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'API Design', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the implementation.');
INSERT INTO task_audit_logs (task_id, changed_by, change_type, new_value) VALUES (1, 1, 'status', 'in-progress');
CREATE INDEX idx_task_status ON tasks(status);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_audit_logs_task ON task_audit_logs(task_id);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_project_members_project ON project_members(project_id);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN project_role VARCHAR(100);
ALTER TABLE task_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocking_task_id INT REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE projects ADD COLUMN company_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reference_url TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN quality_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INT REFERENCES tasks(task_id);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN last_access TIMESTAMP;
ALTER TABLE task_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INT;
ALTER TABLE projects ADD COLUMN primary_contact_id INT REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN location_id INT;
ALTER TABLE tasks ADD COLUMN category_id INT;
ALTER TABLE project_members ADD COLUMN job_title VARCHAR(100);
ALTER TABLE task_audit_logs ADD COLUMN details_json TEXT;
ALTER TABLE projects ADD COLUMN legal_terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN sensitivity_level INT DEFAULT 0;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light'