DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    user_role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    owner_id INT REFERENCES users(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    file_path VARCHAR(500),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file_type VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    project_id INT REFERENCES projects(project_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON project_members TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, user_role) VALUES ('admin_user', 'admin@org.com', 'admin');
INSERT INTO users (username, email, user_role) VALUES ('dev_one', 'dev1@org.com', 'developer');
INSERT INTO users (username, email, user_role) VALUES ('dev_two', 'dev2@org.com', 'developer');

INSERT INTO projects (project_name, description, start_date, budget, owner_id) VALUES ('Alpha', 'Core System Migration', '2023-01-01', 50000.00, 1);
INSERT INTO projects (project_name, description, start_date, budget, owner_id) VALUES ('Beta', 'UI Refactoring', '2023-02-15', 25000.00, 1);

INSERT INTO tasks (project_id, assigned_to, task_title, priority, created_by) VALUES (1, 2, 'Setup Database', 1, 1);
INSERT INTO tasks (project_id, assigned_to, task_title, priority, created_by) VALUES (1, 3, 'Create Schemas', 2, 1);
INSERT INTO tasks (project_id, assigned_to, task_title, priority, created_by) VALUES (2, 2, 'Fix CSS Issues', 3, 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Database initialized successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Adding indices to primary keys.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Ready for testing.');

INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead Backend');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 3, 'Database Admin');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 2, 'Frontend Dev');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE tasks ADD COLUMN dependency_id INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;

UPDATE tasks SET severity_level = 'HIGH' WHERE priority = 1;
UPDATE tasks SET severity_level = 'MEDIUM' WHERE priority = 2;
UPDATE tasks SET severity_level = 'LOW' WHERE priority = 3;

UPDATE users SET department = 'Engineering' WHERE user_role = 'developer';
UPDATE users SET department = 'Management' WHERE user_role = 'admin';

ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN permissions_mask INT;
ALTER TABLE users ADD COLUMN employee_id SERIAL;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN deleted_by_admin BOOLEAN DEFAULT FALSE;