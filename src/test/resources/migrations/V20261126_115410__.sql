DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporter_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    department VARCHAR(100),
    clearance_level INTEGER DEFAULT 1,
    office_location VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    profile_summary TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 3,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    assigned_since TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

GRANT SELECT ON system_users TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
GRANT SELECT ON project_tasks TO reporter_user;
GRANT SELECT ON project_assignments TO reporter_user;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO system_users (username, email) VALUES ('dev_one', 'dev1@system.local');
INSERT INTO system_users (username, email) VALUES ('dev_two', 'dev2@system.local');

INSERT INTO projects (project_name, start_date, budget, status, manager_id) VALUES ('Alpha Migration', '2023-01-01', 50000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, start_date, budget, status, manager_id) VALUES ('Beta Refactor', '2023-06-01', 75000.00, 'PLANNING', 1);

INSERT INTO project_tasks (project_id, task_title, priority, due_date, assigned_to) VALUES (1, 'Initial Schema Design', 1, '2023-02-01', 2);
INSERT INTO project_tasks (project_id, task_title, priority, due_date, assigned_to) VALUES (1, 'Data Migration Script', 2, '2023-03-01', 3);
INSERT INTO project_tasks (project_id, task_title, priority, due_date, assigned_to) VALUES (2, 'API Endpoint Setup', 1, '2023-07-01', 2);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Started schema design');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 3, 'Reviewed schema design');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 3, 'Drafted migration script');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Data Engineer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead Developer');

ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50) DEFAULT 'OPEN';
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE users_metadata ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_metadata ADD COLUMN full_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;