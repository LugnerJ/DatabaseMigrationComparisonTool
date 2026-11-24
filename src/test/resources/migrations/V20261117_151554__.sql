DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    employee_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    manager_id INTEGER REFERENCES users(user_id),
    description TEXT,
    priority INTEGER,
    internal_code VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'open',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    log_level VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES users(user_id)
);
INSERT INTO users (username, email, department, employee_code) VALUES ('admin_user', 'admin@corp.com', 'IT', 'EMP001');
INSERT INTO projects (name, start_date, budget, status, manager_id) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'active', 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Database Schema Setup', 20, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'User Migration Script', 15, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Permissions Review', 10, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Indexing Strategy', 8, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Backup Implementation', 5, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Security Audit', 12, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Documentation Update', 10, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Log Monitoring', 6, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Load Testing', 20, 1);
INSERT INTO tasks (project_id, title, estimated_hours, created_by) VALUES (1, 'Performance Tuning', 15, 1);
INSERT INTO project_logs (project_id, log_message, log_level, actor_id) VALUES (1, 'Task Created', 'INFO', 1);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN hours_spent INTEGER DEFAULT 0;
ALTER TABLE project_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN source_ip VARCHAR(50);
INSERT INTO users (username, email, department, employee_code) VALUES ('manager_bob', 'bob@corp.com', 'MGMT', 'MGR001');
INSERT INTO users (username, email, department, employee_code) VALUES ('dev_alice', 'alice@corp.com', 'DEV', 'DEV001');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (1, 3, 'Lead Developer');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (2, 3, 'Support Developer');
INSERT INTO projects (name, start_date, status, manager_id) VALUES ('Cloud Transition', '2023-06-01', 'pending', 2);
INSERT INTO projects (name, start_date, status, manager_id) VALUES ('Legacy Cleanup', '2023-07-01', 'active', 2);
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (2, 'Project Initiation', 'INFO', 2, 'prod');
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (3, 'Refactoring Started', 'DEBUG', 3, 'dev');
UPDATE tasks SET severity_level = 'high' WHERE estimated_hours > 15;
UPDATE tasks SET severity_level = 'medium' WHERE estimated_hours BETWEEN 10 AND 15;
UPDATE tasks SET severity_level = 'low' WHERE estimated_hours < 10;
UPDATE projects SET is_confidential = TRUE WHERE status = 'active';
UPDATE users SET office_location = 'New York' WHERE department = 'IT';
UPDATE users SET office_location = 'San Francisco' WHERE department = 'DEV';
UPDATE users SET office_location = 'London' WHERE department = 'MGMT';
ALTER TABLE tasks ADD COLUMN phase VARCHAR(50);
UPDATE tasks SET phase = 'Analysis' WHERE task_id IN (1, 2);
UPDATE tasks SET phase = 'Implementation' WHERE task_id IN (3, 4, 5);
UPDATE tasks SET phase = 'Testing' WHERE task_id IN (6, 7, 8);
UPDATE tasks SET phase = 'Deployment' WHERE task_id IN (9, 10);
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (1, 'Phase Analysis Complete', 'INFO', 1, 'prod');
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (1, 'Phase Implementation Started', 'INFO', 1, 'prod');
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (1, 'Configuration Updated', 'WARN', 1, 'prod');
UPDATE tasks SET recurrence_rule = 'FREQ=DAILY' WHERE severity_level = 'high';
UPDATE project_logs SET log_level = 'ERROR' WHERE log_message LIKE '%Fail%';
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (1, 'Cleanup Routine Executed', 'INFO', 1, 'prod');
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
UPDATE projects SET owner_group = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET owner_group = 'Cloud_Ops' WHERE project_id = 2;
UPDATE projects SET owner_group = 'Legacy_Ops' WHERE project_id = 3;
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (1, 'Finalization sequence initiated', 'INFO', 1, 'prod');
UPDATE task_assignments SET manager_approval = TRUE WHERE user_id = 3;
INSERT INTO project_logs (project_id, log_message, log_level, actor_id, environment) VALUES (1, 'Migration Process Successfully Completed', 'INFO', 1, 'prod')