DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50) DEFAULT 'member',
    account_balance INTEGER DEFAULT 0,
    last_login_date TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    priority_level INTEGER DEFAULT 1,
    department_code CHAR(5)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status_flag VARCHAR(20) DEFAULT 'open',
    estimated_hours INTEGER,
    deadline TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (title, description, budget) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', 50000);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Refactor DB', 1, 40);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Setup VPC', 1, 20);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Data Sync', 1, 60);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Identity Management', 1, 15);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Log Integration', 1, 10);
INSERT INTO projects (title, description, budget) VALUES ('AI Assistant', 'Build LLM wrapper', 150000);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Model Training', 2, 200);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('API Development', 2, 80);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Frontend UI', 2, 120);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Unit Testing', 2, 50);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Integration Testing', 2, 40);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Performance Tuning', 2, 30);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial thoughts on schema design.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Considering index improvements.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Network topology review required.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Security group rules updated.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 1, 'Bulk export tool is ready.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 1, 'SSO configuration pending.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (5, 1, 'Elasticsearch cluster health.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (6, 1, 'Dataset cleaning in progress.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (7, 1, 'Swagger docs published.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (8, 1, 'Drafting component architecture.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (9, 1, 'Coverage report looks good.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (10, 1, 'System staging initiated.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (11, 1, 'Memory profiling complete.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 1, 'Architect');
UPDATE projects SET department_code = 'IT-01' WHERE project_id = 1;
UPDATE projects SET department_code = 'AI-02' WHERE project_id = 2;
UPDATE tasks SET severity_score = 5 WHERE estimated_hours > 50;
UPDATE tasks SET severity_score = 2 WHERE estimated_hours <= 50;
UPDATE users SET last_login_date = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = budget + 5000 WHERE priority_level > 2;
UPDATE tasks SET status_flag = 'in-progress' WHERE project_id = 1;
UPDATE users SET account_balance = 1000 WHERE role_name = 'admin';
UPDATE task_comments SET is_pinned = TRUE WHERE comment_body LIKE '%important%';
UPDATE projects SET title = UPPER(title);
UPDATE tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE deadline IS NULL;
UPDATE projects SET end_date = CURRENT_DATE + 365 WHERE start_date IS NOT NULL;
UPDATE users SET phone_number = '555-0101' WHERE email = 'admin@corp.com';
UPDATE projects SET description = 'Redacted' WHERE budget < 10000;
UPDATE tasks SET title = CONCAT(title, ' (CRITICAL)') WHERE severity_score > 4;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_role = 'Manager';
UPDATE tasks SET status_flag = 'blocked' WHERE title LIKE '%Database%';
UPDATE users SET office_id = 101 WHERE username = 'admin_user';
UPDATE projects SET priority_level = 3 WHERE budget > 100000;
UPDATE task_comments SET comment_body = 'Archived comment' WHERE created_at < '2023-01-01';
UPDATE tasks SET severity_score = severity_score + 1 WHERE status_flag = 'in-progress';
UPDATE users SET role_name = 'superuser' WHERE username = 'admin_user';
UPDATE projects SET budget = budget - 1000 WHERE is_archived = FALSE;
UPDATE tasks SET estimated_hours = estimated_hours * 1.1 WHERE severity_score > 3;
UPDATE project_assignments SET assignment_role = 'Lead' WHERE is_lead = TRUE;
UPDATE users SET is_active = FALSE WHERE last_login_date < '2022-01-01';
UPDATE projects SET start_date = '2024-01-01' WHERE start_date IS NULL;
UPDATE tasks SET deadline = deadline + INTERVAL '1 day' WHERE status_flag = 'open';