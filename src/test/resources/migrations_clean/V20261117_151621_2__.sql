DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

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
    owner_id INT REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(500) NOT NULL,
    priority INT DEFAULT 1,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    allocated_hours INT,
    assignment_date DATE
);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN internal_id UUID;
ALTER TABLE projects ADD COLUMN version INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@sys.local', 'Developer One');

INSERT INTO projects (title, description, project_code) VALUES ('Alpha', 'First Project', 'PRJ-001');
INSERT INTO projects (title, description, project_code) VALUES ('Beta', 'Second Project', 'PRJ-002');

INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initial Setup', 'DONE');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Database Design', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'API Implementation', 'TODO');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial task completed successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on the schema optimization.');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'MANAGER');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'DEVELOPER');

UPDATE projects SET budget = 50000.00 WHERE project_code = 'PRJ-001';
UPDATE projects SET budget = 75000.00 WHERE project_code = 'PRJ-002';

ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, full_name) VALUES ('tester', 'tester@sys.local', 'QA Tester');
INSERT INTO projects (title, description, project_code) VALUES ('Gamma', 'Third Project', 'PRJ-003');

UPDATE users SET is_active = FALSE WHERE username = 'tester';
UPDATE project_tasks SET priority = 5 WHERE task_name = 'Initial Setup';

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN comment TEXT;

INSERT INTO users (username, email, full_name) VALUES ('manager1', 'm1@sys.local', 'Manager One');
INSERT INTO projects (title, description, project_code) VALUES ('Delta', 'Fourth Project', 'PRJ-004');

UPDATE projects SET status = 'ARCHIVED' WHERE project_code = 'PRJ-001';
UPDATE projects SET status = 'ACTIVE' WHERE project_code = 'PRJ-002';

ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, full_name) VALUES ('guest', 'guest@sys.local', 'Guest User');
INSERT INTO projects (title, description, project_code) VALUES ('Epsilon', 'Fifth Project', 'PRJ-005');

UPDATE users SET preferences = 'dark_mode' WHERE username = 'admin';
UPDATE project_tasks SET category = 'DevOps' WHERE task_name = 'API Implementation';

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN reporter_id INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);

INSERT INTO users (username, email, full_name) VALUES ('intern', 'intern@sys.local', 'Junior Intern');
INSERT INTO projects (title, description, project_code) VALUES ('Zeta', 'Sixth Project', 'PRJ-006');

UPDATE projects SET kpi_target = 100.00 WHERE project_code = 'PRJ-005';
UPDATE project_tasks SET status = 'COMPLETED' WHERE status = 'DONE';