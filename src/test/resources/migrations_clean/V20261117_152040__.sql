DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login_attempt TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users_app(user_id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;

INSERT INTO users_app (username, email, account_level) VALUES ('admin_user', 'admin@corp.local', 10);
INSERT INTO users_app (username, email, account_level) VALUES ('standard_dev', 'dev@corp.local', 1);

INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Alpha Project', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Beta Project', 75000.00, '2023-06-01', 1);

INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize Database Schema', 5);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Configure CI Pipeline', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Draft UI Components', 4);

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Migration script initial commit');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Reviewing the progress');

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

UPDATE users_app SET bio = 'Senior system architect' WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Alpha Project';

INSERT INTO users_app (username, email, account_level, bio) VALUES ('support_rep', 'support@corp.local', 2, 'Technical support specialist');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Project Coordinator');

ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
UPDATE tasks SET severity_level = 'High' WHERE priority > 4;
UPDATE tasks SET severity_level = 'Low' WHERE priority <= 4;

ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Security Audit', 10, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Ensure all encrypted fields are audited');

UPDATE projects SET status = 'active' WHERE project_name = 'Alpha Project';
UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';

ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10);
UPDATE users_app SET preferred_language = 'en' WHERE username = 'admin_user';

ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
UPDATE project_assignments SET is_primary_contact = TRUE WHERE role_description = 'Lead Developer';

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Pipeline is almost ready for deployment');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Refactor legacy code', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 2, 'Starting refactoring process');

ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
UPDATE tasks SET dependency_task_id = 1 WHERE title = 'Configure CI Pipeline';

INSERT INTO users_app (username, email, account_level) VALUES ('guest_account', 'guest@corp.local', 0);
UPDATE projects SET confidential = TRUE WHERE project_name = 'Alpha Project';

ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
UPDATE users_app SET phone_number = '555-0101' WHERE username = 'admin_user';

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'UI components design phase started');
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Finalize Mockups', 4);

ALTER TABLE projects ADD COLUMN version_number VARCHAR(10) DEFAULT '1.0.0';
UPDATE projects SET version_number = '1.1.0' WHERE project_name = 'Alpha Project';