DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_user;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    department VARCHAR(100),
    clearance_level INTEGER DEFAULT 1,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES system_users(user_id),
    written_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description TEXT
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Alpha', 50000.00, 'in_progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Beta', 75000.50, 'planned');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema Setup', 10);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Documentation', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Frontend Wireframes', 8);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial migration complete', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Pending review', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for assets', 1);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO system_users (username, email, last_login) VALUES ('dev_one', 'dev1@corp.com', CURRENT_TIMESTAMP);
INSERT INTO system_users (username, email, last_login) VALUES ('dev_two', 'dev2@corp.com', CURRENT_TIMESTAMP);
INSERT INTO system_users (username, email, last_login) VALUES ('pm_one', 'pm1@corp.com', CURRENT_TIMESTAMP);
INSERT INTO users_metadata (user_id, department, clearance_level) VALUES (2, 'Engineering', 2);
INSERT INTO users_metadata (user_id, department, clearance_level) VALUES (3, 'Engineering', 2);
INSERT INTO users_metadata (user_id, department, clearance_level) VALUES (4, 'Management', 3);
UPDATE projects SET status = 'active' WHERE status = 'in_progress';
UPDATE project_tasks SET estimated_hours = 40 WHERE priority > 5;
UPDATE project_tasks SET estimated_hours = 10 WHERE priority <= 5;
DELETE FROM task_comments WHERE author_id IS NULL;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_metadata ADD COLUMN phone_number VARCHAR(20);
INSERT INTO projects (project_name, budget, status, region) VALUES ('Cloud Migration', 120000.00, 'planned', 'North-America');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Assess Infrastructure', 10, 80);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 2, 'Cloud Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'DevOps Engineer');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Initial assessment done', 2);
UPDATE project_tasks SET actual_hours = 15 WHERE task_id = 1;
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 2;
ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
UPDATE projects SET manager_id = 4 WHERE project_name = 'Project Alpha';
UPDATE projects SET manager_id = 4 WHERE project_name = 'Project Beta';
UPDATE projects SET manager_id = 4 WHERE project_name = 'Cloud Migration';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Need more resources', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Adding resources now', 4);
UPDATE system_users SET bio = 'Senior Software Engineer with 10 years experience' WHERE username = 'admin_user';
UPDATE system_users SET bio = 'Database Expert' WHERE username = 'dev_one';
UPDATE system_users SET bio = 'System Administrator' WHERE username = 'dev_two';
UPDATE system_users SET bio = 'Project Lead' WHERE username = 'pm_one';
INSERT INTO users_metadata (user_id, department, clearance_level, phone_number) VALUES (1, 'Admin', 5, '555-0101');
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
INSERT INTO task_comments (task_id, comment_text, author_id, edit_count) VALUES (1, 'Minor spelling correction', 1, 1);
UPDATE task_comments SET comment_text = 'Database Schema Setup V2' WHERE task_id = 1 AND comment_id = 1;
UPDATE projects SET budget = budget * 1.10 WHERE status = 'planned';
UPDATE projects SET budget = budget * 1.05 WHERE status = 'active';
INSERT INTO system_users (username, email) VALUES ('guest_user', 'guest@corp.com');
INSERT INTO users_metadata (user_id, department, clearance_level) VALUES (5, 'Public', 0);
UPDATE project_tasks SET priority = priority + 1 WHERE estimated_hours > 50;
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_locked = TRUE WHERE priority > 9;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Locked task for review', 4);
UPDATE projects SET region = 'Global' WHERE region IS NULL;
UPDATE projects SET internal_code = 'P-001' WHERE project_name = 'Project Alpha';
UPDATE projects SET internal_code = 'P-002' WHERE project_name = 'Project Beta';
UPDATE projects SET internal_code = 'P-003' WHERE project_name = 'Cloud Migration';
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
UPDATE projects SET completion_percentage = 25 WHERE project_name = 'Project Alpha';
UPDATE projects SET completion_percentage = 10 WHERE project_name = 'Project Beta';
UPDATE projects SET completion_percentage = 5 WHERE project_name = 'Cloud Migration';
ALTER TABLE users_metadata ADD COLUMN office_location VARCHAR(100);
UPDATE users_metadata SET office_location = 'New York' WHERE department = 'Engineering';
UPDATE users_metadata SET office_location = 'London' WHERE department = 'Management';
UPDATE users_metadata SET office_location = 'Remote' WHERE department = 'Public';
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
UPDATE project_assignments SET hourly_rate = 150.00 WHERE user_id = 2;
UPDATE project_assignments SET hourly_rate = 120.00 WHERE user_id = 3;
UPDATE project_assignments SET hourly_rate = 200.00 WHERE user_id = 1;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Closing comment thread', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Confirmed', 2);
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE status = 'active';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '90 days' WHERE status = 'planned';
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%urgent%';
ALTER TABLE project_tasks ADD COLUMN complexity_index INTEGER DEFAULT 1;
UPDATE project_tasks SET complexity_index = 5 WHERE estimated_hours > 40;
UPDATE project_tasks SET complexity_index = 2 WHERE estimated_hours <= 40;
UPDATE project_tasks SET complexity_index = 10 WHERE task_name = 'Database Schema Setup';
INSERT INTO system_users (username, email) VALUES ('temp_user', 'temp@corp.com');
UPDATE system_users SET is_active = FALSE WHERE username = 'temp_user';
UPDATE projects SET budget = 0.00 WHERE project_name = 'Project Beta' AND budget < 0;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Adding notes to API doc', 3);
UPDATE project_tasks SET priority = 1 WHERE task_name = 'Frontend Wireframes';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_archived = FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2) DEFAULT 0.00;
UPDATE task_comments SET sentiment_score = 0.85 WHERE comment_text LIKE '%complete%';
UPDATE task_comments SET sentiment_score = 0.10 WHERE comment_text LIKE '%urgent%';
UPDATE task_comments SET sentiment_score = 0.50 WHERE sentiment_score = 0.00;
ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'General';
UPDATE projects SET category = 'Infrastructure' WHERE project_name = 'Cloud Migration';
UPDATE projects SET category = 'Software' WHERE project_name = 'Project Alpha';
UPDATE projects SET category = 'Software' WHERE project_name = 'Project Beta';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Ready for review', 3);
UPDATE project_tasks SET is_locked = FALSE WHERE task_name = 'Frontend Wireframes';
UPDATE projects SET last_updated = CURRENT_TIMESTAMP;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Final check before launch', 1);
UPDATE project_tasks SET actual_hours = 20 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 25 WHERE task_id = 1;
UPDATE system_users SET username = 'admin_senior' WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Project Alpha';
UPDATE projects SET completion_percentage = 100 WHERE project_name = 'Project Alpha';
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
UPDATE project_tasks SET archived_at = CURRENT_TIMESTAMP WHERE project_id = 1;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Archiving task due to project completion', 1);
UPDATE projects SET is_archived = TRUE WHERE status = 'completed';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Final progress report', 3);
UPDATE projects SET completion_percentage = 100 WHERE status = 'completed';
UPDATE system_users SET email = 'senior_admin@corp.com' WHERE username = 'admin_senior';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Migration in final stages', 2);
UPDATE project_tasks SET priority = 0 WHERE task_id = 4;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Final cleanup done', 2);
UPDATE projects SET status = 'completed', is_archived = TRUE WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET archived_at = CURRENT_TIMESTAMP WHERE project_id = 3;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Wait for approval', 3);
UPDATE project_tasks SET priority = 10 WHERE task_id = 3;
UPDATE project_tasks SET is_locked = TRUE WHERE task_id = 3;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Locking task for audit', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Audit finished, unlocking', 4);
UPDATE project_tasks SET is_locked = FALSE WHERE task_id = 3;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Closing all tasks for project', 4);
UPDATE project_tasks SET archived_at = CURRENT_TIMESTAMP WHERE project_id = 2;
UPDATE projects SET status = 'completed', is_archived = TRUE WHERE project_name = 'Project Beta';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Cleanup operation finished', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Cleanup operation finished', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Cleanup operation finished', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Cleanup operation finished', 1);
UPDATE projects SET last_updated = CURRENT_TIMESTAMP;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_senior';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_two';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'pm_one';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'guest_user';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'temp_user';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Database migration finalized', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Documentation finalized', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Wireframes finalized', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Infrastructure migration finalized', 1);
UPDATE projects SET last_updated = CURRENT_TIMESTAMP;
UPDATE system_users SET is_active = TRUE WHERE username = 'temp_user';
UPDATE users_metadata SET clearance_level = 1 WHERE user_id = 5;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'System ready for transition', 4);
UPDATE projects SET status = 'maintenance' WHERE project_name = 'Project Alpha';
UPDATE projects SET is_archived = FALSE WHERE project_name = 'Project Alpha';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Maintenance mode enabled', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Maintenance mode enabled', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Maintenance mode enabled', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Maintenance mode enabled', 4);
UPDATE system_users SET username = 'super_admin' WHERE username = 'admin_senior';
UPDATE system_users SET email = 'superadmin@corp.com' WHERE username = 'super_admin';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Migration script concluded', 1);
UPDATE projects SET last_updated = CURRENT_TIMESTAMP;