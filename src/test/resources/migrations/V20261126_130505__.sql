DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name TEXT,
    last_name TEXT,
    department TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    budget NUMERIC(15, 2),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'open',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type TEXT,
    entity_id INTEGER,
    action TEXT,
    performed_by INTEGER REFERENCES users(user_id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON users TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

ALTER TABLE users ALTER COLUMN username SET STATISTICS 1000;
ALTER TABLE projects ALTER COLUMN name SET STATISTICS 1000;
ALTER TABLE tasks ALTER COLUMN title SET STATISTICS 1000;

INSERT INTO users (username, email, first_name, last_name, department) VALUES ('admin', 'admin@corp.com', 'System', 'Admin', 'IT');
INSERT INTO projects (name, description, owner_id, status, budget) VALUES ('Migration Alpha', 'Database upgrade project', 1, 'in-progress', 50000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Setup Schema', 'Define tables and users', 1, 'in-progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration script initiated');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('system', 0, 'initialization', 1, 'Base schema created');

INSERT INTO users (username, email, first_name, last_name, department) VALUES ('dev1', 'dev1@corp.com', 'Jane', 'Doe', 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (1, 'API Integration', 'Connect to middleware', 2, 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Work started on API');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('task', 2, 'created', 1, 'New task added');

INSERT INTO users (username, email, first_name, last_name, department) VALUES ('manager', 'manager@corp.com', 'John', 'Boss', 'Management');
INSERT INTO projects (name, description, owner_id, status, budget) VALUES ('Security Audit', 'Compliance check', 3, 'planned', 10000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (2, 'Access Review', 'Check roles and permissions', 3, 'planned');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Review pending');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('project', 2, 'created', 3, 'New project initialized');

INSERT INTO users (username, email, first_name, last_name, department) VALUES ('guest', 'guest@corp.com', 'Bob', 'Guest', 'Sales');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Observer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 4, 'Need read access');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('member', 2, 'added', 3, 'Added observer');

INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Documentation', 'Write technical specs', 2, 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Started documenting');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('task', 4, 'created', 2, 'Documentation task added');

INSERT INTO projects (name, description, owner_id, status, budget) VALUES ('Beta Release', 'Final QA phase', 1, 'planned', 25000.00);
INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (3, 'Testing', 'Perform UAT', 2, 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 3, 'Scheduling tests');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('project', 3, 'created', 1, 'Beta release project started');

INSERT INTO users (username, email, first_name, last_name, department) VALUES ('hr', 'hr@corp.com', 'Alice', 'Human', 'HR');
INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (3, 'Hiring', 'Recruit testers', 5, 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 5, 'Posting job ads');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('task', 6, 'created', 5, 'Hiring task added');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'Recruiter');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Owner');

INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (1, 'Cleanup', 'Clear logs', 1, 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 1, 'Cleanup needed');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('task', 7, 'created', 1, 'Cleanup task added');

INSERT INTO tasks (project_id, title, description, assigned_to, status) VALUES (2, 'Backup', 'Run full backup', 3, 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 3, 'Backup system check');
INSERT INTO audit_logs (entity_type, entity_id, action, performed_by, details) VALUES ('task', 8, 'created', 3, 'Backup task added')