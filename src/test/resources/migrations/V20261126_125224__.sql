DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reporter;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level SMALLINT DEFAULT 1
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    hours_allocated INTEGER,
    assignment_date DATE
);
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN primary_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating SMALLINT;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(50)[];
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT ON users_profiles TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_members TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT ON task_comments TO app_reporter;
GRANT SELECT ON project_assignments TO app_reporter;
INSERT INTO users_profiles (user_id, username, email, department) VALUES (1, 'admin', 'admin@corp.com', 'IT');
INSERT INTO projects (project_id, project_name, budget, status) VALUES (101, 'Migration Alpha', 50000.00, 'active');
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1001, 101, 'Initial Setup', 1);
INSERT INTO project_assignments (assignment_id, task_id, user_id, hours_allocated) VALUES (5001, 1001, 1, 40);
INSERT INTO task_comments (comment_id, task_id, user_id, content) VALUES (9001, 1001, 1, 'Started migration process.');
COMMIT;