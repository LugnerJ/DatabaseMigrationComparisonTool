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
    email VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    avatar_url VARCHAR(255),
    birth_date DATE,
    department VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
INSERT INTO system_users (username, email, is_admin) VALUES ('admin_user', 'admin@example.com', TRUE);
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Admin', 'IT');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Database migration task', 50000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Drafting Schema', 20);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration setup started');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Testing Migrations', 15);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Pending unit testing');
INSERT INTO system_users (username, email) VALUES ('dev_user_01', 'dev01@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_02', 'dev02@example.com');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'QA Engineer');
UPDATE projects SET budget = 55000.00 WHERE project_name = 'Migration Project';
UPDATE project_tasks SET completion_percentage = 10 WHERE title = 'Drafting Schema';
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10) DEFAULT 'MEDIUM';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE system_users ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'contributor';
ALTER TABLE user_profiles ALTER COLUMN department SET DEFAULT 'General';
INSERT INTO system_users (username, email) VALUES ('manager_user', 'mgr@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Resource Audit', 1000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Review Logs', 5);
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Starting the audit process now');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 4, 'Manager');
INSERT INTO system_users (username, email) VALUES ('guest_user', 'guest@example.com');
UPDATE system_users SET status = 'active' WHERE username = 'admin_user';
UPDATE user_profiles SET internal_code = 'ADM001' WHERE user_id = 1;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE estimated_hours > 10;
INSERT INTO system_users (username, email) VALUES ('new_employee', 'new@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (6, 'Jane', 'Doe', 'Marketing');
INSERT INTO projects (project_name, budget) VALUES ('Campaign Alpha', 20000.00);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 6, 'Campaign Lead');
UPDATE project_tasks SET completion_percentage = 100 WHERE title = 'Review Logs';
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Audit completed successfully');
UPDATE projects SET is_active = FALSE WHERE project_name = 'Resource Audit';
INSERT INTO system_users (username, email) VALUES ('backup_admin', 'backup@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (7, 'Backup', 'Administrator');
UPDATE system_users SET is_admin = TRUE WHERE username = 'backup_admin';
INSERT INTO projects (project_name, budget) VALUES ('Security Patch', 5000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (4, 'Deploy Patch', 2);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 7, 'Security Admin');
UPDATE project_tasks SET priority_label = 'URGENT' WHERE title = 'Deploy Patch';
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 7, 'Applying urgent security fixes');
UPDATE project_tasks SET completion_percentage = 50 WHERE title = 'Deploy Patch';
INSERT INTO system_users (username, email) VALUES ('external_consultant', 'ext@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (8, 'External', 'Partner');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 8, 'Consultant');
UPDATE projects SET budget = 6000.00 WHERE project_name = 'Security Patch';
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 8, 'Assessing system vulnerabilities');
UPDATE user_profiles SET bio = 'Senior security consultant' WHERE user_id = 8;
UPDATE projects SET description = 'Urgent infrastructure security update' WHERE project_name = 'Security Patch';
INSERT INTO system_users (username, email) VALUES ('intern_01', 'intern01@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (9, 'John', 'Intern');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 9, 'Assistant');
UPDATE system_users SET status = 'on-boarding' WHERE username = 'intern_01';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Drafting Schema';
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 9, 'Learning the ropes of migration');
UPDATE project_tasks SET priority_label = 'LOW' WHERE title = 'Drafting Schema';
INSERT INTO system_users (username, email) VALUES ('db_admin', 'dbadmin@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (10, 'Database', 'Admin');
UPDATE system_users SET is_admin = TRUE WHERE username = 'db_admin';
UPDATE projects SET budget = 100000.00 WHERE project_name = 'Migration Project';
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 10, 'Lead DBA');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 10, 'Ready for final testing phase');
UPDATE project_tasks SET completion_percentage = 25 WHERE title = 'Testing Migrations';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE title = 'Testing Migrations';
UPDATE user_profiles SET department = 'Database Operations' WHERE user_id = 10;
UPDATE projects SET description = 'Large scale data migration to PG16' WHERE project_name = 'Migration Project';
INSERT INTO system_users (username, email) VALUES ('hr_manager', 'hr@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (11, 'Human', 'Resources');
UPDATE user_profiles SET department = 'HR' WHERE user_id = 11;
INSERT INTO projects (project_name, budget) VALUES ('Employee Review', 2000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (5, 'Conduct Annual Reviews', 80);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 11, 'HR Manager');
UPDATE system_users SET status = 'active' WHERE username = 'hr_manager';
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 11, 'Planning the review schedule');
UPDATE projects SET description = 'Annual employee performance evaluation' WHERE project_name = 'Employee Review';
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE title = 'Conduct Annual Reviews';
UPDATE project_tasks SET completion_percentage = 0 WHERE title = 'Conduct Annual Reviews';
UPDATE user_profiles SET bio = 'Handling personnel affairs' WHERE user_id = 11;
INSERT INTO system_users (username, email) VALUES ('analyst_01', 'analyst01@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (12, 'Data', 'Analyst');
UPDATE user_profiles SET department = 'Analytics' WHERE user_id = 12;
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 12, 'Reporting');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 12, 'Preparing data for reviews');
UPDATE projects SET budget = 2500.00 WHERE project_name = 'Employee Review';
UPDATE project_tasks SET estimated_hours = 20 WHERE title = 'Conduct Annual Reviews'