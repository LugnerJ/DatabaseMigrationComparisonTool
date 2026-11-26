DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planning',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@company.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_two', 'dev2@company.com', 'developer');

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Alpha Project', CURRENT_DATE, 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Beta Project', CURRENT_DATE, 75000.00, 'active');

INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Setup DB', 'Initialize Postgres', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (1, 3, 'Create API', 'Implement REST endpoints', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority) VALUES (2, 2, 'Frontend UI', 'Build React dashboard', 3);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Database schema finalized.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 3, 'API authentication middleware pending.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 2, 'UI components created.');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);

UPDATE projects SET priority_level = 'High' WHERE status = 'active';
UPDATE project_tasks SET estimated_hours = 10 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 3;

DELETE FROM task_comments WHERE content = 'placeholder';

COMMIT;