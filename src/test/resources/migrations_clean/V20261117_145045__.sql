DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_title VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users, user_profiles, projects, tasks, task_comments, project_assignments TO application_manager;
GRANT SELECT ON system_users, user_profiles, projects, tasks, task_comments, project_assignments TO application_viewer;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@internal.com');
INSERT INTO projects (project_name, budget) VALUES ('Cloud Migration', 50000.00);
INSERT INTO projects (project_name, budget) VALUES ('Security Audit', 25000.00);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refactor Database Schema', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Optimize Queries', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Identify Vulnerabilities', 3, 60);
INSERT INTO project_assignments (project_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_title) VALUES (2, 2, 'Security Analyst');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Refactoring phase started.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Reviewing the schema changes.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Initial audit complete.');

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_system_users_username ON system_users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_priority ON tasks(priority);
CREATE INDEX idx_profiles_department ON user_profiles(department);
CREATE INDEX idx_assignments_role ON project_assignments(role_title);
CREATE INDEX idx_comments_timestamp ON task_comments(timestamp);
CREATE INDEX idx_users_active ON system_users(is_active);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_task_comments_user_id ON task_comments(user_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_system_users_email ON system_users(email);
CREATE INDEX idx_user_profiles_last_name ON user_profiles(last_name);
CREATE INDEX idx_project_assignments_assignment_id ON project_assignments(assignment_id);