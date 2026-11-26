DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    hours_allocated INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE project_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT manager_role TO project_user;
GRANT developer_role TO project_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Design', 'DSN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_dev', 'bob@company.com', 1);
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Alpha', 'Core System', 50000.00, 1);
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Beta', 'UI Refresh', 20000.00, 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'API Design', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Mockups', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Starting the migration.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Looks good.');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 2, 40);

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);

INSERT INTO departments (name, code, internal_note) VALUES ('Sales', 'SLS', 'New department');
INSERT INTO users (username, email, department_id) VALUES ('charlie_sales', 'charlie@company.com', 3);
INSERT INTO projects (name, description, budget, manager_id, version_number) VALUES ('Gamma', 'Sales Portal', 30000.00, 1, 1);
INSERT INTO tasks (project_id, title, priority, severity_level) VALUES (3, 'CRM Integration', 1, 'High');
INSERT INTO task_comments (task_id, user_id, content, is_flagged) VALUES (4, 3, 'Need access.', FALSE);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Analyst');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, status) VALUES (4, 3, 20, 'Pending');

UPDATE projects SET budget = budget + 5000 WHERE id = 1;
UPDATE tasks SET is_completed = TRUE WHERE id = 1;
UPDATE users SET status = 'inactive' WHERE username = 'bob_dev';
UPDATE departments SET is_active = FALSE WHERE code = 'DSN';
UPDATE task_comments SET content = 'Archived' WHERE id = 1;
UPDATE project_assignments SET status = 'Completed' WHERE id = 1;

INSERT INTO departments (name, code, internal_note) VALUES ('HR', 'HRM', 'Operations');
INSERT INTO users (username, email, department_id) VALUES ('dave_hr', 'dave@company.com', 4);
INSERT INTO projects (name, description, budget, manager_id, version_number) VALUES ('Delta', 'Payroll', 10000.00, 1, 1);
INSERT INTO tasks (project_id, title, priority, severity_level) VALUES (4, 'Tax Compliance', 1, 'Critical');
INSERT INTO task_comments (task_id, user_id, content, is_flagged) VALUES (5, 4, 'Ready.', TRUE);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (4, 4, 'Consultant');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, status) VALUES (5, 4, 10, 'Open');

UPDATE projects SET budget = 15000 WHERE name = 'Delta';
UPDATE tasks SET priority = 0 WHERE title = 'Tax Compliance';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_mgr';
UPDATE departments SET internal_note = 'Updated' WHERE code = 'ENG';
UPDATE project_members SET role_name = 'Manager' WHERE project_id = 1;
UPDATE project_assignments SET hours_allocated = 50 WHERE id = 1;

INSERT INTO departments (name, code, internal_note) VALUES ('IT', 'IT', 'Tech Support');
INSERT INTO users (username, email, department_id) VALUES ('eve_it', 'eve@company.com', 5);
INSERT INTO projects (name, description, budget, manager_id, version_number) VALUES ('Epsilon', 'Network', 5000.00, 1, 1);
INSERT INTO tasks (project_id, title, priority, severity_level) VALUES (5, 'Patching', 2, 'Medium');
INSERT INTO task_comments (task_id, user_id, content, is_flagged) VALUES (6, 5, 'Finished.', FALSE);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (5, 5, 'Admin');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, status) VALUES (6, 5, 5, 'Finished');

UPDATE projects SET description = 'Maintenance' WHERE id = 5;
UPDATE tasks SET severity_level = 'Low' WHERE id = 5;
UPDATE users SET email = 'eve.new@company.com' WHERE username = 'eve_it';
UPDATE departments SET internal_note = 'Standard' WHERE code = 'IT';
UPDATE project_members SET role_name = 'SysAdmin' WHERE user_id = 5;
UPDATE project_assignments SET hours_allocated = 6 WHERE id = 6