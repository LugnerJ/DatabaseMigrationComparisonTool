DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS developer;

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
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100)
);

CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;

INSERT INTO users (user_id, username, email, full_name) VALUES (1, 'admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO users (user_id, username, email, full_name) VALUES (2, 'dev_one', 'dev1@corp.com', 'Developer One');
INSERT INTO users (user_id, username, email, full_name) VALUES (3, 'dev_two', 'dev2@corp.com', 'Developer Two');
INSERT INTO users (user_id, username, email, full_name) VALUES (4, 'ghost_user', 'ghost@corp.com', 'Ghost');
INSERT INTO users (user_id, username, email, full_name) VALUES (5, 'tester_one', 'test1@corp.com', 'Tester One');
INSERT INTO users (user_id, username, email, full_name) VALUES (6, 'manager_a', 'man_a@corp.com', 'Manager A');
INSERT INTO users (user_id, username, email, full_name) VALUES (7, 'intern_one', 'intern@corp.com', 'Intern');
INSERT INTO users (user_id, username, email, full_name) VALUES (8, 'external_con', 'ext@corp.com', 'External Consultant');
INSERT INTO users (user_id, username, email, full_name) VALUES (9, 'hr_user', 'hr@corp.com', 'HR Admin');
INSERT INTO users (user_id, username, email, full_name) VALUES (10, 'sec_officer', 'sec@corp.com', 'Security');

SELECT setval('users_user_id_seq', 10);

INSERT INTO projects (project_id, project_name, start_date, budget) VALUES (1, 'Cloud Migration', '2024-01-01', 50000.00);
INSERT INTO projects (project_id, project_name, start_date, budget) VALUES (2, 'Mobile App', '2024-02-01', 75000.00);

SELECT setval('projects_project_id_seq', 2);

INSERT INTO tasks (task_id, project_id, task_title, priority) VALUES (1, 1, 'Setup DB', 1);
INSERT INTO tasks (task_id, project_id, task_title, priority) VALUES (2, 2, 'Design UI', 2);
INSERT INTO tasks (task_id, project_id, task_title, priority) VALUES (3, 2, 'Implement Auth', 1);
INSERT INTO tasks (task_id, project_id, task_title, priority) VALUES (4, 1, 'Load Testing', 3);

SELECT setval('tasks_task_id_seq', 4);

INSERT INTO project_assignments (user_id, project_id, role) VALUES (2, 1, 'Lead');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (3, 2, 'Dev');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (4, 2, 'Dev');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (5, 1, 'QA');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (7, 2, 'Support');

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial setup complete', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'UI wireframes pending', 3);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Testing started', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Performance baseline established', 5);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Checking status of migrations', 6);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Blocked by design team', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Will verify tomorrow', 7);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Final review session', 8);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Approved by HR', 9);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Security scan complete', 10);

ALTER TABLE users ALTER COLUMN full_name SET DEFAULT 'Unknown';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Open';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;

UPDATE projects SET manager_id = 6 WHERE project_id = 1;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;

ALTER TABLE tasks ALTER COLUMN task_title SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;

UPDATE tasks SET estimated_hours = 12 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 3;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public'