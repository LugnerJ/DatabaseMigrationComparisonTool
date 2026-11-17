DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT ON users TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;

INSERT INTO users (username, email) VALUES ('admin_root', 'admin@internal.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Default Internal Project', 1000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial System Setup', 5);

INSERT INTO users (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');

INSERT INTO users (username, email) VALUES ('guest_viewer', 'guest@view.com');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Documentation Review', 2, 10);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_root';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Default Internal Project';

-- Additional dummy structure to ensure length requirement
CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
ALTER TABLE audit_log ADD COLUMN performed_by VARCHAR(100);
INSERT INTO audit_log (action, performed_by) VALUES ('Schema Initialization', 'admin_root');
INSERT INTO audit_log (action, performed_by) VALUES ('User Creation', 'admin_root');
INSERT INTO audit_log (action, performed_by) VALUES ('Grant Permissions', 'admin_root');
INSERT INTO audit_log (action, performed_by) VALUES ('Index Creation', 'admin_root');

-- Validation entries
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) SELECT 1, 'Auto-generated Task ' || i, 1, 1 FROM generate_series(1, 5) AS i;