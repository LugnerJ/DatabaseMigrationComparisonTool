DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    owner_id INT REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    member_role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'open',
    effort_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@sys.com', 'admin');
INSERT INTO projects (project_name, description, status) VALUES ('Migration Alpha', 'System migration phase 1', 'active');
INSERT INTO projects (project_name, description, status) VALUES ('Cloud Shift', 'Moving data to cloud', 'planned');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Schema design', 'done');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Data import', 'in_progress');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (2, 'Networking config', 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Need to verify constraints');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Importing CSV chunks');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Validation check needed');
ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN complexity_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
UPDATE users SET login_attempts = 0 WHERE login_attempts IS NULL;
UPDATE projects SET complexity_level = 1 WHERE complexity_level IS NULL;
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@sys.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@sys.com');
INSERT INTO project_members (project_id, user_id, member_role) VALUES (1, 2, 'lead');
INSERT INTO project_members (project_id, user_id, member_role) VALUES (1, 3, 'contributor');
INSERT INTO project_members (project_id, user_id, member_role) VALUES (2, 2, 'manager');
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_date DATE DEFAULT CURRENT_DATE
);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
UPDATE project_tasks SET priority_label = 'high' WHERE status = 'done';
UPDATE project_tasks SET priority_label = 'medium' WHERE status = 'in_progress';
UPDATE project_tasks SET priority_label = 'low' WHERE status = 'open';
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Starting initial networking');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Wait for firewall clearance');
UPDATE users SET is_active = TRUE WHERE user_id > 0;
UPDATE projects SET budget = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget = 125000.50 WHERE project_id = 2;
INSERT INTO project_tasks (project_id, task_title, effort_hours) VALUES (2, 'Load balancing', 20);
INSERT INTO project_tasks (project_id, task_title, effort_hours) VALUES (1, 'Security audit', 40);
DELETE FROM project_members WHERE member_role = 'observer';
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'open';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Load balancer configured');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Audit reports ready');
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
INSERT INTO users (username, email) VALUES ('guest_account', 'guest@sys.com');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 4);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'DevOps' WHERE project_id = 2;
INSERT INTO project_tasks (project_id, task_title, status) VALUES (2, 'Backup cleanup', 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 4, 'Cleaning up legacy files');
ALTER TABLE users ADD COLUMN department VARCHAR(100);
UPDATE users SET department = 'IT' WHERE user_id < 5;
UPDATE users SET department = 'Operations' WHERE user_id = 5;
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Final documentation', 'open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 2, 'Documentation in progress');