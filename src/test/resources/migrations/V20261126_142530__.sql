DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    priority_level INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    hours_allocated INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON application_users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON application_users TO developer_user;
GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, UPDATE ON project_assignments TO developer_user;

CREATE INDEX idx_user_email ON application_users(email_address);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE application_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);

INSERT INTO application_users (username, email_address) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, description) VALUES ('Core Migration', 'Database migration project');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Initial Setup', 'completed');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration script executed successfully.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40);

UPDATE projects SET budget = 50000.00 WHERE project_name = 'Core Migration';
UPDATE application_users SET account_status = 'locked' WHERE username = 'admin' AND failed_login_attempts > 10;
UPDATE project_tasks SET status = 'in-progress' WHERE project_id = 1;
UPDATE user_profiles SET department = 'Engineering' WHERE user_id = 1;
UPDATE project_assignments SET notes = 'Primary lead' WHERE user_id = 1;

DELETE FROM task_comments WHERE comment_text = 'deprecated';
DELETE FROM project_members WHERE role = 'none';
DELETE FROM project_tasks WHERE status = 'archived';

SELECT * FROM projects;
SELECT * FROM application_users;
SELECT * FROM project_tasks;