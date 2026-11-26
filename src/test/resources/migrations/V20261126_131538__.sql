DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url TEXT,
    department TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    client_name TEXT,
    location TEXT,
    external_ref_id TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status TEXT DEFAULT 'todo',
    severity TEXT,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    tags TEXT[]
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE,
    work_capacity_percentage INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO users (username, email, full_name, department) VALUES ('dev1', 'dev1@corp.com', 'John Doe', 'Engineering');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 75000.00, 'in_progress');
INSERT INTO tasks (title, project_id, status) VALUES ('Initial Setup', 1, 'done');
INSERT INTO tasks (title, project_id, status) VALUES ('Database Migration', 1, 'in_progress');
INSERT INTO tasks (title, project_id, status) VALUES ('UI Design', 2, 'todo');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN slack_id TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN language_pref TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN points INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE project_members ADD COLUMN skill_set TEXT[];
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_project_members_user_id ON project_members(user_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_projects_priority ON projects(priority)