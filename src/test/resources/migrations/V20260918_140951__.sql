DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    completion_percentage INTEGER,
    notes TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by INTEGER REFERENCES users(user_id),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON audit_logs TO auditor_role;
GRANT SELECT ON projects TO auditor_role;
GRANT SELECT ON tasks TO auditor_role;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@corp.com', 'System', 'Admin');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 50000.00, 'Active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 75000.00, 'Planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma', 120000.00, 'Completed');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta', 25000.00, 'Active');
INSERT INTO projects (project_name, budget, status) VALUES ('Epsilon', 10000.00, 'Active');
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (1, 'Setup DB', 1, 'Done');
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (1, 'Design UI', 2, 'In Progress');
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (2, 'API Auth', 1, 'Pending');
INSERT INTO audit_logs (action_type, table_name, record_id) VALUES ('INSERT', 'projects', 1);
INSERT INTO audit_logs (action_type, table_name, record_id) VALUES ('INSERT', 'projects', 2);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_user ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_users_email ON users(email);
UPDATE projects SET status = 'Archived' WHERE budget < 15000;
UPDATE tasks SET status = 'Completed', completion_percentage = 100 WHERE status = 'Done';
UPDATE tasks SET priority = 3 WHERE priority IS NULL;
UPDATE users SET department = 'IT' WHERE username = 'admin';
INSERT INTO users (username, email, first_name, last_name) VALUES ('user1', 'u1@corp.com', 'John', 'Doe');
INSERT INTO users (username, email, first_name, last_name) VALUES ('user2', 'u2@corp.com', 'Jane', 'Smith');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('UPDATE', 'users', 2, 1);
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by) VALUES ('INSERT', 'tasks', 3, 1);
UPDATE projects SET description = 'Core infrastructure project' WHERE project_name = 'Alpha';
UPDATE projects SET description = 'Marketing portal overhaul' WHERE project_name = 'Beta';
UPDATE tasks SET notes = 'Critical path' WHERE task_name = 'Setup DB';
ALTER TABLE users RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;
ALTER TABLE tasks RENAME COLUMN blocker_reason TO impediment;