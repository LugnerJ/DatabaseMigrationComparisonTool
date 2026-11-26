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
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Alpha', 10000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Setup DB', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Configure CI', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Write Tests', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Deploy App', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Audit Logs', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Setup Auth', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Optimize Queries', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Create Docs', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Peer Review', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Security Scan', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Patch Bugs', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Cleanup Data', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update Libs', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Refactor UI', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Build Assets', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Verify API', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Configure SSL', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Backup DB', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Monitor Logs', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Notify Users', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Final Release', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Archive Old', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Review PR', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update Wiki', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Run Load Test', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Analyze Results', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Fix Bottlenecks', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update Specs', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Meeting Prep', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Send Invite', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Presentation', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Feedback Col', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Bug Triage', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Feature Plan', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Sprint Close', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Retrospective', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Planning Session', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Define Goals', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Estimate Tasks', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Assign Owners', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Update Board', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Check Status', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Report Progress', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Escalate Issues', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Solve Blockers', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Close Sprint', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Start Sprint', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Draft Report', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Finalize Plan', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Send Mails', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Setup Env', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Install Tools', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Configure IDE', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Build Schema', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Seed Data', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Create View', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Create Index', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Tune SQL', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Audit Security', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Encrypt PII', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Mask Data', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Check Access', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Revoke Rights', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Grant Access', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Create User', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Reset Pass', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Lock Acc', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Log In', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Log Out', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Session Exp', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Refresh Token', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Verify Hash', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Salting', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Key Gen', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Store Keys', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Rotation', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Revocation', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Validation', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Error Hand', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Logging', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Alerting', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Metrics', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Dashboard', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Analytics', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Reporting', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Filtering', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Sorting', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Pagination', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Caching', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Purge Cache', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Warmup', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Load Test', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Stress Test', 3, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'UAT', 4, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'QA Signoff', 5, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Release', 1, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Cleanup', 2, 'Pending');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 1, 'Done', 3, 'Pending');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_members ADD COLUMN permissions TEXT;
ALTER TABLE users ADD COLUMN auth_type VARCHAR(20) DEFAULT 'local';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_members ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);