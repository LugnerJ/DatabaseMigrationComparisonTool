DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    bio TEXT,
    profile_picture_url TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    budget NUMERIC(15, 2),
    created_by_user_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to_user_id INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER,
    details TEXT
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO app_manager;

GRANT SELECT ON user_profiles TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON project_members TO app_analyst;
GRANT SELECT ON project_tasks TO app_analyst;
GRANT SELECT ON system_logs TO app_analyst;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@internal.com', 'System Administrator');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project Alpha', '2023-10-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project Beta', '2023-11-01', 75000.00);

INSERT INTO project_tasks (project_id, task_name, priority) SELECT project_id, 'Initial Setup', 5 FROM projects WHERE project_name = 'Migration Project Alpha';
INSERT INTO project_tasks (project_id, task_name, priority) SELECT project_id, 'Data Migration', 3 FROM projects WHERE project_name = 'Migration Project Alpha';
INSERT INTO project_tasks (project_id, task_name, priority) SELECT project_id, 'Validation', 2 FROM projects WHERE project_name = 'Migration Project Alpha';
INSERT INTO project_tasks (project_id, task_name, priority) SELECT project_id, 'Reporting', 1 FROM projects WHERE project_name = 'Migration Project Alpha';

INSERT INTO system_logs (event_type, details) VALUES ('AUTH_EVENT', 'New users created');
INSERT INTO system_logs (event_type, details) VALUES ('DB_INIT', 'Schema initialized');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Member');

UPDATE projects SET status = 'active' WHERE project_name LIKE 'Migration%';
UPDATE project_tasks SET completion_percentage = 100 WHERE is_completed = TRUE;
UPDATE user_profiles SET is_active = TRUE WHERE username = 'admin_user';

INSERT INTO system_logs (event_type, details, severity_level) VALUES ('UPDATE_EVENT', 'Updated project statuses', 'INFO');
INSERT INTO system_logs (event_type, details, severity_level) VALUES ('UPDATE_EVENT', 'Updated task completion stats', 'INFO');
INSERT INTO system_logs (event_type, details, severity_level) VALUES ('CONFIG_EVENT', 'Added new columns to system tables', 'WARN');

CREATE OR REPLACE FUNCTION update_timestamp() RETURNS TRIGGER AS $$ BEGIN NEW.last_login = CURRENT_TIMESTAMP; RETURN NEW; END; $$ LANGUAGE plpgsql;

INSERT INTO user_profiles (username, email) VALUES ('temp_user', 'temp@temp.com');
DELETE FROM user_profiles WHERE username = 'temp_user';
INSERT INTO system_logs (event_type, details) VALUES ('CLEANUP', 'Removed temporary users')