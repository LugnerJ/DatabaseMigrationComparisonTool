DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'user'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planning'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200),
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev1', 'dev1@example.com', 'dev');
INSERT INTO users (username, email, role) VALUES ('dev2', 'dev2@example.com', 'dev');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Complex SQL Migration', 50000.00);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Draft Schema', 1, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Security Config', 2, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'User Testing', 3, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Performance Review', 1, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Documentation', 4, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Bug Fixes', 2, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Deployment', 5, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Monitoring', 3, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Optimization', 2, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Cleanup', 1, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Backup', 5, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Logging', 3, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Audit', 4, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Scalability', 3, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Refactoring', 2, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Data Migration', 5, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Interface Design', 2, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'API Integration', 4, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'QA Testing', 3, FALSE);
INSERT INTO project_tasks (project_id, task_title, priority, completed) VALUES (1, 'Final Review', 5, FALSE);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting initial schema design.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Security settings review in progress.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Testing infrastructure ready.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Optimization needs attention.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Documentation is 50 percent done.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 3, 'Minor bugs identified in module.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 2, 'Prepare production environment.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 3, 'Log analysis started.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 2, 'Query execution plan optimized.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 3, 'Temp tables dropped.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (11, 2, 'Database backup verified.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (12, 3, 'Log files archived.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (13, 2, 'Security audit passed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (14, 3, 'Load balancer configured.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (15, 2, 'Codebase refactored.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (16, 3, 'Data migration script validated.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (17, 2, 'UI components finalized.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (18, 3, 'Endpoints tested.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (19, 2, 'QA sign-off received.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (20, 3, 'Final deployment plan ready.');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_index INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN location_id INTEGER;
COMMIT;