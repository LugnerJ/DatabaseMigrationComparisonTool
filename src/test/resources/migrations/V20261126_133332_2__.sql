DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department TEXT,
    full_name TEXT,
    phone_number TEXT,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    priority INTEGER,
    status TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity TEXT,
    completion_percentage INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON project_members TO developer_role;
INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO users (username, email, full_name, department) VALUES ('dev_user', 'dev@corp.com', 'Lead Developer', 'Engineering');
INSERT INTO projects (owner_id, name, description, budget, status) VALUES (1, 'Alpha Project', 'Core Infrastructure', 50000.00, 'Active');
INSERT INTO tasks (project_id, assignee_id, title, severity) VALUES (1, 2, 'Setup DB', 'High');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead');
ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN nickname TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN version_code TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN secret_key TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE tasks ADD COLUMN environment TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance TEXT;
ALTER TABLE project_members ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_access BOOLEAN DEFAULT FALSE;
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_name ON projects(name);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_task_assignee ON tasks(assignee_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_task_title ON tasks(title);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_user_department ON users(department);
CREATE INDEX idx_project_budget ON projects(budget);
CREATE INDEX idx_task_severity ON tasks(severity);
CREATE INDEX idx_member_role ON project_members(role_name);
CREATE INDEX idx_user_created ON users(created_at);
CREATE INDEX idx_project_date ON projects(start_date);
CREATE INDEX idx_task_status ON tasks(completion_percentage);
CREATE INDEX idx_member_joined ON project_members(joined_date);
CREATE INDEX idx_user_phone ON users(phone_number);
CREATE INDEX idx_project_region ON projects(region)