DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_tasks TO readonly_user;
GRANT SELECT ON task_comments TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;

ALTER TABLE users ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE users ADD COLUMN IF NOT EXISTS external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS session_token VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN IF NOT EXISTS date_format VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level VARCHAR(50);

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'active');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Initial Database Setup');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Migration script executed successfully.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Owner');

INSERT INTO users (username, email, bio) VALUES ('guest', 'guest@system.local', 'Guest User');
INSERT INTO projects (project_name, status) VALUES ('Research Project', 'planned');
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Literature Review');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Starting the review process.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Researcher');

INSERT INTO users (username, email, bio) VALUES ('manager', 'manager@system.local', 'Operations Manager');
INSERT INTO projects (project_name, status) VALUES ('Infrastructure Upgrade', 'active');
INSERT INTO project_tasks (project_id, task_title) VALUES (3, 'Hardware Procurement');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Approved budget for Q3.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'Lead');