DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    bio TEXT,
    last_login TIMESTAMP,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level VARCHAR(20) DEFAULT 'read'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_viewer;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@company.com', 'System Administrator');
INSERT INTO projects (title, description, budget) VALUES ('Main Project', 'Central migration project', 50000.00);
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Initial Setup', 'Configure the initial database schema');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Schema migration started successfully.');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE title = 'Main Project';
UPDATE project_tasks SET completed = TRUE WHERE title = 'Initial Setup';
UPDATE task_comments SET is_edited = TRUE WHERE comment_id = 1;
INSERT INTO users (username, email) VALUES ('dev_user_1', 'dev1@company.com');
INSERT INTO users (username, email) VALUES ('dev_user_2', 'dev2@company.com');
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 2, 'admin');
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 3, 'read');
INSERT INTO project_assignments (project_id, assigned_user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, assigned_user_id, role_description) VALUES (1, 3, 'QA Tester');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Security Review', 'Conduct full security audit');
INSERT INTO project_tasks (project_id, title, task_description) VALUES (1, 'Documentation', 'Write technical specs');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Task assigned to lead.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Ready for review.');
UPDATE project_tasks SET priority_level = 'high' WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 'medium' WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 'low' WHERE task_id = 3;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
UPDATE users SET timezone = 'UTC' WHERE username = 'admin_user';
UPDATE projects SET region = 'EMEA' WHERE title = 'Main Project';
UPDATE project_tasks SET category = 'Engineering' WHERE title = 'Initial Setup';
INSERT INTO users (username, email) VALUES ('guest_viewer', 'guest@company.com');
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 4, 'read');
UPDATE users SET is_active = FALSE WHERE username = 'guest_viewer';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
INSERT INTO task_comments (task_id, user_id, comment_body, reaction_count) VALUES (1, 1, 'Finalizing the structure', 5);
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 3;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN notes TEXT;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE project_tasks SET is_blocked = FALSE WHERE task_id = 1;
UPDATE users SET subscription_type = 'premium' WHERE username = 'admin_user';
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Still working on this.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 3, 'Looks good so far.');
UPDATE project_members SET notes = 'Primary contact' WHERE user_id = 2;
UPDATE project_members SET notes = 'Backup contact' WHERE user_id = 3;
ALTER TABLE users ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_failed_attempt TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
UPDATE projects SET category_tag = 'Internal' WHERE project_id = 1;
UPDATE projects SET contact_email = 'admin@company.com' WHERE project_id = 1;
UPDATE project_tasks SET verification_status = 'verified' WHERE task_id = 1;
UPDATE users SET failure_count = 0 WHERE username = 'admin_user';
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE task_comments SET visibility_level = 'public' WHERE comment_id > 0;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE projects ADD COLUMN logo_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
UPDATE project_tasks SET environment = 'production' WHERE task_id = 1;
UPDATE projects SET logo_path = '/logos/project1.png' WHERE project_id = 1;
UPDATE users SET theme_preference = 'light' WHERE username = 'dev_user_1';
ALTER TABLE projects ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
UPDATE project_tasks SET reporter_id = 1 WHERE task_id = 1;
UPDATE project_tasks SET reporter_id = 1 WHERE task_id = 2;
UPDATE project_tasks SET reporter_id = 2 WHERE task_id = 3;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN release_date DATE;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
UPDATE projects SET version_number = '1.0.0' WHERE project_id = 1;
UPDATE users SET two_factor_enabled = TRUE WHERE username = 'admin_user';
ALTER TABLE project_tasks ADD COLUMN impact_factor INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER DEFAULT 0;
UPDATE project_tasks SET effort_estimate = 40 WHERE task_id = 1;
UPDATE project_tasks SET effort_estimate = 20 WHERE task_id = 2;
UPDATE project_tasks SET effort_estimate = 10 WHERE task_id = 3;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(20) DEFAULT 'password';
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20) DEFAULT 'low';
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_urgent = TRUE WHERE task_id = 1;
UPDATE projects SET security_classification = 'high' WHERE project_id = 1;
UPDATE users SET authentication_method = 'oauth' WHERE username = 'admin_user'