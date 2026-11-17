DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'draft'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;
GRANT SELECT ON users_app TO app_user_readonly;
GRANT SELECT ON projects TO app_user_readonly;
GRANT SELECT ON tasks TO app_user_readonly;
GRANT SELECT ON task_comments TO app_user_readonly;
GRANT SELECT ON project_assignments TO app_user_readonly;

INSERT INTO users_app (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (name, budget, status) VALUES ('Migration Project', 50000.00, 'active');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Initial Setup', 'Create tables and roles', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Security Review', 'Check permissions', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Write the docs', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Testing', 'Perform QA', 4);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Deployment', 'Ship to prod', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Cleanup', 'Remove temp files', 6);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Optimization', 'Speed up queries', 7);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Backup', 'Verify backup', 8);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Monitoring', 'Setup alerts', 9);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Audit', 'Final check', 10);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started migration');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Permissions applied');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;

INSERT INTO users_app (username, email, bio, department) VALUES ('dev_user', 'dev@internal.com', 'Backend developer', 'Engineering');
INSERT INTO projects (name, budget, status, client_name, region) VALUES ('Cloud Migration', 150000.00, 'planned', 'Global Corp', 'EMEA');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (2, 'AWS Setup', 'VPC creation', 1, 40);
INSERT INTO task_comments (task_id, user_id, content, visibility) VALUES (1, 2, 'Still pending', 'internal');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Contributor');

ALTER TABLE users_app ADD COLUMN office_number INTEGER;
ALTER TABLE users_app ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(30);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;

INSERT INTO users_app (username, email, bio, department, office_number, seniority_level) VALUES ('guest', 'guest@ext.com', 'External guest', 'Marketing', 101, 1);
INSERT INTO projects (name, budget, status, client_name, region, category, priority_score) VALUES ('Ad Campaign', 25000.00, 'ongoing', 'MediaHouse', 'APAC', 'Marketing', 5);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, blocker, task_type) VALUES (3, 'Creative Assets', 'Design banners', 2, 20, FALSE, 'Creative');
INSERT INTO task_comments (task_id, user_id, content, visibility, flag_count) VALUES (3, 3, 'Drafts ready', 'public', 0);
INSERT INTO project_assignments (project_id, user_id, role, is_primary_contact) VALUES (3, 3, 'Client Contact', TRUE);

ALTER TABLE users_app ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users_app ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);

INSERT INTO users_app (username, email, bio, department, office_number, seniority_level, emergency_contact, blood_type) VALUES ('manager', 'manager@corp.com', 'Team lead', 'Management', 999, 5, 'HR', 'O+');
INSERT INTO projects (name, budget, status, client_name, region, category, priority_score, is_confidential, risk_level) VALUES ('Strategy', 1000000.00, 'active', 'Board', 'Global', 'Management', 10, TRUE, 'Low');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, blocker, task_type, complexity, tags) VALUES (4, 'Annual Strategy', 'Define goals', 1, 100, FALSE, 'Planning', 5, 'Strategy,Goals');
INSERT INTO task_comments (task_id, user_id, content, visibility, flag_count, sentiment_score) VALUES (4, 4, 'Excellent progress', 'private', 0, 0.95);
INSERT INTO project_assignments (project_id, user_id, role, is_primary_contact, access_level) VALUES (4, 4, 'Manager', TRUE, 'Admin');

ALTER TABLE users_app ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE users_app ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN lead_consultant VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO users_app (username, email, department, office_number, seniority_level, skype_id, slack_handle) VALUES ('consultant', 'consultant@firm.com', 'Finance', 202, 3, 'c_id', 'c_slack');
INSERT INTO projects (name, budget, status, client_name, region, category, priority_score, is_confidential, risk_level, lead_consultant, currency) VALUES ('Financial Audit', 500000.00, 'active', 'Gov', 'EU', 'Finance', 8, TRUE, 'Medium', 'John Doe', 'EUR');
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, blocker, task_type, complexity, tags, reviewer_id, milestone_id) VALUES (5, 'Audit Review', 'Verify books', 3, 200, FALSE, 'Audit', 4, 'Audit,Tax', 4, 1);
INSERT INTO task_comments (task_id, user_id, content, visibility, flag_count, sentiment_score, ip_address) VALUES (5, 5, 'Review started', 'internal', 0, 0.5, '127.0.0.1');
INSERT INTO project_assignments (project_id, user_id, role, is_primary_contact, access_level, notes) VALUES (5, 5, 'Auditor', TRUE, 'Standard', 'Focus on tax compliance');