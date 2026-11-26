DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    login_count INT DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en',
    avatar_url VARCHAR(255),
    theme_setting VARCHAR(20) DEFAULT 'light',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget DECIMAL(15, 2),
    priority_level INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT DEFAULT 5
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO users (username, email, account_balance) VALUES ('admin_user', 'admin@example.com', 1000.50);
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project', CURRENT_DATE, 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Data Cleanup', CURRENT_DATE, 12000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Infrastructure Update', CURRENT_DATE, 25000.00);
INSERT INTO project_tasks (project_id, task_name, due_date) VALUES (1, 'Initial Schema Design', CURRENT_DATE + INTERVAL '7 days');
INSERT INTO project_tasks (project_id, task_name, due_date) VALUES (1, 'User Role Implementation', CURRENT_DATE + INTERVAL '14 days');
INSERT INTO project_tasks (project_id, task_name, due_date) VALUES (2, 'Table Indexing', CURRENT_DATE + INTERVAL '2 days');
INSERT INTO project_tasks (project_id, task_name, due_date) VALUES (3, 'Security Audit', CURRENT_DATE + INTERVAL '30 days');
INSERT INTO project_tasks (project_id, task_name, due_date) VALUES (3, 'Backup Configuration', CURRENT_DATE + INTERVAL '31 days');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the design phase.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Design approved.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Working on permissions.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'Lead systems administrator.', 'New York');
INSERT INTO user_profiles (user_id, bio, location) VALUES (2, 'Backend developer.', 'Berlin');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users ADD COLUMN department_code INT;
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_number INT;
ALTER TABLE task_comments ADD COLUMN severity_level INT DEFAULT 1;

INSERT INTO users (username, email) VALUES ('guest_user_1', 'guest1@example.com');
INSERT INTO users (username, email) VALUES ('guest_user_2', 'guest2@example.com');
INSERT INTO users (username, email) VALUES ('guest_user_3', 'guest3@example.com');
INSERT INTO users (username, email) VALUES ('guest_user_4', 'guest4@example.com');
INSERT INTO users (username, email) VALUES ('guest_user_5', 'guest5@example.com');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Log');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Sanitize Data');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Load Balancing');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Pending review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Looking into it');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 5, 'Seems good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 6, 'Requires testing');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 7, 'Completed');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN contact_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_worked INT;

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE users SET login_count = 1 WHERE user_id = 1;
UPDATE users SET account_balance = 2000.00 WHERE user_id = 2;
UPDATE user_profiles SET theme_setting = 'dark' WHERE profile_id = 1;

DELETE FROM project_assignments WHERE assignment_id = 100;
DELETE FROM task_comments WHERE comment_id = 100;
DELETE FROM project_tasks WHERE task_id = 100;
DELETE FROM projects WHERE project_id = 100;
DELETE FROM users WHERE user_id = 100;

ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20) DEFAULT 'none';
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE project_tasks ADD COLUMN risk_rating INT;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'private';
ALTER TABLE user_profiles ADD COLUMN timezone_offset INT;

INSERT INTO users (username, email) VALUES ('temp_user', 'temp@example.com');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 8, 'QA');
INSERT INTO projects (project_name, start_date) VALUES ('Documentation Project', CURRENT_DATE);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 8, 'Fixed minor issues');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Doc cleanup');

UPDATE users SET email = 'updated@example.com' WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Data Cleanup';
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 2;
UPDATE project_assignments SET role_name = 'Senior Dev' WHERE user_id = 2;
UPDATE user_profiles SET bio = 'Updated biography' WHERE profile_id = 2;

ALTER TABLE users ADD COLUMN security_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_by_id INT;

INSERT INTO users (username, email) VALUES ('system_monitor', 'monitor@example.com');
INSERT INTO projects (project_name, start_date) VALUES ('Maintenance', CURRENT_DATE);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Patching');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 9, 'Monitoring systems');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 9, 'Admin');

UPDATE users SET is_active = FALSE WHERE username = 'guest_user_1';
UPDATE projects SET is_archived = TRUE WHERE project_id = 2;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 3;
UPDATE project_assignments SET is_active = FALSE WHERE assignment_id = 2;
UPDATE user_profiles SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;

ALTER TABLE users ADD COLUMN temp_access_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN rating INT;
ALTER TABLE project_assignments ADD COLUMN department_id INT;

INSERT INTO users (username, email) VALUES ('dev_ops', 'devops@example.com');
INSERT INTO projects (project_name, start_date) VALUES ('API Development', CURRENT_DATE);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Route setup');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 10, 'Routes defined');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 10, 'DevOps');

UPDATE users SET department_code = 101 WHERE username = 'dev_ops';
UPDATE projects SET visibility_level = 'public' WHERE project_id = 3;
UPDATE project_tasks SET priority_label = 'high' WHERE task_id = 4;
UPDATE project_assignments SET hours_worked = 40 WHERE assignment_id = 1;
UPDATE user_profiles SET internal_id = 'EMP-001' WHERE profile_id = 1;

ALTER TABLE users ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN deployment_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);

INSERT INTO users (username, email) VALUES ('data_analyst', 'analyst@example.com');
INSERT INTO projects (project_name, start_date) VALUES ('Report Gen', CURRENT_DATE);
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Exporting data');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 11, 'Export completed');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 11, 'Analyst');

UPDATE users SET security_level = 5 WHERE username = 'data_analyst';
UPDATE projects SET budget_currency = 'USD' WHERE project_id = 1;
UPDATE project_tasks SET version_number = '1.0.1' WHERE task_id = 1;
UPDATE project_assignments SET assignment_type = 'remote' WHERE assignment_id = 3;
UPDATE user_profiles SET timezone_offset = -5 WHERE profile_id = 2;