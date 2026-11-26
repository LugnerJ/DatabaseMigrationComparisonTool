DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(500),
    department_code VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    is_public BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'open',
    tags TEXT[],
    notes TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;

INSERT INTO users (username, email, full_name, department_code) VALUES ('admin_user', 'admin@company.com', 'System Admin', 'IT');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Q1 Infrastructure Upgrade', 50000.00, 'in_progress');

INSERT INTO tasks (project_id, title, priority, status) 
SELECT project_id, 'Security Patching', 5, 'in_progress' FROM projects WHERE title = 'Q1 Infrastructure Upgrade';

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@example.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@example.com', 'Developer Two');
INSERT INTO users (username, email, full_name) VALUES ('manager_a', 'mgr1@example.com', 'Manager One');

INSERT INTO projects (owner_id, title, budget, status, progress_percentage) VALUES (2, 'API Integration', 25000.00, 'planned', 10);
INSERT INTO projects (owner_id, title, budget, status, progress_percentage) VALUES (3, 'UI Refactoring', 15000.00, 'planning', 5);

INSERT INTO tasks (project_id, title, priority, status, tags) VALUES (2, 'Define endpoints', 1, 'done', ARRAY['api', 'docs']);
INSERT INTO tasks (project_id, title, priority, status, tags) VALUES (2, 'Implement auth', 2, 'in_progress', ARRAY['security', 'auth']);
INSERT INTO tasks (project_id, title, priority, status, tags) VALUES (3, 'Component library', 3, 'backlog', ARRAY['frontend', 'ui']);

INSERT INTO project_members (project_id, user_id, role_name, is_manager) VALUES (1, 1, 'Lead', TRUE);
INSERT INTO project_members (project_id, user_id, role_name, is_manager) VALUES (2, 2, 'Developer', FALSE);
INSERT INTO project_members (project_id, user_id, role_name, is_manager) VALUES (3, 3, 'Manager', TRUE);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'open';

UPDATE users SET department_code = 'Engineering' WHERE username LIKE 'dev%';
UPDATE projects SET last_updated_by = 'migration_script' WHERE status != 'completed';
UPDATE tasks SET notes = 'Critical priority task' WHERE priority > 4;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_name VARCHAR(100),
    actor_name VARCHAR(255),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ADD COLUMN session_id VARCHAR(255);

INSERT INTO audit_log (action_name, actor_name, details) VALUES ('MIGRATION_EXEC', 'DBA', 'Initial database schema and user configuration completed.');

GRANT ALL PRIVILEGES ON TABLE audit_log TO application_user;
REVOKE ALL PRIVILEGES ON TABLE audit_log FROM report_generator;

ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;

INSERT INTO users (username, email, full_name) VALUES ('archive_user', 'arch@example.com', 'Archive Bot');
UPDATE users SET is_active = FALSE WHERE username = 'archive_user';

ALTER TABLE users ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN quality_score INTEGER DEFAULT 100;

INSERT INTO audit_log (action_name, actor_name, details) VALUES ('SCHEMA_EXTENSION', 'DBA', 'Added additional meta fields to core tables.');

ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 1;