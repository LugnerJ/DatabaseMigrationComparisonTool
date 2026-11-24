DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS service_account_dev;
CREATE USER service_account_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code INTEGER DEFAULT 0,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    internal_notes TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    deadline DATE,
    owner_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50) DEFAULT 'draft',
    priority_score INTEGER DEFAULT 0,
    tags VARCHAR(100)[],
    is_public BOOLEAN DEFAULT FALSE,
    project_metadata TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    priority VARCHAR(20) DEFAULT 'medium',
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_account_dev;
INSERT INTO users_app (username, email, department_code, access_level) VALUES ('admin_sys', 'admin@example.com', 100, 10);
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Alpha Deployment', 50000.00, 1);
INSERT INTO tasks (project_id, task_name, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting phase one of the infrastructure migration.');
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Project Manager', TRUE);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS customer_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE users_app ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
INSERT INTO users_app (username, email, department_code) SELECT 'bot_user', 'bot@internal.org', 99;
INSERT INTO projects (project_name, budget, owner_id) SELECT 'Beta Deployment', 25000.00, (SELECT user_id FROM users_app WHERE username = 'bot_user');
INSERT INTO tasks (project_id, task_name) SELECT project_id, 'Review Logs' FROM projects WHERE project_name = 'Beta Deployment';
UPDATE users_app SET is_active = TRUE WHERE username = 'admin_sys';
UPDATE projects SET status = 'active' WHERE budget > 10000;
UPDATE tasks SET priority = 'high' WHERE priority = 'medium';
UPDATE task_comments SET comment_text = 'Updated: ' || comment_text WHERE comment_text LIKE 'Started%';
UPDATE project_assignments SET hourly_rate = 150.00 WHERE role_name = 'Consultant';
COMMIT;