DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    full_name TEXT,
    department TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    client_name TEXT,
    is_archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(6, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    category TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN category_code TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO users (username, email, full_name, department) VALUES ('pm_user', 'pm@corp.com', 'Project Manager', 'Management');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Setup', 10.5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the migration process now.');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Lead');
UPDATE projects SET status = 'in_progress' WHERE project_name = 'Migration Alpha';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Initial Setup';
UPDATE task_comments SET comment_text = 'Migration phase 1 complete' WHERE comment_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE role = 'Lead';
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Validation', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Review', 15.0);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Validation pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Review scheduled');
UPDATE project_tasks SET difficulty_level = 3 WHERE title = 'Initial Setup';
UPDATE project_tasks SET difficulty_level = 5 WHERE title = 'Data Validation';
UPDATE project_tasks SET difficulty_level = 4 WHERE title = 'Security Review';
UPDATE projects SET client_name = 'Global Logistics' WHERE project_name = 'Migration Alpha';
UPDATE users SET preferences = 'theme: dark' WHERE username = 'admin';
UPDATE users SET preferences = 'theme: light' WHERE username = 'pm_user';
UPDATE projects SET priority = 2 WHERE project_name = 'Migration Alpha';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Migration Alpha';
INSERT INTO users (username, email, full_name, department) VALUES ('dev_one', 'dev1@corp.com', 'Developer One', 'Engineering');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 3, 'Developer');
UPDATE project_assignments SET joined_date = CURRENT_DATE WHERE user_id = 3;
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin';
UPDATE users SET phone_number = '555-0102' WHERE username = 'pm_user';
UPDATE users SET phone_number = '555-0103' WHERE username = 'dev_one';