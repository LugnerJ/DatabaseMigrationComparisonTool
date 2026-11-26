DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reporter;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description VARCHAR(1000),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text VARCHAR(2000),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_manager;

GRANT SELECT ON users TO app_user_reporter;
GRANT SELECT ON projects TO app_user_reporter;
GRANT SELECT ON project_members TO app_user_reporter;
GRANT SELECT ON project_tasks TO app_user_reporter;
GRANT SELECT ON task_comments TO app_user_reporter;
GRANT SELECT ON project_assignments TO app_user_reporter;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users (username, email, profile_data) VALUES ('admin_user', 'admin@corp.local', 'Primary Administrator');
INSERT INTO projects (name, description, status) VALUES ('Project Alpha', 'Main development pipeline', 'active');

UPDATE projects SET budget = 50000.00 WHERE name = 'Project Alpha';

INSERT INTO project_tasks (project_id, title, description, priority) 
SELECT project_id, 'Database Migration', 'Perform migration of legacy schemas', 3 
FROM projects WHERE name = 'Project Alpha';

INSERT INTO task_comments (task_id, user_id, comment_text)
SELECT task_id, (SELECT user_id FROM users WHERE username = 'admin_user'), 'Initial task setup started'
FROM project_tasks WHERE title = 'Database Migration';

INSERT INTO project_members (project_id, user_id, role)
SELECT project_id, (SELECT user_id FROM users WHERE username = 'admin_user'), 'Lead Developer'
FROM projects WHERE name = 'Project Alpha';

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO project_assignments (task_id, user_id, hours_allocated)
SELECT task_id, (SELECT user_id FROM users WHERE username = 'admin_user'), 40
FROM project_tasks WHERE title = 'Database Migration';

UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Database Migration';

INSERT INTO users (username, email, profile_data) VALUES ('guest_user', 'guest@corp.local', 'ReadOnly Access');

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE users ADD COLUMN department_id INTEGER;

UPDATE projects SET priority_level = 'high' WHERE name = 'Project Alpha';

INSERT INTO projects (name, description, budget, status) VALUES ('Project Beta', 'Secondary infrastructure support', 25000.00, 'planned');

DELETE FROM task_comments WHERE comment_text = 'Initial task setup started' AND EXISTS (SELECT 1 FROM project_tasks WHERE title = 'Database Migration');

INSERT INTO task_comments (task_id, user_id, comment_text)
SELECT task_id, (SELECT user_id FROM users WHERE username = 'admin_user'), 'Updated comment after schema review'
FROM project_tasks WHERE title = 'Database Migration';

UPDATE projects SET status = 'completed' WHERE name = 'Project Alpha';

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_members;
SELECT count(*) FROM project_assignments;

COMMIT;