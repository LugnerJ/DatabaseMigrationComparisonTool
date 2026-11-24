DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    department_code VARCHAR(10)
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_rating INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(500) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status_code VARCHAR(20) DEFAULT 'OPEN',
    effort_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_id INTEGER REFERENCES system_tasks(task_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users, user_profiles, project_metadata, project_members, system_tasks, task_comments, project_assignments TO app_admin;
GRANT SELECT ON system_users, user_profiles, project_metadata, project_members, system_tasks, task_comments, project_assignments TO app_reader;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location TEXT;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS urgency_score INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT TRUE;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO project_metadata (project_name, budget) VALUES ('Migration Alpha', 150000.00);
INSERT INTO system_tasks (task_title, description, effort_hours) VALUES ('Database Setup', 'Initialize the primary schema', 10);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');

INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@internal.corp');
INSERT INTO system_tasks (task_title, description, effort_hours) VALUES ('Write Documentation', 'Document the new schema structure', 5);

INSERT INTO system_users (username, email) VALUES ('support_user', 'support@internal.corp');
INSERT INTO project_metadata (project_name, budget) VALUES ('Support Portal', 5000.00);

INSERT INTO system_users (username, email) VALUES ('guest_user', 'guest@external.org');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'John', 'Doe');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial migration step completed successfully.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Still working on the markdown documentation.');

ALTER TABLE system_users RENAME TO user_directory;
ALTER TABLE user_directory RENAME COLUMN username TO login_handle;
ALTER TABLE project_metadata RENAME TO workspace_data;
ALTER TABLE workspace_data RENAME COLUMN project_name TO workspace_name;
ALTER TABLE system_tasks RENAME TO task_queue;
ALTER TABLE task_queue RENAME COLUMN task_title TO task_summary;

CREATE INDEX idx_user_login ON user_directory(login_handle);
CREATE INDEX idx_workspace_name ON workspace_data(workspace_name);
CREATE INDEX idx_task_status ON task_queue(status_code);
CREATE INDEX idx_task_due ON task_queue(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_profile_dept ON user_profiles(department_code);