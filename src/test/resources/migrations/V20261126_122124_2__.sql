DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT,
    phone_number VARCHAR(20),
    department_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50),
    version_number INTEGER,
    category_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER,
    severity_rating INTEGER
);

GRANT SELECT, INSERT, UPDATE ON users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_admin;
GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);

INSERT INTO users (user_id, username, email) VALUES (1, 'admin_user', 'admin@sys.com');
INSERT INTO users (user_id, username, email) VALUES (2, 'dev_user', 'dev@sys.com');
INSERT INTO users (user_id, username, email) VALUES (4, 'manager', 'mgr@sys.com');
INSERT INTO projects (project_id, project_name, owner_id) VALUES (101, 'Alpha Project', 1);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (102, 'Beta Project', 4);
INSERT INTO project_members (member_id, project_id, user_id) VALUES (1, 101, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title) VALUES (5001, 101, 2, 'Initial Setup');

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 101;
UPDATE projects SET status = 'PLANNED' WHERE project_id = 102;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 5001;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 4;
UPDATE projects SET budget = 75000.00 WHERE project_id = 101;
UPDATE projects SET budget = 25000.00 WHERE project_id = 102;
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 5001;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 101;
UPDATE projects SET version_number = 1 WHERE project_id = 102;
UPDATE projects SET version_number = 2 WHERE project_id = 101;
UPDATE projects SET category_code = 'IT' WHERE project_id = 101;
UPDATE projects SET category_code = 'HR' WHERE project_id = 102;
UPDATE users SET email = 'updated_dev@sys.com' WHERE user_id = 2;
UPDATE users SET department_id = 10 WHERE user_id = 1;
UPDATE users SET department_id = 20 WHERE user_id = 2;
UPDATE users SET department_id = 30 WHERE user_id = 4;
UPDATE projects SET deadline = '2025-12-31' WHERE project_id = 102;
UPDATE projects SET start_date = '2024-01-01' WHERE project_id = 101;
UPDATE projects SET start_date = '2024-06-01' WHERE project_id = 102;
UPDATE projects SET version_number = 3 WHERE project_id = 101;
UPDATE projects SET category_code = 'OPS' WHERE project_id = 104;
UPDATE projects SET category_code = 'RND' WHERE project_id = 102;
UPDATE projects SET description = 'Main alpha system' WHERE project_id = 101;
UPDATE projects SET description = 'Beta prototype' WHERE project_id = 102;
UPDATE projects SET priority = 1 WHERE project_id = 101;
UPDATE projects SET priority = 2 WHERE project_id = 102;
UPDATE projects SET version_number = 4 WHERE project_id = 101;
UPDATE projects SET version_number = 2 WHERE project_id = 102;
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 102;
UPDATE projects SET status = 'ARCHIVED' WHERE project_id = 101;
UPDATE users SET phone_number = '555-1234' WHERE user_id = 1;
UPDATE users SET phone_number = '555-5678' WHERE user_id = 2;
UPDATE users SET phone_number = '555-9012' WHERE user_id = 4;
UPDATE projects SET category_code = 'MGT' WHERE project_id = 102;
UPDATE projects SET category_code = 'DEV' WHERE project_id = 101;
UPDATE projects SET priority = 3 WHERE project_id = 101;
UPDATE projects SET priority = 1 WHERE project_id = 102;
UPDATE projects SET version_number = 5 WHERE project_id = 101;
UPDATE projects SET version_number = 3 WHERE project_id = 102;
UPDATE users SET department_id = 100 WHERE user_id = 1;
UPDATE users SET department_id = 100 WHERE user_id = 2;
UPDATE users SET department_id = 100 WHERE user_id = 4;
UPDATE project_members SET joined_date = CURRENT_DATE WHERE member_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 4