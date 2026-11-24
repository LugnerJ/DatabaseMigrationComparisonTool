DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS migration_user;
CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE ROLE migration_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_type VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    hours_allocated INTEGER,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    log_level VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO user_profiles (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 100000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 50000.00, 'planned');
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT, INSERT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_assignments ADD COLUMN status VARCHAR(20);
INSERT INTO project_members (project_id, user_id, role_type) SELECT p.project_id, u.user_id, 'Lead' FROM projects p, user_profiles u WHERE p.project_name = 'Alpha' AND u.username = 'admin';
INSERT INTO project_logs (project_id, log_message, log_level) VALUES (1, 'System initialized', 'INFO');
INSERT INTO project_logs (project_id, log_message, log_level) VALUES (1, 'User joined', 'DEBUG');
INSERT INTO project_logs (project_id, log_message, log_level) VALUES (1, 'Budget updated', 'WARN');
INSERT INTO project_logs (project_id, log_message, log_level) VALUES (2, 'Project created', 'INFO');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'Database Schema Design', 1, 'Define core tables and relations');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (1, 'API Implementation', 2, 'Create REST endpoints');
INSERT INTO project_tasks (project_id, task_name, priority, description) VALUES (2, 'Frontend Mockups', 3, 'Design UI components');
INSERT INTO task_assignments (task_id, user_id, hours_allocated, status) VALUES (1, 1, 40, 'in_progress');
INSERT INTO task_assignments (task_id, user_id, hours_allocated, status) VALUES (2, 1, 20, 'pending');
ALTER TABLE user_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_logs ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE user_profiles SET is_active = TRUE WHERE username = 'admin';
UPDATE project_tasks SET priority = 1 WHERE priority IS NULL;
UPDATE task_assignments SET status = 'completed' WHERE hours_allocated < 10;
CREATE VIEW active_users AS SELECT username, email FROM user_profiles WHERE is_active = TRUE;
CREATE VIEW high_priority_tasks AS SELECT task_name, priority FROM project_tasks WHERE priority < 2;
INSERT INTO project_logs (project_id, log_message, log_level) SELECT project_id, 'Audit entry for ' || project_name, 'NOTICE' FROM projects;
INSERT INTO project_logs (project_id, log_message, log_level) VALUES (2, 'Cleaning up old logs', 'INFO');
GRANT SELECT ON active_users TO analyst_role;
GRANT SELECT ON high_priority_tasks TO analyst_role;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_assignments ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE user_profiles ALTER COLUMN email SET DEFAULT 'no-reply@system.com';
ALTER TABLE project_logs ALTER COLUMN log_level SET DEFAULT 'INFO';
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT (CURRENT_TIMESTAMP + INTERVAL '7 days');
ALTER TABLE task_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_logs ADD COLUMN processed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
INSERT INTO project_logs (project_id, log_message, log_level) VALUES (1, 'Final sync', 'INFO');