DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE users_profiles ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users_profiles TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Schema Design', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Audit', 9);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Integration', 8);

ALTER TABLE users_profiles ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;

ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_tag VARCHAR(20);

CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);

GRANT USAGE, SELECT ON SEQUENCE users_profiles_user_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE project_members_membership_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO developer_user;

ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_by_user INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_id VARCHAR(100);

ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN sync_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN organization_id INTEGER;