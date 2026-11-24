DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'viewer',
    department VARCHAR(100),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(100),
    priority_level VARCHAR(20)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_task VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(50)
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@example.com', 'admin', 'IT');
INSERT INTO users (username, email, role, department) VALUES ('dev_user', 'dev@example.com', 'developer', 'R&D');
INSERT INTO users (username, email, role, department) VALUES ('manager_user', 'mgr@example.com', 'manager', 'Ops');

INSERT INTO projects (project_name, budget, start_date, status, owner_id) VALUES ('Alpha Project', 50000.00, '2023-01-01', 'active', 1);
INSERT INTO projects (project_name, budget, start_date, status, owner_id) VALUES ('Beta Project', 75000.00, '2023-02-01', 'planning', 3);

INSERT INTO tasks (project_id, task_name, assigned_to, priority_level) VALUES (1, 'Setup DB', 2, 'High');
INSERT INTO tasks (project_id, task_name, assigned_to, priority_level) VALUES (1, 'Design UI', 2, 'Medium');
INSERT INTO tasks (project_id, task_name, assigned_to, priority_level) VALUES (2, 'Market Research', 3, 'Low');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;

UPDATE users SET department = 'Operations' WHERE username = 'manager_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project' AND budget < 60000;
UPDATE tasks SET is_completed = TRUE WHERE task_name = 'Setup DB';

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);

INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'contributor');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 3, 'owner');

INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (1, 2, 'Lead');
INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (2, 2, 'Support');

COMMIT;