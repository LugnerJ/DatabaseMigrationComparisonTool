DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_user;
CREATE ROLE manager_role;
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO editor_user;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(512),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    department VARCHAR(100),
    employee_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    points INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_category VARCHAR(100),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS notification_settings VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
INSERT INTO users_profiles (username, email, department) VALUES ('admin_user', 'admin@company.com', 'IT');
INSERT INTO projects (name, project_code, status, budget) VALUES ('Migration Alpha', 'MIG-001', 'ACTIVE', 50000.00);
INSERT INTO project_tasks (project_id, title, status, points) VALUES (1, 'Initial Schema Design', 'DONE', 5);
INSERT INTO project_tasks (project_id, title, status, points) VALUES (1, 'Data Migration Script', 'IN_PROGRESS', 10);
INSERT INTO project_tasks (project_id, title, status, points) VALUES (1, 'Security Review', 'PENDING', 8);
INSERT INTO project_tasks (project_id, title, status, points) VALUES (1, 'UAT Testing', 'PENDING', 12);
INSERT INTO project_tasks (project_id, title, status, points) VALUES (1, 'Production Rollout', 'PENDING', 20);
UPDATE project_tasks SET actual_hours = 4.5 WHERE title = 'Initial Schema Design';
UPDATE users_profiles SET bio = 'Lead Database Architect' WHERE username = 'admin_user';
UPDATE projects SET description = 'Main database infrastructure migration' WHERE project_code = 'MIG-001';
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(255)
);
INSERT INTO audit_log (action_type, table_name, username) VALUES ('CREATE_TABLE', 'project_tasks', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('GRANT_PERMISSIONS', 'ALL', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('CREATE_USER', 'editor_user', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('INSERT_DATA', 'projects', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('UPDATE_DATA', 'project_tasks', 'admin_user');
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS capacity_percentage INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS slack_handle VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurring_schedule VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified BOOLEAN DEFAULT FALSE;
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Owner', TRUE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Developer', FALSE);
UPDATE projects SET risk_level = 'LOW' WHERE project_code = 'MIG-001';
UPDATE users_profiles SET office_location = 'New York' WHERE username = 'admin_user';
UPDATE project_tasks SET qa_verified = TRUE WHERE title = 'Initial Schema Design';
INSERT INTO audit_log (action_type, table_name, username) VALUES ('ALTER_TABLE', 'project_tasks', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('ALTER_TABLE', 'projects', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('ALTER_TABLE', 'project_members', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('ALTER_TABLE', 'users_profiles', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('INSERT_DATA', 'project_members', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('UPDATE_DATA', 'projects', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('UPDATE_DATA', 'users_profiles', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('UPDATE_DATA', 'project_tasks', 'admin_user');
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS labels VARCHAR(255)[];
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS skills VARCHAR(255)[];
UPDATE projects SET tags = ARRAY['infrastructure', 'database', 'migration'] WHERE project_code = 'MIG-001';
UPDATE project_tasks SET labels = ARRAY['urgent', 'refactoring'] WHERE title = 'Data Migration Script';
UPDATE users_profiles SET skills = ARRAY['postgresql', 'python', 'bash'] WHERE username = 'admin_user';
INSERT INTO audit_log (action_type, table_name, username) VALUES ('UPDATE_DATA', 'projects', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('UPDATE_DATA', 'project_tasks', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('UPDATE_DATA', 'users_profiles', 'admin_user');
INSERT INTO audit_log (action_type, table_name, username) VALUES ('SYSTEM_READY', 'ALL', 'system');