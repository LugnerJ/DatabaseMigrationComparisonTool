DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.local', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@corp.local', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev2', 'dev2@corp.local', 'Developer Two');
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Alpha', 'Internal Tooling', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Beta', 'Customer Portal', 120000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Database Schema Setup', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Auth Module', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Frontend Wireframes', 1, 'Completed');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial migration script prepared');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Looks good to me');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 3);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Dev');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Contributor');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE users RENAME COLUMN full_name TO display_name;
INSERT INTO users (username, email, display_name) VALUES ('tester1', 't1@corp.local', 'Tester One');
INSERT INTO users (username, email, display_name) VALUES ('tester2', 't2@corp.local', 'Tester Two');
INSERT INTO users (username, email, display_name) VALUES ('manager1', 'm1@corp.local', 'Manager One');
INSERT INTO users (username, email, display_name) VALUES ('manager2', 'm2@corp.local', 'Manager Two');
INSERT INTO users (username, email, display_name) VALUES ('hr1', 'hr1@corp.local', 'HR Specialist');
INSERT INTO users (username, email, display_name) VALUES ('hr2', 'hr2@corp.local', 'HR Coordinator');
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Gamma', 'Legacy Upgrade', 300000.00, 1);
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Delta', 'Cloud Migration', 450000.00, 1);
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Epsilon', 'Mobile App', 80000.00, 1);
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Zeta', 'Reporting Engine', 95000.00, 1);
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Eta', 'Security Audit', 200000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (3, 'Env Setup', 1, 'Done');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (3, 'Data Migration', 2, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (4, 'Cloud Account setup', 3, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (5, 'UI Design', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (6, 'Query Optimization', 2, 'Pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 4, 'Testing environments are ready');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 5, 'Data migration scheduled for weekend');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 6, 'Cloud portal access requested');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 7, 'Wireframes are approved');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 8, 'Performance spikes noted');
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 4);
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 5);
INSERT INTO project_assignments (task_id, user_id) VALUES (5, 6);
INSERT INTO project_assignments (task_id, user_id) VALUES (6, 7);
INSERT INTO project_assignments (task_id, user_id) VALUES (7, 8);
ALTER TABLE users ADD COLUMN employee_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_by INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
INSERT INTO users (username, email, display_name) VALUES ('support1', 's1@corp.local', 'Support One');
INSERT INTO users (username, email, display_name) VALUES ('support2', 's2@corp.local', 'Support Two');
INSERT INTO users (username, email, display_name) VALUES ('admin2', 'a2@corp.local', 'Backup Admin');
INSERT INTO users (username, email, display_name) VALUES ('analyst1', 'an1@corp.local', 'Data Analyst');
INSERT INTO users (username, email, display_name) VALUES ('analyst2', 'an2@corp.local', 'Senior Analyst');
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Theta', 'AI Integration', 600000.00, 1);
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Iota', 'API Gateway', 250000.00, 1);
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Kappa', 'Cache Cleanup', 15000.00, 1);
INSERT INTO projects (project_name, details, budget, owner_id) VALUES ('Lambda', 'Legacy Purge', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (8, 'Model Training', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (8, 'Data Cleaning', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (9, 'Load Balancing', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (10, 'Flush Redis', 2, 'Pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 9, 'Model training initiated');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 10, 'Cleaning data takes longer than expected');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 11, 'Load balancer configured');
INSERT INTO project_assignments (task_id, user_id) VALUES (8, 9);
INSERT INTO project_assignments (task_id, user_id) VALUES (9, 10);
INSERT INTO project_assignments (task_id, user_id) VALUES (10, 11);
INSERT INTO project_assignments (task_id, user_id) VALUES (11, 12);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;