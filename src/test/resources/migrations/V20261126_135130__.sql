DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    department VARCHAR(100),
    joining_date DATE NOT NULL
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER,
    deadline TIMESTAMP,
    task_status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated NUMERIC(10, 2),
    active_assignment BOOLEAN DEFAULT TRUE
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks, task_comments, projects TO editor_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO team_members (user_id, role_name, department, joining_date) VALUES (1, 'Lead', 'Engineering', '2023-01-01');
INSERT INTO team_members (user_id, role_name, department, joining_date) VALUES (2, 'Developer', 'Engineering', '2023-02-15');
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha', '2024-01-01', 50000.00, 1);
INSERT INTO tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Database Schema', 2, 1);
INSERT INTO tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'API Design', 2, 2);
INSERT INTO tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Documentation', 1, 3);
INSERT INTO tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'Testing', 1, 1);
INSERT INTO tasks (project_id, task_title, assigned_to, priority) VALUES (1, 'UI Components', 2, 2);
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 2, 'Schema initialized.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 2, 'API endpoints defined.');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 1, 40.0);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 2, 120.0);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE team_members ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE team_members ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
INSERT INTO users (username, email) VALUES ('temp', 'temp@temp.com');
DELETE FROM users WHERE username = 'temp';
UPDATE users SET is_active = FALSE WHERE username = 'dev1';
UPDATE projects SET budget = 60000.00 WHERE project_name = 'Alpha';
UPDATE tasks SET priority = 2 WHERE task_title = 'Testing';
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET hours_allocated = 130.0 WHERE user_id = 2;
INSERT INTO users (username, email) VALUES ('test1', 'test1@t.com'), ('test2', 'test2@t.com'), ('test3', 'test3@t.com'), ('test4', 'test4@t.com'), ('test5', 'test5@t.com');
UPDATE tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE tasks SET actual_hours = 20 WHERE task_id = 2;
UPDATE tasks SET actual_hours = 5 WHERE task_id = 3;
UPDATE tasks SET actual_hours = 15 WHERE task_id = 4;
UPDATE tasks SET actual_hours = 25 WHERE task_id = 5;
UPDATE projects SET phase = 'In Progress' WHERE project_id = 1;
UPDATE team_members SET skill_level = 'Senior' WHERE member_id = 1;
UPDATE team_members SET skill_level = 'Junior' WHERE member_id = 2;
UPDATE users SET preferred_language = 'EN' WHERE user_id = 1;
UPDATE users SET preferred_language = 'EN' WHERE user_id = 2;
UPDATE task_comments SET reaction_count = 5 WHERE comment_id = 1;
UPDATE task_comments SET reaction_count = 2 WHERE comment_id = 2;
UPDATE project_assignments SET note = 'Primary Lead' WHERE assignment_id = 1;
UPDATE project_assignments SET note = 'Primary Dev' WHERE assignment_id = 2;
INSERT INTO users (username, email) VALUES ('extra1', 'e1@e.com'), ('extra2', 'e2@e.com');
UPDATE users SET bio = 'A hard working developer' WHERE username = 'dev1';
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE tasks SET severity_score = 10 WHERE task_id = 1;
UPDATE tasks SET severity_score = 5 WHERE task_id = 2;
UPDATE team_members SET office_location = 'New York' WHERE member_id = 1;
UPDATE team_members SET office_location = 'London' WHERE member_id = 2;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;
UPDATE tasks SET dependency_id = 1 WHERE task_id = 2;
UPDATE team_members SET manager_id = 1 WHERE member_id = 2;
UPDATE task_comments SET content = 'Updated content' WHERE comment_id = 1;
UPDATE project_assignments SET role_description = 'Overseer' WHERE assignment_id = 1;
UPDATE project_assignments SET role_description = 'Implementer' WHERE assignment_id = 2;
INSERT INTO users (username, email) VALUES ('final1', 'f1@f.com'), ('final2', 'f2@f.com');