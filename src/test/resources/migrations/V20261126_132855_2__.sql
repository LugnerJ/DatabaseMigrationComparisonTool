DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS read_only_analyst;

CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code VARCHAR(50)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON users TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON tasks TO read_only_analyst;
GRANT SELECT, INSERT, UPDATE ON users, projects, tasks, team_members, task_comments, project_assignments TO application_user_01;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@corp.com', 'System', 'Admin');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'Database core overhaul', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Schema Design', 1);

INSERT INTO users (username, email) SELECT 'user_' || i, 'email_' || i || '@test.com' FROM generate_series(1, 20) AS i;

UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Migration Alpha';

UPDATE users SET department_code = 'ENG' WHERE username LIKE 'user_%';

INSERT INTO team_members (user_id, role_name) SELECT user_id, 'Developer' FROM users WHERE username LIKE 'user_%';

UPDATE tasks SET estimated_hours = (task_id * 10) + 5 WHERE priority > 0;

INSERT INTO task_comments (task_id, author_id, comment_text) SELECT 1, user_id, 'Progress update by ' || username FROM users LIMIT 5;

UPDATE projects SET budget = budget * 1.10 WHERE status = 'ACTIVE';

INSERT INTO project_assignments (project_id, user_id) SELECT 1, user_id FROM users LIMIT 10;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';

UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE project_id = 1;

UPDATE projects SET end_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE project_id = 1;

UPDATE team_members SET role_name = 'Lead' WHERE user_id = 1;

UPDATE users SET is_active = FALSE WHERE username = 'user_1';

UPDATE tasks SET priority = 2 WHERE title = 'Schema Design';

UPDATE projects SET description = 'Updated description with high priority tasks' WHERE budget > 10000;

UPDATE task_comments SET comment_text = 'Urgent update required' WHERE comment_text LIKE 'Progress%';

UPDATE team_members SET role_name = 'QA' WHERE member_id > 15;

INSERT INTO users (username, email) VALUES ('dev_sync', 'sync@system.local');

UPDATE users SET department_code = 'OPS' WHERE username = 'dev_sync';

INSERT INTO project_assignments (project_id, user_id) VALUES (1, (SELECT user_id FROM users WHERE username = 'dev_sync'));

UPDATE tasks SET title = 'Core Migration Tasks' WHERE task_id = 1;

UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Legacy';

UPDATE users SET email = 'new_admin@corp.com' WHERE username = 'admin';

UPDATE projects SET budget = 60000.00 WHERE project_id = 1;

UPDATE tasks SET estimated_hours = 100 WHERE title = 'Core Migration Tasks';

UPDATE team_members SET joined_date = CURRENT_DATE - 1 WHERE role_name = 'Developer';

UPDATE users SET last_name = 'Smith' WHERE username = 'user_2';

UPDATE tasks SET priority = 3 WHERE estimated_hours > 50;

UPDATE task_comments SET created_at = CURRENT_TIMESTAMP - INTERVAL '1 hour' WHERE comment_id = 1;

UPDATE projects SET description = 'Project Phase 1' WHERE status = 'ACTIVE';

UPDATE users SET is_active = TRUE WHERE username = 'user_1';

UPDATE team_members SET role_name = 'Architect' WHERE user_id = 2;

UPDATE tasks SET due_date = due_date + INTERVAL '1 day' WHERE priority = 1;

UPDATE users SET department_code = 'MGT' WHERE username = 'admin';

UPDATE projects SET status = 'ARCHIVED' WHERE status = 'COMPLETED';

UPDATE tasks SET title = 'Final Review' WHERE task_id = 2;

UPDATE users SET first_name = 'John' WHERE last_name = 'Smith';

UPDATE projects SET budget = 0 WHERE status = 'ARCHIVED';

UPDATE team_members SET role_name = 'Analyst' WHERE role_name = 'QA';

UPDATE task_comments SET comment_text = 'Reviewed' WHERE comment_id = 2;

UPDATE tasks SET estimated_hours = 10 WHERE estimated_hours IS NULL;

UPDATE users SET last_login = CURRENT_TIMESTAMP - INTERVAL '1 day' WHERE username = 'user_3';

UPDATE projects SET end_date = CURRENT_DATE WHERE status = 'ARCHIVED';

UPDATE tasks SET priority = 1 WHERE priority > 3;

UPDATE team_members SET joined_date = CURRENT_DATE WHERE role_name = 'Architect';

UPDATE users SET email = 'backup@corp.com' WHERE username = 'user_4';

UPDATE tasks SET title = 'Initial Setup' WHERE task_id = 3;

UPDATE projects SET description = 'Maintenance Mode' WHERE status = 'ARCHIVED';

UPDATE users SET first_name = 'Jane' WHERE username = 'user_3';

UPDATE team_members SET role_name = 'Support' WHERE member_id = 1;

UPDATE tasks SET estimated_hours = 5 WHERE task_id = 5;

UPDATE task_comments SET author_id = 2 WHERE comment_id = 3;

UPDATE projects SET project_name = 'Old Project' WHERE status = 'ARCHIVED';

UPDATE users SET last_name = 'Doe' WHERE username = 'user_3';

UPDATE tasks SET priority = 2 WHERE task_id = 6;

UPDATE team_members SET joined_date = CURRENT_DATE - 2 WHERE member_id = 2;

UPDATE users SET department_code = 'HR' WHERE username = 'user_5';

UPDATE projects SET budget = 1000 WHERE project_name = 'Old Project';

UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '2 days' WHERE task_id = 7;

UPDATE task_comments SET comment_text = 'Pending' WHERE comment_id = 4;

UPDATE users SET is_active = FALSE WHERE username = 'user_6';

UPDATE team_members SET role_name = 'Manager' WHERE role_name = 'Lead';

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Migration Alpha';

UPDATE tasks SET estimated_hours = 20 WHERE task_id = 8;

UPDATE users SET email = 'temp@test.com' WHERE username = 'user_7';

UPDATE projects SET description = 'Revised Migration' WHERE project_name = 'Migration Alpha';

UPDATE tasks SET title = 'Optimization' WHERE task_id = 9;

UPDATE team_members SET joined_date = CURRENT_DATE - 5 WHERE member_id = 3;

UPDATE users SET last_name = 'Brown' WHERE username = 'user_8';

UPDATE tasks SET priority = 3 WHERE task_id = 10;

UPDATE task_comments SET author_id = 3 WHERE comment_id = 5;

UPDATE projects SET budget = 55000 WHERE project_name = 'Migration Alpha';

UPDATE users SET department_code = 'IT' WHERE username = 'user_9';

UPDATE team_members SET role_name = 'Consultant' WHERE role_name = 'Support';

UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '5 days' WHERE task_id = 11;

UPDATE users SET is_active = TRUE WHERE username = 'user_6';

UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Migration Alpha';

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 12;

UPDATE users SET first_name = 'Bob' WHERE username = 'user_4';

UPDATE team_members SET joined_date = CURRENT_DATE - 3 WHERE member_id = 4;

UPDATE tasks SET title = 'Scaling' WHERE task_id = 13;

UPDATE task_comments SET comment_text = 'Completed' WHERE comment_id = 1;

UPDATE projects SET budget = 52000 WHERE project_name = 'Migration Alpha';

UPDATE users SET last_login = CURRENT_TIMESTAMP - INTERVAL '2 days' WHERE username = 'user_10';

UPDATE tasks SET priority = 2 WHERE task_id = 14;

UPDATE team_members SET role_name = 'Developer' WHERE member_id = 5;

UPDATE users SET email = 'prod@corp.com' WHERE username = 'admin';

UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '10 days' WHERE task_id = 15;

UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Migration Alpha';

UPDATE tasks SET estimated_hours = 60 WHERE task_id = 16;

UPDATE users SET last_name = 'White' WHERE username = 'user_11';

UPDATE team_members SET joined_date = CURRENT_DATE - 10 WHERE member_id = 6;

UPDATE tasks SET title = 'Closure' WHERE task_id = 17;

UPDATE task_comments SET comment_text = 'Closed' WHERE comment_id = 2;

UPDATE projects SET description = 'Final phase' WHERE project_name = 'Migration Alpha';

UPDATE users SET department_code = 'R&D' WHERE username = 'user_12';

UPDATE tasks SET priority = 1 WHERE task_id = 18;

UPDATE team_members SET role_name = 'Analyst' WHERE member_id = 7;

UPDATE users SET first_name = 'Alice' WHERE username = 'user_13';

UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '15 days' WHERE task_id = 19;

UPDATE projects SET status = 'ARCHIVED' WHERE project_name = 'Migration Alpha'