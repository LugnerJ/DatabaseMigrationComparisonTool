DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    deadline TIMESTAMP,
    completion_percentage INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO users (user_id, username, email, account_balance) VALUES (1, 'admin', 'admin@corp.com', 1000.00);
INSERT INTO users (user_id, username, email, account_balance) VALUES (2, 'manager', 'mgr@corp.com', 500.00);
INSERT INTO projects (project_id, owner_id, project_name, budget, priority, status) VALUES (101, 1, 'Migration Alpha', 50000.00, 1, 'in-progress');
INSERT INTO project_members (member_id, project_id, user_id, role_title) VALUES (501, 101, 2, 'Lead');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, complexity_level) VALUES (1001, 101, 2, 'Database Setup', 5);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_data TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

UPDATE users SET department = 'IT' WHERE user_id = 1;
UPDATE users SET department = 'Management' WHERE user_id = 2;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 101;

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, complexity_level, sub_task_count) VALUES (1002, 101, 1, 'Cleanup', 2, 0);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, complexity_level, sub_task_count) VALUES (1003, 101, 2, 'Reporting', 3, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, complexity_level, sub_task_count) VALUES (1004, 101, 1, 'Security Audit', 8, 5);

UPDATE projects SET tags = 'high-priority, urgent' WHERE project_id = 101;
UPDATE projects SET internal_code = 'PROJ-001' WHERE project_id = 101;

DELETE FROM project_tasks WHERE task_id = 1002;

INSERT INTO users (user_id, username, email, account_balance) VALUES (3, 'analyst_user', 'analyst@corp.com', 0.00);

ALTER TABLE users ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);

UPDATE users SET employment_status = 'Full-time' WHERE user_id = 1;
UPDATE users SET employment_status = 'Contractor' WHERE user_id = 2;

CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_email ON users(email);

INSERT INTO project_members (member_id, project_id, user_id, role_title) VALUES (502, 101, 3, 'Auditor');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;

UPDATE projects SET visibility_level = 'private' WHERE project_id = 101;

ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN storage_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;

UPDATE project_tasks SET validation_status = 'pending' WHERE task_id = 1001;

CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_members_project ON project_members(project_id);

GRANT SELECT ON users TO service_app;
GRANT SELECT ON projects TO service_app;
GRANT SELECT ON project_tasks TO service_app;