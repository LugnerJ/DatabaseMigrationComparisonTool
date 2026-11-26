DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level VARCHAR(50) DEFAULT 'read'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;

GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN metadata_info TEXT;

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(50);

INSERT INTO users (username, email, department, role_level) VALUES ('admin_user', 'admin@example.com', 'IT', 10);
INSERT INTO users (username, email, department, role_level) VALUES ('dev_lead', 'lead@example.com', 'Dev', 5);

INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha Project', '2023-01-01', 50000.00, 1);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Beta Project', '2023-06-01', 75000.00, 2);

INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Initial Setup', 1, 'done');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Database Design', 2, 'in_progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'API Integration', 3, 'pending');

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial phase completed successfully.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Design is looking solid.');

INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (2, 2);

UPDATE tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE tasks SET actual_hours = 20 WHERE task_id = 2;
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET risk_rating = 1 WHERE project_name = 'Alpha Project';
UPDATE projects SET risk_rating = 2 WHERE project_name = 'Beta Project';

INSERT INTO users (username, email, department) VALUES ('temp_user', 'temp@example.com', 'Temp');
UPDATE users SET department = 'Management' WHERE username = 'temp_user';
DELETE FROM users WHERE username = 'temp_user';

ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_tasks RENAME COLUMN status TO workflow_status;

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(600);

ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ALTER COLUMN content TYPE VARCHAR(2000);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN suffix VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE