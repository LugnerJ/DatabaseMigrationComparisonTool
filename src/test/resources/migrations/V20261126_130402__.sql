DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    CONSTRAINT fk_user FOREIGN KEY(user_id) REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    key_name VARCHAR(100) NOT NULL,
    value_text TEXT,
    CONSTRAINT fk_project FOREIGN KEY(project_id) REFERENCES projects(project_id)
);

CREATE TABLE user_projects (
    rel_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    CONSTRAINT fk_u FOREIGN KEY(user_id) REFERENCES application_users(user_id),
    CONSTRAINT fk_p FOREIGN KEY(project_id) REFERENCES projects(project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_pt FOREIGN KEY(project_id) REFERENCES projects(project_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_t FOREIGN KEY(task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_u FOREIGN KEY(user_id) REFERENCES application_users(user_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task FOREIGN KEY(task_id) REFERENCES project_tasks(task_id),
    CONSTRAINT fk_user FOREIGN KEY(user_id) REFERENCES application_users(user_id)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 75000.00, 'PLANNED');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Design DB', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Implement Auth', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Setup Server', 1);
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('application_users', 'INSERT', 'admin_user');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Initial comment on design.');
INSERT INTO project_metadata (project_id, key_name, value_text) VALUES (1, 'env', 'prod');
INSERT INTO project_metadata (project_id, key_name, value_text) VALUES (2, 'env', 'dev');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE application_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_metadata ADD COLUMN data_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE application_users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE application_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_projects ADD COLUMN department_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN is_sensitive BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE application_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE project_metadata ADD COLUMN created_by VARCHAR(100);