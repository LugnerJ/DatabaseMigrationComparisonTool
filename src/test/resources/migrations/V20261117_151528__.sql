DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(50),
    department_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@corp.local', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev1', 'dev1@corp.local', 'Junior Developer');

INSERT INTO projects (project_name, start_date, budget, status, priority, created_by) 
VALUES ('Apollo', '2023-01-01', 50000.00, 'in-progress', 1, 1);

INSERT INTO tasks (project_id, title, description, status, assigned_to) 
VALUES (1, 'Setup DB', 'Initialize database migration scripts', 'completed', 2);

INSERT INTO task_comments (task_id, user_id, content) 
VALUES (1, 2, 'Initial migration completed successfully.');

INSERT INTO project_assignments (project_id, user_id, role_name) 
VALUES (1, 2, 'Backend Developer');

ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100)[];
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_users_email ON users(email);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'open';

INSERT INTO users (username, email, bio, age) VALUES ('tester', 'tester@corp.local', 'QA', 30);
INSERT INTO projects (project_name, start_date, budget, status, priority, created_by, client_name) 
VALUES ('Mercury', '2023-06-01', 12000.00, 'active', 2, 1, 'Client A');

INSERT INTO tasks (project_id, title, description, status, assigned_to, tags) 
VALUES (2, 'Bug Fix', 'Resolve login issue', 'open', 3, ARRAY['critical', 'frontend']);

INSERT INTO task_comments (task_id, user_id, content, is_flagged) 
VALUES (2, 3, 'Found a memory leak', TRUE);

INSERT INTO project_assignments (project_id, user_id, role_name) 
VALUES (2, 3, 'Tester');

UPDATE users SET internal_rank = 1 WHERE username = 'admin';
UPDATE users SET internal_rank = 2 WHERE username = 'dev1';
UPDATE users SET internal_rank = 3 WHERE username = 'tester';

ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
UPDATE tasks SET severity = 'high' WHERE status = 'open';

CREATE INDEX idx_tasks_severity ON tasks(severity);
CREATE INDEX idx_project_assignments_user ON project_assignments(user_id);

INSERT INTO users (username, email, bio, age, internal_rank) VALUES ('manager', 'mgr@corp.local', 'Lead', 45, 1);
INSERT INTO projects (project_name, start_date, budget, status, priority, created_by, client_name) 
VALUES ('Venus', '2023-09-01', 8000.00, 'pending', 3, 4, 'Client B');

INSERT INTO tasks (project_id, title, status, assigned_to, tags, severity) 
VALUES (3, 'Meeting', 'open', 4, ARRAY['admin'], 'low');

INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Planning phase started');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 4, 'Manager');

ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE status = 'active';

CREATE INDEX idx_projects_created_by ON projects(created_by);
CREATE INDEX idx_tasks_title ON tasks(title);

ALTER TABLE users ADD COLUMN department_name VARCHAR(100);
UPDATE users SET department_name = 'IT' WHERE username IN ('admin', 'dev1');
UPDATE users SET department_name = 'QA' WHERE username = 'tester';
UPDATE users SET department_name = 'Management' WHERE username = 'manager';

INSERT INTO task_comments (task_id, user_id, content, is_flagged) VALUES (3, 1, 'Reviewing requirements', FALSE);

COMMIT;