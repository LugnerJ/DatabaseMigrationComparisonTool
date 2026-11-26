DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(50),
    job_title VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER,
    category VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    contribution_score INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_rating INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date TIMESTAMP,
    notes TEXT,
    is_completed BOOLEAN,
    supervisor_id INTEGER REFERENCES users(user_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users (user_id, username, email, created_at) VALUES (1, 'admin', 'admin@corp.com', CURRENT_TIMESTAMP);
INSERT INTO users (user_id, username, email, created_at) VALUES (2, 'dev_lead', 'dev@corp.com', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (101, 'Alpha Migration', 1);
INSERT INTO tasks (task_id, project_id, title, status) VALUES (1, 101, 'Setup DB', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (2, 101, 'Optimize Indices', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (3, 101, 'Refactor Queries', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (4, 101, 'Clean logs', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (5, 101, 'Update docs', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (6, 101, 'Test connection', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (7, 101, 'Backup data', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (8, 101, 'Migrate schemas', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (9, 101, 'Notify users', 'Open');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (10, 101, 'Archive old', 'Open');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN social_security_hash TEXT;
ALTER TABLE users ADD COLUMN address_line1 TEXT;
ALTER TABLE users ADD COLUMN address_line2 TEXT;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN yearly_salary NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN auditing_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN archive_path TEXT;
ALTER TABLE tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE tasks ADD COLUMN error_log TEXT;