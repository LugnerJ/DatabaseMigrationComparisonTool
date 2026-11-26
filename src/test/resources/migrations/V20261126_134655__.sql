DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    biography TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    account_status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20) DEFAULT 'private',
    tags TEXT[],
    category_id INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(500) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER DEFAULT 3,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    blocker_task_id INTEGER,
    complexity_score INTEGER DEFAULT 0,
    milestone_id INTEGER,
    phase_code VARCHAR(20)
);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;
INSERT INTO users (username, email, biography) VALUES ('admin', 'admin@system.local', 'Primary system administrator account');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Initial Migration Project', 'Setup of the system architecture', 10000.00);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Verify schema structure', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Validate user permissions', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Test connection strings', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Configure logging', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Setup monitoring', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Import master data', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Cleanup temporary files', 4);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Initialize security policy', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Build indexes', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Verify backup procedures', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Sanitize input fields', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Optimize queries', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Enable audit logging', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Perform security scan', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Publish documentation', 5);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Review access logs', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Finalize release', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Archive old data', 4);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Check database integrity', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Sync time settings', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Reset password policy', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Update firewall rules', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Install monitoring agent', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Verify cluster state', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Cleanup migration scripts', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Verify user roles', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Test email notifications', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Configure file storage', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Apply patches', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Final system check', 1);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;