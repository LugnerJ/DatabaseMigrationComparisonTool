DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    department_code VARCHAR(20),
    version_label VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    category VARCHAR(100),
    is_milestone BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100)
);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@internal.corp', 'System Administrator');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha Project', 'Core Infrastructure migration', 50000.00);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Setup DB', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Configure Networking', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Deployment', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Performance Audit', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Security Hardening', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Training', 8);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Validation', 12);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Logging Setup', 6);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Monitoring Setup', 7);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Backup Strategy', 4);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Load Testing', 14);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Documentation', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'API Integration', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'UI Improvements', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Quality Assurance', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Legacy Support', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Client Onboarding', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Environment Sync', 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Code Review', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Dependency Update', 8);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20)