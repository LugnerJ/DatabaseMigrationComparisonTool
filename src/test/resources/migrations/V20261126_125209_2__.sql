DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON DEFAULT '{}'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);
INSERT INTO users (username, email, preferences) VALUES ('admin_user', 'admin@corp.com', '{"theme": "dark"}');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Alpha Migration', 50000.00, 'active');
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5, 2);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 10.5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Import', 2, 20.0);
UPDATE users SET login_count = 1 WHERE username = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE title = 'Alpha Migration';
UPDATE project_tasks SET notes = 'High priority task' WHERE priority = 1;
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'UI Fixes', 2, 3);
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Schema Design';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE users SET bio = 'System Administrator' WHERE username = 'admin_user';
UPDATE projects SET category = 'Infrastructure' WHERE title = 'Alpha Migration';
UPDATE project_tasks SET severity_level = 'CRITICAL' WHERE task_name = 'Data Import';
INSERT INTO users (username, email) VALUES ('tester_one', 'tester1@corp.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Testing phase', 3, 2);
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN role SET NOT NULL;
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cleanup', 5);
UPDATE project_tasks SET notes = 'Completed' WHERE is_completed = TRUE;
UPDATE users SET is_active = FALSE WHERE username = 'tester_one';
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE projects SET target_market = 'Enterprise' WHERE title = 'Alpha Migration';
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Final Review');
COMMIT;