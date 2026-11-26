DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_role;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users_app(user_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_app TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON task_history TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_role;

INSERT INTO users_app (username, email, department_code) VALUES ('admin_user', 'admin@enterprise.com', 'IT');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Project Alpha', CURRENT_DATE, 50000.00, 'IN_PROGRESS');

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Initial Schema Design', 'Setup the relational structure for the core system', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'User Management Setup', 'Configure authentication tables', 4);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Permission Auditing', 'Ensure all roles adhere to security policy', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Reporting Engine', 'Build standard report views for managers', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Data Backup Strategy', 'Implement continuous archiving', 5);

INSERT INTO task_comments (task_id, author_id, content) SELECT task_id, 1, 'Initial task assigned for completion' FROM tasks;
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Project Manager');

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_email ON users_app(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);

UPDATE users_app SET bio = 'Senior Systems Architect' WHERE username = 'admin_user';
UPDATE projects SET region = 'EMEA' WHERE project_name = 'Migration Project Alpha';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Initial Schema Design';

INSERT INTO task_history (task_id, changed_by, old_status, new_status) VALUES (1, 1, 'OPEN', 'IN_PROGRESS');
INSERT INTO task_history (task_id, changed_by, old_status, new_status) VALUES (2, 1, 'TODO', 'IN_PROGRESS');

ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;

VACUUM;
ANALYZE users_app;
ANALYZE projects;
ANALYZE tasks;