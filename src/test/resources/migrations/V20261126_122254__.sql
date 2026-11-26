DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_admin_user;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES users_app(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description VARCHAR(500)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description VARCHAR(1000),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text VARCHAR(2000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users_app TO app_read_only_user;
GRANT SELECT ON projects TO app_read_only_user;
GRANT SELECT ON tasks TO app_read_only_user;
GRANT SELECT ON task_comments TO app_read_only_user;
GRANT SELECT ON project_assignments TO app_read_only_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

INSERT INTO users_app (username, email, profile_data) VALUES ('admin', 'admin@corp.com', 'System Administrator');
INSERT INTO users_app (username, email, profile_data) VALUES ('dev1', 'dev1@corp.com', 'Developer');
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Project Alpha', 1, 50000.00, 'Active');
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Project Beta', 1, 75000.00, 'Planning');
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize migration', 1, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Write docs', 'Documentation phase', 2, 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup looks good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on it');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_user_email ON users_app(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);

INSERT INTO users_app (username, email, profile_data) VALUES ('user3', 'u3@c.com', 'P3');
INSERT INTO users_app (username, email, profile_data) VALUES ('user4', 'u4@c.com', 'P4');
INSERT INTO users_app (username, email, profile_data) VALUES ('user5', 'u5@c.com', 'P5');
INSERT INTO users_app (username, email, profile_data) VALUES ('user6', 'u6@c.com', 'P6');
INSERT INTO users_app (username, email, profile_data) VALUES ('user7', 'u7@c.com', 'P7');
INSERT INTO users_app (username, email, profile_data) VALUES ('user8', 'u8@c.com', 'P8');
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Proj Gamma', 1, 10000, 'Closed');
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Proj Delta', 1, 20000, 'Active');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, estimated_hours) VALUES (2, 'T1', 'D1', 1, 3, 10);
INSERT INTO tasks (project_id, title, description, priority, assigned_to, estimated_hours) VALUES (2, 'T2', 'D2', 2, 4, 20);
INSERT INTO tasks (project_id, title, description, priority, assigned_to, estimated_hours) VALUES (3, 'T3', 'D3', 1, 5, 5);
INSERT INTO task_comments (task_id, user_id, comment_text, is_public) VALUES (2, 3, 'Start', TRUE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_public) VALUES (2, 4, 'Progress', TRUE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_public) VALUES (3, 5, 'Blocked', FALSE);
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 4, 'QA');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 5, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 6, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 7, 'Dev');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 8, 'Analyst');