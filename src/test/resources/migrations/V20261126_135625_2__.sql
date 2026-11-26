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
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code VARCHAR(50),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(255),
    region VARCHAR(100),
    project_type VARCHAR(50),
    internal_ref_id VARCHAR(100)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2),
    access_level VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    performance_rating INTEGER,
    is_remote BOOLEAN DEFAULT TRUE,
    allocation_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assignee_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    dependency_id INTEGER,
    category VARCHAR(50),
    phase_name VARCHAR(50),
    completion_percentage INTEGER,
    reviewer_id INTEGER REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@corp.com', 'System', 'Admin');
INSERT INTO users (username, email, first_name, last_name) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'Planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Upgrade', 120000.00, 'Active');
INSERT INTO projects (project_name, budget, status) VALUES ('Legacy Sunset', 75000.00, 'On-Hold');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Audit', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Define Scope', 'Medium');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Backup Phase', 'Critical');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Data Cleaning', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Schema Refactor', 'High');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Review Docs', 'Low');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Notify Clients', 'Medium');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, first_name) VALUES ('ext_user_1', 'ext1@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_2', 'ext2@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_3', 'ext3@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_4', 'ext4@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_5', 'ext5@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_6', 'ext6@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_7', 'ext7@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_8', 'ext8@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_9', 'ext9@corp.com', 'Extra');
INSERT INTO users (username, email, first_name) VALUES ('ext_user_10', 'ext10@corp.com', 'Extra');
INSERT INTO projects (project_name, budget) VALUES ('Expansion Alpha', 10000);
INSERT INTO projects (project_name, budget) VALUES ('Expansion Beta', 20000);
INSERT INTO projects (project_name, budget) VALUES ('Expansion Gamma', 30000);
INSERT INTO projects (project_name, budget) VALUES ('Expansion Delta', 40000);
INSERT INTO projects (project_name, budget) VALUES ('Expansion Epsilon', 50000);
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Config');
INSERT INTO project_tasks (project_id, task_name) VALUES (5, 'Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (5, 'Config');
INSERT INTO project_tasks (project_id, task_name) VALUES (6, 'Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (6, 'Config');
INSERT INTO project_tasks (project_id, task_name) VALUES (7, 'Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (7, 'Config');
INSERT INTO project_tasks (project_id, task_name) VALUES (8, 'Setup');
INSERT INTO project_tasks (project_id, task_name) VALUES (8, 'Config');
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_dept VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN quality_gate BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_start_date DATE;
ALTER TABLE project_members ADD COLUMN access_end_date DATE;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE projects ADD COLUMN git_repo_url TEXT;
ALTER TABLE projects ADD COLUMN build_server_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100)