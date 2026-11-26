DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE
);
ALTER TABLE system_users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE system_users ADD COLUMN system_role VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE ON system_users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
INSERT INTO system_users (username, email, system_role) VALUES ('admin_sys', 'admin@corp.com', 'super');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('System Refactor', 75000.00, 'planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Audit', 25000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Sync', 100000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Legacy Cleanup', 15000.00, 'completed');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Design DB Schema', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Execute Migrations', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Review Code', 2, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Analyze Logs', 3, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (4, 'Setup S3', 1, 50);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (5, 'Archive Data', 4, 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase setup');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Applying scripts');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Code review in progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Auditing completed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Syncing nodes');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Cleanup successful');