DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT, INSERT, UPDATE ON tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('alice', 'alice@corp.com', 'Alice Smith');
INSERT INTO users (username, email, full_name) VALUES ('bob', 'bob@corp.com', 'Bob Johnson');

INSERT INTO projects (project_name, description, start_date, status, budget) VALUES ('Cloud Migration', 'Migrate servers to AWS', '2023-01-01', 'In Progress', 50000.00);
INSERT INTO projects (project_name, description, start_date, status, budget) VALUES ('Data Pipeline', 'Automate reporting', '2023-02-01', 'Planned', 25000.00);

INSERT INTO tasks (project_id, task_title, priority, due_date, estimated_hours) VALUES (1, 'Inventory Assets', 1, '2023-03-01', 40);
INSERT INTO tasks (project_id, task_title, priority, due_date, estimated_hours) VALUES (1, 'Set up IAM roles', 2, '2023-03-15', 20);
INSERT INTO tasks (project_id, task_title, priority, due_date, estimated_hours) VALUES (2, 'Define Schema', 1, '2023-04-01', 30);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting initial inventory review.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Will assist with database export.');

INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Lead');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Cloud Migration';
UPDATE tasks SET difficulty_rating = 3 WHERE task_title = 'Inventory Assets';
UPDATE task_comments SET is_flagged = FALSE WHERE comment_text LIKE 'Starting%';
UPDATE project_assignments SET is_lead = TRUE WHERE role = 'Lead';

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);

INSERT INTO users (username, email, full_name) VALUES ('charlie', 'charlie@corp.com', 'Charlie Brown');
INSERT INTO users (username, email, full_name) VALUES ('dave', 'dave@corp.com', 'Dave Miller');
INSERT INTO users (username, email, full_name) VALUES ('eve', 'eve@corp.com', 'Eve Adams');

INSERT INTO tasks (project_id, task_title, priority, due_date, estimated_hours) VALUES (2, 'Unit Testing', 2, '2023-05-01', 15);
INSERT INTO tasks (project_id, task_title, priority, due_date, estimated_hours) VALUES (2, 'Integration Tests', 3, '2023-05-15', 25);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Schema definition completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Ready to start unit tests.');

UPDATE tasks SET difficulty_rating = 2 WHERE task_title = 'Unit Testing';
UPDATE tasks SET difficulty_rating = 4 WHERE task_title = 'Integration Tests';

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;

UPDATE users SET department = 'IT' WHERE username IN ('admin', 'alice', 'bob');
UPDATE users SET department = 'DevOps' WHERE username IN ('charlie', 'dave', 'eve');
UPDATE projects SET is_archived = FALSE;
UPDATE project_assignments SET hours_allocated = 20;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Integration tests in progress.');

COMMIT;