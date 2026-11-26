DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code VARCHAR(10),
    is_admin BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    funding_total NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    assigned_to_user_id INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON system_users TO report_viewer;
GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO system_users (username, email_address) VALUES ('admin_user', 'admin@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name, is_admin) VALUES (1, 'System', 'Admin', TRUE);
INSERT INTO projects (project_name, funding_total, start_date) VALUES ('Infrastructure Migration', 50000.00, '2023-10-01');
INSERT INTO project_tasks (task_title, project_id) VALUES ('Initial DB Setup', 1);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting phase one');
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
INSERT INTO system_users (username, email_address) VALUES ('dev_one', 'dev1@company.com');
INSERT INTO system_users (username, email_address) VALUES ('dev_two', 'dev2@company.com');
INSERT INTO projects (project_name, funding_total) VALUES ('Cloud Deployment', 120000.00);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Backend Engineer');
UPDATE projects SET funding_total = funding_total + 5000 WHERE project_id = 1;
UPDATE user_profiles SET internal_rank = 1 WHERE user_id = 1;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
INSERT INTO system_users (username, email_address) VALUES ('manager_a', 'manager_a@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'John', 'Doe');
INSERT INTO project_tasks (task_title, project_id, priority_level) VALUES ('Task X', 2, 2);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Working on it');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 3, 'Refactoring code');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 4, 'Manager');
INSERT INTO projects (project_name, funding_total) VALUES ('Security Audit', 75000.00);
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE projects SET project_phase = 'Planning' WHERE project_id = 3;
ALTER TABLE projects ALTER COLUMN funding_total SET DEFAULT 0.00;
ALTER TABLE system_users ALTER COLUMN account_status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN visibility_level SET DEFAULT 'private';
INSERT INTO system_users (username, email_address) VALUES ('qa_tester', 'qa@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Jane', 'Smith');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 5, 'QA Engineer');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 5, 'Tests passed');
UPDATE projects SET project_description = 'Audit internal systems' WHERE project_id = 3;
UPDATE system_users SET account_status = 'active' WHERE username = 'qa_tester';
UPDATE projects SET is_active = FALSE WHERE project_id = 1;
INSERT INTO projects (project_name, funding_total) VALUES ('Legacy Cleanup', 10000.00);
INSERT INTO project_tasks (task_title, project_id) VALUES ('Archive old data', 4);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 1, 'Cleanup started');
INSERT INTO system_users (username, email_address) VALUES ('temp_user', 'temp@company.com');
UPDATE system_users SET preferred_language = 'en-US' WHERE username = 'admin_user';
UPDATE system_users SET preferred_language = 'en-GB' WHERE username = 'dev_one';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE task_id = 2;
INSERT INTO system_users (username, email_address) VALUES ('support_rep', 'support@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (7, 'Support', 'Agent');
UPDATE project_tasks SET actual_hours = 35 WHERE task_id = 1;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 4, 'Approved');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 7, 'Support Liaison');
UPDATE projects SET sponsor_name = 'Corporate Finance' WHERE project_id = 2;
UPDATE projects SET sponsor_name = 'IT Division' WHERE project_id = 3;
UPDATE project_tasks SET priority_level = 5 WHERE task_id = 3;
UPDATE user_profiles SET office_location = 'HQ' WHERE user_id = 1;
UPDATE user_profiles SET office_location = 'Remote' WHERE user_id = 2;
UPDATE user_profiles SET office_location = 'Remote' WHERE user_id = 3;
UPDATE user_profiles SET office_location = 'HQ' WHERE user_id = 4;
UPDATE user_profiles SET office_location = 'Site B' WHERE user_id = 5;
UPDATE user_profiles SET office_location = 'Site C' WHERE user_id = 7;
INSERT INTO system_users (username, email_address) VALUES ('contractor_01', 'cont1@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (8, 'Contractor', 'One');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 8, 'Consultant');
UPDATE projects SET project_phase = 'Execution' WHERE project_id = 2;
UPDATE projects SET project_phase = 'Completed' WHERE project_id = 1;
UPDATE projects SET funding_total = 150000.00 WHERE project_id = 2;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 8, 'Report submitted');
UPDATE system_users SET account_status = 'active' WHERE username = 'contractor_01';
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 2;
UPDATE project_tasks SET actual_hours = 110 WHERE task_id = 2;
UPDATE system_users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE system_users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE system_users SET phone_number = '555-0103' WHERE user_id = 3;
UPDATE system_users SET phone_number = '555-0104' WHERE user_id = 4;
UPDATE system_users SET phone_number = '555-0105' WHERE user_id = 5;
UPDATE system_users SET phone_number = '555-0107' WHERE user_id = 7;
UPDATE system_users SET phone_number = '555-0108' WHERE user_id = 8;
INSERT INTO system_users (username, email_address) VALUES ('audit_bot', 'audit@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (9, 'Audit', 'Bot');
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 3;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 9, 'Auto-check complete');
UPDATE project_assignments SET role_name = 'Lead Auditor' WHERE user_id = 5 AND project_id = 3;
UPDATE projects SET sponsor_name = 'Operations' WHERE project_id = 4;
UPDATE projects SET project_phase = 'Maintenance' WHERE project_id = 4;
UPDATE user_profiles SET internal_rank = 5 WHERE user_id = 8;
UPDATE user_profiles SET internal_rank = 10 WHERE user_id = 9;
INSERT INTO system_users (username, email_address) VALUES ('guest_user', 'guest@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (10, 'Guest', 'User');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 10, 'Observer');
UPDATE system_users SET account_status = 'active' WHERE username = 'guest_user';
UPDATE projects SET project_description = 'Routine cleanup' WHERE project_id = 4;
UPDATE system_users SET preferred_language = 'es-ES' WHERE username = 'guest_user';
UPDATE projects SET funding_total = 12000.00 WHERE project_id = 4;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE task_id = 3;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 8, 'Performance optimized');
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE system_users SET phone_number = '555-0199' WHERE user_id = 10;
UPDATE projects SET is_active = TRUE WHERE project_id = 4;
UPDATE project_tasks SET priority_level = 4 WHERE task_id = 1;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 4, 'Archiving files');
UPDATE projects SET sponsor_name = 'Internal Audit' WHERE project_id = 3;
UPDATE user_profiles SET office_location = 'Site D' WHERE user_id = 10;
UPDATE project_tasks SET task_title = 'Archive Legacy Data' WHERE task_id = 3;
UPDATE system_users SET account_status = 'locked' WHERE username = 'temp_user';
UPDATE projects SET project_name = 'Q4 Security Audit' WHERE project_id = 3;
UPDATE project_assignments SET role_name = 'Lead Manager' WHERE user_id = 4 AND project_id = 1;
UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 3;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Closing ticket');
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE system_users SET preferred_language = 'en-US' WHERE username = 'support_rep';
UPDATE user_profiles SET internal_rank = 3 WHERE user_id = 7;
UPDATE projects SET funding_total = 160000.00 WHERE project_id = 2;
UPDATE projects SET project_description = 'Infrastructure phase 2' WHERE project_id = 1;
UPDATE project_tasks SET task_title = 'Setup Production Env' WHERE task_id = 1;
UPDATE system_users SET phone_number = '555-0000' WHERE username = 'audit_bot';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP WHERE task_id = 1;
UPDATE user_profiles SET office_location = 'Remote' WHERE user_id = 9;
UPDATE projects SET is_active = FALSE WHERE project_id = 3;
UPDATE system_users SET account_status = 'active' WHERE username = 'manager_a'