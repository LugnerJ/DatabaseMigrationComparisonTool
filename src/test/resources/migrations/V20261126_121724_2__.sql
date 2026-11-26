DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, description, owner_id, budget, start_date) 
VALUES ('Alpha Project', 'Initial enterprise rollout', 1, 50000.00, '2024-01-01');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 1, 'Design Schema', 'Build core database architecture', 1, 40);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 1, 'Setup CI/CD', 'Configure pipeline infrastructure', 2, 20);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 1, 'Review Code', 'Peer review on repository', 3, 10);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'open';

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 2, 'Documentation', 'Draft API reference', 2, 15);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 2, 'Write Tests', 'Implement unit tests for services', 1, 25);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 2, 'Refactor DAO', 'Optimize data access layer', 2, 12);

INSERT INTO projects (project_name, description, owner_id, budget, start_date) 
VALUES ('Beta Project', 'Mobile app development', 1, 75000.00, '2024-03-15');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (2, 1, 'UX Design', 'Wireframe application flows', 1, 50);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (2, 1, 'Prototyping', 'Create interactive UI demo', 2, 30);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (2, 1, 'API Integration', 'Connect mobile client to backend', 1, 45);

INSERT INTO projects (project_name, description, owner_id, budget, start_date) 
VALUES ('Gamma Project', 'Internal migration', 1, 10000.00, '2024-06-01');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (3, 1, 'Cleanup', 'Clear obsolete entries', 3, 5);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (3, 1, 'Sync Data', 'Synchronize production mirror', 1, 15);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (3, 1, 'Final Verification', 'Quality assurance check', 2, 8);

INSERT INTO projects (project_name, description, owner_id, budget, start_date) 
VALUES ('Delta Project', 'Cloud transition', 1, 150000.00, '2024-08-10');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (4, 1, 'Cloud Provisioning', 'Deploy infrastructure scripts', 1, 100);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (4, 1, 'Network Setup', 'Configure VCP and Subnets', 2, 40);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (4, 1, 'Security Hardening', 'Apply firewall rules', 1, 60);

INSERT INTO projects (project_name, description, owner_id, budget, start_date) 
VALUES ('Epsilon Project', 'Data Analytics', 1, 200000.00, '2024-09-01');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 1, 'Data Cleaning', 'Format raw data sets', 1, 80);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 1, 'Report Generation', 'Design dashboard layouts', 2, 40);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 1, 'Machine Learning', 'Train predictive models', 1, 120);

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

INSERT INTO users (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Observer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Auditor');

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 2, 'Statistical Analysis', 'Perform variance tests', 2, 35);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 2, 'Visualization', 'Create time series graphs', 3, 20);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (4, 2, 'Monitoring Setup', 'Install logging agents', 1, 15);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 2, 'Deployment', 'Release patch 1.1', 1, 5);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (2, 2, 'Testing', 'Mobile responsiveness check', 2, 10);

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET status = 'finished' WHERE task_id = 2;
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE users SET is_active = FALSE WHERE username = 'guest_user';

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 2, 'Presentation', 'Explain model outputs', 3, 5);

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (4, 2, 'Backup Config', 'Setup disaster recovery', 1, 20);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (3, 2, 'Archive', 'Compress old logs', 3, 2);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (2, 2, 'UI Refinement', 'Polish CSS transitions', 2, 10);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 2, 'Hotfix', 'Fix critical memory leak', 1, 8);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 1, 'Model Validation', 'Cross-validation testing', 1, 30);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (4, 1, 'Performance Tuning', 'Optimize DB indices', 2, 25);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (2, 1, 'Final Build', 'Prepare APK release', 1, 10);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (3, 1, 'Sanity Check', 'Check for data consistency', 2, 5);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (1, 1, 'Documentation', 'Update readme.md', 3, 5);

INSERT INTO project_tasks (project_id, assigned_to, title, details, priority, estimated_hours)
VALUES (5, 1, 'Deployment', 'Push models to production', 1, 10)