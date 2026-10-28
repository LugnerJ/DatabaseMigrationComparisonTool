DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2),
    start_date DATE,
    end_date DATE,
    department VARCHAR(100),
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    project_id INT REFERENCES projects(project_id),
    assignment_role VARCHAR(50),
    hours_allocated INT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON tasks TO developer_user;
GRANT INSERT, UPDATE ON task_comments TO developer_user;
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_lead', 'lead@corp.com', 'manager');
INSERT INTO projects (project_name, budget, department) VALUES ('Alpha migration', 50000.00, 'Engineering');
INSERT INTO projects (project_name, budget, department) VALUES ('Beta interface', 25000.00, 'Design');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 1, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Refactor Auth', 2, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Design Mockups', 1, 'Completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Pending further requirements');
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (2, 1, 'Dev', 80);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, role) VALUES ('tester_one', 'test1@corp.com', 'qa');
INSERT INTO users (username, email, role) VALUES ('tester_two', 'test2@corp.com', 'qa');
INSERT INTO users (username, email, role) VALUES ('analyst_one', 'analyst1@corp.com', 'analyst');
INSERT INTO users (username, email, role) VALUES ('analyst_two', 'analyst2@corp.com', 'analyst');
INSERT INTO users (username, email, role) VALUES ('support_one', 'support1@corp.com', 'support');
INSERT INTO users (username, email, role) VALUES ('support_two', 'support2@corp.com', 'support');
INSERT INTO projects (project_name, budget, department) VALUES ('Delta release', 75000.00, 'Cloud');
INSERT INTO projects (project_name, budget, department) VALUES ('Gamma analytics', 40000.00, 'Data');
INSERT INTO tasks (project_id, title, priority, status, complexity) VALUES (3, 'Pipeline fix', 3, 'Pending', 5);
INSERT INTO tasks (project_id, title, priority, status, complexity) VALUES (4, 'Report generation', 2, 'In Progress', 3);
INSERT INTO task_comments (task_id, author_id, content, is_flagged) VALUES (3, 1, 'High priority fix required', TRUE);
INSERT INTO task_comments (task_id, author_id, content, is_flagged) VALUES (4, 2, 'Need more data samples', FALSE);
ALTER TABLE projects ADD COLUMN region VARCHAR(50) DEFAULT 'EMEA';
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (3, 2, 'QA', 40);
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (4, 3, 'QA', 50);
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (5, 4, 'Analyst', 60);
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (6, 4, 'Analyst', 60);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE tasks ADD COLUMN start_time TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE users ADD COLUMN department_id INT;
UPDATE tasks SET complexity = 10 WHERE priority = 3;
UPDATE projects SET budget = budget * 1.1 WHERE department = 'Engineering';
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 3, 'Checking documentation');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 4, 'Will review code tomorrow');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 5, 'Status updated to pending');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 6, 'Awaiting approval');
UPDATE projects SET region = 'NA' WHERE project_name LIKE 'Alpha%';
UPDATE tasks SET tags = 'urgent' WHERE priority = 3;
UPDATE users SET is_active = FALSE WHERE role = 'support';
ALTER TABLE projects ADD COLUMN kpi_goal FLOAT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (7, 1, 'Support', 20);
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (8, 2, 'Support', 20);
UPDATE tasks SET is_blocked = TRUE WHERE title LIKE '%fix%';
UPDATE task_comments SET sentiment_score = 5 WHERE is_flagged = FALSE;
UPDATE task_comments SET sentiment_score = 1 WHERE is_flagged = TRUE;
UPDATE projects SET kpi_goal = 95.5 WHERE budget > 50000;
UPDATE projects SET kpi_goal = 80.0 WHERE budget <= 50000;
UPDATE tasks SET start_time = CURRENT_TIMESTAMP WHERE status = 'In Progress';
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN updated_by INT;
ALTER TABLE task_comments ADD COLUMN original_comment_id INT;
UPDATE users SET last_updated = CURRENT_TIMESTAMP;
UPDATE projects SET created_by = 1;
UPDATE tasks SET updated_by = 2;
INSERT INTO users (username, email, role) VALUES ('guest_user', 'guest@corp.com', 'guest');
INSERT INTO projects (project_name, budget, department, region) VALUES ('External Audit', 10000.00, 'Finance', 'Global');
INSERT INTO tasks (project_id, title, priority, status) VALUES (5, 'Prepare docs', 2, 'New');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 9, 'Starting audit prep');
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
UPDATE users SET nickname = 'Admin' WHERE user_id = 1;
UPDATE users SET nickname = 'Manager' WHERE user_id = 2;
UPDATE projects SET project_type = 'Technical' WHERE department = 'Engineering';
UPDATE projects SET project_type = 'Operational' WHERE department = 'Finance';
UPDATE tasks SET review_required = FALSE WHERE status = 'Completed';
UPDATE task_comments SET visibility = 'private' WHERE author_id = 1;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_factor INT;
ALTER TABLE tasks ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reply_to_id INT;
UPDATE projects SET risk_factor = 2 WHERE budget > 30000;
UPDATE projects SET risk_factor = 1 WHERE budget <= 30000;
UPDATE tasks SET version_number = 2 WHERE status = 'In Progress';
INSERT INTO task_comments (task_id, author_id, content, reply_to_id) VALUES (5, 1, 'Approved', 5);
UPDATE users SET profile_summary = 'Senior System Admin' WHERE user_id = 1;
UPDATE users SET profile_summary = 'Project Lead' WHERE user_id = 2;
UPDATE projects SET risk_factor = 3 WHERE project_name = 'Alpha migration';
UPDATE tasks SET tags = 'high-priority' WHERE priority = 1;
UPDATE tasks SET tags = 'medium-priority' WHERE priority = 2;
UPDATE tasks SET tags = 'low-priority' WHERE priority = 3;
INSERT INTO projects (project_name, budget, department, region, project_type) VALUES ('Security Audit', 15000.00, 'IT', 'NA', 'Compliance');
INSERT INTO tasks (project_id, title, priority, status, tags) VALUES (6, 'Scan nodes', 1, 'Pending', 'security');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 1, 'Scanner initialized');
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_finish_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachments_present BOOLEAN DEFAULT FALSE;
UPDATE users SET office_location = 'New York' WHERE user_id < 5;
UPDATE users SET office_location = 'London' WHERE user_id >= 5;
UPDATE projects SET active_status = FALSE WHERE project_name LIKE 'Gamma%';
UPDATE tasks SET estimated_finish_date = CURRENT_TIMESTAMP + INTERVAL '7 days';
UPDATE task_comments SET attachments_present = TRUE WHERE content LIKE '%docs%';
INSERT INTO project_assignments (user_id, project_id, assignment_role, hours_allocated) VALUES (9, 6, 'Guest', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 9, 'Node scanning in progress');
COMMIT;