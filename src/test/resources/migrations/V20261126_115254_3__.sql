DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_user_role;
CREATE ROLE app_readonly_role;
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    project_lead_id INT REFERENCES users(user_id),
    status_code VARCHAR(20) DEFAULT 'INITIALIZED'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0,
    status VARCHAR(50) DEFAULT 'TODO'
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_name VARCHAR(100)
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INT,
    affected_table VARCHAR(100),
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly_role;
GRANT app_user_role TO app_admin_user;
ALTER TABLE users ALTER COLUMN username SET STATISTICS 1000;
ALTER TABLE projects ALTER COLUMN project_name SET STORAGE EXTENDED;
ALTER TABLE project_tasks ALTER COLUMN description SET STORAGE EXTERNAL;
INSERT INTO users (username, email, user_metadata) VALUES ('admin_sys', 'admin@example.com', 'System Administrator Account');
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Alpha Project', '2023-01-01', 50000.00);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize base schema', 5);
INSERT INTO task_assignments (task_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO user_sessions (user_id, ip_address, user_agent) VALUES (1, '127.0.0.1', 'Mozilla/5.0');
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('INITIAL_SETUP', 1, 'users', 'Base tables created');
INSERT INTO users (username, email, user_metadata) VALUES ('dev_one', 'dev1@example.com', 'Developer');
INSERT INTO users (username, email, user_metadata) VALUES ('dev_two', 'dev2@example.com', 'Developer');
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Beta Project', '2023-06-01', 25000.00);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Migrate Data', 'Move legacy data', 3);
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('ADD_USER', 1, 'users', 'Added dev_one');
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('ADD_USER', 1, 'users', 'Added dev_two');
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('ADD_PROJECT', 1, 'projects', 'Added Beta Project');
INSERT INTO task_assignments (task_id, user_id, role_name) VALUES (2, 2, 'Engineer');
INSERT INTO task_assignments (task_id, user_id, role_name) VALUES (2, 3, 'Tester');
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Gamma Project', '2024-01-01', 10000.00);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Security Audit', 'Perform code review', 10);
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('ADD_PROJECT', 1, 'projects', 'Added Gamma Project');
INSERT INTO user_sessions (user_id, ip_address, user_agent) VALUES (2, '192.168.1.10', 'Chrome');
INSERT INTO user_sessions (user_id, ip_address, user_agent) VALUES (3, '192.168.1.11', 'Firefox');
INSERT INTO users (username, email, user_metadata) VALUES ('mngr_one', 'mngr@example.com', 'Manager');
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('ADD_USER', 1, 'users', 'Added mngr_one');
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Delta Project', '2024-03-01', 75000.00);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (4, 'Deployment', 'Release version 1.0', 9);
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('ADD_PROJECT', 1, 'projects', 'Added Delta Project');
INSERT INTO task_assignments (task_id, user_id, role_name) VALUES (4, 4, 'Manager');
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Unit Testing', 'Write Junit tests', 4);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Integration', 'System integration', 6);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Cleanup', 'Refactor code', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Patching', 'Apply security patches', 8);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (4, 'QA Testing', 'Verify functionality', 7);
INSERT INTO audit_logs (event_name, actor_id, affected_table, details) VALUES ('BATCH_TASK', 1, 'project_tasks', 'Added multiple tasks');
UPDATE users SET is_active = TRUE WHERE username = 'admin_sys';
UPDATE projects SET status_code = 'IN_PROGRESS' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE title = 'Setup DB';
UPDATE users SET account_balance = 500.50 WHERE username = 'dev_one';
UPDATE users SET account_balance = 750.75 WHERE username = 'dev_two';
UPDATE projects SET budget_limit = 55000.00 WHERE project_name = 'Alpha Project';
UPDATE task_assignments SET role_name = 'Senior Developer' WHERE role_name = 'Lead Developer';
UPDATE projects SET end_date = '2024-12-31' WHERE project_name = 'Alpha Project';
UPDATE audit_logs SET details = 'Updated status for Alpha Project' WHERE log_id = 1;
UPDATE user_sessions SET ip_address = '127.0.0.2' WHERE user_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE title = 'Setup DB';
UPDATE project_tasks SET actual_hours = 18 WHERE title = 'Setup DB';
UPDATE users SET user_metadata = 'Manager - Senior' WHERE username = 'mngr_one';
UPDATE projects SET status_code = 'COMPLETED' WHERE project_name = 'Beta Project';
UPDATE audit_logs SET event_name = 'STATUS_CHANGE' WHERE event_name = 'ADD_PROJECT';
UPDATE projects SET budget_limit = 12000.00 WHERE project_name = 'Gamma Project';
UPDATE project_tasks SET priority = 1 WHERE priority = 10;
UPDATE project_tasks SET status = 'DONE' WHERE status = 'TODO';
UPDATE users SET is_active = FALSE WHERE username = 'dev_two';
UPDATE audit_logs SET occurred_at = CURRENT_TIMESTAMP WHERE log_id = 2;
UPDATE task_assignments SET assigned_at = CURRENT_TIMESTAMP WHERE assignment_id = 1;
UPDATE projects SET project_name = 'Alpha Project V2' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET title = 'Database Setup' WHERE title = 'Setup DB';
UPDATE user_sessions SET user_agent = 'Safari' WHERE session_id = 3;
UPDATE projects SET status_code = 'PENDING' WHERE project_name = 'Delta Project';
UPDATE users SET email = 'admin_new@example.com' WHERE username = 'admin_sys';
UPDATE audit_logs SET actor_id = 4 WHERE actor_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE estimated_hours = 0;
UPDATE projects SET project_lead_id = 4 WHERE project_id = 1;
UPDATE task_assignments SET role_name = 'Lead' WHERE role_name = 'Senior Developer';
UPDATE users SET account_balance = 1000.00 WHERE username = 'mngr_one';
UPDATE audit_logs SET details = 'Migration completed successfully' WHERE log_id = 5;