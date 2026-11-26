DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    severity VARCHAR(20),
    message TEXT,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    origin_ip VARCHAR(45)
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO admin_user;

GRANT SELECT ON user_profiles TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_root', 'admin@sys.local', 'Main system administrator');
INSERT INTO projects (owner_id, project_name, description, status) VALUES (1, 'Alpha Project', 'Core infrastructure migration', 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Initial Database Setup', 1);
INSERT INTO system_logs (event_type, severity, message) VALUES ('INIT', 'INFO', 'System initialized successfully');

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN component_name VARCHAR(100);

INSERT INTO user_profiles (username, email) VALUES ('user_one', 'user1@sys.local');
INSERT INTO user_profiles (username, email) VALUES ('user_two', 'user2@sys.local');
INSERT INTO user_profiles (username, email) VALUES ('user_three', 'user3@sys.local');
INSERT INTO user_profiles (username, email) VALUES ('user_four', 'user4@sys.local');
INSERT INTO user_profiles (username, email) VALUES ('user_five', 'user5@sys.local');

INSERT INTO projects (owner_id, project_name) VALUES (2, 'Beta Project');
INSERT INTO projects (owner_id, project_name) VALUES (3, 'Gamma Project');
INSERT INTO projects (owner_id, project_name) VALUES (4, 'Delta Project');

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Design Phase');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Development Phase');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Testing Phase');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Review Phase');

INSERT INTO system_logs (event_type, message) VALUES ('QUERY', 'Executing heavy join query');
INSERT INTO system_logs (event_type, message) VALUES ('AUTH', 'User login attempt');
INSERT INTO system_logs (event_type, message) VALUES ('AUTH', 'User login success');
INSERT INTO system_logs (event_type, message) VALUES ('DISK', 'Storage usage report');

ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

INSERT INTO user_profiles (username, email) VALUES ('dev_one', 'dev1@sys.local');
INSERT INTO user_profiles (username, email) VALUES ('dev_two', 'dev2@sys.local');
INSERT INTO user_profiles (username, email) VALUES ('dev_three', 'dev3@sys.local');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Support');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Consultant');

INSERT INTO system_logs (event_type, severity, message) VALUES ('MAINTENANCE', 'WARNING', 'Cleanup task started');
INSERT INTO system_logs (event_type, severity, message) VALUES ('MAINTENANCE', 'INFO', 'Cleanup task completed');

ALTER TABLE user_profiles ADD COLUMN temp_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential_data TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;

INSERT INTO user_profiles (username, email) VALUES ('archive_bot', 'arch@sys.local');
INSERT INTO system_logs (event_type, message) VALUES ('LOG', 'Database vacuuming triggered');

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Refactoring core modules');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Updating documentation');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Unit tests writing');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Deployment configuration');

INSERT INTO system_logs (event_type, message) VALUES ('SYSTEM', 'Finalizing schema deployment')