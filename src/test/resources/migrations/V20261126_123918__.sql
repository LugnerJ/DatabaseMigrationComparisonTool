DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice;
DROP ROLE IF EXISTS bob;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE alice WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE bob WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice;
GRANT developer_role TO bob;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    birth_date DATE,
    preferences TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_attachments (
    attachment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path TEXT NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO developer_role;
REVOKE ALL ON TABLE departments FROM developer_role;
INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Design', 200000.00);
INSERT INTO users (user_id, username, email, dept_id) VALUES (1, 'alice_admin', 'alice@company.com', 1);
INSERT INTO users (user_id, username, email, dept_id) VALUES (2, 'bob_dev', 'bob@company.com', 1);
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (1, 1, 'Senior Project Manager');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (2, 2, 'Full Stack Developer');
INSERT INTO projects (project_id, project_name, owner_id, start_date) VALUES (1, 'Database Migration', 1, '2023-01-01');
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (1, 1, 'Setup Schema', 1, 2);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (2, 1, 'Migrate Data', 2, 2);
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (3, 1, 'Verify Integrity', 1, 1);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (1, 1, 2, 'Initial structure created.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (2, 2, 2, 'Bulk data migration in progress.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (3, 3, 1, 'Verification pending.');
INSERT INTO task_attachments (attachment_id, task_id, file_path) VALUES (1, 1, '/docs/schema_v1.sql');
INSERT INTO task_attachments (attachment_id, task_id, file_path) VALUES (2, 2, '/data/dump_2023.csv');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name) VALUES (2, 1, 2, 'Contributor');
UPDATE departments SET budget = budget + 50000.00 WHERE dept_id = 1;
UPDATE users SET is_active = TRUE WHERE dept_id = 1;
UPDATE projects SET end_date = '2024-12-31' WHERE project_id = 1;
UPDATE tasks SET priority = 3 WHERE task_name = 'Migrate Data';
UPDATE task_comments SET comment_text = 'Updated status: Done.' WHERE comment_id = 1;
UPDATE user_profiles SET preferences = 'Theme: Dark' WHERE user_id = 1;
UPDATE user_profiles SET preferences = 'Theme: Light' WHERE user_id = 2;
INSERT INTO departments (dept_id, dept_name, budget) VALUES (3, 'HR', 100000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (4, 'Marketing', 150000.00);
INSERT INTO users (user_id, username, email, dept_id) VALUES (3, 'charlie', 'charlie@company.com', 3);
INSERT INTO users (user_id, username, email, dept_id) VALUES (4, 'dave', 'dave@company.com', 4);
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (3, 3, 'HR Manager');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (4, 4, 'Social Media Lead');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name) VALUES (3, 1, 3, 'Auditor');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name) VALUES (4, 1, 4, 'Marketing Consultant');
UPDATE tasks SET description = 'Review all incoming data streams' WHERE task_id = 3;
UPDATE tasks SET description = 'Use optimized SQL scripts' WHERE task_id = 2;
UPDATE tasks SET description = 'Define initial table relationships' WHERE task_id = 1;
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (4, 3, 3, 'Review completed.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (5, 2, 4, 'Good performance observed.');
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (4, 1, 'Final Cleanup', 3, 1);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (6, 4, 1, 'Starting cleanup.');
INSERT INTO task_attachments (attachment_id, task_id, file_path) VALUES (3, 4, '/docs/cleanup_report.pdf');
UPDATE users SET is_active = FALSE WHERE username = 'dave';
UPDATE departments SET dept_name = 'Human Resources' WHERE dept_id = 3;
UPDATE projects SET project_name = 'Legacy Database Migration' WHERE project_id = 1;
INSERT INTO projects (project_id, project_name, owner_id, start_date) VALUES (2, 'New Website Launch', 4, '2023-06-01');
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (5, 2, 'Frontend Mockups', 2, 2);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (7, 5, 2, 'Mockups finished.');
INSERT INTO task_attachments (attachment_id, task_id, file_path) VALUES (4, 5, '/design/mockup.png');
UPDATE task_comments SET comment_text = 'Verified successful.' WHERE comment_id = 4;
UPDATE tasks SET due_date = '2023-12-01' WHERE task_id = 5;
UPDATE tasks SET due_date = '2023-11-20' WHERE task_id = 4;
UPDATE tasks SET due_date = '2023-11-15' WHERE task_id = 3;
UPDATE projects SET owner_id = 2 WHERE project_id = 2;
UPDATE user_profiles SET bio = 'Lead Developer' WHERE user_id = 2;
UPDATE users SET username = 'bob_senior' WHERE user_id = 2;
UPDATE departments SET budget = 120000.00 WHERE dept_id = 3;
UPDATE departments SET budget = 175000.00 WHERE dept_id = 4;
UPDATE project_assignments SET role_name = 'Project Manager' WHERE assignment_id = 1;
UPDATE project_assignments SET role_name = 'System Administrator' WHERE assignment_id = 2;
UPDATE user_profiles SET preferences = 'Theme: High Contrast' WHERE user_id = 3;
UPDATE user_profiles SET preferences = 'Theme: Dark' WHERE user_id = 4;
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (8, 4, 1, 'Final cleanup verified.');
INSERT INTO tasks (task_id, project_id, task_name, priority, assigned_to) VALUES (6, 2, 'Frontend Implementation', 1, 2);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (9, 6, 2, 'Implementing layout.');
INSERT INTO task_attachments (attachment_id, task_id, file_path) VALUES (5, 6, '/src/index.html');
UPDATE projects SET project_name = 'Modern Website Launch' WHERE project_id = 2;
UPDATE users SET is_active = TRUE WHERE username = 'dave';
UPDATE users SET email = 'david@company.com' WHERE user_id = 4;
UPDATE tasks SET description = 'Build home page' WHERE task_id = 6;
UPDATE tasks SET due_date = '2023-12-15' WHERE task_id = 6;
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE departments SET budget = 220000.00 WHERE dept_id = 2;
UPDATE project_assignments SET role_name = 'Contributor' WHERE assignment_id = 4;
UPDATE user_profiles SET bio = 'Marketing Specialist' WHERE user_id = 4;
UPDATE users SET username = 'dave_mkt' WHERE user_id = 4;
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (10, 6, 4, 'Looks good so far.');
UPDATE tasks SET priority = 2 WHERE task_id = 6;
UPDATE projects SET end_date = '2024-06-01' WHERE project_id = 2;
UPDATE user_profiles SET preferences = 'Theme: Default' WHERE user_id = 2;
UPDATE user_profiles SET preferences = 'Theme: Blue' WHERE user_id = 1;
UPDATE users SET email = 'alice.new@company.com' WHERE user_id = 1;
UPDATE tasks SET description = 'Clean unused indexes' WHERE task_id = 4;
UPDATE task_comments SET comment_text = 'Task verified and closed.' WHERE comment_id = 8;
UPDATE task_comments SET comment_text = 'Performance optimized.' WHERE comment_id = 5;
UPDATE departments SET dept_name = 'Engineering Division' WHERE dept_id = 1;
UPDATE departments SET dept_name = 'Design Studio' WHERE dept_id = 2;
UPDATE departments SET dept_name = 'Corporate HR' WHERE dept_id = 3;
UPDATE departments SET dept_name = 'Marketing Operations' WHERE dept_id = 4;
UPDATE tasks SET priority = 1 WHERE task_id = 1;
UPDATE tasks SET priority = 1 WHERE task_id = 2;
UPDATE tasks SET priority = 1 WHERE task_id = 3;
UPDATE tasks SET priority = 1 WHERE task_id = 4;
UPDATE tasks SET priority = 1 WHERE task_id = 5;
UPDATE tasks SET priority = 1 WHERE task_id = 6;