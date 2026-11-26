DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@example.com', 'Developer One');

INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Database architecture overhaul', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Beta', 'Cloud transition', 75000.00);

INSERT INTO tasks (project_id, assigned_to, title, status, priority) VALUES (1, 2, 'Setup schema', 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, assigned_to, title, status, priority) VALUES (1, 2, 'Define constraints', 'OPEN', 2);
INSERT INTO tasks (project_id, assigned_to, title, status, priority) VALUES (2, 2, 'Export data', 'OPEN', 1);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

UPDATE projects SET priority_level = 5 WHERE project_name = 'Migration Alpha';
UPDATE tasks SET estimated_hours = 10 WHERE status = 'IN_PROGRESS';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (event_name) SELECT 'User initialized' FROM users;
INSERT INTO audit_log (event_name) SELECT 'Project initialized' FROM projects;

ALTER TABLE users ALTER COLUMN full_name SET DEFAULT 'Unknown User';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'OPEN';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Owner');

DELETE FROM audit_log WHERE log_id < 0;

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN department VARCHAR(50);

UPDATE projects SET department = 'IT' WHERE project_id > 0;
UPDATE tasks SET complexity_score = 3 WHERE priority = 1;

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';

CREATE TABLE configuration (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO configuration (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO configuration (config_key, config_value) VALUES ('timeout', '30');

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);

UPDATE projects SET version_code = 'v1.0.0' WHERE project_id = 1;
UPDATE projects SET version_code = 'v0.9.5' WHERE project_id = 2;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);

INSERT INTO audit_log (event_name) VALUES ('Schema migration completed');

CREATE TABLE feature_flags (
    flag_id SERIAL PRIMARY KEY,
    flag_name VARCHAR(50),
    is_enabled BOOLEAN
);

INSERT INTO feature_flags (flag_name, is_enabled) VALUES ('enable_reporting', TRUE);
INSERT INTO feature_flags (flag_name, is_enabled) VALUES ('maintenance_mode', FALSE);

ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);

UPDATE tasks SET dependencies = 'none' WHERE task_id > 0;

ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;

INSERT INTO audit_log (event_name) VALUES ('Final check complete');