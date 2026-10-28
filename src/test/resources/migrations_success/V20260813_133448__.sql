DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(20),
    department VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level VARCHAR(20)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
INSERT INTO users (username, email, role_name, department) VALUES ('admin_user', 'admin@example.com', 'Admin', 'IT');
INSERT INTO users (username, email, role_name, department) VALUES ('dev_lead', 'dev@example.com', 'Lead', 'Dev');
INSERT INTO projects (project_name, budget, start_date, status, priority_level, owner_id) VALUES ('Alpha Platform', 50000.00, '2023-01-01', 'In Progress', 1, 1);
INSERT INTO projects (project_name, budget, start_date, status, priority_level, owner_id) VALUES ('Beta Integration', 25000.00, '2023-06-01', 'Planning', 2, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Setup DB', 'Initialize Postgres', 2, 10, 5);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'API Design', 'Define endpoints', 2, 20, 15);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours, actual_hours) VALUES (2, 'Research', 'Market analysis', 2, 40, 30);
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 2, 'Editor');
INSERT INTO audit_logs (table_name, action_type, performed_by, remarks) VALUES ('users', 'INSERT', 1, 'Created user admin_user');
INSERT INTO audit_logs (table_name, action_type, performed_by, remarks) VALUES ('projects', 'INSERT', 1, 'Started project Alpha Platform');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_contributed INTEGER;
UPDATE tasks SET is_completed = TRUE WHERE actual_hours <= estimated_hours;
UPDATE projects SET status = 'Completed' WHERE status = 'Finished';
UPDATE users SET is_active = FALSE WHERE username = 'old_user';
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_users_role ON users(role_name);
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO developer_user;
INSERT INTO audit_logs (table_name, action_type, performed_by, remarks) VALUES ('system', 'UPDATE', 1, 'Mass migration update completed');
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_members;
SELECT count(*) FROM audit_logs;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN permission_level SET DEFAULT 'Viewer';
INSERT INTO users (username, email, role_name, department) VALUES ('tester_one', 'test1@example.com', 'Tester', 'QA');
INSERT INTO projects (project_name, budget, start_date, status, priority_level, owner_id) VALUES ('Gamma Migration', 10000.00, '2024-01-01', 'Active', 3, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (3, 'Review Code', 'Peer review', 3, 5);
INSERT INTO audit_logs (table_name, action_type, performed_by, remarks) VALUES ('projects', 'INSERT', 1, 'Created Gamma Migration');
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (3, 3, 'Viewer');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET client_name = 'Global Tech' WHERE project_name = 'Alpha Platform';
UPDATE projects SET client_name = 'FinCorp' WHERE project_name = 'Beta Integration';
UPDATE tasks SET severity_score = 5 WHERE title = 'Setup DB';
UPDATE tasks SET severity_score = 3 WHERE title = 'API Design';
UPDATE project_members SET hours_contributed = 5 WHERE user_id = 2;
INSERT INTO audit_logs (table_name, action_type, performed_by, remarks) VALUES ('tasks', 'UPDATE', 1, 'Updated severity for tasks');
CREATE INDEX idx_task_title ON tasks(title);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_audit_log_timestamp ON audit_logs(log_timestamp);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_users_department ON users(department);
INSERT INTO audit_logs (table_name, action_type, performed_by, remarks) VALUES ('database', 'MAINTENANCE', 1, 'Optimized indexes');
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM project_members;
SELECT * FROM audit_logs;