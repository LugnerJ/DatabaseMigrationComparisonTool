DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_read;
CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    department_code VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_app(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users_app(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users_app(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
INSERT INTO users_app (username, email, department_code, bio) VALUES ('admin_user', 'admin@corp.com', 'IT', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Project Alpha', 'Cloud migration project', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Analysis', 1, 40);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Started the analysis phase.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 55000.00 WHERE name = 'Project Alpha';
UPDATE tasks SET is_completed = TRUE WHERE title = 'Initial Analysis';
ALTER TABLE users_app ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE task_comments ALTER COLUMN comment_body SET DEFAULT 'No comment provided';
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
CREATE INDEX idx_users_username ON users_app(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);
INSERT INTO users_app (username, email, department_code) VALUES ('tester_user', 'test@corp.com', 'QA');
INSERT INTO projects (name, description, budget) VALUES ('Beta Build', 'Software testing phase', 12000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Unit Testing', 2);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'QA Engineer');
UPDATE users_app SET is_active = FALSE WHERE username = 'tester_user';
UPDATE tasks SET severity_level = 'HIGH' WHERE title = 'Unit Testing';
ALTER TABLE projects ADD COLUMN owner_contact VARCHAR(200);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
INSERT INTO users_app (username, email, department_code) VALUES ('manager_user', 'mgr@corp.com', 'MGT');
INSERT INTO projects (name, description) VALUES ('System Arch', 'Overhauling existing modules');
INSERT INTO tasks (project_id, title) VALUES (3, 'Architecture review');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Reviewing core modules.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Manager');
UPDATE projects SET status = 'IN_PROGRESS' WHERE name = 'System Arch';
UPDATE tasks SET estimated_hours = 80 WHERE title = 'Architecture review';
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
INSERT INTO users_app (username, email, department_code) VALUES ('dev_user_01', 'dev01@corp.com', 'DEV');
INSERT INTO users_app (username, email, department_code) VALUES ('dev_user_02', 'dev02@corp.com', 'DEV');
INSERT INTO tasks (project_id, title) VALUES (1, 'Database Refactor');
INSERT INTO tasks (project_id, title) VALUES (1, 'UI Component Fix');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 4, 'Working on db optimization.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 5, 'Fixing CSS bugs.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 4, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 5, 'Developer');
UPDATE users_app SET bio = 'Senior backend engineer' WHERE username = 'dev_user_01';
UPDATE users_app SET bio = 'Frontend specialist' WHERE username = 'dev_user_02';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id UUID;
INSERT INTO users_app (username, email, department_code) VALUES ('intern_user', 'intern@corp.com', 'HR');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 6, 'Assisting with documentation.');
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
UPDATE projects SET priority_level = 'URGENT' WHERE status = 'IN_PROGRESS';
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 1, 'Finalizing architecture documentation.');
ALTER TABLE tasks ADD COLUMN arch_decision_record TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
UPDATE projects SET risk_score = 5 WHERE name = 'Project Alpha';
INSERT INTO users_app (username, email, department_code) VALUES ('support_user', 'support@corp.com', 'OPS');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 7, 'Support team aware of issues.');
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_date TIMESTAMP WITH TIME ZONE;