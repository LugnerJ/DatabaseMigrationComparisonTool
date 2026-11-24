DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('john_doe', 'john@corp.com', 'John Doe');

INSERT INTO projects (project_name, start_date, budget) VALUES ('Data Migration', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Infra', '2023-06-01', 120000.00);

INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup Database', 'Initialize Postgres 16 instances', 1, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Schema Design', 'Define tables and relationships', 2, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Networking', 'Configure VPC and Subnets', 1, 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Running performance tests now');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Awaiting approval on schema changes');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Architect');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET budget = budget * 1.10 WHERE status = 'planned';
UPDATE tasks SET priority = priority + 1 WHERE priority < 5;
UPDATE users SET is_active = FALSE WHERE email LIKE '%@inactive.com';

INSERT INTO users (username, email, full_name) VALUES ('temp_user1', 't1@corp.com', 'Temp User One');
INSERT INTO users (username, email, full_name) VALUES ('temp_user2', 't2@corp.com', 'Temp User Two');
INSERT INTO users (username, email, full_name) VALUES ('temp_user3', 't3@corp.com', 'Temp User Three');
INSERT INTO users (username, email, full_name) VALUES ('temp_user4', 't4@corp.com', 'Temp User Four');
INSERT INTO users (username, email, full_name) VALUES ('temp_user5', 't5@corp.com', 'Temp User Five');
INSERT INTO users (username, email, full_name) VALUES ('temp_user6', 't6@corp.com', 'Temp User Six');
INSERT INTO users (username, email, full_name) VALUES ('temp_user7', 't7@corp.com', 'Temp User Seven');
INSERT INTO users (username, email, full_name) VALUES ('temp_user8', 't8@corp.com', 'Temp User Eight');
INSERT INTO users (username, email, full_name) VALUES ('temp_user9', 't9@corp.com', 'Temp User Nine');
INSERT INTO users (username, email, full_name) VALUES ('temp_user10', 't10@corp.com', 'Temp User Ten');

UPDATE tasks SET description = 'Reviewing specifications for ' || title WHERE project_id = 1;
UPDATE projects SET project_name = UPPER(project_name);

INSERT INTO task_comments (task_id, user_id, comment_text) SELECT task_id, 1, 'Auto-generated follow-up' FROM tasks WHERE priority > 2;

ANALYSE users;
ANALYSE projects;
ANALYSE tasks;
ANALYSE task_comments;
ANALYSE project_assignments;

ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation) VALUES ('users', 'INSERT');
INSERT INTO audit_log (table_name, operation) VALUES ('tasks', 'UPDATE');
INSERT INTO audit_log (table_name, operation) VALUES ('projects', 'INSERT');

ALTER TABLE audit_log ADD COLUMN user_performed INTEGER;
ALTER TABLE audit_log ADD COLUMN details TEXT;

VACUUM users;
VACUUM projects;
VACUUM tasks;
VACUUM task_comments;
VACUUM project_assignments;
VACUUM audit_log;

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_log;