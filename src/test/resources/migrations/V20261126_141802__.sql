DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(50),
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 1
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON system_users TO report_viewer;
GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@enterprise.internal');
INSERT INTO system_users (username, email) VALUES ('dev_lead', 'lead@enterprise.internal');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Administrator', 'IT');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (2, 'Technical', 'Lead', 'Engineering');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Infrastructure', 125000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Data Analytics Engine', 85000.00, 'in-progress');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Migration Scripting', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Audit', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Provisioning', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Refining entity constraints.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Script generation in progress.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Compliance check pending.');
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 3);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 4);
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE status = 'active';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Schema Design';
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%urgent%';
INSERT INTO system_users (username, email) VALUES ('tester_01', 'test@enterprise.internal');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (3, 'Quality', 'Assurance', 'Testing');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Tester');
DELETE FROM task_comments WHERE comment_id NOT IN (SELECT MAX(comment_id) FROM task_comments GROUP BY task_id);
UPDATE project_tasks SET priority = 1 WHERE title = 'Security Audit';
INSERT INTO system_users (username, email) VALUES ('guest_user', 'guest@enterprise.internal');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (4, 'Guest', 'Account', 'External');