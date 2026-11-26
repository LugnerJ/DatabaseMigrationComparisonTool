DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_auth (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_ref INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_auth(user_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER REFERENCES users_auth(user_id),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users_auth TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON project_assignments TO project_manager;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

INSERT INTO departments (department_id, department_name, budget, internal_code, office_location) VALUES (1, 'Engineering', 500000.00, 'ENG-001', 'Building A');
INSERT INTO departments (department_id, department_name, budget, internal_code, office_location) VALUES (2, 'Design', 200000.00, 'DSN-001', 'Building B');
INSERT INTO users_auth (user_id, username, email, department_ref, phone_number, bio) VALUES (1, 'jdoe', 'john@example.com', 1, '555-0101', 'Lead Engineer');
INSERT INTO users_auth (user_id, username, email, department_ref, phone_number, bio) VALUES (2, 'asmith', 'alice@example.com', 2, '555-0102', 'Lead Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, owner_id, priority_level, tags) VALUES (101, 'Migration Alpha', '2023-01-01', '2023-12-31', 1, 1, 'critical,sql');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, status, estimated_hours, actual_hours) VALUES (1001, 101, 'Setup DB', 'Initialize schema', 1, 'done', 20, 18);
INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at, visibility_level) VALUES (5001, 1001, 1, 'Initial migration complete', CURRENT_TIMESTAMP, 'public');
INSERT INTO project_assignments (assignment_id, task_id, assigned_user_id, assigned_date, completion_percentage) VALUES (9001, 1001, 1, '2023-01-02', 100);

UPDATE projects SET tags = 'enterprise,urgent' WHERE project_id = 101;
UPDATE project_tasks SET status = 'in-progress' WHERE task_id > 0;
UPDATE users_auth SET bio = 'Senior Systems Architect' WHERE user_id = 1;
UPDATE departments SET budget = budget + 50000 WHERE department_id = 1;
UPDATE task_comments SET visibility_level = 'private' WHERE comment_id = 5001;

ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE task_comments RENAME TO comments;
ALTER TABLE project_members RENAME TO members;
ALTER TABLE project_assignments RENAME TO assignments;
ALTER TABLE departments RENAME TO depts;
ALTER TABLE users_auth RENAME TO users;
ALTER TABLE projects RENAME TO projs;

ALTER TABLE users RENAME COLUMN user_id TO id;
ALTER TABLE projs RENAME COLUMN project_id TO id;
ALTER TABLE tasks RENAME COLUMN task_id TO id;
ALTER TABLE comments RENAME COLUMN comment_id TO id;
ALTER TABLE members RENAME COLUMN member_id TO id;
ALTER TABLE assignments RENAME COLUMN assignment_id TO id;
ALTER TABLE depts RENAME COLUMN department_id TO id;