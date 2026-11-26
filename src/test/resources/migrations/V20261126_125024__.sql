DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE,
    status VARCHAR(50)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@internal.corp', 10);
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Initial data migration', 50000.00);
INSERT INTO project_tasks (title, project_id, status) VALUES ('Clean old data', 1, 'pending');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percent INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_ref_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);

INSERT INTO users (username, email, role_level, internal_code) VALUES ('tester_one', 'test1@dev.null', 1, 'T001');
INSERT INTO users (username, email, role_level, internal_code) VALUES ('tester_two', 'test2@dev.null', 1, 'T002');
INSERT INTO users (username, email, role_level, internal_code) VALUES ('manager_dev', 'dev.lead@internal.corp', 5, 'M001');

INSERT INTO projects (name, description, budget, manager_id) VALUES ('System Overhaul', 'Upgrade core backend', 125000.50, 1);
INSERT INTO project_tasks (title, project_id, status, assigned_user_id) VALUES ('Design Schema', 2, 'completed', 2);
INSERT INTO project_tasks (title, project_id, status, assigned_user_id) VALUES ('Implement API', 2, 'in-progress', 3);
INSERT INTO project_tasks (title, project_id, status, assigned_user_id) VALUES ('Write Docs', 2, 'pending', 3);

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

UPDATE users SET internal_code = 'ADM_01' WHERE username = 'admin_user';
UPDATE projects SET is_confidential = TRUE WHERE budget > 100000;
UPDATE project_tasks SET complexity_score = 5 WHERE status = 'completed';

INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id) VALUES (2, 3);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO audit_logs (event_type, details) VALUES ('MIGRATION_START', 'Initialization of project tables');
INSERT INTO audit_logs (event_type, details) VALUES ('USER_ADD', 'Added admin and test users');
INSERT INTO audit_logs (event_type, details) VALUES ('PROJECT_ADD', 'Created base projects');

ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN affected_table VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);

UPDATE audit_logs SET severity_level = 1 WHERE event_type = 'MIGRATION_START';
UPDATE audit_logs SET severity_level = 2 WHERE event_type = 'USER_ADD';

INSERT INTO audit_logs (event_type, details, severity_level) VALUES ('PERM_GRANT', 'Applied role privileges to application_user', 3);

COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON TABLE projects IS 'Project tracking and management';
COMMENT ON TABLE project_tasks IS 'Task breakdown for individual projects';

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;