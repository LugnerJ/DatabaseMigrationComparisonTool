DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    dept_id INTEGER NOT NULL REFERENCES departments(id),
    role VARCHAR(50),
    hired_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    summary TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(id),
    author_id INTEGER NOT NULL REFERENCES users(id),
    body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 150000.00);

INSERT INTO users (username, email) VALUES ('alice', 'alice@company.com');
INSERT INTO users (username, email) VALUES ('bob', 'bob@company.com');
INSERT INTO users (username, email) VALUES ('charlie', 'charlie@company.com');

INSERT INTO projects (title, description, priority) VALUES ('Migration Alpha', 'Database upgrade project', 1);
INSERT INTO projects (title, description, priority) VALUES ('Web Portal', 'Frontend overhaul', 2);

INSERT INTO tasks (project_id, summary, status) VALUES (1, 'Setup DB schemas', 'in-progress');
INSERT INTO tasks (project_id, summary, status) VALUES (1, 'Load initial data', 'pending');
INSERT INTO tasks (project_id, summary, status) VALUES (2, 'Design new UI', 'pending');

INSERT INTO team_members (user_id, dept_id, role) VALUES (1, 1, 'Manager');
INSERT INTO team_members (user_id, dept_id, role) VALUES (2, 2, 'Lead');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);

INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 1, 'Initial migration step started.');
INSERT INTO task_comments (task_id, author_id, body) VALUES (2, 2, 'Pending external approvals.');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE team_members ADD COLUMN reports_to INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

UPDATE projects SET progress_pct = 10 WHERE id = 1;
UPDATE projects SET progress_pct = 5 WHERE id = 2;
UPDATE tasks SET difficulty_level = 5 WHERE id = 1;
UPDATE tasks SET difficulty_level = 3 WHERE id = 2;

DELETE FROM project_assignments WHERE project_id = 2;
DELETE FROM task_comments WHERE body = 'test';

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;

INSERT INTO users (username, email) VALUES ('dave', 'dave@company.com');
INSERT INTO users (username, email) VALUES ('eve', 'eve@company.com');
INSERT INTO projects (title, description) VALUES ('Infrastructure', 'Cloud migration');
INSERT INTO tasks (project_id, summary) VALUES (3, 'Backup current data');

INSERT INTO task_comments (task_id, author_id, body) VALUES (3, 3, 'Backup completed successfully.');
INSERT INTO team_members (user_id, dept_id, role) VALUES (3, 1, 'Developer');

UPDATE departments SET office_location = 'New York' WHERE name = 'Engineering';
UPDATE departments SET office_location = 'San Francisco' WHERE name = 'Marketing';
UPDATE departments SET office_location = 'London' WHERE name = 'Sales';

ALTER TABLE users ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);

SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM projects WHERE priority < 3;

INSERT INTO task_comments (task_id, author_id, body) VALUES (1, 3, 'Refactoring code.');
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 3);

-- END OF MIGRATION --