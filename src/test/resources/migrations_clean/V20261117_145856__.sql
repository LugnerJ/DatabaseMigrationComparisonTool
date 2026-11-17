DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'open',
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER DEFAULT 100
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_user', 'dev@corp.com', 'Development Lead');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Alpha Project', 50000.00, 1);
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Beta Project', 75000.00, 2);
INSERT INTO project_tasks (task_title, project_id, status) VALUES ('Initial setup', 1, 'completed');
INSERT INTO project_tasks (task_title, project_id, status) VALUES ('Database design', 1, 'in-progress');
INSERT INTO project_tasks (task_title, project_id, status) VALUES ('Frontend scaffolding', 2, 'open');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO users (username, email, full_name) VALUES ('tester_one', 'test1@test.com', 'Tester One');
INSERT INTO users (username, email, full_name) VALUES ('tester_two', 'test2@test.com', 'Tester Two');
INSERT INTO users (username, email, full_name) VALUES ('tester_three', 'test3@test.com', 'Tester Three');
INSERT INTO users (username, email, full_name) VALUES ('tester_four', 'test4@test.com', 'Tester Four');
INSERT INTO users (username, email, full_name) VALUES ('tester_five', 'test5@test.com', 'Tester Five');
INSERT INTO users (username, email, full_name) VALUES ('tester_six', 'test6@test.com', 'Tester Six');
INSERT INTO users (username, email, full_name) VALUES ('tester_seven', 'test7@test.com', 'Tester Seven');
INSERT INTO users (username, email, full_name) VALUES ('tester_eight', 'test8@test.com', 'Tester Eight');
INSERT INTO users (username, email, full_name) VALUES ('tester_nine', 'test9@test.com', 'Tester Nine');
INSERT INTO users (username, email, full_name) VALUES ('tester_ten', 'test10@test.com', 'Tester Ten');

INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Write docs', 1, 10);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('QA Testing', 1, 20);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Deployment', 1, 5);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Code Review', 2, 12);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Refactoring', 2, 40);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Patching', 2, 8);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Integration', 2, 30);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Cleanup', 2, 2);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Fix Bugs', 1, 15);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Final Report', 1, 4);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(128);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_title TYPE VARCHAR(512);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 100 WHERE task_id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET note = 'Primary Assignment' WHERE assignment_id = 1;

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Task started');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Needs more review');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Approved for production');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Waiting on client');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Refactoring phase 1');

INSERT INTO project_assignments (task_id, user_id, allocation_percentage) VALUES (1, 1, 50);
INSERT INTO project_assignments (task_id, user_id, allocation_percentage) VALUES (2, 2, 25);
INSERT INTO project_assignments (task_id, user_id, allocation_percentage) VALUES (3, 3, 75);
INSERT INTO project_assignments (task_id, user_id, allocation_percentage) VALUES (4, 4, 100);
INSERT INTO project_assignments (task_id, user_id, allocation_percentage) VALUES (5, 5, 20);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 1;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT USAGE ON SCHEMA public TO reporting_user