DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    bio TEXT,
    preferred_language TEXT DEFAULT 'en',
    theme_preference TEXT DEFAULT 'light',
    timezone TEXT DEFAULT 'UTC'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    deadline DATE,
    manager_id INTEGER REFERENCES application_users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    status TEXT DEFAULT 'open',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES application_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_user_email ON application_users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
GRANT SELECT, INSERT, UPDATE ON application_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON application_users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status) ON project_tasks TO developer_user;
GRANT SELECT ON project_members TO developer_user;
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO projects (project_name, description, manager_id) VALUES ('Migration Project', 'Database migration task', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Implement Schema', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
INSERT INTO users_metadata (user_id, bio) VALUES (1, 'System Administrator');
INSERT INTO users_metadata (user_id, bio) VALUES (2, 'Core Developer');
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Migration Project';
UPDATE project_tasks SET priority = 5 WHERE task_name = 'Implement Schema';
UPDATE project_members SET role = 'lead' WHERE user_id = 2;
INSERT INTO application_users (username, email) VALUES ('temp_user', 'temp@example.com');
INSERT INTO users_metadata (user_id, bio) VALUES (3, 'Temporary account');
UPDATE application_users SET is_active = FALSE WHERE username = 'temp_user';
INSERT INTO projects (project_name, description) VALUES ('Archived Project', 'Old system project');
UPDATE projects SET deadline = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Migration Project';
UPDATE project_tasks SET status = 'in-progress' WHERE task_name = 'Implement Schema';
INSERT INTO application_users (username, email) VALUES ('tester_user', 'tester@example.com');
INSERT INTO users_metadata (user_id, bio) VALUES (4, 'QA Engineer');
INSERT INTO project_members (project_id, user_id) VALUES (1, 4);
UPDATE project_tasks SET status = 'review' WHERE status = 'in-progress';
INSERT INTO application_users (username, email) VALUES ('manager_two', 'mgr2@example.com');
INSERT INTO users_metadata (user_id, bio) VALUES (5, 'Project Manager Assistant');
UPDATE projects SET manager_id = 5 WHERE project_name = 'Archived Project';
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Documentation', 'pending');
UPDATE application_users SET is_active = TRUE WHERE username = 'tester_user';
UPDATE users_metadata SET theme_preference = 'dark' WHERE user_id = 2;
UPDATE users_metadata SET preferred_language = 'fr' WHERE user_id = 5;
UPDATE project_tasks SET priority = 2 WHERE task_name = 'Documentation';
INSERT INTO application_users (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO users_metadata (user_id, bio) VALUES (6, 'Guest account');
UPDATE project_members SET role = 'observer' WHERE user_id = 6;
UPDATE projects SET description = 'Updated description' WHERE project_id = 1;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '1 week' WHERE status = 'pending';
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 6;
UPDATE users_metadata SET timezone = 'PST' WHERE user_id = 1;
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE user_id = 4;
UPDATE project_tasks SET task_name = 'Final Review' WHERE task_name = 'Documentation';
UPDATE projects SET budget = budget + 5000 WHERE project_id = 1;
INSERT INTO application_users (username, email) VALUES ('backup_admin', 'backup@example.com');
INSERT INTO users_metadata (user_id, bio) VALUES (7, 'Backup account');
UPDATE application_users SET is_active = FALSE WHERE username = 'backup_admin';
UPDATE users_metadata SET theme_preference = 'high-contrast' WHERE user_id = 7;
UPDATE projects SET start_date = '2023-01-01' WHERE project_id = 2;
UPDATE project_tasks SET priority = 3 WHERE status = 'review';
UPDATE projects SET project_name = 'Global Project' WHERE project_id = 1;
UPDATE application_users SET username = 'super_admin' WHERE username = 'admin_user';
UPDATE users_metadata SET bio = 'Super Administrator' WHERE user_id = 1;
UPDATE project_tasks SET status = 'closed' WHERE status = 'review';
UPDATE project_members SET role = 'consultant' WHERE user_id = 4;
UPDATE projects SET description = 'Renamed and updated' WHERE project_id = 1;
UPDATE users_metadata SET timezone = 'CET' WHERE user_id = 2;
UPDATE projects SET budget = 100000.00 WHERE project_id = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE WHERE task_name = 'Final Review';
UPDATE application_users SET email = 'dev_updated@example.com' WHERE username = 'dev_one';
UPDATE project_members SET role = 'owner' WHERE user_id = 1;
UPDATE projects SET deadline = CURRENT_DATE + INTERVAL '90 days' WHERE project_id = 1;
UPDATE project_tasks SET priority = 1 WHERE task_name = 'Final Review';
UPDATE users_metadata SET preferred_language = 'de' WHERE user_id = 1;
UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE application_users SET is_active = TRUE WHERE username = 'temp_user';
UPDATE users_metadata SET bio = 'Reactivated user' WHERE user_id = 3;
UPDATE project_tasks SET assigned_to = 3 WHERE task_name = 'Final Review';
UPDATE project_members SET role = 'helper' WHERE user_id = 3;
UPDATE projects SET project_name = 'Corporate Project' WHERE project_id = 1;
UPDATE project_tasks SET status = 'archived' WHERE status = 'closed';
UPDATE users_metadata SET theme_preference = 'light' WHERE user_id = 3;
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE projects SET budget = 120000.00 WHERE project_id = 1;
UPDATE project_tasks SET task_name = 'Post-Review' WHERE task_name = 'Final Review';
UPDATE projects SET description = 'Refined scope' WHERE project_id = 1;
UPDATE users_metadata SET timezone = 'GMT' WHERE user_id = 3;
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE user_id = 3;
UPDATE application_users SET email = 'admin_new@example.com' WHERE username = 'super_admin';
UPDATE project_tasks SET priority = 4 WHERE task_name = 'Post-Review';
UPDATE projects SET start_date = CURRENT_DATE WHERE project_id = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '1 day' WHERE task_name = 'Post-Review';
UPDATE users_metadata SET bio = 'Senior Developer' WHERE user_id = 2;
UPDATE project_members SET role = 'lead' WHERE user_id = 2;
UPDATE projects SET deadline = CURRENT_DATE + INTERVAL '1 year' WHERE project_id = 1;
UPDATE application_users SET is_active = TRUE WHERE username = 'backup_admin';
UPDATE users_metadata SET bio = 'Backup user now active' WHERE user_id = 7;
UPDATE projects SET manager_id = 7 WHERE project_id = 1;
UPDATE project_tasks SET assigned_to = 7 WHERE task_name = 'Post-Review';
UPDATE project_members SET role = 'manager' WHERE user_id = 7;
UPDATE projects SET project_name = 'Legacy Project' WHERE project_id = 2;
UPDATE application_users SET username = 'bck_admin' WHERE username = 'backup_admin';
UPDATE users_metadata SET theme_preference = 'dark' WHERE user_id = 7;
UPDATE project_tasks SET status = 'open' WHERE status = 'archived';
UPDATE projects SET budget = 500.00 WHERE project_id = 2;
UPDATE users_metadata SET preferred_language = 'es' WHERE user_id = 7;
UPDATE project_members SET role = 'tester' WHERE user_id = 4;
UPDATE project_tasks SET task_name = 'System Test' WHERE task_name = 'Post-Review';
UPDATE projects SET description = 'Very old' WHERE project_id = 2;
UPDATE application_users SET email = 'mgr2_new@example.com' WHERE user_id = 5;
UPDATE users_metadata SET timezone = 'EST' WHERE user_id = 5;
UPDATE project_tasks SET priority = 1 WHERE task_name = 'System Test';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE user_id = 5;
UPDATE projects SET deadline = '2025-12-31' WHERE project_id = 2;
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 5;
UPDATE users_metadata SET bio = 'Assistant manager' WHERE user_id = 5;
UPDATE project_tasks SET due_date = '2025-01-01' WHERE task_name = 'System Test';
UPDATE projects SET manager_id = 1 WHERE project_id = 2;
UPDATE project_members SET role = 'admin' WHERE user_id = 1;
UPDATE application_users SET is_active = FALSE WHERE username = 'guest_user';
UPDATE users_metadata SET bio = 'Disabled guest' WHERE user_id = 6;
UPDATE project_tasks SET status = 'pending' WHERE task_name = 'System Test';
UPDATE projects SET budget = 0.00 WHERE project_id = 2;
UPDATE users_metadata SET theme_preference = 'light' WHERE user_id = 6;
UPDATE project_members SET role = 'guest' WHERE user_id = 6;
UPDATE application_users SET username = 'temp_user_new' WHERE username = 'temp_user';
UPDATE users_metadata SET preferred_language = 'en' WHERE user_id = 3;
UPDATE project_tasks SET assigned_to = 1 WHERE task_name = 'System Test';
UPDATE projects SET description = 'Finally closed' WHERE project_id = 2;
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE user_id = 6;
UPDATE application_users SET email = 'temp_user@example.com' WHERE username = 'temp_user_new';
UPDATE users_metadata SET timezone = 'UTC' WHERE user_id = 6;
UPDATE project_tasks SET priority = 9 WHERE task_name = 'System Test';
UPDATE projects SET deadline = CURRENT_DATE WHERE project_id = 2;
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE users_metadata SET bio = 'System admin again' WHERE user_id = 1;
UPDATE project_members SET role = 'owner' WHERE user_id = 1;
UPDATE project_tasks SET status = 'closed' WHERE task_name = 'System Test'