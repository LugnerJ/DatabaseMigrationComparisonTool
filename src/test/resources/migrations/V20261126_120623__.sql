DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    first_name TEXT,
    last_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    preferences TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    metadata_info TEXT,
    version_tag TEXT,
    category TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    tags TEXT,
    is_milestone BOOLEAN DEFAULT FALSE,
    severity TEXT,
    blocking_task_id INTEGER,
    status TEXT DEFAULT 'open'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER DEFAULT 1,
    edit_count INTEGER DEFAULT 0,
    original_text TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    department TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks, task_comments, project_assignments TO app_worker;

INSERT INTO users (username, email, first_name, last_name, role_level) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 10);
INSERT INTO projects (owner_id, project_name, description, status) VALUES (1, 'Alpha Project', 'Core architecture migration', 'active');
INSERT INTO tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Schema Design', 'Create core tables');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration script finalized');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 1, 'Architect');
INSERT INTO users (username, email, first_name, last_name) VALUES ('worker_one', 'w1@corp.com', 'John', 'Doe');
INSERT INTO tasks (project_id, assigned_to, title, details) VALUES (1, 2, 'Documentation', 'Write technical specs');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting on documentation now');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Developer');
UPDATE users SET last_login = CURRENT_TIMESTAMP, login_count = 1 WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Alpha Project';
UPDATE tasks SET estimated_hours = 40, completion_percentage = 10 WHERE title = 'Schema Design';
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_role = 'Architect';
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_two', 'd2@corp.com', 'Jane', 'Smith');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 3, 'Junior Developer');
INSERT INTO tasks (project_id, assigned_to, title, details) VALUES (1, 3, 'Refactoring', 'Cleaning up legacy functions');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Needs review');
INSERT INTO projects (owner_id, project_name, description) VALUES (1, 'Beta Project', 'Mobile app integration');
INSERT INTO tasks (project_id, assigned_to, title) VALUES (2, 1, 'App Setup');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 3, 'Dev Lead');
UPDATE tasks SET severity = 'high' WHERE title = 'Schema Design';
UPDATE tasks SET severity = 'medium' WHERE title = 'Documentation';
UPDATE tasks SET severity = 'low' WHERE title = 'Refactoring';
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project';
UPDATE users SET preferences = 'theme: dark; language: en-US' WHERE username = 'admin_user';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Refactoring in progress');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 2, 'UI Designer');
UPDATE tasks SET completion_percentage = 100 WHERE title = 'Schema Design';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema design phase closed');
UPDATE projects SET category = 'Infrastructure' WHERE project_name = 'Alpha Project';
UPDATE projects SET category = 'Frontend' WHERE project_name = 'Beta Project';
UPDATE users SET preferences = 'theme: light' WHERE username = 'worker_one';
UPDATE users SET preferences = 'theme: dark' WHERE username = 'dev_two';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'UI design wireframes uploaded');
UPDATE tasks SET estimated_hours = 20 WHERE title = 'App Setup';
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 2;
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 1, 'Project Manager');
UPDATE tasks SET is_milestone = TRUE WHERE title = 'Schema Design';
UPDATE tasks SET is_milestone = TRUE WHERE title = 'App Setup';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Looks good, proceed');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 2, 'Senior Designer');
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_name = 'Alpha Project';
UPDATE projects SET version_tag = 'v0.1.0' WHERE project_name = 'Beta Project';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Docs updated to reflect v1.0.0');
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE users SET is_active = TRUE WHERE username = 'worker_one';
UPDATE users SET is_active = TRUE WHERE username = 'dev_two';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Refactoring finished');
UPDATE tasks SET completion_percentage = 50 WHERE title = 'Refactoring';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Waiting for backend API');
UPDATE tasks SET status = 'in-progress' WHERE title = 'App Setup';
UPDATE tasks SET blocking_task_id = 1 WHERE title = 'Refactoring';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Review completed');
UPDATE tasks SET completion_percentage = 75 WHERE title = 'Documentation';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Verified');
UPDATE tasks SET actual_hours = 42 WHERE title = 'Schema Design';
UPDATE tasks SET actual_hours = 18 WHERE title = 'Documentation';
UPDATE tasks SET actual_hours = 15 WHERE title = 'Refactoring';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Excellent work');
UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';
UPDATE task_comments SET visibility_level = 2 WHERE comment_id = 5;
UPDATE tasks SET tags = 'core,system,design' WHERE title = 'Schema Design';
UPDATE tasks SET tags = 'docs,manual' WHERE title = 'Documentation';
UPDATE tasks SET tags = 'cleanup,refactor' WHERE title = 'Refactoring';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'API mocks ready');
UPDATE tasks SET completion_percentage = 80 WHERE title = 'App Setup';
UPDATE task_comments SET original_text = 'Initial migration script finalized' WHERE comment_id = 1;
UPDATE task_comments SET original_text = 'Starting on documentation now' WHERE comment_id = 2;
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 3, 'Developer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Moving forward with sprint');
UPDATE users SET preferences = 'theme: dark; notifications: enabled' WHERE username = 'admin_user';
UPDATE projects SET metadata_info = 'confidential' WHERE project_name = 'Alpha Project';
UPDATE projects SET metadata_info = 'public' WHERE project_name = 'Beta Project';
UPDATE tasks SET details = 'Full schema normalization' WHERE title = 'Schema Design';
UPDATE tasks SET details = 'Final review phase' WHERE title = 'Documentation';
UPDATE tasks SET details = 'Removing deprecated classes' WHERE title = 'Refactoring';
UPDATE tasks SET details = 'Initial routing' WHERE title = 'App Setup';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Routing integrated');