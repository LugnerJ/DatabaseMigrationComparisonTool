DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(20) DEFAULT 'dark',
    login_count INTEGER DEFAULT 0,
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    category VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    summary VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    tag_list VARCHAR(500)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Cloud Migration', 'Migrating data to cloud infrastructure', 50000.00, 'active');
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 1, 'Setup Database', 'in_progress');
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 1, 'Configure Networking', 'todo');
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 1, 'Run Load Tests', 'todo');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'owner');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN summary SET NOT NULL;
ALTER TABLE users RENAME COLUMN preferences_theme TO theme;
ALTER TABLE projects RENAME COLUMN version_number TO schema_version;
ALTER TABLE tasks RENAME COLUMN details TO full_description;
INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'Developer');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (2, 'Security Audit', 'Reviewing system permissions', 10000.00, 'planned');
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (2, 2, 'Analyze logs', 'todo');
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (2, 2, 'Update firewall', 'todo');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'contributor');
UPDATE users SET login_count = login_count + 1 WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 25 WHERE status = 'active';
UPDATE tasks SET status = 'completed' WHERE task_id = 1;
UPDATE tasks SET status = 'in_progress' WHERE summary = 'Analyze logs';
UPDATE projects SET budget = 55000.00 WHERE title = 'Cloud Migration';
INSERT INTO users (username, email, bio) VALUES ('support_staff', 'support@example.com', 'Support Team');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'viewer');
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 3, 'Ticket Review', 'todo');
UPDATE users SET is_active = FALSE WHERE username = 'support_staff';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_finish_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 3;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE users SET department = 'Engineering' WHERE username = 'dev_user';
UPDATE projects SET is_confidential = TRUE WHERE title = 'Security Audit';
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (2, 2, 'Final Report', 'planned');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'viewer');
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_accessed TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
UPDATE users SET language_preference = 'de' WHERE username = 'dev_user';
UPDATE tasks SET resolution_notes = 'Completed successfully.' WHERE task_id = 1;
UPDATE projects SET last_accessed = CURRENT_TIMESTAMP WHERE status = 'active';
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 1, 'Cleanup', 'todo');
ALTER TABLE projects ADD COLUMN owner_email_notification BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
UPDATE users SET mfa_enabled = TRUE WHERE username = 'admin_user';
UPDATE projects SET repo_url = 'https://github.com/example/cloud-mig' WHERE title = 'Cloud Migration';
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (2, 2, 'Alerting', 'todo');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'editor');
UPDATE project_members SET role = 'admin' WHERE user_id = 1 AND project_id = 1;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_spent_minutes INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
UPDATE users SET last_password_change = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET compliance_standard = 'ISO27001' WHERE title = 'Security Audit';
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 2, 'Refactor', 'todo');
UPDATE tasks SET time_spent_minutes = 120 WHERE task_id = 1;
UPDATE projects SET progress_percentage = 30 WHERE title = 'Cloud Migration';
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
UPDATE projects SET internal_code = 'CM-001' WHERE title = 'Cloud Migration';
UPDATE projects SET internal_code = 'SA-002' WHERE title = 'Security Audit';
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (2, 2, 'Docu', 'todo');
UPDATE users SET profile_picture_url = 'https://picsum.photos/200' WHERE username = 'admin_user';
UPDATE users SET profile_picture_url = 'https://picsum.photos/201' WHERE username = 'dev_user';
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'manager');
UPDATE tasks SET status = 'in_progress' WHERE task_id = 2;
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 2, 'Deployment', 'todo');
UPDATE projects SET progress_percentage = 40 WHERE title = 'Cloud Migration';
UPDATE tasks SET time_spent_minutes = 45 WHERE task_id = 2;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN team_size INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
UPDATE users SET office_location = 'HQ' WHERE username = 'admin_user';
UPDATE projects SET team_size = 3 WHERE title = 'Cloud Migration';
UPDATE tasks SET dependency_task_id = 1 WHERE task_id = 2;
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'manager');
UPDATE tasks SET resolution_notes = 'Documentation finished' WHERE task_id = 4;
UPDATE projects SET progress_percentage = 45 WHERE title = 'Cloud Migration';
UPDATE users SET login_count = 5 WHERE username = 'dev_user';
UPDATE projects SET status = 'completed' WHERE title = 'Security Audit';
INSERT INTO tasks (project_id, assignee_id, summary, status) VALUES (1, 1, 'Final check', 'todo');
UPDATE projects SET progress_percentage = 50 WHERE title = 'Cloud Migration'