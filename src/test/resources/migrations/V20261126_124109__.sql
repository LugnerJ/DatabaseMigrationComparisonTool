DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_worker;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    job_title VARCHAR(100),
    phone_number VARCHAR(50),
    office_location VARCHAR(100),
    years_of_experience INTEGER,
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    status VARCHAR(50),
    priority_level INTEGER,
    manager_id INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(20),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO task_worker;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_worker;
GRANT SELECT, INSERT, UPDATE ON task_comments TO task_worker;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN password_salt VARCHAR(128);
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
INSERT INTO users (username, email, full_name, department, job_title) VALUES ('admin', 'admin@corp.com', 'Admin User', 'IT', 'Administrator');
INSERT INTO projects (project_name, budget, status, priority_level) VALUES ('Alpha migration', 50000.00, 'in-progress', 1);
INSERT INTO tasks (project_id, task_title, status, priority) VALUES (1, 'Setup DB', 'pending', 'high');
UPDATE projects SET status = 'active' WHERE project_name = 'Alpha migration';
UPDATE tasks SET status = 'in-progress' WHERE task_title = 'Setup DB';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup started');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');
-- Metadata management placeholders
CREATE TABLE schema_version_history (
    version_id SERIAL PRIMARY KEY,
    version_number VARCHAR(20),
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    applied_by VARCHAR(100),
    description TEXT
);
INSERT INTO schema_version_history (version_number, applied_by, description) VALUES ('1.0.0', 'migration_script', 'Initial enterprise structure migration');
CREATE TABLE system_audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(100),
    record_id INTEGER
);
INSERT INTO system_audit_log (event_type, performed_by, table_affected) VALUES ('DATABASE_INITIALIZATION', 'system', 'all');