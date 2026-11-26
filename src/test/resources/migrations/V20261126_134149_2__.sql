DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    member_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE(status) ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_dev', 'bob@company.com', 1);
INSERT INTO projects (name, description, owner_id, status) VALUES ('Database Migration', 'Migrate to PG 16', 1, 'active');
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup Schema', 10);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Initial migration script prepared.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (task_id, member_id) VALUES (1, 2);
UPDATE tasks SET status = 'in-progress' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_mgr';
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Testing phase', 5);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'QA Review', 8);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Deployment', 9);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Post-migration audit', 3);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Reviewing requirements.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 2, 'Starting automated tests.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 1, 'Need deployment window.');
UPDATE departments SET budget = budget + 10000.00 WHERE code = 'ENG';
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN configuration TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3, 2) DEFAULT 1.00;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE projects SET priority_level = 5 WHERE id = 1;
UPDATE departments SET contact_email = 'eng@company.com' WHERE code = 'ENG';
UPDATE users SET bio = 'Senior Project Manager' WHERE username = 'alice_mgr';
UPDATE users SET bio = 'Backend Developer' WHERE username = 'bob_dev';
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Approved design.');
UPDATE tasks SET is_blocked = TRUE WHERE id = 4;
UPDATE tasks SET estimated_hours = 20 WHERE id = 3;
UPDATE project_assignments SET workload_factor = 1.50 WHERE assignment_id = 1;
UPDATE projects SET visibility = 'public' WHERE id = 1;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
UPDATE tasks SET estimated_hours = 10 WHERE id = 2;
UPDATE tasks SET estimated_hours = 30 WHERE id = 4;
UPDATE tasks SET estimated_hours = 5 WHERE id = 5;
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 2, 15);
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 2, 'Writing docs.');
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice_mgr';
UPDATE users SET phone_number = '555-0102' WHERE username = 'bob_dev';
UPDATE projects SET configuration = '{"threads": 4, "timeout": 300}' WHERE id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE task_id = 1;