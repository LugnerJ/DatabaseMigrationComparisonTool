DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INT REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'pending',
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_by INT REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (name, description, budget) VALUES ('Alpha', 'Core System', 50000.00);
INSERT INTO projects (name, description, budget) VALUES ('Beta', 'UI Overhaul', 25000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'DB Schema', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'CSS Framework', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Responsive Grid', 'pending');

ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN version INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting phase one.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Reviewing requirements.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for design.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Selected Tailwind.');

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE tasks SET status = 'completed' WHERE task_id = 1;
UPDATE users SET is_active = TRUE WHERE username = 'admin';

ALTER TABLE users RENAME COLUMN last_ip TO access_ip;
ALTER TABLE projects RENAME COLUMN version TO revision_id;
ALTER TABLE tasks RENAME COLUMN severity TO priority_level;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, assigned_by) VALUES (1, 1, 1);

UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';
UPDATE tasks SET actual_hours = 8 WHERE status = 'completed';

ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';

INSERT INTO tasks (project_id, title, status) VALUES (1, 'Final Cleanup', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Integration', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Documentation', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Unit Tests', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Deployment', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'User Manual', 'pending');

UPDATE tasks SET estimated_hours = 4 WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 6 WHERE project_id = 2;

ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);

UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE projects SET client_name = 'Beta Inc' WHERE project_id = 2;

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Manager');

UPDATE user_profiles SET department = 'IT' WHERE user_id = 1;
UPDATE users SET email = 'admin@system.local' WHERE username = 'admin';

ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;

UPDATE task_comments SET edited = FALSE;
UPDATE tasks SET archived = FALSE;

INSERT INTO projects (name, description, budget) VALUES ('Gamma', 'Analytics', 75000.00);
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Data Pipeline', 'pending');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Dashboards', 'pending');

ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);

UPDATE projects SET manager_id = 1;
UPDATE tasks SET category = 'Development';

INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'Admin', 'User', 'Engineering');

UPDATE users SET failed_attempts = 0;
UPDATE tasks SET priority_level = 'High' WHERE status = 'pending';

ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';

COMMIT;