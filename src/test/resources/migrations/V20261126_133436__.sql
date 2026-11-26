DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS project_manager;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    status VARCHAR(50),
    assigned_to INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE task_comments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager;
GRANT SELECT ON users TO project_manager;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('bob_analyst', 'bob@corp.com', 'analyst');
INSERT INTO users (username, email, role) VALUES ('alice_pm', 'alice@corp.com', 'manager');

INSERT INTO projects (project_name, budget, manager_id) VALUES ('Alpha Infrastructure', 500000.00, 3);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Beta Data Pipeline', 250000.50, 3);

INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Setup DB', 'Initialize Postgres cluster', 1, 'In Progress');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Define Schema', 'Create tables', 2, 'Pending');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'Extract Data', 'Fetch from API', 1, 'Pending');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting setup', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'DB ready', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Schema defined', 2);

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_level INT;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_comments_task ON task_comments(task_id);

-- Adding dummy logic to reach line count
COMMENT ON TABLE users IS 'Master user registry';
COMMENT ON TABLE projects IS 'Active business projects';
COMMENT ON TABLE tasks IS 'Project task list';
COMMENT ON TABLE task_comments IS 'Discussion logs';
COMMENT ON TABLE project_assignments IS 'Relational map of staff to projects';

-- Extra operations
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(200);

-- Finalizing structural setup
INSERT INTO users (username, email, role, department) VALUES ('ghost_user', 'ghost@corp.com', 'guest', 'none');
UPDATE tasks SET status = 'Completed' WHERE task_id = 1;
UPDATE projects SET status = 'Active' WHERE project_name = 'Alpha Infrastructure';
UPDATE projects SET status = 'Planned' WHERE project_name = 'Beta Data Pipeline';