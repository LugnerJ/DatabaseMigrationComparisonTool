DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(200),
    preferred_language VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    user_id INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON user_profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;
GRANT SELECT, INSERT ON audit_logs TO app_user_write;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;

INSERT INTO users (username, email, phone_number, department) VALUES ('admin', 'admin@corp.com', '123456789', 'IT');
INSERT INTO users (username, email, phone_number, department) VALUES ('manager', 'mgr@corp.com', '987654321', 'HR');
INSERT INTO projects (project_name, budget, status) VALUES ('System Migration', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Hardware Upgrade', 25000.00, 'pending');
INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'System Administrator', 'New York');
INSERT INTO user_profiles (user_id, bio, location) VALUES (2, 'HR Lead', 'San Francisco');

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Initial Database Setup', 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Review Security Policy', 2, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Order Servers', 1, 10);

INSERT INTO project_assignments (project_id, user_id, role_name, access_level) VALUES (1, 1, 'Lead Dev', 'SuperUser');
INSERT INTO project_assignments (project_id, user_id, role_name, access_level) VALUES (2, 2, 'Coordinator', 'ReadWrite');

INSERT INTO audit_logs (event_name, affected_table, user_id) VALUES ('InitMigration', 'all', 1);

UPDATE projects SET status = 'active' WHERE project_name = 'Hardware Upgrade';
UPDATE user_profiles SET location = 'Remote' WHERE user_id = 2;
UPDATE users SET is_active = FALSE WHERE username = 'deprecated_user';

INSERT INTO audit_logs (event_name, affected_table, user_id) VALUES ('UpdateData', 'projects', 1);
INSERT INTO audit_logs (event_name, affected_table, user_id) VALUES ('UpdateData', 'user_profiles', 1);

CREATE TABLE archive_users AS SELECT * FROM users WHERE is_active = FALSE;
CREATE TABLE archive_projects AS SELECT * FROM projects WHERE status = 'completed';

INSERT INTO audit_logs (event_name, affected_table, user_id) VALUES ('ArchiveTasks', 'users', 1);
INSERT INTO audit_logs (event_name, affected_table, user_id) VALUES ('ArchiveTasks', 'projects', 1);

UPDATE projects SET budget = budget * 1.10 WHERE status = 'active';
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE priority = 1;

INSERT INTO audit_logs (event_name, affected_table, user_id) VALUES ('BudgetAdjustment', 'projects', 1);
INSERT INTO audit_logs (event_name, affected_table, user_id) VALUES ('TaskExtension', 'project_tasks', 1);

GRANT USAGE ON SCHEMA public TO app_user_read;
GRANT USAGE ON SCHEMA public TO app_user_write;