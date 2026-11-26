DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_role VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_by INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    tags VARCHAR(255),
    is_milestone BOOLEAN DEFAULT FALSE,
    sequence_order INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;

GRANT SELECT ON users_app TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;

INSERT INTO users_app (username, email, full_name, user_role) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'admin');
INSERT INTO projects (project_name, description, status, priority) VALUES ('Alpha Project', 'Initial Migration Project', 'active', 10);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup Database', 'in_progress');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration setup complete.');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');

UPDATE users_app SET login_count = login_count + 1 WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Alpha Project';
UPDATE tasks SET actual_hours = 5 WHERE title = 'Setup Database';
UPDATE task_comments SET is_edited = TRUE WHERE content LIKE 'Initial%';

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

INSERT INTO users_app (username, email, full_name) VALUES ('viewer_bot', 'bot@corp.com', 'System Bot');
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 12000.00);
INSERT INTO tasks (project_id, title) VALUES (2, 'Design Phase');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Design document uploaded.');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
INSERT INTO project_members (project_id, user_id) VALUES (2, 2);

UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project';
UPDATE tasks SET status = 'done' WHERE title = 'Setup Database';
UPDATE users_app SET user_role = 'manager' WHERE username = 'admin_user';
UPDATE task_comments SET reaction_count = 10 WHERE comment_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE project_id = 1;
UPDATE project_members SET notifications_enabled = FALSE WHERE membership_id = 1;

ALTER TABLE users_app ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;

INSERT INTO users_app (username, email, full_name) VALUES ('tester_one', 'test1@corp.com', 'Test User');
INSERT INTO projects (project_name) VALUES ('Gamma Project');
INSERT INTO tasks (project_id, title) VALUES (3, 'Testing Task');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Found a bug.');
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 3);
INSERT INTO project_members (project_id, user_id) VALUES (3, 3);

UPDATE projects SET is_archived = TRUE WHERE project_name = 'Beta Project';
UPDATE tasks SET difficulty_score = 5 WHERE title = 'Testing Task';
UPDATE task_comments SET category = 'bug_report' WHERE comment_id = 3;
UPDATE project_members SET is_lead = TRUE WHERE membership_id = 3;
UPDATE project_assignments SET phase_id = 1 WHERE assignment_id = 3;
UPDATE users_app SET department_id = 101 WHERE username = 'tester_one';