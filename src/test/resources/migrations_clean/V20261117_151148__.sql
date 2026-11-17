DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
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
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (title, description, budget, owner_id) 
VALUES ('Migration Project', 'Complex database structure migration', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) 
VALUES (1, 'Initialize Schema', 10, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) 
VALUES (1, 1, 'Initial setup completed successfully.');

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_project_members_proj ON project_members(project_id);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_users_username ON users(username);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;

INSERT INTO users (username, email) VALUES ('dev_user_1', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_2', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_3', 'dev3@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_4', 'dev4@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_5', 'dev5@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_6', 'dev6@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_7', 'dev7@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_8', 'dev8@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_9', 'dev9@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_10', 'dev10@example.com');

INSERT INTO projects (title, description, owner_id) VALUES ('Project A', 'Task 1', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project B', 'Task 2', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project C', 'Task 3', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project D', 'Task 4', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project E', 'Task 5', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project F', 'Task 6', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project G', 'Task 7', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project H', 'Task 8', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project I', 'Task 9', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Project J', 'Task 10', 1);

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A1');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A2');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A3');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A4');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A5');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A6');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A7');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A8');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A9');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Task A10');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Work started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Work in progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 4, 'Testing started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 5, 'Testing finished');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 6, 'Deployment pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 7, 'Deployed to stage');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 8, 'Ready for prod');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 9, 'Production verify');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 10, 'Complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Final cleanup');