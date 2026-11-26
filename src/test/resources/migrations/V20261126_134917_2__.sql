DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_projects_manager ON projects(created_by);
CREATE INDEX idx_profiles_user_id ON profiles(user_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_project_members_user_id ON project_members(user_id);
CREATE INDEX idx_tasks_priority ON tasks(priority);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_name ON projects(project_name);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Initial system setup', 10000.00);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Setup DB', 'completed', 5);
INSERT INTO profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Owner');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration completed successfully.');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Refactor Queries', 'pending', 3);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Fix Indices', 'pending', 4);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Starting refactor now.');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 2, 'Developer');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (3, 'Developer', 'Two');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 3, 'QA');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Documentation', 'todo', 1);
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Performance Review', 'todo', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Waiting for assets.');
INSERT INTO tasks (project_id, title, status, priority) VALUES (1, 'Backup Setup', 'pending', 5);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 3);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 4);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 5);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 6);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN location VARCHAR(255);
ALTER TABLE profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE users ADD COLUMN employee_id INTEGER;
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN renewal_date DATE;
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN discount_percent NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN site_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER REFERENCES users(user_id)