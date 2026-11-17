DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS guest_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON tasks TO guest_user;
GRANT SELECT ON task_comments TO guest_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Alpha', 'Core Infrastructure', 50000.00, 1);
INSERT INTO tasks (project_id, task_title, priority, status) VALUES (1, 'Initialize Database', 1, 'In Progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting migration scripts.');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, full_name) VALUES ('dev_lead', 'lead@sys.local', 'Lead Developer');
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Beta', 'UI Refactor', 25000.00, 2);
INSERT INTO tasks (project_id, task_title, priority, status) VALUES (2, 'Setup Frontend', 2, 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for design assets.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Architect');

ALTER TABLE users ALTER COLUMN full_name SET DEFAULT 'Unknown User';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;

INSERT INTO users (username, email, full_name) VALUES ('tester', 'tester@sys.local', 'QA Lead');
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Gamma', 'Quality Assurance', 10000.00, 1);
INSERT INTO tasks (project_id, task_title, priority, status) VALUES (3, 'Regression Test', 3, 'Testing');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Found several bugs.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'QA Analyst');

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);

INSERT INTO users (username, email, full_name, department) VALUES ('hr_mgr', 'hr@sys.local', 'HR Manager', 'Human Resources');
INSERT INTO projects (project_name, description, budget, manager_id, status_code) VALUES ('Delta', 'Staffing', 5000.00, 1, 1);
INSERT INTO tasks (project_id, task_title, priority, status, estimated_hours) VALUES (1, 'Recruit', 1, 'Active', 40);
INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (1, 1, 'Interviewing next week.', 1);
INSERT INTO project_assignments (project_id, user_id, role_description, contract_type) VALUES (1, 1, 'Owner', 'Full-time');

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_title TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(200);

UPDATE users SET department = 'IT' WHERE user_id = 1;
UPDATE projects SET status_code = 1 WHERE project_id = 1;
UPDATE tasks SET tags = ARRAY['urgent', 'core'] WHERE task_id = 1;
UPDATE task_comments SET visibility_level = 2 WHERE comment_id = 1;
UPDATE project_assignments SET contract_type = 'Permanent' WHERE assignment_id = 1;