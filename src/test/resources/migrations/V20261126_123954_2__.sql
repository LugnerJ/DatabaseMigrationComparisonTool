DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(30)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE profiles TO app_user;
GRANT SELECT ON TABLE projects TO app_user;
GRANT SELECT ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_user;
GRANT SELECT, INSERT ON TABLE task_comments TO app_user;
GRANT SELECT ON TABLE project_assignments TO app_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');

INSERT INTO profiles (user_id, first_name, last_name) SELECT user_id, 'System', 'Admin' FROM users WHERE username = 'admin';
INSERT INTO profiles (user_id, first_name, last_name) SELECT user_id, 'Developer', 'User' FROM users WHERE username = 'dev_user';

INSERT INTO projects (project_name, status) VALUES ('Database Migration', 'active');
INSERT INTO projects (project_name, status) VALUES ('Security Audit', 'planned');

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup Tables', 'Initialize schema', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Create Users', 'Define access roles', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Review Logs', 'Check security logs', 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting migration...');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Working on the setup...');

INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 1);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN department VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Database Migration';
UPDATE projects SET department = 'IT' WHERE project_name = 'Database Migration';
UPDATE tasks SET estimated_hours = 10 WHERE title = 'Setup Tables';
UPDATE tasks SET actual_hours = 8 WHERE title = 'Setup Tables';

COMMENT ON TABLE users IS 'Core system users table';
COMMENT ON COLUMN users.email IS 'Primary contact email address';
COMMENT ON TABLE projects IS 'Active and historical projects';
COMMENT ON TABLE tasks IS 'Work items associated with projects';

SELECT * FROM users;
SELECT * FROM profiles;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_comments;
SELECT * FROM project_members;
SELECT * FROM project_assignments;

SELECT u.username, p.first_name, p.last_name, pr.project_name
FROM users u
JOIN profiles p ON u.user_id = p.user_id
JOIN project_members pm ON u.user_id = pm.user_id
JOIN projects pr ON pm.project_id = pr.project_id;

SELECT t.title, p.project_name, tc.content
FROM tasks t
JOIN projects p ON t.project_id = p.project_id
LEFT JOIN task_comments tc ON t.task_id = tc.task_id
WHERE t.priority >= 1;

VACUUM ANALYZE users;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;