DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member',
    last_login TIMESTAMP,
    department VARCHAR(100),
    employee_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES users_app(user_id),
    priority INT,
    description TEXT,
    created_by INT,
    updated_at TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    assigned_to INT REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_app(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    role_in_project VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO users_app (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users_app (username, email, role) VALUES ('dev1', 'dev1@corp.com', 'developer');

ALTER TABLE projects ADD COLUMN version INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN severity VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reporter_id INT;

ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN preferences TEXT;
ALTER TABLE users_app ADD COLUMN password_hash TEXT;

ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE task_comments ADD COLUMN attachments_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 0;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT INSERT, UPDATE ON tasks TO developer_user;
GRANT INSERT, UPDATE ON task_comments TO developer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO project_manager;

ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE users_app ALTER COLUMN username SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;

INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in_progress');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Initialize Schema', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting phase one of the schema migration.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 2, 'Lead Developer');

ALTER TABLE projects RENAME COLUMN budget TO funding;
ALTER TABLE tasks RENAME COLUMN status TO state;
ALTER TABLE users_app RENAME COLUMN department TO team;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE project_assignments RENAME COLUMN role_in_project TO responsibility;

ALTER TABLE projects ALTER COLUMN funding SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN state SET DEFAULT 'pending';
ALTER TABLE users_app ALTER COLUMN team SET DEFAULT 'general';
ALTER TABLE task_comments ALTER COLUMN body SET DEFAULT '';
ALTER TABLE project_assignments ALTER COLUMN responsibility SET DEFAULT 'contributor';