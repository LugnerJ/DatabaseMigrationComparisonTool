DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    department VARCHAR(100),
    rank_level INTEGER DEFAULT 1,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    owner_id INTEGER REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending'
);

GRANT SELECT, INSERT, UPDATE ON app_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;

GRANT SELECT ON app_users TO report_viewer;
GRANT SELECT ON users_metadata TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Core Migration', 'Database structure update', 5000.00, 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Schema Setup', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Permissions Cleanup', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Validation', 8);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Tuning', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup Verification', 9);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Log Rotation Config', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Audit Trail Hookup', 7);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Index Optimization', 6);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cache Warmup', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment Script', 1);

ALTER TABLE app_users ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE app_users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE app_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE app_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE app_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;

ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(1024);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;

CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_status ON project_tasks(status);
CREATE INDEX idx_user_active ON app_users(is_active);
CREATE INDEX idx_project_category ON projects(category);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_metadata_dept ON users_metadata(department);
CREATE INDEX idx_project_title ON projects(title);