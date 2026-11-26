DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER,
    internal_ref_id VARCHAR(100)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER,
    tags TEXT[]
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP,
    access_level VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_assignments TO developer_role;
INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'HR');
INSERT INTO users (username, email, department_code) VALUES ('dev_one', 'dev1@corp.com', 'ENG');
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Migration Project', 50000.00, 'ACTIVE', 1);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup Database', 10);
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'CONTRIBUTOR');
INSERT INTO users (username, email, department_code) VALUES ('user_3', 'u3@corp.com', 'OPS');
INSERT INTO users (username, email, department_code) VALUES ('user_4', 'u4@corp.com', 'ENG');
INSERT INTO users (username, email, department_code) VALUES ('user_5', 'u5@corp.com', 'MKT');
INSERT INTO users (username, email, department_code) VALUES ('user_6', 'u6@corp.com', 'OPS');
INSERT INTO users (username, email, department_code) VALUES ('user_7', 'u7@corp.com', 'HR');
INSERT INTO users (username, email, department_code) VALUES ('user_8', 'u8@corp.com', 'ENG');
INSERT INTO users (username, email, department_code) VALUES ('user_9', 'u9@corp.com', 'MKT');
INSERT INTO users (username, email, department_code) VALUES ('user_10', 'u10@corp.com', 'OPS');
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Project B', 12000.00, 'PLANNED', 1);
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Project C', 85000.00, 'ACTIVE', 1);
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Project D', 2000.00, 'CLOSED', 1);
INSERT INTO projects (name, budget, status, owner_id) VALUES ('Project E', 99000.00, 'ACTIVE', 1);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Initial Research', 5);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Draft Proposal', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (3, 'Architecture', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (3, 'Code Base', 100);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (4, 'Cleanup', 2);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (5, 'Sprint 1', 60);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (5, 'Sprint 2', 60);
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (2, 3, 'Researcher');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (3, 4, 'Analyst');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (4, 5, 'Developer');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (5, 6, 'Developer');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (6, 7, 'Support');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (7, 8, 'Manager');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (8, 9, 'Designer');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 3, 'MEMBER');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 4, 'MEMBER');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (3, 5, 'MEMBER');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (3, 6, 'ADMIN');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (4, 7, 'MEMBER');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (5, 8, 'MEMBER');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (5, 9, 'ADMIN');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
UPDATE users SET bio = 'A professional user.' WHERE user_id > 0;
UPDATE projects SET completion_percentage = 10 WHERE project_id > 0;
UPDATE tasks SET archived_status = FALSE WHERE task_id > 0;
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_assignments;
SELECT * FROM project_members;