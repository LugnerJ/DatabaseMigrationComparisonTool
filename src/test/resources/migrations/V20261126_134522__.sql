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
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data VARCHAR(500),
    department VARCHAR(50),
    employee_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    tags VARCHAR(200)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE,
    work_hours_allocated INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details VARCHAR(1000),
    due_date TIMESTAMP,
    estimated_days INTEGER,
    actual_days INTEGER,
    completion_percentage INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text VARCHAR(2000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    note VARCHAR(300)
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_manager;
GRANT SELECT ON TABLE users TO app_viewer;
GRANT SELECT ON TABLE projects TO app_viewer;
GRANT SELECT ON TABLE project_members TO app_viewer;
GRANT SELECT ON TABLE tasks TO app_viewer;
GRANT SELECT ON TABLE task_comments TO app_viewer;
GRANT SELECT ON TABLE project_assignments TO app_viewer;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_stage VARCHAR(50);
INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'ACTIVE');
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (1, 'Initial Schema Design', 100);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Design confirmed by stakeholder.');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET description = 'Main migration project' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET actual_days = 5 WHERE title = 'Initial Schema Design';
DELETE FROM task_comments WHERE comment_text = 'deprecated';
DELETE FROM project_assignments WHERE note = 'old assignment';
SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM projects WHERE budget > 10000;
SELECT * FROM tasks WHERE due_date < CURRENT_DATE;
SELECT * FROM task_comments WHERE importance_score > 5;
SELECT * FROM project_members WHERE role = 'Lead';
SELECT * FROM project_assignments WHERE workflow_stage = 'PENDING';