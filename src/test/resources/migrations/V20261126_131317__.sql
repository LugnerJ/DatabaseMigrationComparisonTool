DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

INSERT INTO users (username, email, account_level) VALUES ('admin', 'admin@system.local', 10);
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Alpha Project', 'Database Migration', 50000.00);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Schema Design', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Roles', 10);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN classification_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO users (username, email) VALUES ('dev_user', 'dev@system.local');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET budget = 55000.00 WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Schema Design';

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deployment', 1);

UPDATE projects SET classification_code = 'CONF-A' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_name = 'Testing';

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;

ALTER TABLE users RENAME COLUMN preferred_language TO lang_code;
ALTER TABLE projects RENAME COLUMN version_number TO schema_version;
ALTER TABLE project_tasks RENAME COLUMN audit_trail TO log_details;

INSERT INTO users (username, email) VALUES ('guest', 'guest@system.local');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Viewer');

UPDATE projects SET status = 'active' WHERE project_name = 'Alpha Project';
UPDATE users SET is_active = FALSE WHERE username = 'guest';

INSERT INTO users (username, email) VALUES ('manager', 'mgr@system.local');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Review', 3);

UPDATE project_tasks SET priority_level = 'MEDIUM' WHERE task_name = 'Review';
UPDATE project_tasks SET priority_level = 'LOW' WHERE task_name = 'Documentation';

SELECT COUNT(*) FROM users;
SELECT SUM(budget) FROM projects;
SELECT AVG(estimated_hours) FROM project_tasks;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

GRANT USAGE ON SCHEMA public TO app_user_read;
GRANT USAGE ON SCHEMA public TO app_user_write;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Manager');

UPDATE projects SET last_updated_by = 4 WHERE project_name = 'Alpha Project';

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Wrap up', 1);

UPDATE project_tasks SET is_completed = FALSE WHERE task_name = 'Wrap up';

SELECT * FROM projects WHERE status = 'active';
SELECT * FROM project_tasks WHERE estimated_hours > 5;

ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_archived = TRUE WHERE task_name = 'Schema Design';

INSERT INTO users (username, email) VALUES ('temp', 'temp@system.local');

UPDATE users SET account_level = 0 WHERE username = 'temp';

SELECT * FROM users ORDER BY user_id DESC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Finalization', 1);

UPDATE project_tasks SET priority_level = 'CRITICAL' WHERE task_name = 'Finalization';

INSERT INTO projects (owner_id, project_name, description, budget) VALUES (4, 'Beta Project', 'Second Phase', 12000.00);

UPDATE projects SET status = 'planned' WHERE project_name = 'Beta Project';

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 4, 'Owner');

UPDATE users SET lang_code = 'en' WHERE username = 'admin';

SELECT * FROM projects;

ALTER TABLE projects ADD COLUMN internal_id VARCHAR(50);

UPDATE projects SET internal_id = 'P-001' WHERE project_name = 'Alpha Project';
UPDATE projects SET internal_id = 'P-002' WHERE project_name = 'Beta Project';

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Setup', 10);

UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_name = 'Setup';

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('external', 'ext@system.local');

UPDATE users SET account_level = 2 WHERE username = 'external';

SELECT * FROM users;

GRANT SELECT ON users TO app_user_write;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'Consultant');

UPDATE projects SET last_updated_by = 1 WHERE project_name = 'Beta Project';

SELECT * FROM project_members;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Training', 15);

UPDATE project_tasks SET priority_level = 'MEDIUM' WHERE task_name = 'Training';

SELECT * FROM project_tasks WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);

UPDATE project_tasks SET category = 'Dev' WHERE project_id = 1;
UPDATE project_tasks SET category = 'Admin' WHERE project_id = 2;

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('auditor', 'auditor@system.local');

UPDATE users SET account_level = 5 WHERE username = 'auditor';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

UPDATE projects SET classification_code = 'CONF-B' WHERE project_name = 'Beta Project';

SELECT * FROM projects;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Report', 5);

UPDATE project_tasks SET priority_level = 'LOW' WHERE task_name = 'Report';

SELECT * FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);

UPDATE project_tasks SET review_status = 'Pending' WHERE task_name = 'Report';

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('staff', 'staff@system.local');

UPDATE users SET account_level = 2 WHERE username = 'staff';

SELECT * FROM users;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 6, 'Support');

UPDATE projects SET last_updated_by = 4 WHERE project_name = 'Beta Project';

SELECT * FROM project_members;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Support Ticket', 2);

UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_name = 'Support Ticket';

SELECT * FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_flagged = TRUE WHERE task_name = 'Support Ticket';

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('intern', 'intern@system.local');

UPDATE users SET account_level = 1 WHERE username = 'intern';

SELECT * FROM users;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 7, 'Junior');

UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';

SELECT * FROM projects;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Manual Update', 4);

UPDATE project_tasks SET priority_level = 'LOW' WHERE task_name = 'Manual Update';

SELECT * FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN assigned_date DATE;

UPDATE project_tasks SET assigned_date = CURRENT_DATE WHERE task_name = 'Manual Update';

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('qa', 'qa@system.local');

UPDATE users SET account_level = 3 WHERE username = 'qa';

SELECT * FROM users;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 8, 'QA');

UPDATE projects SET last_updated_by = 4 WHERE project_name = 'Beta Project';

SELECT * FROM project_members;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'QA Test', 8);

UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_name = 'QA Test';

SELECT * FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN comments TEXT;

UPDATE project_tasks SET comments = 'Initial check' WHERE task_name = 'QA Test';

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('finance', 'finance@system.local');

UPDATE users SET account_level = 4 WHERE username = 'finance';

SELECT * FROM users;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 9, 'Financial Analyst');

UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';

SELECT * FROM projects;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Budget Review', 6);

UPDATE project_tasks SET priority_level = 'MEDIUM' WHERE task_name = 'Budget Review';

SELECT * FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET is_approved = TRUE WHERE task_name = 'Budget Review';

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('hr', 'hr@system.local');

UPDATE users SET account_level = 4 WHERE username = 'hr';

SELECT * FROM users;

GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 10, 'HR');

UPDATE projects SET last_updated_by = 4 WHERE project_name = 'Beta Project';

SELECT * FROM project_members;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'HR Onboarding', 3);

UPDATE project_tasks SET priority_level = 'LOW' WHERE task_name = 'HR Onboarding';

SELECT * FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN is_confidential BOOLEAN DEFAULT TRUE;

UPDATE project_tasks SET is_confidential = TRUE WHERE task_name = 'HR Onboarding';

SELECT * FROM project_tasks;

INSERT INTO users (username, email) VALUES ('ceo', 'ceo@system.local');

UPDATE users SET account_level = 10 WHERE username = 'ceo';

SELECT * FROM users;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 11, 'Executive');

UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';

SELECT * FROM projects;

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Strategy Sync', 1);

UPDATE project_tasks SET priority_level = 'CRITICAL' WHERE task_name = 'Strategy Sync';

SELECT * FROM project_tasks;

ALTER TABLE project_tasks ADD COLUMN location VARCHAR(100);

UPDATE project_tasks SET location = 'HQ' WHERE task_name = 'Strategy Sync';

SELECT * FROM project_tasks;