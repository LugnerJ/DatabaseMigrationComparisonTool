DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_user_id INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Complex Database Migration', 'active');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup Schema', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup completed');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE name = 'Migration Project';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Setup Schema';
UPDATE user_profiles SET bio = 'Senior Database Architect' WHERE user_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE user_id = 1;
INSERT INTO users (username, email) VALUES ('guest_user', 'guest@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Guest', 'Account');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Added initial project documentation');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Technical Writer');
UPDATE users SET is_active = TRUE WHERE username = 'guest_user';
UPDATE projects SET end_date = '2025-12-31' WHERE name = 'Migration Project';
UPDATE project_tasks SET due_date = '2024-06-01' WHERE title = 'Documentation';
UPDATE task_comments SET is_flagged = FALSE WHERE user_id = 2;
UPDATE project_assignments SET role_name = 'Junior Technical Writer' WHERE user_id = 2;
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Developer', 'One');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backend Implementation', 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Started working on API endpoints');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Backend Developer');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE projects SET description = 'Optimizing complex relational data structures' WHERE name = 'Migration Project';
UPDATE project_tasks SET estimated_hours = 120 WHERE title = 'Backend Implementation';
UPDATE user_profiles SET internal_code = 'DEV-001' WHERE user_id = 3;
UPDATE project_assignments SET is_lead = FALSE WHERE user_id = 3;
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Developer', 'Two');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Frontend Development', 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Started working on React components');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 4, 'Frontend Developer');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_two';
UPDATE projects SET status = 'in-progress' WHERE name = 'Migration Project';
UPDATE project_tasks SET due_date = '2024-07-01' WHERE title = 'Frontend Development';
UPDATE user_profiles SET internal_code = 'DEV-002' WHERE user_id = 4;
UPDATE project_assignments SET role_name = 'UI/UX Developer' WHERE user_id = 4;
INSERT INTO users (username, email) VALUES ('qa_tester', 'qa@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'QA', 'Tester');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Quality Assurance Testing', 8);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 5, 'Reviewing core functionality');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 5, 'QA Engineer');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'qa_tester';
UPDATE projects SET budget = 60000.00 WHERE name = 'Migration Project';
UPDATE project_tasks SET estimated_hours = 60 WHERE title = 'Quality Assurance Testing';
UPDATE user_profiles SET bio = 'Focus on integration tests' WHERE user_id = 5;
UPDATE project_assignments SET is_lead = FALSE WHERE user_id = 5;
INSERT INTO users (username, email) VALUES ('manager_user', 'mgr@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (6, 'Project', 'Manager');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Resource Allocation', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 6, 'Approved budget increase');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 6, 'Project Lead');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'manager_user';
UPDATE projects SET manager_id = 6 WHERE name = 'Migration Project';
UPDATE project_tasks SET due_date = '2024-05-15' WHERE title = 'Resource Allocation';
UPDATE user_profiles SET internal_code = 'MGR-001' WHERE user_id = 6;
UPDATE project_assignments SET is_lead = TRUE WHERE user_id = 6;
INSERT INTO users (username, email) VALUES ('archivist_user', 'arc@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (7, 'Data', 'Archivist');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Archive Old Data', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 7, 'Backing up legacy tables');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 7, 'Database Admin');
UPDATE users SET is_active = FALSE WHERE username = 'archivist_user';
UPDATE projects SET description = 'Migrating and archiving legacy databases' WHERE name = 'Migration Project';
UPDATE project_tasks SET estimated_hours = 20 WHERE title = 'Archive Old Data';
UPDATE user_profiles SET bio = 'Managing SQL storage efficiency' WHERE user_id = 7;
UPDATE project_assignments SET is_lead = FALSE WHERE user_id = 7