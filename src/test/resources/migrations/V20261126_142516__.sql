DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_logged INTEGER,
    assignment_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT ON project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;
GRANT SELECT, INSERT ON project_assignments TO dev_user;

INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('dev_one', 'dev1@corp.com', 5);
INSERT INTO projects (project_name, budget_allocated) VALUES ('Migration Alpha', 50000.00);
INSERT INTO projects (project_name, budget_allocated) VALUES ('Infrastructure Beta', 75000.00);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 1, 'OPEN');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Optimize Queries', 2, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Networking', 1, 'OPEN');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial setup');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Query optimization started');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approver_id INTEGER;

INSERT INTO users (username, email, role_level, department) VALUES ('dev_two', 'dev2@corp.com', 5, 'Backend');
INSERT INTO users (username, email, role_level, department) VALUES ('qa_lead', 'qa@corp.com', 6, 'Quality Assurance');
INSERT INTO projects (project_name, budget_allocated, status) VALUES ('Security Audit', 10000.00, 'PLANNING');
INSERT INTO tasks (project_id, title, priority, status, created_by) VALUES (3, 'Penetration Test', 1, 'OPEN', 1);
INSERT INTO task_comments (task_id, author_id, comment_body, is_flagged) VALUES (3, 3, 'Security test pending', FALSE);

UPDATE projects SET status = 'ACTIVE' WHERE project_id = 1;
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 2;
UPDATE tasks SET status = 'COMPLETED', updated_at = CURRENT_TIMESTAMP WHERE task_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 3, 'QA Analyst');
INSERT INTO project_assignments (task_id, user_id, hours_logged, approved) VALUES (1, 2, 8, TRUE);
INSERT INTO project_assignments (task_id, user_id, hours_logged, approved) VALUES (2, 2, 12, FALSE);

ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;

UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_score = 8 WHERE project_id = 2;
UPDATE projects SET priority_score = 5 WHERE project_id = 3;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 9 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 3;

INSERT INTO users (username, email, role_level, department, office_location) VALUES ('intern_one', 'int1@corp.com', 1, 'Support', 'London');
INSERT INTO task_comments (task_id, author_id, comment_body, visibility_level) VALUES (1, 4, 'Looking at the logs now', 'PUBLIC');