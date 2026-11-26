DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    rank_level INTEGER DEFAULT 1,
    access_token_secret VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    tags TEXT[],
    meta_data TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority_level INTEGER DEFAULT 1,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    status VARCHAR(20) DEFAULT 'todo',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    change_type VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    is_private BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON task_history TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username SET STATISTICS 100;
ALTER TABLE projects ALTER COLUMN project_name SET STATISTICS 100;
ALTER TABLE tasks ALTER COLUMN title SET STATISTICS 100;
ALTER TABLE task_history ALTER COLUMN change_type SET STATISTICS 50;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTENDED;
ALTER TABLE users ALTER COLUMN email SET STORAGE MAIN;
ALTER TABLE projects ALTER COLUMN meta_data SET STORAGE EXTENDED;
ALTER TABLE tasks ALTER COLUMN description SET STORAGE EXTENDED;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE MAIN;
INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@internal.corp', 'IT');
INSERT INTO projects (project_name, owner_id) SELECT 'Migration Project', user_id FROM users WHERE username = 'admin_user';
INSERT INTO tasks (project_id, title, status) SELECT project_id, 'Database Schema Setup', 'in_progress' FROM projects WHERE project_name = 'Migration Project';
UPDATE tasks SET description = 'Perform high complexity database schema migration' WHERE title = 'Database Schema Setup';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Migration Project';
INSERT INTO task_comments (task_id, user_id, comment_text) SELECT task_id, user_id, 'Initialization sequence completed successfully' FROM tasks, users WHERE tasks.title = 'Database Schema Setup' AND users.username = 'admin_user';