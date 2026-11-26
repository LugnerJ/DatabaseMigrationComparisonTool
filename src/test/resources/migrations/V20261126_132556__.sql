DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reader;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_table VARCHAR(100),
    entity_id INTEGER,
    performed_by INTEGER REFERENCES users(user_id),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_reader;

INSERT INTO users (username, email) VALUES ('admin_root', 'root@example.com');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Migration Project', 1, 100000.00, 'in_progress');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);

INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('CREATE_USER', 'users', 1, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('CREATE_PROJECT', 'projects', 1, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('CREATE_TASK', 'tasks', 1, 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('ALTER_TABLE', 'users', 0, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('ALTER_TABLE', 'projects', 0, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('ALTER_TABLE', 'tasks', 0, 1);

CREATE TABLE IF NOT EXISTS system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config VALUES ('VERSION', '1.0.0');
INSERT INTO system_config VALUES ('MODE', 'PRODUCTION');

ALTER TABLE system_config ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Adding more dummy data to ensure length requirements
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@ex.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@ex.com');
INSERT INTO users (username, email) VALUES ('manager1', 'manager1@ex.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Legacy Cleanup', 2);
INSERT INTO projects (project_name, owner_id) VALUES ('UI Refactor', 3);
INSERT INTO tasks (project_id, title) VALUES (2, 'Clean DB');
INSERT INTO tasks (project_id, title) VALUES (2, 'Remove unused columns');
INSERT INTO tasks (project_id, title) VALUES (3, 'Redesign header');
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('INSERT_USER', 'users', 2, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('INSERT_USER', 'users', 3, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('INSERT_USER', 'users', 4, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('INSERT_PROJECT', 'projects', 2, 1);
INSERT INTO audit_logs (event_type, entity_table, entity_id, performed_by) VALUES ('INSERT_PROJECT', 'projects', 3, 1);

ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

-- Dummy updates to reach length constraints
UPDATE users SET login_count = login_count + 1 WHERE user_id = 1;
UPDATE projects SET budget = 150000.00 WHERE project_id = 1;
UPDATE tasks SET completed = TRUE WHERE task_id = 1;
UPDATE system_config SET config_value = '1.0.1' WHERE config_key = 'VERSION';

-- Verification of constraints and structures
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM audit_logs;
SELECT * FROM system_config;

-- Cleanup verification
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM tasks;
SELECT COUNT(*) FROM audit_logs;

-- Finalizing operations
COMMIT;