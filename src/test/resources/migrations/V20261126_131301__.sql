DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_role;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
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
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER
);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Database architecture overhaul', 50000.00);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Initialize Schema', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Define Indexes', 2, 'PENDING');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Optimize Queries', 3, 'PENDING');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Security Review', 1, 'PENDING');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Unit Testing', 2, 'PENDING');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_role;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_project_name ON projects(name);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_project_budget ON projects(budget);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_user_active ON users(is_active);
CREATE INDEX idx_project_end ON projects(end_date);
CREATE INDEX idx_task_title ON project_tasks(title);
CREATE INDEX idx_member_role ON project_members(role_name);
CREATE INDEX idx_project_start ON projects(start_date);
CREATE INDEX idx_task_hours ON project_tasks(estimated_hours);
CREATE INDEX idx_user_created ON users(created_at);
CREATE INDEX idx_project_archived ON projects(is_archived);
CREATE INDEX idx_member_assigned ON project_members(assigned_at);
CREATE INDEX idx_task_updated ON project_tasks(updated_at);
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('qa_one', 'qa1@example.com');
INSERT INTO projects (name, description, budget) VALUES ('Portal Redesign', 'Frontend modernization', 25000.00);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Backend Engineer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Quality Assurance');
UPDATE projects SET budget = budget * 1.1 WHERE budget < 30000;
UPDATE project_tasks SET status = 'COMPLETED' WHERE title = 'Initialize Schema';
UPDATE project_tasks SET priority = 5 WHERE status = 'PENDING' AND priority < 2;
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Setup Assets', 1, 'PENDING', 10);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Configure Routing', 2, 'PENDING', 15);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Implement Auth', 3, 'PENDING', 20);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Build Dashboard', 2, 'PENDING', 25);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (2, 'Integrate API', 1, 'PENDING', 30);
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role_name SET DATA TYPE VARCHAR(250);
INSERT INTO users (username, email) VALUES ('manager_a', 'mgr_a@example.com');
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Infrastructure', 'Cloud migrations', 75000.00, 5);
UPDATE project_members SET hours_allocated = 40 WHERE role_name = 'Lead Developer';
UPDATE project_members SET hours_allocated = 30 WHERE role_name = 'Backend Engineer';
UPDATE project_members SET hours_allocated = 20 WHERE role_name = 'Quality Assurance';
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Backup DB', 1, 'PENDING', 5);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Provision Servers', 2, 'PENDING', 10);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Configure Networking', 3, 'PENDING', 15);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Run Tests', 2, 'PENDING', 5);
INSERT INTO project_tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Final Cutover', 1, 'PENDING', 8);
ALTER TABLE users RENAME COLUMN is_active TO status_active;
ALTER TABLE projects RENAME COLUMN is_archived TO status_archived;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
INSERT INTO users (username, email) VALUES ('temp_user', 'temp@example.com');
DELETE FROM users WHERE username = 'temp_user';
UPDATE projects SET department_code = 101 WHERE project_id = 1;
UPDATE projects SET department_code = 102 WHERE project_id = 2;
UPDATE projects SET department_code = 103 WHERE project_id = 3;
ALTER TABLE users ALTER COLUMN status_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status_archived SET DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE project_members SET is_lead = TRUE WHERE role_name = 'Lead Developer';
INSERT INTO users (username, email) VALUES ('intern_one', 'intern@example.com');
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0102' WHERE username = 'dev_one';
UPDATE users SET phone_number = '555-0103' WHERE username = 'dev_two';
UPDATE users SET phone_number = '555-0104' WHERE username = 'qa_one';
UPDATE users SET phone_number = '555-0105' WHERE username = 'manager_a';
UPDATE users SET phone_number = '555-0106' WHERE username = 'intern_one';
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER REFERENCES users(user_id);
UPDATE project_tasks SET created_by_user_id = 1 WHERE project_id = 1;
UPDATE project_tasks SET created_by_user_id = 2 WHERE project_id = 2;
UPDATE project_tasks SET created_by_user_id = 5 WHERE project_id = 3;
ALTER TABLE projects ALTER COLUMN description SET DEFAULT 'No description provided';
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'PLANNED';
UPDATE project_tasks SET status = 'PLANNED' WHERE status IS NULL;
COMMIT;