DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    entity_type INTEGER,
    action_type VARCHAR(50),
    performed_by INTEGER REFERENCES users(id),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
GRANT SELECT, INSERT ON project_assignments TO application_user;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@internal.corp', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Initial Migration Project', 'Setup core database structure', 10000.00, 'active');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Define Schema', 'Create initial tables for the system', 1);
INSERT INTO audit_logs (entity_name, entity_type, action_type) VALUES ('users', 1, 'CREATE_USER');
INSERT INTO audit_logs (entity_name, entity_type, action_type) VALUES ('projects', 1, 'CREATE_PROJECT');
INSERT INTO audit_logs (entity_name, entity_type, action_type) VALUES ('tasks', 1, 'CREATE_TASK');
INSERT INTO audit_logs (entity_name, entity_type, action_type) VALUES ('task_comments', 1, 'CREATE_COMMENT');
INSERT INTO audit_logs (entity_name, entity_type, action_type) VALUES ('project_assignments', 1, 'ASSIGN_USER');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
UPDATE users SET login_count = 0 WHERE login_count IS NULL;
UPDATE projects SET status = 'active' WHERE status IS NULL;
UPDATE tasks SET priority = 1 WHERE priority IS NULL;
UPDATE task_comments SET is_flagged = FALSE WHERE is_flagged IS NULL;
UPDATE project_assignments SET access_level = 'read' WHERE access_level IS NULL;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
UPDATE users SET phone_number = '000-000-0000' WHERE phone_number IS NULL;
UPDATE tasks SET completion_percentage = 0 WHERE completion_percentage IS NULL;
UPDATE task_comments SET attachments_count = 0 WHERE attachments_count IS NULL;
UPDATE project_assignments SET is_lead = FALSE WHERE is_lead IS NULL;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN notify_on_update BOOLEAN;
UPDATE task_comments SET visibility_scope = 'public' WHERE visibility_scope IS NULL;
UPDATE project_assignments SET notify_on_update = TRUE WHERE notify_on_update IS NULL;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN expiry_date DATE;
UPDATE task_comments SET reaction_count = 0 WHERE reaction_count IS NULL;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
UPDATE task_comments SET edit_count = 0 WHERE edit_count IS NULL;
UPDATE project_assignments SET hours_allocated = 0 WHERE hours_allocated IS NULL;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN server_node VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance INTEGER;
UPDATE project_assignments SET security_clearance = 1 WHERE security_clearance IS NULL;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_permissions BOOLEAN;
UPDATE task_comments SET reply_count = 0 WHERE reply_count IS NULL;
UPDATE project_assignments SET override_permissions = FALSE WHERE override_permissions IS NULL;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN author_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN legacy_system_id VARCHAR(50);
UPDATE tasks SET complexity_score = 0 WHERE complexity_score IS NULL;
UPDATE audit_logs SET duration_ms = 0 WHERE duration_ms IS NULL;