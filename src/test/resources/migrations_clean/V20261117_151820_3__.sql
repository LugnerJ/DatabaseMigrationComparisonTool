DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;

GRANT SELECT ON TABLE users TO developer_user;
GRANT SELECT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_assignments TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Complex Database Migration', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Refactor Schema', 5);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE project_members ADD COLUMN department VARCHAR(100);

INSERT INTO users (username, email, full_name) VALUES ('john_doe', 'john@dev.com', 'John Doe');
INSERT INTO users (username, email, full_name) VALUES ('jane_doe', 'jane@manager.com', 'Jane Doe');
INSERT INTO projects (name, description, budget) VALUES ('Legacy System Upgrade', 'Upgrade backend services', 120000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Setup Infrastructure', 3);
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Project Manager');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET priority_level = 1 WHERE name = 'Migration Project';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Refactor Schema';
UPDATE task_assignments SET comment = 'High priority task' WHERE id = 1;
UPDATE project_members SET department = 'Engineering' WHERE role = 'Lead';

INSERT INTO users (username, email, full_name) VALUES ('tester_01', 'test1@qa.com', 'QA Tester');
INSERT INTO users (username, email, full_name) VALUES ('tester_02', 'test2@qa.com', 'QA Lead');
INSERT INTO projects (name, description, budget) VALUES ('Security Audit', 'Reviewing system permissions', 25000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Log analysis', 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 4);
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'Auditor');

UPDATE projects SET priority_level = 2 WHERE name = 'Security Audit';
UPDATE tasks SET estimated_hours = 20 WHERE title = 'Log analysis';
UPDATE project_members SET department = 'Security' WHERE role = 'Auditor';

INSERT INTO users (username, email, full_name) VALUES ('dev_01', 'd1@dev.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev_02', 'd2@dev.com', 'Developer Two');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Documentation', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'API cleanup', 3);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 6);
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 7);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'john_doe';
UPDATE projects SET priority_level = 3 WHERE name = 'Legacy System Upgrade';
UPDATE tasks SET estimated_hours = 10 WHERE title = 'Documentation';
UPDATE tasks SET estimated_hours = 60 WHERE title = 'API cleanup';
UPDATE project_members SET department = 'DevOps' WHERE role = 'Project Manager';

INSERT INTO users (username, email, full_name) VALUES ('support_01', 'sup1@corp.com', 'Support One');
INSERT INTO projects (name, description, budget) VALUES ('Customer Support Portal', 'Fixing user reported bugs', 35000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Hotfix deployment', 4);
INSERT INTO task_assignments (task_id, user_id) VALUES (5, 8);
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 8, 'Support Lead');

UPDATE projects SET priority_level = 4 WHERE name = 'Customer Support Portal';
UPDATE tasks SET estimated_hours = 5 WHERE title = 'Hotfix deployment';
UPDATE project_members SET department = 'Support' WHERE role = 'Support Lead';

INSERT INTO users (username, email, full_name) VALUES ('manager_01', 'm1@corp.com', 'Manager One');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Team Meeting', 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (6, 9);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 9, 'Manager');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'jane_doe';
UPDATE tasks SET estimated_hours = 2 WHERE title = 'Team Meeting';
UPDATE project_members SET department = 'Management' WHERE role = 'Manager';

INSERT INTO users (username, email, full_name) VALUES ('consultant_01', 'c1@consult.com', 'Consultant');
INSERT INTO projects (name, description, budget) VALUES ('Cloud Migration', 'Moving servers to cloud', 200000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'Network config', 5);
INSERT INTO task_assignments (task_id, user_id) VALUES (7, 10);
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 10, 'Cloud Architect');

UPDATE projects SET priority_level = 5 WHERE name = 'Cloud Migration';
UPDATE tasks SET estimated_hours = 80 WHERE title = 'Network config';
UPDATE project_members SET department = 'Cloud' WHERE role = 'Cloud Architect';