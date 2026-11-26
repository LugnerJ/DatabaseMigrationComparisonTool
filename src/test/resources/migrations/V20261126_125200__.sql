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
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    phone_number VARCHAR(20),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users(user_id),
    status VARCHAR(20),
    priority INT,
    tags TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(150) NOT NULL,
    body TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    difficulty_level INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    allocation_percentage INT,
    start_date DATE,
    end_date DATE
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
INSERT INTO users (username, email, first_name, last_name, department) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 'IT');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Project', 'Database migration task', 50000.00, 'ACTIVE');
INSERT INTO tasks (project_id, title, body, difficulty_level) VALUES (1, 'Initial Setup', 'Initialize the database schema', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process now');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
INSERT INTO users (username, email, first_name, last_name, department) VALUES ('dev_one', 'dev1@corp.com', 'Dev', 'One', 'Engineering');
INSERT INTO users (username, email, first_name, last_name, department) VALUES ('dev_two', 'dev2@corp.com', 'Dev', 'Two', 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA Engineer');
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
INSERT INTO project_assignments (project_id, user_id, allocation_percentage, start_date) VALUES (1, 2, 100, '2023-01-01');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage, start_date) VALUES (1, 3, 50, '2023-01-01');
ALTER TABLE users RENAME COLUMN bio TO profile_bio;
ALTER TABLE tasks RENAME COLUMN body TO task_description;
ALTER TABLE project_members RENAME COLUMN role TO member_role;
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 'MEDIUM';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Task completed successfully');
COMMIT;