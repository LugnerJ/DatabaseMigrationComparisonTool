DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@corp.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Beta', '2023-02-01', 75000.00);
INSERT INTO tasks (project_id, task_title, priority, estimated_hours, status) VALUES (1, 'Setup DB', 1, 10, 'OPEN');
INSERT INTO tasks (project_id, task_title, priority, estimated_hours, status) VALUES (1, 'Design Schema', 2, 20, 'IN_PROGRESS');
INSERT INTO tasks (project_id, task_title, priority, estimated_hours, status) VALUES (2, 'API Auth', 1, 40, 'OPEN');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN description TEXT;
UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE users SET department = 'Engineering' WHERE username = 'dev_lead';
UPDATE projects SET client_name = 'Acme Corp' WHERE project_name = 'Alpha';
UPDATE projects SET client_name = 'Globex' WHERE project_name = 'Beta';
UPDATE tasks SET description = 'Initial database setup for project' WHERE task_title = 'Setup DB';
UPDATE tasks SET description = 'Define table relationships' WHERE task_title = 'Design Schema';
UPDATE tasks SET description = 'Implement OAuth2' WHERE task_title = 'API Auth';
INSERT INTO users (username, email, department) VALUES ('tester_one', 'test1@corp.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('tester_two', 'test2@corp.com', 'QA');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Tester');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Tester');
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(255)
);
INSERT INTO audit_logs (event_type, actor) VALUES ('INIT_MIGRATION', 'SYSTEM');
INSERT INTO audit_logs (event_type, actor) VALUES ('USER_CREATION', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('PROJECT_SETUP', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('TASK_ASSIGNMENT', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('PERMISSION_GRANT', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('DB_SCHEMA_UPDATE', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('USER_ADDPARTY', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('PROJECT_ASSIGNMENT', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('QA_SETUP', 'admin');
INSERT INTO audit_logs (event_type, actor) VALUES ('FINALIZE_MIGRATION', 'SYSTEM');