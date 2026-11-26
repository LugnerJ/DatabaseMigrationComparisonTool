DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(20, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);
INSERT INTO users (username, email, account_balance) VALUES ('admin_user', 'admin@example.com', 1000.00);
INSERT INTO projects (owner_id, project_name, description, budget) VALUES (1, 'Alpha', 'Primary Project', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Setup Database', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Define Schema', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Initial Migration', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API Setup', 3, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'UI Design', 2, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Auth Integration', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Testing', 3, 25);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Deployment', 4, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Documentation', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Maintenance', 5, 100);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET completion_percentage = 100 WHERE priority = 1;
UPDATE users SET account_balance = account_balance + 500 WHERE username = 'admin_user';
DELETE FROM project_tasks WHERE estimated_hours < 0;
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
UPDATE users SET department = 'IT' WHERE username = 'dev_user';
UPDATE users SET job_title = 'Backend Engineer' WHERE username = 'dev_user';
UPDATE projects SET category = 'Software' WHERE project_name = 'Alpha';
UPDATE projects SET priority_level = 'High' WHERE project_name = 'Alpha';
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE task_name = 'API Setup';
UPDATE project_tasks SET assigned_to = 2 WHERE task_name = 'API Setup';
UPDATE project_tasks SET labels = 'backend, critical' WHERE task_name = 'API Setup';
UPDATE project_tasks SET complexity_level = 5 WHERE task_name = 'API Setup';
UPDATE project_tasks SET feedback = 'Completed with minor issues' WHERE task_name = 'Setup Database';
INSERT INTO users (username, email) VALUES ('qa_user', 'qa@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'QA Engineer');
UPDATE users SET department = 'Quality Assurance' WHERE username = 'qa_user';
UPDATE users SET job_title = 'QA Analyst' WHERE username = 'qa_user';
UPDATE project_tasks SET assigned_to = 3 WHERE task_name = 'Testing';
UPDATE project_tasks SET labels = 'testing, QA' WHERE task_name = 'Testing';
UPDATE project_tasks SET complexity_level = 3 WHERE task_name = 'Testing';
UPDATE project_tasks SET feedback = 'Pending review' WHERE task_name = 'Testing';
INSERT INTO users (username, email) VALUES ('manager_user', 'manager@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Project Manager');
UPDATE users SET department = 'Management' WHERE username = 'manager_user';
UPDATE users SET job_title = 'Senior PM' WHERE username = 'manager_user';
UPDATE projects SET risk_score = 10 WHERE project_name = 'Alpha';
UPDATE projects SET tags = 'internal, urgent, alpha' WHERE project_name = 'Alpha';
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '30 days' WHERE task_name = 'Maintenance';
UPDATE project_tasks SET labels = 'maintenance, recurring' WHERE task_name = 'Maintenance';
UPDATE project_tasks SET feedback = 'Awaiting budget approval' WHERE task_name = 'Maintenance';
INSERT INTO users (username, email) VALUES ('intern_user', 'intern@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 5, 'Intern');
UPDATE users SET department = 'Development' WHERE username = 'intern_user';
UPDATE users SET job_title = 'Intern' WHERE username = 'intern_user';
UPDATE project_tasks SET assigned_to = 5 WHERE task_name = 'Documentation';
UPDATE project_tasks SET labels = 'docs, onboarding' WHERE task_name = 'Documentation';
UPDATE project_tasks SET complexity_level = 1 WHERE task_name = 'Documentation';
UPDATE project_tasks SET feedback = 'In progress' WHERE task_name = 'Documentation';
UPDATE project_tasks SET actual_hours = 8 WHERE task_name = 'Setup Database';
UPDATE project_tasks SET actual_hours = 18 WHERE task_name = 'Define Schema';
UPDATE project_tasks SET actual_hours = 4 WHERE task_name = 'Initial Migration';
UPDATE project_tasks SET actual_hours = 45 WHERE task_name = 'API Setup';
UPDATE project_tasks SET actual_hours = 28 WHERE task_name = 'UI Design';
UPDATE project_tasks SET actual_hours = 12 WHERE task_name = 'Auth Integration';
UPDATE project_tasks SET actual_hours = 20 WHERE task_name = 'Testing';
UPDATE project_tasks SET actual_hours = 3 WHERE task_name = 'Deployment';
UPDATE project_tasks SET actual_hours = 8 WHERE task_name = 'Documentation';
UPDATE project_tasks SET actual_hours = 0 WHERE task_name = 'Maintenance';
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE users SET phone_number = '555-0103' WHERE user_id = 3;
UPDATE users SET phone_number = '555-0104' WHERE user_id = 4;
UPDATE users SET phone_number = '555-0105' WHERE user_id = 5;
UPDATE users SET address = '123 Main St' WHERE user_id = 1;
UPDATE users SET address = '456 Oak St' WHERE user_id = 2;
UPDATE users SET address = '789 Pine St' WHERE user_id = 3;
UPDATE users SET address = '101 Maple St' WHERE user_id = 4;
UPDATE users SET address = '202 Birch St' WHERE user_id = 5;
UPDATE project_tasks SET completion_percentage = 100 WHERE actual_hours > 0;
UPDATE project_tasks SET completion_percentage = 100 WHERE task_name = 'Maintenance' AND actual_hours = 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD CONSTRAINT task_hours_check CHECK (actual_hours >= 0);
ALTER TABLE projects ADD CONSTRAINT project_budget_check CHECK (budget >= 0);
ALTER TABLE users ADD CONSTRAINT account_balance_check CHECK (account_balance >= 0);
ALTER TABLE project_tasks ADD CONSTRAINT priority_check CHECK (priority BETWEEN 1 AND 5);
ALTER TABLE users ADD CONSTRAINT username_length CHECK (char_length(username) >= 3)