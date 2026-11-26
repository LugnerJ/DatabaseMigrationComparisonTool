DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    bio TEXT,
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    notification_prefs INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON system_users TO report_viewer;
GRANT SELECT ON users_metadata TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Infrastructure Deployment', 50000.00, 'PLANNING');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Setup', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');

ALTER TABLE system_users ADD COLUMN department_id INTEGER;
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN address_line1 VARCHAR(500);
ALTER TABLE system_users ADD COLUMN address_line2 VARCHAR(500);
ALTER TABLE system_users ADD COLUMN city VARCHAR(255);
ALTER TABLE system_users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN country_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100)[];
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN permissions_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_users_username ON system_users(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);