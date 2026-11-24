DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    action_type VARCHAR(100),
    details TEXT,
    performed_by INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO application_user;
GRANT SELECT, INSERT ON project_logs TO application_user;
GRANT SELECT ON users TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON task_comments TO report_user;
GRANT SELECT ON project_logs TO report_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'System database migration', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Schema Design', 'DONE');
INSERT INTO project_logs (project_id, action_type, details, performed_by) VALUES (1, 'CREATE', 'Created migration project', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema design completed successfully');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET actual_hours = 10 WHERE title = 'Initial Schema Design';
UPDATE task_assignments SET role_description = 'Lead Architect' WHERE assignment_id IS NOT NULL;
INSERT INTO users (username, email, full_name, department) VALUES ('dev1', 'dev1@corp.com', 'Developer One', 'Engineering');
INSERT INTO users (username, email, full_name, department) VALUES ('dev2', 'dev2@corp.com', 'Developer Two', 'Engineering');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Cloud Sync', 'Syncing data to cloud', 25000.00, 'PLANNED');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Setup S3 Bucket', 'TODO');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (2, 2, 'DevOps');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Pending credentials');
INSERT INTO project_logs (project_id, action_type, details, performed_by) VALUES (2, 'INIT', 'Project Cloud Sync started', 2);
UPDATE projects SET priority_level = 'HIGH' WHERE project_name = 'Migration Alpha';
UPDATE projects SET priority_level = 'MEDIUM' WHERE project_name = 'Cloud Sync';
UPDATE tasks SET estimated_hours = 20 WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 15 WHERE project_id = 2;
INSERT INTO users (username, email, full_name, department) VALUES ('manager1', 'mgr1@corp.com', 'Manager One', 'Management');
UPDATE projects SET manager_id = 3 WHERE project_name = 'Migration Alpha';
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
INSERT INTO users (username, email, full_name, department) VALUES ('tester', 'tester@corp.com', 'QA Tester', 'Testing');
INSERT INTO task_comments (task_id, author_id, comment_text, is_private) VALUES (1, 4, 'Ready for UAT', TRUE);
UPDATE tasks SET status = 'IN_REVIEW' WHERE task_id = 1;
UPDATE projects SET status = 'UAT' WHERE project_id = 1;
INSERT INTO project_logs (project_id, action_type, details, performed_by) VALUES (1, 'UPDATE', 'Status changed to UAT', 4);
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (1, 4, 'QA Engineer');
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin';
UPDATE users SET office_location = 'Building A' WHERE username = 'admin';
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 2;
INSERT INTO project_logs (project_id, action_type, details, performed_by) VALUES (2, 'UPDATE', 'Assigning tasks', 3);
COMMIT;