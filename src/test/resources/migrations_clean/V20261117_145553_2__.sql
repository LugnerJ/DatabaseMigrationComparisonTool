DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS report_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code TEXT,
    phone_number TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES users(user_id),
    client_name TEXT,
    region TEXT,
    version_tag TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assigned_hours INTEGER,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    estimated_duration INTEGER,
    actual_duration INTEGER,
    status TEXT,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    dependency_task_id INTEGER,
    severity TEXT,
    category TEXT,
    audit_trail TEXT,
    is_billed BOOLEAN DEFAULT FALSE
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO users (username, email, full_name, department_code) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (name, description, budget, status) VALUES ('Project Alpha', 'Cloud migration', 50000.00, 'active');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Initial setup', 1, 'in-progress');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Data migration', 1, 'pending');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Testing', 1, 'pending');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Documentation', 1, 'pending');
INSERT INTO project_tasks (task_name, project_id, status) VALUES ('Final review', 1, 'pending');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects RENAME COLUMN version_tag TO current_version;
ALTER TABLE users RENAME COLUMN phone_number TO contact_number;
INSERT INTO users (username, email, full_name, department_code) VALUES ('dev_one', 'dev1@corp.com', 'Developer One', 'DEV');
INSERT INTO users (username, email, full_name, department_code) VALUES ('dev_two', 'dev2@corp.com', 'Developer Two', 'DEV');
INSERT INTO users (username, email, full_name, department_code) VALUES ('manager_one', 'mgr1@corp.com', 'Manager One', 'MGMT');
INSERT INTO projects (name, budget, status, manager_id) VALUES ('Project Beta', 75000.00, 'pending', 4);
INSERT INTO project_tasks (task_name, project_id, status, severity) VALUES ('Refactoring', 2, 'planned', 'High');
INSERT INTO project_tasks (task_name, project_id, status, severity) VALUES ('Code Review', 2, 'planned', 'Medium');
INSERT INTO project_tasks (task_name, project_id, status, severity) VALUES ('CI/CD Setup', 2, 'planned', 'High');
INSERT INTO project_tasks (task_name, project_id, status, severity) VALUES ('Unit Testing', 2, 'planned', 'Medium');
INSERT INTO project_tasks (task_name, project_id, status, severity) VALUES ('Performance tuning', 2, 'planned', 'Low');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE users SET is_active = FALSE WHERE username = 'admin';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Initial setup';
UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 2;
INSERT INTO projects (name, status) VALUES ('Project Gamma', 'active');
INSERT INTO projects (name, status) VALUES ('Project Delta', 'planned');
INSERT INTO project_tasks (task_name, project_id) VALUES ('Analyze specs', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Resource allocation', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Budget planning', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Risk assessment', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Schedule defining', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Meeting setup', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Vendor selection', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Architecture review', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Security audit', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Compliance check', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Infrastructure deployment', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Load testing', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Final signoff', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Post-launch support', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Database cleanup', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Reporting', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Training', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Migration verification', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Data cleansing', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Validation', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Rollback planning', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Cleanup', 4);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Final archiving', 3);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Lesson learned', 4);
UPDATE projects SET budget = 100000.00 WHERE project_id = 3;
UPDATE projects SET budget = 250000.00 WHERE project_id = 4;
UPDATE project_tasks SET severity = 'Low' WHERE severity IS NULL;
UPDATE projects SET internal_code = 'P-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'P-002' WHERE project_id = 2;
UPDATE projects SET internal_code = 'P-003' WHERE project_id = 3;
UPDATE projects SET internal_code = 'P-004' WHERE project_id = 4;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending'