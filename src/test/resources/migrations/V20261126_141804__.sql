DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_user;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    birth_date DATE,
    department TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES system_users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    hours_allocated NUMERIC(5, 2)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;
GRANT SELECT ON system_users TO reporting_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_svc;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;
INSERT INTO system_users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Alpha', 'Initial migration project', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup Database', 'Configure initial schema', 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'User');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 8.5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started migration');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO projects (name, description, owner_id) VALUES ('Beta', 'Testing environment', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Test Task', 'Verify constraints', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 2, 4.0);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Verified');
INSERT INTO system_users (username, email) VALUES ('analyst', 'analyst@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Data', 'Analyst');
INSERT INTO projects (name, description, owner_id) VALUES ('Gamma', 'Reporting project', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Gen Reports', 'Prepare Q4', 3);
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Analyst');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 3, 12.0);
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Reporting ready');
ALTER TABLE system_users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE user_profiles ADD COLUMN contact_number TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;