DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(50),
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1,
    description TEXT,
    owner_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(20) DEFAULT 'todo',
    due_date DATE,
    assigned_to INT REFERENCES users(user_id),
    estimated_hours INT,
    actual_hours INT,
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO task_worker;
GRANT SELECT ON projects TO task_worker;
GRANT SELECT, UPDATE(status, actual_hours) ON tasks TO task_worker;
GRANT SELECT, INSERT ON task_comments TO task_worker;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);

INSERT INTO users (username, email, department, role) VALUES ('admin_user', 'admin@org.com', 'IT', 'Admin');
INSERT INTO users (username, email, department, role) VALUES ('pm_user', 'pm@org.com', 'Management', 'Manager');
INSERT INTO users (username, email, department, role) VALUES ('worker_user', 'worker@org.com', 'Development', 'Dev');

INSERT INTO projects (project_name, start_date, budget, owner_id) VALUES ('Alpha Project', '2023-01-01', 50000.00, 2);
INSERT INTO projects (project_name, start_date, budget, owner_id) VALUES ('Beta Project', '2023-06-01', 75000.00, 2);

INSERT INTO tasks (project_id, title, status, assigned_to, created_by) VALUES (1, 'Database Design', 'in-progress', 3, 2);
INSERT INTO tasks (project_id, title, status, assigned_to, created_by) VALUES (1, 'API Setup', 'todo', 3, 2);
INSERT INTO tasks (project_id, title, status, assigned_to, created_by) VALUES (2, 'UI Components', 'todo', 3, 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Design is ready for review.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Approved, proceed to implementation.');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_level INT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);

UPDATE projects SET version_tag = 'v1.0' WHERE status = 'planned';
UPDATE tasks SET priority_level = 5 WHERE status = 'todo';
UPDATE users SET phone_number = '555-0100' WHERE username = 'admin_user';

INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 3, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 3, 'Senior Developer');

COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON TABLE projects IS 'Tracks all ongoing company projects';
COMMENT ON COLUMN tasks.estimated_hours IS 'Hours required for the task';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget for project';

-- Final validation queries to ensure schema integrity
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;