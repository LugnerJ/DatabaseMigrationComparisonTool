DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    profile_bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by INTEGER REFERENCES users(user_id),
    change_details TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER,
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE
);
INSERT INTO users (username, email, profile_bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, profile_bio) VALUES ('project_manager', 'pm@corp.com', 'Lead Project Manager');
INSERT INTO users (username, email, profile_bio) VALUES ('developer_one', 'dev1@corp.com', 'Senior Developer');
INSERT INTO users (username, email, profile_bio) VALUES ('developer_two', 'dev2@corp.com', 'Junior Developer');
INSERT INTO users (username, email, profile_bio) VALUES ('guest_user', 'guest@corp.com', 'Temporary Access');
INSERT INTO projects (title, description, budget, status) VALUES ('Alpha Project', 'Core system migration', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (title, description, budget, status) VALUES ('Beta Project', 'UI overhaul', 25000.00, 'PLANNED');
INSERT INTO projects (title, description, budget, status) VALUES ('Gamma Project', 'Security update', 10000.00, 'COMPLETED');
INSERT INTO projects (title, description, budget, status) VALUES ('Delta Project', 'Cloud integration', 75000.00, 'IN_PROGRESS');
INSERT INTO tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Database Schema Setup', 'Define tables and relationships', 10);
INSERT INTO tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'User Auth Module', 'Implement JWT tokens', 20);
INSERT INTO tasks (project_id, task_name, task_description, estimated_hours) VALUES (2, 'Design System', 'Create components', 40);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup looks good.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on the authentication flow.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Refactoring the button components.');
INSERT INTO audit_logs (table_name, action_type, performed_by, change_details) VALUES ('projects', 'INSERT', 1, 'Created Alpha Project');
INSERT INTO audit_logs (table_name, action_type, performed_by, change_details) VALUES ('tasks', 'INSERT', 2, 'Added task to Alpha Project');
INSERT INTO audit_logs (table_name, action_type, performed_by, change_details) VALUES ('users', 'UPDATE', 1, 'Updated user profile');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Lead Dev');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 4, 'Designer');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 3, 100);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (2, 4, 50);
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_value VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET version_tag = 'v1.0.0' WHERE title = 'Alpha Project';
UPDATE tasks SET priority_value = 'High' WHERE task_name = 'Database Schema Setup';
UPDATE project_members SET security_clearance = 5 WHERE role_name = 'Manager';
UPDATE audit_logs SET severity_level = 'LOW';