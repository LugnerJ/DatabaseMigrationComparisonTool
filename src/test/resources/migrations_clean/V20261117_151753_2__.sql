DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_role VARCHAR(20) DEFAULT 'user',
    phone_number VARCHAR(20),
    department VARCHAR(50),
    office_location VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    budget DECIMAL(15, 2),
    client_name VARCHAR(100),
    priority INTEGER DEFAULT 1,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'todo',
    priority VARCHAR(10) DEFAULT 'medium',
    estimated_hours DECIMAL(6, 2),
    actual_hours DECIMAL(6, 2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_type VARCHAR(50),
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT INSERT, UPDATE ON task_comments TO developer_user;
INSERT INTO users (username, email, full_name, user_role) VALUES ('admin_user', 'admin@example.com', 'System Admin', 'admin');
INSERT INTO projects (project_name, budget, status, manager_id) VALUES ('Alpha Project', 50000.00, 'active', 1);
INSERT INTO project_tasks (project_id, task_name, status, priority) VALUES (1, 'Design Phase', 'in-progress', 'high');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial design review started');
INSERT INTO project_assignments (user_id, project_id, assignment_type) VALUES (1, 1, 'Project Manager');
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS language_pref VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tag_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS jira_ticket_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_tag VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score DECIMAL(3, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billable_rate DECIMAL(10, 2);
INSERT INTO users (username, email, full_name, user_role) VALUES ('dev1', 'dev1@example.com', 'Developer One', 'dev');
INSERT INTO project_tasks (project_id, task_name, status, priority, assigned_to) VALUES (1, 'Backend API setup', 'todo', 'critical', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET priority = 'high' WHERE task_id = 2;
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Setting up base routes');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
INSERT INTO users (username, email, full_name) VALUES ('tester1', 'test@test.com', 'Test User');
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 15000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Tester');
UPDATE projects SET budget = budget + 5000 WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Manual Testing');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'First round of testing passed');
ALTER TABLE users ADD COLUMN IF NOT EXISTS password_expiry DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name) VALUES ('observer1', 'obs@org.com', 'External Observer');
INSERT INTO project_assignments (user_id, project_id, assignment_type) VALUES (4, 1, 'Auditor');