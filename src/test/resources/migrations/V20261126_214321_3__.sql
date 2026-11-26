DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    posted_by INTEGER REFERENCES users(user_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_readonly;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(50) DEFAULT 'light';

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN location VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;

ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate DECIMAL(10,2);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO users (username, email) VALUES ('admin_root', 'root@company.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Alpha Infrastructure', 1);
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Initial Database Setup');
INSERT INTO task_comments (task_id, comment_body, posted_by) VALUES (1, 'Task initiated by admin', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');

UPDATE users SET account_status = 'verified' WHERE user_id = 1;
UPDATE projects SET budget = 50000.00 WHERE project_id = 1;
UPDATE project_tasks SET priority = 1 WHERE task_id = 1;
UPDATE task_comments SET visibility_level = 'internal' WHERE comment_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 1;

INSERT INTO users (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Beta Frontend', 2);
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'UX Refactoring');
INSERT INTO task_comments (task_id, comment_body, posted_by) VALUES (2, 'Refactoring phase started', 2);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Developer');

UPDATE users SET department = 'IT' WHERE user_id = 1;
UPDATE projects SET category = 'Cloud' WHERE project_id = 1;
UPDATE project_tasks SET status_code = 'IN_PROGRESS' WHERE task_id = 1;
UPDATE task_comments SET reaction_count = 5 WHERE comment_id = 1;
UPDATE project_assignments SET hourly_rate = 150.00 WHERE assignment_id = 1;

UPDATE users SET bio = 'Lead system administrator' WHERE user_id = 1;
UPDATE projects SET location = 'Remote' WHERE project_id = 1;
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 1;
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET capacity_percentage = 100 WHERE assignment_id = 1;

UPDATE users SET preference_theme = 'dark' WHERE user_id = 2;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40.50 WHERE task_id = 2;
UPDATE task_comments SET attachment_url = 'https://docs.company.com/file1' WHERE comment_id = 2;
UPDATE project_assignments SET clearance_level = 3 WHERE assignment_id = 2;

UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE projects SET priority_level = 'High' WHERE project_id = 1;
UPDATE project_tasks SET actual_hours = 12.00 WHERE task_id = 1;
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 2;
UPDATE project_assignments SET notes = 'Primary lead on this project' WHERE assignment_id = 1;

UPDATE users SET is_verified = TRUE WHERE user_id = 1;
UPDATE projects SET is_archived = FALSE WHERE project_id = 2;
UPDATE project_tasks SET dependency_task_id = 1 WHERE task_id = 2;
UPDATE task_comments SET comment_body = 'Updated note' WHERE comment_id = 1;
UPDATE project_assignments SET role_name = 'Senior Developer' WHERE assignment_id = 2;