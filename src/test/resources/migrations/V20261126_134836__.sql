DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_role;
CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code VARCHAR(10),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    budget_amount NUMERIC(15, 2),
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id),
    category_label VARCHAR(100)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    token VARCHAR(512) NOT NULL,
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    is_valid BOOLEAN DEFAULT TRUE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    old_value TEXT,
    new_value TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user_role;
GRANT SELECT, INSERT ON user_sessions TO app_user_role;
GRANT SELECT ON audit_logs TO app_user_role;
ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reference_url TEXT;
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS logout_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_version VARCHAR(20);
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@internal.corp', 'System', 'Admin');
INSERT INTO projects (project_name, project_description, status) VALUES ('Initial Migration Project', 'Setup core database structure', 'ACTIVE');
INSERT INTO tasks (title, description, status) VALUES ('Database Normalization', 'Normalize audit logs and user tables', 'IN_PROGRESS');
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET budget_amount = 50000.00 WHERE project_name = 'Initial Migration Project';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Database Normalization';
INSERT INTO audit_logs (action_type, table_name, severity_level) VALUES ('TABLE_CREATION', 'all', 1);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_sessions_user ON user_sessions(user_id);
CREATE INDEX idx_audit_created ON audit_logs(created_at);
CREATE INDEX idx_assignments_task ON task_assignments(task_id);
CREATE INDEX idx_assignments_user ON task_assignments(user_id);
INSERT INTO user_sessions (user_id, token, ip_address) VALUES (1, 'default-secure-token-12345', '127.0.0.1');
UPDATE audit_logs SET severity_level = 2 WHERE table_name = 'projects';
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
COMMIT;