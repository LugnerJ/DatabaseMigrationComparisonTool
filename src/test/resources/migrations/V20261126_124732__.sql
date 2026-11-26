DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    avatar_url VARCHAR(500),
    preferred_language VARCHAR(10),
    CONSTRAINT fk_user_profile FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50),
    CONSTRAINT fk_project_member_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_project_member_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_assignee FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_body TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comment_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_comment_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    allocation_percentage INTEGER,
    CONSTRAINT fk_assignment_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignment_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app;

GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE user_profiles TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN owner_user_id INTEGER;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Initial Project', 'Planning');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Bootstrap database');

SELECT COUNT(*) FROM users;
SELECT * FROM projects WHERE status = 'Planning';
SELECT username FROM users JOIN user_profiles ON users.user_id = user_profiles.user_id;
SELECT project_name FROM projects WHERE budget > 10000;
SELECT task_title FROM tasks WHERE priority > 5;
SELECT * FROM task_comments WHERE is_flagged = FALSE;
SELECT * FROM project_members;
SELECT * FROM project_assignments;
SELECT email FROM users;
SELECT bio FROM user_profiles;
SELECT * FROM projects LIMIT 10;
SELECT task_title FROM tasks ORDER BY due_date DESC;
SELECT * FROM users WHERE is_active = TRUE;
SELECT project_name, status FROM projects ORDER BY project_name ASC;
SELECT count(comment_id) FROM task_comments GROUP BY task_id;
SELECT avg(allocation_percentage) FROM project_assignments;
SELECT * FROM users WHERE username LIKE 'adm%';
SELECT * FROM projects WHERE start_date IS NOT NULL;
SELECT * FROM tasks WHERE assigned_to IS NULL;
SELECT * FROM users ORDER BY created_at DESC;
SELECT username, email FROM users WHERE created_at > '2023-01-01';
SELECT * FROM tasks WHERE severity_level = 'Critical';
SELECT * FROM user_profiles WHERE preferred_language = 'EN';
SELECT * FROM projects WHERE internal_code IS NOT NULL;
SELECT * FROM task_comments WHERE comment_timestamp > '2023-06-01';
SELECT * FROM project_members WHERE role = 'Lead';
SELECT project_id, sum(budget) FROM projects GROUP BY project_id;
SELECT * FROM users WHERE phone_number IS NULL;
SELECT * FROM projects WHERE owner_user_id = 1;
SELECT * FROM tasks WHERE completed_at IS NOT NULL;