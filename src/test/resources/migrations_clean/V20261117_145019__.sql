DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    designation VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    progress_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    notes TEXT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@corp.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_two', 'dev2@corp.com', 'developer');

INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha Platform', 'Core system migration', 50000.00, 'in-progress');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Beta Platform', 'Web interface overhaul', 25000.00, 'planned');

INSERT INTO project_members (project_id, user_id, designation) VALUES (1, 2, 'Lead Dev');
INSERT INTO project_members (project_id, user_id, designation) VALUES (1, 3, 'Junior Dev');

INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (1, 'Setup DB Schema', 2, 100);
INSERT INTO tasks (project_id, title, assigned_to, progress_percentage) VALUES (1, 'Refactor Auth', 3, 50);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Schema migration successful.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 3, 'Working on the authentication token validation logic.');

INSERT INTO project_assignments (task_id, notes) VALUES (1, 'Critical path task');
INSERT INTO project_assignments (task_id, notes) VALUES (2, 'Dependency on Redis integration');

ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);

UPDATE tasks SET priority_label = 'HIGH' WHERE progress_percentage < 50;
UPDATE tasks SET priority_label = 'LOW' WHERE progress_percentage >= 50;
UPDATE projects SET category = 'INTERNAL' WHERE budget < 30000;
UPDATE projects SET category = 'EXTERNAL' WHERE budget >= 30000;
UPDATE users SET department = 'ENGINEERING' WHERE role = 'developer';
UPDATE users SET department = 'MANAGEMENT' WHERE role = 'admin';

ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE tasks ALTER COLUMN difficulty_level SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 40;

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_comment_task_id ON task_comments(task_id);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_task_assigned_to ON tasks(assigned_to);

ALTER TABLE users RENAME COLUMN is_active TO status_active;
ALTER TABLE projects RENAME COLUMN status TO workflow_status;
ALTER TABLE tasks RENAME COLUMN details TO description_text;