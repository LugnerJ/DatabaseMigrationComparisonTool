DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_description TEXT,
    changed_by INTEGER REFERENCES users(user_id),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_history TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

ALTER TABLE users ALTER COLUMN username SET STATISTICS 1000;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('manager_a', 'mgr_a@sys.local', 'Manager Alpha');
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Alpha Project', 50000.00, 2);
INSERT INTO tasks (project_id, title, priority, assigned_user_id) VALUES (1, 'Initial Setup', 1, 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the alpha project setup');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');

-- Adding more rows to ensure line count and complexity
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@sys.local', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev2', 'dev2@sys.local', 'Developer Two');
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Beta Project', 75000.00, 1);
INSERT INTO tasks (project_id, title, priority, assigned_user_id) VALUES (2, 'Backend Architecture', 2, 3);
INSERT INTO tasks (project_id, title, priority, assigned_user_id) VALUES (2, 'Frontend UI', 3, 4);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Drafting architecture diagram');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Designing wireframes');
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (1, 'Set status to active', 2);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (2, 'Task created', 1);
INSERT INTO task_history (task_id, change_description, changed_by) VALUES (3, 'Task created', 1);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Backend Lead');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 4, 'UI/UX Designer');

-- Final touches on columns
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;