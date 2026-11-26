DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    location VARCHAR(150),
    theme_preference VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    performed_by INTEGER REFERENCES app_users(user_id),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    raw_payload TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Complex Database Migration', 50000.00);

INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) 
SELECT project_id, 'Setup Architecture', 'Define initial schema for migration', 40 
FROM projects WHERE project_name = 'Migration Project';

INSERT INTO user_profiles (user_id, first_name, last_name, bio) 
SELECT user_id, 'System', 'Administrator', 'Primary cluster manager' 
FROM app_users WHERE username = 'admin_user';

INSERT INTO audit_logs (event_name, performed_by, raw_payload)
VALUES ('Initialization', (SELECT user_id FROM app_users LIMIT 1), 'Database initialization sequence completed');

CREATE INDEX idx_user_username ON app_users(username);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_task_assigned_to ON project_tasks(assigned_to);

ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN access_key UUID DEFAULT gen_random_uuid();
ALTER TABLE app_users ADD COLUMN security_pin INTEGER;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT DEFAULT 0.0;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';

UPDATE projects SET status = 'active' WHERE project_name = 'Migration Project';
UPDATE app_users SET account_status = 'verified' WHERE username = 'admin_user';
UPDATE project_tasks SET status = 'in_progress' WHERE task_title = 'Setup Architecture';

INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours)
VALUES ((SELECT project_id FROM projects LIMIT 1), 'Write Migration Scripts', 'Create 100+ lines of SQL', 80);

INSERT INTO audit_logs (event_name, performed_by, raw_payload)
VALUES ('Batch Update', (SELECT user_id FROM app_users LIMIT 1), 'Updated system metadata and project statuses');

COMMENT ON TABLE app_users IS 'Core user records';
COMMENT ON TABLE projects IS 'Active enterprise projects';
COMMENT ON TABLE audit_logs IS 'System activity and security trail';

CREATE VIEW active_projects_view AS SELECT * FROM projects WHERE status = 'active';
CREATE VIEW user_audit_view AS SELECT u.username, a.event_name, a.event_timestamp FROM app_users u JOIN audit_logs a ON u.user_id = a.performed_by;

INSERT INTO audit_logs (event_name, performed_by, raw_payload)
VALUES ('View Creation', (SELECT user_id FROM app_users LIMIT 1), 'Standard views initialized');

-- Final Verification Placeholder
SELECT COUNT(*) FROM app_users;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM audit_logs;