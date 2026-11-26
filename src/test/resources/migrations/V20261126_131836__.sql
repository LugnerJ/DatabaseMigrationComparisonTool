DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'draft',
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    deadline DATE,
    assigned_to INTEGER REFERENCES users(user_id)
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Migration Alpha', 50000.00, 1);
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Infrastructure Beta', 75000.50, 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Schema Design', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Data Import', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Networking', 1, 1);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
INSERT INTO users (username, email, department) VALUES ('qa_user', 'qa@corp.com', 'Quality Assurance');
INSERT INTO users (username, email, department) VALUES ('manager_user', 'mgr@corp.com', 'Management');
UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE users SET department = 'Development' WHERE username = 'dev_user';
UPDATE projects SET description = 'Core data migration task' WHERE project_name = 'Migration Alpha';
UPDATE projects SET description = 'Cloud transition project' WHERE project_name = 'Infrastructure Beta';
UPDATE project_tasks SET status = 'pending' WHERE status IS NULL;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_name = 'Schema Design';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Data Import';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Networking';
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'QA Analyst');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Manager');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, status, estimated_hours) VALUES (2, 'Security Audit', 1, 3, 'pending', 15);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, status, estimated_hours) VALUES (2, 'Documentation', 3, 4, 'in_progress', 5);
CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER
);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('CREATE', 'users', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('CREATE', 'users', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('CREATE', 'projects', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('CREATE', 'projects', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('CREATE', 'project_tasks', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('CREATE', 'project_tasks', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('CREATE', 'project_tasks', 3);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('UPDATE', 'users', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('UPDATE', 'users', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('UPDATE', 'projects', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('UPDATE', 'projects', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('UPDATE', 'project_tasks', 1);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('UPDATE', 'project_tasks', 2);
INSERT INTO audit_log (action_type, table_name, record_id) VALUES ('UPDATE', 'project_tasks', 3);
GRANT SELECT ON audit_log TO analyst_user;
ALTER TABLE audit_log ADD COLUMN performed_by VARCHAR(50);
UPDATE audit_log SET performed_by = 'admin' WHERE log_id <= 7;
UPDATE audit_log SET performed_by = 'system_proc' WHERE log_id > 7;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Lead');
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
UPDATE project_tasks SET notes = 'Critical path' WHERE task_name = 'Schema Design';
UPDATE project_tasks SET notes = 'Requires data cleanup' WHERE task_name = 'Data Import';
UPDATE project_tasks SET notes = 'Security mandatory' WHERE task_name = 'Security Audit';
GRANT SELECT, INSERT, UPDATE ON audit_log TO service_app