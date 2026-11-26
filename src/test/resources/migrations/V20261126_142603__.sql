DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_guest WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_guest;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    employee_code INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    manager_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;

GRANT SELECT, INSERT, UPDATE ON users_app TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON users_app TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users_app (username, email, department) VALUES ('admin_user', 'admin@example.com', 'IT');
INSERT INTO users_app (username, email, department) VALUES ('dev_user', 'dev@example.com', 'DEV');

INSERT INTO projects (project_name, budget, status_code) VALUES ('Core Migration', 50000.00, 'ACTIVE');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Legacy Cleanup', 25000.00, 'PENDING');

INSERT INTO tasks (project_id, title, status, severity_level) VALUES (1, 'Schema Design', 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, title, status, severity_level) VALUES (1, 'User Auth Implementation', 'TODO', 2);
INSERT INTO tasks (project_id, title, status, severity_level) VALUES (2, 'Data Archival', 'TODO', 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting schema migration process.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Design finalized for tables.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Contributor');

INSERT INTO users_app (username, email) SELECT 'bulk_user_1', 'bulk1@example.com';
INSERT INTO users_app (username, email) SELECT 'bulk_user_2', 'bulk2@example.com';

UPDATE tasks SET status = 'DONE' WHERE task_id = 1;
UPDATE projects SET budget = budget + 5000 WHERE status_code = 'ACTIVE';

INSERT INTO task_comments (task_id, user_id, comment_text) 
SELECT task_id, 1, 'Automatic comment on completion' FROM tasks WHERE status = 'DONE';

INSERT INTO project_assignments (project_id, user_id, role_name)
SELECT project_id, 2, 'Observer' FROM projects WHERE status_code = 'PENDING';

UPDATE users_app SET is_active = FALSE WHERE department IS NULL;
UPDATE tasks SET severity_level = 5 WHERE severity_level IS NULL;

DELETE FROM project_assignments WHERE role_name = 'Temporary';

INSERT INTO users_app (username, email, department, employee_code) VALUES ('temp_admin', 'temp@example.com', 'TEMP', 9999);
DELETE FROM users_app WHERE username = 'temp_admin';

UPDATE projects SET status_code = 'COMPLETED' WHERE project_name LIKE 'Legacy%';
UPDATE projects SET archive_flag = TRUE WHERE status_code = 'COMPLETED';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Waiting for database approval.');

UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO projects (project_name, budget) VALUES ('Q4 Initiative', 100000.00);

UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE status = 'TODO';