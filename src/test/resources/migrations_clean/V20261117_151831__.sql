DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_developer;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    account_status VARCHAR(20) DEFAULT 'verified'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    department VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    created_by VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER,
    status VARCHAR(20),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    severity VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_type VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users_profiles TO project_developer;
GRANT SELECT, UPDATE(task_status, completion_percentage, actual_hours) ON project_tasks TO project_developer;

INSERT INTO users_profiles (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users_profiles (username, email, role) VALUES ('dev_user', 'dev@corp.com', 'developer');

INSERT INTO projects (project_name, budget, status, priority) VALUES ('Alpha Project', 50000.00, 'active', 1);
INSERT INTO projects (project_name, budget, status, priority) VALUES ('Beta Project', 75000.00, 'planning', 2);

INSERT INTO project_tasks (project_id, title, description, deadline, severity, task_type) 
VALUES (1, 'Setup DB', 'Initialize the database schema', '2024-12-31 23:59:59', 'high', 'infra');

INSERT INTO project_tasks (project_id, title, description, deadline, severity, task_type) 
VALUES (1, 'API Design', 'Define endpoints', '2024-11-30 18:00:00', 'medium', 'dev');

INSERT INTO project_tasks (project_id, title, description, deadline, severity, task_type) 
VALUES (2, 'Research', 'Market analysis', '2025-01-15 09:00:00', 'low', 'research');

INSERT INTO project_tasks (project_id, title, description, deadline, severity, task_type) 
VALUES (2, 'Draft UI', 'Create wireframes', '2025-02-01 17:00:00', 'medium', 'design');

INSERT INTO project_tasks (project_id, title, description, deadline, severity, task_type) 
VALUES (1, 'Refactor', 'Clean code base', '2025-03-01 12:00:00', 'low', 'maintenance');

INSERT INTO project_members (project_id, user_id, role_in_project, is_lead) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_members (project_id, user_id, role_in_project, is_lead) VALUES (1, 2, 'Developer', FALSE);

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;

ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20)