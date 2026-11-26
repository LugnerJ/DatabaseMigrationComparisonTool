DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_worker;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    bio TEXT,
    birth_date DATE,
    department VARCHAR(50),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES system_users(user_id),
    description TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE system_users TO app_worker;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_worker;
GRANT SELECT ON TABLE projects TO app_worker;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE system_users_user_id_seq TO app_worker;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO app_worker;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email) VALUES ('worker_user', 'worker@corp.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Transition', '2023-06-01', 120000.00);
INSERT INTO user_profiles (user_id, bio, department) VALUES (1, 'System Administrator', 'IT');
INSERT INTO user_profiles (user_id, bio, department) VALUES (2, 'Junior Developer', 'Development');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Schema Migration', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'AWS Setup', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Data Transfer', 2, 2);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(10);
UPDATE system_users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE projects SET complexity_score = 5 WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Database Design';
UPDATE user_profiles SET internal_id = 'IT-001' WHERE user_id = 1;
INSERT INTO system_users (username, email) VALUES ('temp_user_1', 't1@test.com');
INSERT INTO system_users (username, email) VALUES ('temp_user_2', 't2@test.com');
INSERT INTO system_users (username, email) VALUES ('temp_user_3', 't3@test.com');
INSERT INTO system_users (username, email) VALUES ('temp_user_4', 't4@test.com');
INSERT INTO system_users (username, email) VALUES ('temp_user_5', 't5@test.com');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Review Documentation', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Update Security', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Audit Logs', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Monitor Performance', 1);
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Migration Alpha';
UPDATE projects SET status = 'pending' WHERE project_name = 'Cloud Transition';
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO user_profiles (user_id, bio, department) VALUES (3, 'Guest', 'Temp');
INSERT INTO user_profiles (user_id, bio, department) VALUES (4, 'Guest', 'Temp');
INSERT INTO user_profiles (user_id, bio, department) VALUES (5, 'Guest', 'Temp');
UPDATE system_users SET is_active = FALSE WHERE username LIKE 'temp_user%';
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Cleanup');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Shutdown');
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE system_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
UPDATE projects SET budget = budget * 1.1 WHERE status = 'in-progress';
UPDATE project_tasks SET priority = priority + 1 WHERE priority < 5;
INSERT INTO system_users (username, email) VALUES ('maintenance', 'maint@sys.com');
INSERT INTO user_profiles (user_id, bio) VALUES (6, 'Maintenance Service');
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE projects RENAME COLUMN budget TO funding;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;
ALTER TABLE project_tasks RENAME COLUMN due_date TO deadline;
UPDATE projects SET title = UPPER(title);
UPDATE project_tasks SET summary = INITCAP(summary);
INSERT INTO system_users (username, email) VALUES ('backup_admin', 'bak@sys.com');
INSERT INTO user_profiles (user_id, bio) VALUES (7, 'Backup Manager');
INSERT INTO project_tasks (project_id, summary) VALUES (1, 'Verify integrity');
INSERT INTO project_tasks (project_id, summary) VALUES (2, 'Archive files');
UPDATE projects SET status = 'completed' WHERE title = 'MIGRATION ALPHA';
UPDATE project_tasks SET completed = TRUE WHERE summary = 'Database Design';
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN last_ip VARCHAR(45);
UPDATE system_users SET login_attempts = 0;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
UPDATE project_members SET hours_logged = 10 WHERE role = 'Lead';
UPDATE project_members SET hours_logged = 5 WHERE role = 'Developer';
ALTER TABLE projects ADD COLUMN region VARCHAR(50) DEFAULT 'Global';
UPDATE projects SET region = 'EMEA' WHERE title = 'CLOUD TRANSITION';
UPDATE projects SET region = 'APAC' WHERE title = 'MIGRATION ALPHA';
INSERT INTO system_users (username, email) VALUES ('audit_bot', 'audit@bot.com');
INSERT INTO user_profiles (user_id, bio) VALUES (8, 'Automated Audit');
ALTER TABLE system_users ADD COLUMN system_role VARCHAR(20) DEFAULT 'standard';
UPDATE system_users SET system_role = 'admin' WHERE username = 'admin_user';
UPDATE system_users SET system_role = 'worker' WHERE username = 'worker_user';