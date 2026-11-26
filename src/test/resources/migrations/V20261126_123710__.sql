DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(50),
    department_code VARCHAR(10),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER,
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    contribution_score INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500),
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_index INTEGER
);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
INSERT INTO users (username, email, account_balance) VALUES ('admin_user', 'admin@example.com', 1000.00);
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in-progress');
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Setup database', 'Initialize all tables', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Define users', 'Create user roles', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Audit security', 'Check permissions', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Load seed data', 'Add baseline entries', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Setup logging', 'Configure monitoring', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Review constraints', 'Ensure data integrity', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Backup system', 'Run full snapshot', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Clean tables', 'Remove temp data', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Setup network', 'Configure access', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Documentation', 'Update technical notes', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Performance test', 'Load testing', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('User training', 'Conduct sessions', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Reporting', 'Generate initial reports', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Deployment', 'Release to production', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('QA validation', 'Testing sign off', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Cleanup logs', 'Archive older logs', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Scale cluster', 'Add nodes', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Optimize index', 'Check query speed', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Update keys', 'Rotate secrets', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('API setup', 'Enable endpoints', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Refactor code', 'Clean legacy paths', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Validate inputs', 'Sanitize fields', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Cache refresh', 'Clear system cache', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Monitor disk', 'Watch storage space', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Sync databases', 'Ensure data parity', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Setup backup', 'Automate daily jobs', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Fix bugs', 'Patch open issues', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Check uptime', 'Verify availability', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Load assets', 'Upload media files', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Verify auth', 'Confirm login flow', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Test latency', 'Check response times', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Finalize scope', 'Check requirements', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Clear cache', 'Prepare environment', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Update docs', 'Readme and wiki', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Review logs', 'Identify errors', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Analyze traffic', 'Review metrics', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Update schema', 'Migrate fields', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Rebuild indices', 'Optimize storage', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Test connections', 'Verify sockets', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Sanitize DB', 'Remove test accounts', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Notify team', 'Broadcast launch', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Close sprint', 'Archive tasks', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Final sync', 'Last data pull', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Validate release', 'Check version', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Lock tables', 'Start maintenance', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Unlock tables', 'Stop maintenance', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Verify config', 'Check settings', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Set permissions', 'Final security check', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Run cleanup', 'Remove temporary files', FALSE);
INSERT INTO project_tasks (task_title, details, is_completed) VALUES ('Final check', 'Ready for live', FALSE);