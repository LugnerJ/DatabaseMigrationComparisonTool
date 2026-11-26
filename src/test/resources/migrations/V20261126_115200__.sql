DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_editor;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12,2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    department VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget DECIMAL(15,2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO project_editor;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_editor;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_editor;

INSERT INTO users (username, email, department) VALUES ('admin', 'admin@org.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('manager_user', 'm@org.com', 'Management');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Project', 50000.00, 'active');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Schema Design', 5, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Audit', 4, 15);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Role Mapping', 3, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Validation', 2, 8);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Performance Tuning', 5, 40);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Schema looks good.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Waiting for security sign-off.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 2, 'Roles configured.');
INSERT INTO project_assignments (user_id, project_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (user_id, project_id, allocation_percentage) VALUES (2, 1, 50);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN temp_field INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO users (username, email) SELECT 'bulk_user_' || i, 'user' || i || '@test.com' FROM generate_series(1, 5) AS i;
INSERT INTO projects (project_name) SELECT 'Project_' || i FROM generate_series(1, 3) AS i;
INSERT INTO tasks (project_id, title) SELECT 1, 'Task_Sub_' || i FROM generate_series(1, 5) AS i;
INSERT INTO task_comments (task_id, user_id, content) SELECT 1, 1, 'Auto generated comment ' || i FROM generate_series(1, 5) AS i;
INSERT INTO project_assignments (user_id, project_id) SELECT i, 1 FROM generate_series(1, 5) AS i;

UPDATE users SET department = 'Operations' WHERE username LIKE 'bulk_user_%';
UPDATE projects SET status = 'completed' WHERE project_id > 1;
UPDATE tasks SET internal_code = 'INC-' || task_id WHERE project_id = 1;
UPDATE project_members SET role = 'Lead' WHERE member_id = 1;
UPDATE task_comments SET content = 'Archived' WHERE comment_id > 5;

ALTER TABLE users DROP COLUMN temp_field;
ALTER TABLE users RENAME COLUMN bio TO profile_description;