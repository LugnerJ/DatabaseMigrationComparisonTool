DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    points INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE NOT NULL
);

CREATE ROLE developer_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks, task_comments TO developer_role;
GRANT developer_role TO analyst_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);

INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Migration Project', 50000.00, '2023-01-01', 1);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Campaign Alpha', 12000.00, '2023-06-01', 2);

INSERT INTO tasks (project_id, title, description, assigned_to, status, points) VALUES (1, 'Setup DB', 'Initialize base schema', 1, 'in_progress', 5);
INSERT INTO tasks (project_id, title, description, assigned_to, status, points) VALUES (1, 'Configure Roles', 'Set up developer and analyst roles', 1, 'pending', 3);
INSERT INTO tasks (project_id, title, description, assigned_to, status, points) VALUES (1, 'Security Audit', 'Review user access', 1, 'pending', 8);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Waiting for verification');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Project Manager');

INSERT INTO project_assignments (user_id, project_id, allocation_percentage, start_date) VALUES (1, 1, 100, '2023-01-01');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE tasks SET priority_label = 'HIGH' WHERE points > 5;
UPDATE tasks SET priority_label = 'MEDIUM' WHERE points >= 3 AND points <= 5;
UPDATE tasks SET priority_label = 'LOW' WHERE points < 3;

UPDATE projects SET version_tag = 'v1.0.0' WHERE id = 1;
UPDATE projects SET version_tag = 'v1.0.0' WHERE id = 2;

UPDATE users SET bio = 'Expert in database migrations' WHERE username = 'alice_dev';
UPDATE users SET bio = 'Marketing strategist' WHERE username = 'bob_mark';

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Permissions applied');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Ready for review');

DELETE FROM task_comments WHERE comment_text = 'Initial setup complete';

ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE project_assignments SET is_active = TRUE WHERE allocation_percentage > 0;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO audit_log (event_name, details) VALUES ('MIGRATION_START', 'Initial load');
INSERT INTO audit_log (event_name, details) VALUES ('SCHEMA_BUILD', 'Tables created successfully');
INSERT INTO audit_log (event_name, details) VALUES ('PERMISSIONS_SET', 'Roles assigned to analyst_user');
INSERT INTO audit_log (event_name, details) VALUES ('DATA_SEEDING', 'Initial sample data inserted');
INSERT INTO audit_log (event_name, details) VALUES ('VERSIONING', 'Projects updated with tags');

DROP TABLE audit_log;