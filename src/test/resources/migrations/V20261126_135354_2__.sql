DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    user_role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    changed_by INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_state TEXT,
    new_state TEXT
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT ON audit_logs TO app_user;
INSERT INTO users (username, email, user_role) VALUES ('admin', 'admin@sys.local', 'admin');
INSERT INTO projects (name, description, status) VALUES ('Project Alpha', 'Alpha phase migration', 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_audit_log_type ON audit_logs(event_type);
CREATE INDEX idx_project_member_user ON project_members(user_id);
CREATE INDEX idx_user_role ON users(user_role);
CREATE INDEX idx_tasks_completed ON tasks(is_completed);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_priority ON tasks(priority);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_task_assignments_task ON task_assignments(task_id);
CREATE INDEX idx_task_assignments_user ON task_assignments(user_id);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_title ON tasks(title);
INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('SYSTEM_INIT', 'DB', 0, 1);
INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('USER_CREATED', 'users', 1, 1);
INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('PROJECT_CREATED', 'projects', 1, 1);
INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('TASK_CREATED', 'tasks', 1, 1);
INSERT INTO audit_logs (event_type, entity_name, entity_id, changed_by) VALUES ('MEMBER_ADDED', 'project_members', 1, 1);
COMMIT;