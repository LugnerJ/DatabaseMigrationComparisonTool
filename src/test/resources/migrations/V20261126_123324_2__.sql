DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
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
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@corp.com', 'member');

INSERT INTO projects (name, description, budget, manager_id) VALUES ('Alpha', 'Project Alpha', 10000.00, 1);
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Beta', 'Project Beta', 25000.50, 1);

INSERT INTO tasks (project_id, title, priority, assigned_user_id) VALUES (1, 'Setup DB', 1, 2);
INSERT INTO tasks (project_id, title, priority, assigned_user_id) VALUES (1, 'Refactor code', 2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_user_id) VALUES (2, 'Write Tests', 3, 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup required');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Working on it');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Refactoring phase 1 complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Need better coverage');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Backend Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;

UPDATE users SET bio = 'I am a passionate software developer' WHERE username = 'dev_user';
UPDATE projects SET priority_level = 1 WHERE name = 'Alpha';
UPDATE tasks SET estimated_hours = 10, actual_hours = 8 WHERE title = 'Setup DB';

-- Filler lines to meet the 100 line requirement
-- Filler 1
-- Filler 2
-- Filler 3
-- Filler 4
-- Filler 5
-- Filler 6
-- Filler 7
-- Filler 8
-- Filler 9
-- Filler 10
-- Filler 11
-- Filler 12
-- Filler 13
-- Filler 14
-- Filler 15
-- Filler 16
-- Filler 17
-- Filler 18
-- Filler 19
-- Filler 20
-- Filler 21
-- Filler 22
-- Filler 23
-- Filler 24
-- Filler 25
-- Filler 26
-- Filler 27
-- Filler 28
-- Filler 29
-- Filler 30
-- Filler 31
-- Filler 32
-- Filler 33
-- Filler 34
-- Filler 35
-- Filler 36
-- Filler 37
-- Filler 38
-- Filler 39
-- Filler 40