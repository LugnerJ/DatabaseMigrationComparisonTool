DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS app_service_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES app_users(user_id),
    bio TEXT,
    location VARCHAR(255),
    birth_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 0,
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_manager;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO app_users (username, email) VALUES ('service_bot', 'bot@system.local');

INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'System Administrator', 'Datacenter');
INSERT INTO user_profiles (user_id, bio, location) VALUES (2, 'Automation account', 'Cloud');

INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Main Infrastructure', 'Core system migration', 50000.00);
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Secondary Tools', 'Peripheral scripts', 1000.00);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'maintainer');

INSERT INTO project_tasks (project_id, assignee_id, title, details, priority) VALUES (1, 2, 'Initial Backup', 'Backup all legacy data before migration', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, details, priority) VALUES (1, 1, 'Schema Validation', 'Verify constraints and indexes', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, details, priority) VALUES (2, 2, 'Log Rotation', 'Configure logrotate for app server', 3);

CREATE INDEX idx_user_username ON app_users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_member_user ON project_members(user_id);

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ADD COLUMN account_tier VARCHAR(20) DEFAULT 'free';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET metadata = 'High importance internal initiative' WHERE name = 'Main Infrastructure';

INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Final Cleanup', 'Remove temp files after migration completion');
INSERT INTO project_tasks (project_id, title, details) VALUES (2, 'Monitoring Setup', 'Install monitoring agents');

CREATE INDEX idx_app_users_active ON app_users(is_active);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);

INSERT INTO project_members (project_id, user_id) SELECT 2, user_id FROM app_users WHERE username = 'admin_user';

UPDATE project_tasks SET estimated_hours = 8 WHERE title = 'Initial Backup';
UPDATE project_tasks SET estimated_hours = 4 WHERE title = 'Schema Validation';

ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE app_users ADD COLUMN department VARCHAR(100);

UPDATE app_users SET department = 'Engineering' WHERE username = 'admin_user';
UPDATE app_users SET department = 'DevOps' WHERE username = 'service_bot';

CREATE INDEX idx_users_dept ON app_users(department);

COMMIT;