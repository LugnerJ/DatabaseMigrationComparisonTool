DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    department VARCHAR(100),
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    status VARCHAR(20) DEFAULT 'todo',
    estimated_hours INTEGER
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    log_entry TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    performed_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    allocation_percentage INTEGER DEFAULT 100
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_logs TO developer_user;
INSERT INTO users (username, email, role_name, department) VALUES ('admin', 'admin@corp.com', 'admin', 'IT');
INSERT INTO users (username, email, role_name, department) VALUES ('dev1', 'dev1@corp.com', 'developer', 'Engineering');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Beta', '2023-06-01', 75000.00, 'active');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup Database', 2, 20);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Configure Networking', 2, 10);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Design API', 2, 40);
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead Dev');
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (1, 'Initial schema design complete', 2);
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (1, 'Added indices for performance', 2);
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (2, 'Firewall rules updated', 2);
UPDATE users SET login_count = login_count + 1 WHERE username = 'admin';
UPDATE projects SET status = 'completed' WHERE project_id = 1 AND budget < 60000;
UPDATE tasks SET status = 'in_progress' WHERE assigned_to = 2;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
ALTER TABLE task_logs ADD COLUMN duration_spent INTEGER DEFAULT 0;
CREATE TABLE temp_audit_storage (
    id SERIAL PRIMARY KEY,
    reference_id INTEGER,
    change_type VARCHAR(10),
    snapshot_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO temp_audit_storage (reference_id, change_type) SELECT project_id, 'NEW' FROM projects;
DROP TABLE temp_audit_storage;
INSERT INTO users (username, email, role_name, department) VALUES ('qa_tester', 'qa@corp.com', 'qa', 'Testing');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Quality Check', '2023-12-01', 10000.00);
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (3, 3, 'QA Lead');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Run Unit Tests', 3, 5);
UPDATE tasks SET status = 'completed' WHERE title = 'Run Unit Tests';
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (4, 'All tests passed successfully', 3);
UPDATE users SET is_active = FALSE WHERE username = 'admin';
UPDATE projects SET priority = 5 WHERE project_name = 'Migration Beta';
UPDATE tasks SET status = 'archived' WHERE project_id = 1;
INSERT INTO users (username, email, role_name, department) VALUES ('manager_user', 'mngr@corp.com', 'manager', 'Ops');
UPDATE project_assignments SET allocation_percentage = 50 WHERE user_id = 2;
INSERT INTO projects (project_name, start_date, budget) VALUES ('Documentation Phase', '2024-01-01', 5000.00);
ALTER TABLE tasks ADD COLUMN comments TEXT;
UPDATE tasks SET comments = 'Standard priority task' WHERE estimated_hours < 20;
UPDATE tasks SET comments = 'High priority project task' WHERE estimated_hours >= 20;
INSERT INTO users (username, email, role_name, department) VALUES ('dev2', 'dev2@corp.com', 'developer', 'Engineering');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (4, 4, 'Writer');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (4, 'Write User Manual', 4, 15);
UPDATE users SET login_count = 5 WHERE username = 'dev1';
UPDATE tasks SET status = 'planned' WHERE task_id = 4;
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (4, 'Outlining chapters', 4);
UPDATE projects SET description = 'Main platform core migration' WHERE project_id = 1;
UPDATE projects SET description = 'Middleware service rewrite' WHERE project_id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev2';
UPDATE tasks SET due_date = '2024-05-01' WHERE task_id = 4;
DELETE FROM task_logs WHERE log_entry = 'Firewall rules updated';
UPDATE projects SET status = 'on_hold' WHERE project_name = 'Migration Beta';
INSERT INTO users (username, email, role_name, department) VALUES ('hr_admin', 'hr@corp.com', 'hr', 'HR');
UPDATE users SET department = 'Operations' WHERE department = 'Ops';
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (2, 4, 'Analyst');
UPDATE tasks SET status = 'done' WHERE status = 'completed';
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (3, 'API structure finalized', 2);
UPDATE projects SET budget = 80000.00 WHERE project_id = 2;
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE tasks SET estimated_hours = 25 WHERE title = 'Setup Database';
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10) DEFAULT 'low';
UPDATE tasks SET severity_level = 'high' WHERE estimated_hours > 20;
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (1, 'Severity updated to high', 2);
UPDATE projects SET version_number = 2 WHERE project_id = 1;
UPDATE users SET email = 'admin_new@corp.com' WHERE username = 'admin';
UPDATE projects SET priority = 10 WHERE project_id = 1;
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (2, 'Cleanup temporary files', 2);
UPDATE users SET login_count = 10 WHERE username = 'dev1';
DELETE FROM task_logs WHERE duration_spent = 0 AND log_entry = 'Cleanup temporary files';
UPDATE tasks SET status = 'in_progress' WHERE status = 'todo' AND due_date < '2025-01-01';
UPDATE projects SET end_date = '2024-12-31' WHERE status = 'active';
INSERT INTO users (username, email, role_name, department) VALUES ('intern', 'intern@corp.com', 'intern', 'Engineering');
UPDATE tasks SET assigned_to = 5 WHERE task_id = 4;
UPDATE project_assignments SET allocation_percentage = 20 WHERE user_id = 5;
UPDATE users SET department = 'Development' WHERE role_name = 'developer';
INSERT INTO task_logs (task_id, log_entry, performed_by) VALUES (4, 'Reviewed internal docs', 5);
UPDATE projects SET budget = budget + 500 WHERE project_id = 4;
UPDATE users SET login_count = 0 WHERE username = 'intern';
UPDATE tasks SET severity_level = 'medium' WHERE severity_level = 'low' AND project_id = 4;
UPDATE projects SET status = 'active' WHERE project_name = 'Documentation Phase';
UPDATE tasks SET status = 'in_progress' WHERE status = 'planned' AND title = 'Write User Manual';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'intern';
UPDATE project_assignments SET assigned_role = 'Junior Developer' WHERE user_id = 5;
UPDATE tasks SET comments = 'Need to update after review' WHERE task_id = 4;
UPDATE projects SET priority = 2 WHERE project_id = 4;
UPDATE tasks SET due_date = '2024-06-01' WHERE task_id = 4;
UPDATE users SET is_active = TRUE WHERE username = 'intern';
UPDATE projects SET description = 'Documentation' WHERE project_id = 4;
UPDATE task_logs SET duration_spent = 2 WHERE log_entry = 'Outlining chapters';
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 4;
UPDATE users SET role_name = 'Senior Developer' WHERE username = 'dev1';
UPDATE projects SET version_number = 3 WHERE project_id = 1;
UPDATE tasks SET status = 'done' WHERE status = 'in_progress' AND task_id = 4;
UPDATE users SET email = 'dev1_pro@corp.com' WHERE username = 'dev1';
UPDATE projects SET priority = 1 WHERE project_id = 1;
UPDATE tasks SET severity_level = 'medium' WHERE task_id = 1;
UPDATE task_logs SET duration_spent = 5 WHERE log_id = 1;
UPDATE projects SET budget = 50500.00 WHERE project_id = 1;
UPDATE users SET login_count = 11 WHERE username = 'dev1';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE tasks SET status = 'done' WHERE project_id = 1;
UPDATE users SET department = 'Management' WHERE username = 'manager_user';
UPDATE project_assignments SET allocation_percentage = 100 WHERE user_id = 4;
UPDATE projects SET end_date = '2024-02-01' WHERE project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'manager_user';
UPDATE tasks SET comments = 'Finalized' WHERE project_id = 1;
UPDATE projects SET priority = 0 WHERE project_id = 1;
UPDATE tasks SET severity_level = 'low' WHERE task_id = 1;
UPDATE task_logs SET duration_spent = 10 WHERE log_id = 1;
UPDATE projects SET budget = 50500.00 WHERE project_id = 1;
UPDATE users SET login_count = 1 WHERE username = 'manager_user';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE tasks SET status = 'done' WHERE project_id = 1;
UPDATE users SET department = 'Management' WHERE username = 'manager_user';
UPDATE project_assignments SET allocation_percentage = 100 WHERE user_id = 4;
UPDATE projects SET end_date = '2024-02-01' WHERE project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'manager_user';
UPDATE tasks SET comments = 'Finalized' WHERE project_id = 1;
UPDATE projects SET priority = 0 WHERE project_id = 1;
UPDATE tasks SET severity_level = 'low' WHERE task_id = 1;
UPDATE task_logs SET duration_spent = 10 WHERE log_id = 1;
UPDATE projects SET budget = 50500.00 WHERE project_id = 1;
UPDATE users SET login_count = 1 WHERE username = 'manager_user'