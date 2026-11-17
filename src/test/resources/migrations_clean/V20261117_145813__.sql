DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status TEXT DEFAULT 'pending',
    phone_number TEXT,
    department TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'draft',
    priority INTEGER,
    tags TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    visibility_level TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;
GRANT SELECT ON users TO app_user_viewer;
GRANT SELECT ON projects TO app_user_viewer;
GRANT SELECT ON project_members TO app_user_viewer;
GRANT SELECT ON tasks TO app_user_viewer;
GRANT SELECT ON task_comments TO app_user_viewer;
GRANT SELECT ON project_assignments TO app_user_viewer;
INSERT INTO users (username, email, full_name, department) VALUES ('admin_sys', 'admin@example.com', 'System Administrator', 'IT');
INSERT INTO projects (project_name, description, status) VALUES ('Migration Project', 'Database schema migration', 'active');
INSERT INTO tasks (project_id, title, details) VALUES (1, 'Initial Setup', 'Create tables and users');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department) VALUES ('user_one', 'user1@example.com', 'John Doe', 'Engineering');
INSERT INTO users (username, email, full_name, department) VALUES ('user_two', 'user2@example.com', 'Jane Smith', 'Design');
INSERT INTO projects (project_name, description, status) VALUES ('Alpha Phase', 'Development cycle', 'planning');
INSERT INTO tasks (project_id, title, details) VALUES (2, 'Design Docs', 'Drafting initial sketches');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO project_assignments (task_id, user_id, notes) VALUES (1, 1, 'Lead task');
INSERT INTO project_assignments (task_id, user_id, notes) VALUES (2, 2, 'Drafting phase');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Initial review pending');
UPDATE projects SET status = 'completed' WHERE project_name = 'Migration Project';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_sys';
UPDATE tasks SET completion_percentage = 100 WHERE title = 'Initial Setup';
UPDATE task_comments SET comment_text = 'Updated: Migration successfully deployed' WHERE comment_id = 1;
UPDATE project_assignments SET is_archived = TRUE WHERE notes = 'Lead task';
ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN is_private SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN is_lead SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_archived SET DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department) VALUES ('guest', 'guest@example.com', 'Guest User', 'External');
INSERT INTO projects (project_name, description, status) VALUES ('Public Portal', 'Frontend web interface', 'development');
INSERT INTO tasks (project_id, title, details) VALUES (3, 'UI Layout', 'Responsive design implementation');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Adding basic HTML structure');
UPDATE tasks SET actual_hours = 12, complexity_level = 3 WHERE title = 'UI Layout';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Public Portal';
UPDATE users SET is_active = FALSE WHERE username = 'guest';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN priority_level TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN review_status TEXT DEFAULT 'pending';
INSERT INTO users (username, email, full_name, department) VALUES ('hr_user', 'hr@example.com', 'Human Resources', 'HR');
INSERT INTO projects (project_name, description, status) VALUES ('HR System', 'Employee portal', 'testing');
INSERT INTO tasks (project_id, title, details) VALUES (4, 'Payroll Setup', 'Configure payment cycles');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Testing payroll calculations');
UPDATE tasks SET completion_percentage = 50 WHERE title = 'Payroll Setup';
UPDATE projects SET budget = 75000.00 WHERE project_name = 'HR System';
UPDATE users SET bio = 'HR Expert' WHERE username = 'hr_user';
ALTER TABLE users ADD COLUMN preference_theme TEXT DEFAULT 'light';
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;