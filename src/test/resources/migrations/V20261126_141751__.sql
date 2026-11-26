DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS access_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS reporter_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT REFERENCES system_users(user_id)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    user_id INT REFERENCES system_users(user_id),
    role_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INT REFERENCES system_users(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INT,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    access_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON system_users TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
INSERT INTO system_users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO system_users (username, email) VALUES ('reporter', 'rep@system.local');
INSERT INTO departments (dept_name, manager_id) VALUES ('Engineering', 1);
INSERT INTO projects (project_name, owner_id) VALUES ('Core Migration', 1);
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase 1');
INSERT INTO project_tasks (milestone_id, task_description, priority, status) VALUES (1, 'Setup DB', 1, 'Open');
INSERT INTO project_tasks (milestone_id, task_description, priority, status) VALUES (1, 'Verify Constraints', 2, 'In Progress');
INSERT INTO project_tasks (milestone_id, task_description, priority, status) VALUES (1, 'Run Load Test', 3, 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration setup started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Checking FK integrity');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Awaiting approval');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO access_logs (user_id, ip_address) VALUES (1, '127.0.0.1');
INSERT INTO access_logs (user_id, ip_address) VALUES (2, '192.168.1.1');
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN budget INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN severity_score INT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE access_logs ADD COLUMN session_id VARCHAR(100);
INSERT INTO system_users (username, email) VALUES ('tester_a', 'test_a@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_b', 'test_b@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_c', 'test_c@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_d', 'test_d@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_e', 'test_e@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_f', 'test_f@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_g', 'test_g@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_h', 'test_h@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_i', 'test_i@system.local');
INSERT INTO system_users (username, email) VALUES ('tester_j', 'test_j@system.local');
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 5 WHERE task_id = 3;
UPDATE projects SET budget = 50000 WHERE project_id = 1;
UPDATE departments SET office_location = 'Building A' WHERE dept_id = 1;
UPDATE task_comments SET severity_score = 5 WHERE comment_id = 1;
UPDATE task_comments SET severity_score = 1 WHERE comment_id = 2;
UPDATE task_comments SET severity_score = 3 WHERE comment_id = 3;
ALTER TABLE department_members ADD COLUMN joined_date DATE;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INT;
ALTER TABLE access_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE department_members ADD COLUMN contract_type VARCHAR(50);