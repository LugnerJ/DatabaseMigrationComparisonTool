DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE tasks ADD COLUMN status_label VARCHAR(50);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in_progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Beta', 75000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Gamma', 120000.00, 'completed');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Delta', 25000.00, 'on_hold');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Epsilon', 90000.00, 'in_progress');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Migration', 2, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'API Setup', 1, 60);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Auth Integration', 2, 30);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Reporting Module', 3, 80);

UPDATE projects SET status = 'active' WHERE status = 'in_progress';
UPDATE tasks SET priority = 5 WHERE priority < 1;
UPDATE users SET is_active = FALSE WHERE email LIKE '%inactive%';

CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (2, 1, 'Support');

COMMIT;