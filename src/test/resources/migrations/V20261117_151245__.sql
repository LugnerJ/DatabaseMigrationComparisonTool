DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (user_id SERIAL PRIMARY KEY, username VARCHAR(50) NOT NULL, email VARCHAR(100) UNIQUE NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, is_active BOOLEAN DEFAULT TRUE);
CREATE TABLE projects (project_id SERIAL PRIMARY KEY, project_name VARCHAR(100) NOT NULL, description TEXT, start_date DATE, end_date DATE, budget NUMERIC(15, 2), owner_id INTEGER REFERENCES users(user_id));
CREATE TABLE project_members (membership_id SERIAL PRIMARY KEY, project_id INTEGER REFERENCES projects(project_id), user_id INTEGER REFERENCES users(user_id), role_name VARCHAR(50));
CREATE TABLE project_tasks (task_id SERIAL PRIMARY KEY, project_id INTEGER REFERENCES projects(project_id), task_name VARCHAR(255), status VARCHAR(20), priority INTEGER, due_date TIMESTAMP);
CREATE TABLE task_comments (comment_id SERIAL PRIMARY KEY, task_id INTEGER REFERENCES project_tasks(task_id), user_id INTEGER REFERENCES users(user_id), comment_text TEXT, comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE project_assignments (assignment_id SERIAL PRIMARY KEY, task_id INTEGER REFERENCES project_tasks(task_id), user_id INTEGER REFERENCES users(user_id), assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Alpha', 50000.00, 1), ('Beta', 75000.50, 1), ('Gamma', 12000.00, 1), ('Delta', 33000.00, 1), ('Epsilon', 99000.00, 1);

INSERT INTO project_tasks (project_id, task_name, status, priority) SELECT project_id, 'Task 1', 'OPEN', 1 FROM projects;
INSERT INTO project_tasks (project_id, task_name, status, priority) SELECT project_id, 'Task 2', 'IN_PROGRESS', 2 FROM projects;
INSERT INTO project_tasks (project_id, task_name, status, priority) SELECT project_id, 'Task 3', 'PENDING', 3 FROM projects;
INSERT INTO project_tasks (project_id, task_name, status, priority) SELECT project_id, 'Task 4', 'BLOCKED', 4 FROM projects;
INSERT INTO project_tasks (project_id, task_name, status, priority) SELECT project_id, 'Task 5', 'CLOSED', 5 FROM projects;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, department) VALUES ('dev1', 'dev1@corp.com', 'Engineering'), ('dev2', 'dev2@corp.com', 'Engineering'), ('dev3', 'dev3@corp.com', 'Design'), ('dev4', 'dev4@corp.com', 'Product'), ('dev5', 'dev5@corp.com', 'QA');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead'), (2, 3, 'Contributor'), (3, 4, 'Viewer'), (4, 5, 'Maintainer'), (5, 6, 'Reporter');

UPDATE project_tasks SET estimated_hours = 10 WHERE task_name = 'Task 1';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Task 2';
UPDATE project_tasks SET estimated_hours = 30 WHERE task_name = 'Task 3';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Task 4';
UPDATE project_tasks SET estimated_hours = 50 WHERE task_name = 'Task 5';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Refining initial requirements.'), (2, 3, 'Dependencies identified.'), (3, 4, 'Waiting for sign-off.'), (4, 5, 'Blocked by upstream API.'), (5, 6, 'Deployment successful.');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2), (2, 3), (3, 4), (4, 5), (5, 6);

ALTER TABLE projects RENAME COLUMN budget TO funding;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_tasks RENAME COLUMN priority TO severity;
ALTER TABLE users RENAME COLUMN is_active TO enabled;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);

UPDATE users SET city = 'New York' WHERE department = 'Engineering';
UPDATE users SET city = 'San Francisco' WHERE department = 'Product';
UPDATE users SET city = 'London' WHERE department = 'Design';
UPDATE users SET city = 'Berlin' WHERE department = 'QA';

ALTER TABLE project_members ADD COLUMN permissions_level INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN linkedin_url TEXT;

INSERT INTO project_members (project_id, user_id, role_name, permissions_level) VALUES (1, 3, 'Dev', 10), (2, 4, 'Dev', 10), (3, 5, 'Dev', 10), (4, 6, 'Dev', 10), (5, 2, 'Dev', 10);

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN email_frequency VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);

ALTER TABLE users ADD COLUMN dummy_col1 TEXT;
ALTER TABLE users ADD COLUMN dummy_col2 TEXT;
ALTER TABLE users ADD COLUMN dummy_col3 TEXT;
ALTER TABLE users ADD COLUMN dummy_col4 TEXT;
ALTER TABLE users ADD COLUMN dummy_col5 TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_temporary BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;