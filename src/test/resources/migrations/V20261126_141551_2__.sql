DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;

INSERT INTO users (username, email, first_name, last_name, department_code) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin', 'ADM');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Initial Migration Project', 'Setup of database structure', 50000.00, 'ACTIVE');

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Define Tables', 'Create base schema for project management', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Define Roles', 'Setup user permissions and groups', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Populate Data', 'Insert initial seed values', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Write technical documentation', 4);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Testing', 'Perform unit and integration tests', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Review', 'Peer review of database schema', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Performance', 'Optimize indices and queries', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Backup', 'Implement automated backup routine', 4);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Cleanup', 'Remove temporary migration artifacts', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Handover', 'Transfer project to maintainers', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial creation of tables looks good.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Permissions set to least privilege.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Seed data loaded successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Docs in progress.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Tests passing.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Review completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 1, 'Optimization complete.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 1, 'Backup configured.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 1, 'Cleanup done.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 1, 'Ready for production.');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(50);
ALTER TABLE projects ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN actual_hours INT;

ALTER TABLE tasks ADD COLUMN estimated_effort INT;
ALTER TABLE tasks ADD COLUMN actual_effort INT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_id INT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN reviewer_id INT;

ALTER TABLE project_assignments ADD COLUMN created_by INT REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN recurrence VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN end_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN location VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notify_on_change BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);