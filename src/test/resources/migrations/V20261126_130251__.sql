DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_on DATE DEFAULT CURRENT_DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Infrastructure and database migration', 50000.00);

INSERT INTO users (username, email, full_name) SELECT 'user_' || i, 'user_' || i || '@example.com', 'User ' || i FROM generate_series(1, 10) AS i;
INSERT INTO projects (project_name, description) SELECT 'Project ' || i, 'Description for project ' || i FROM generate_series(1, 5) AS i;
INSERT INTO project_tasks (project_id, title) SELECT (i % 5) + 1, 'Task number ' || i FROM generate_series(1, 20) AS i;
INSERT INTO task_comments (task_id, user_id, content) SELECT (i % 20) + 1, (i % 10) + 2, 'Automated comment ' || i FROM generate_series(1, 30) AS i;
INSERT INTO project_members (project_id, user_id) SELECT (i % 5) + 1, (i % 10) + 2 FROM generate_series(1, 15) AS i;
INSERT INTO project_assignments (task_id, user_id) SELECT (i % 20) + 1, (i % 10) + 2 FROM generate_series(1, 20) AS i;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_assignments_task ON project_assignments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN visibility VARCHAR(20);

UPDATE users SET department = 'IT' WHERE user_id > 0;
UPDATE projects SET priority_level = 'High' WHERE budget > 10000;
UPDATE project_tasks SET difficulty_score = 5 WHERE priority > 2;

ANALYZE users;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_members;
ANALYZE task_comments;
ANALYZE project_assignments;