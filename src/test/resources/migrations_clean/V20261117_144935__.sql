DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    head_user_id INTEGER REFERENCES users(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'pending',
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO projects (name, dept_id, status, priority) VALUES ('Cloud Migration', 1, 'in-progress', 5);
INSERT INTO projects (name, dept_id, status, priority) VALUES ('Brand Refresh', 2, 'planning', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup VPC', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Migrate DB', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Design Logos', 15);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES users(id);
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id) VALUES (1, 3);
UPDATE projects SET status = 'active' WHERE name = 'Cloud Migration';
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Setup VPC';
INSERT INTO users (username, email, role) SELECT 'backup_admin', 'backup@company.com', 'admin' WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'backup_admin');
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO projects (name, dept_id, status) VALUES ('Onboarding Portal', 3, 'planning');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Define Workflow', 10);
UPDATE project_tasks SET estimated_hours = estimated_hours * 1.1 WHERE estimated_hours < 20;
UPDATE users SET is_active = FALSE WHERE username = 'dev_two';
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
INSERT INTO users (username, email) VALUES ('manager_one', 'm1@example.com');
UPDATE departments SET head_user_id = 4 WHERE name = 'Engineering';
CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'users');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'departments');
INSERT INTO audit_log (action_type, table_name) VALUES ('DELETE', 'project_members');
UPDATE project_tasks SET description = 'Detailed phase 1 requirements' WHERE title = 'Setup VPC';
UPDATE project_tasks SET description = 'Full data export' WHERE title = 'Migrate DB';
UPDATE project_tasks SET description = 'Vectorize assets' WHERE title = 'Design Logos';
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER REFERENCES users(id);
UPDATE projects SET created_by_user_id = 1 WHERE name = 'Cloud Migration';
INSERT INTO users (username, email) VALUES ('tester_one', 'test1@example.com');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Review', 5);
UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'active' AND (SELECT count(*) FROM project_tasks WHERE project_id = 1 AND is_completed = TRUE) > 1;
GRANT SELECT ON audit_log TO project_manager;
REVOKE DELETE ON project_members FROM project_manager;
INSERT INTO audit_log (action_type, table_name) VALUES ('ALTER', 'projects');
UPDATE users SET email = 'updated_admin@company.com' WHERE username = 'admin_user';
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';
UPDATE projects SET priority = 10 WHERE name = 'Cloud Migration';
INSERT INTO users (username, email) VALUES ('hr_user', 'hr@example.com');
INSERT INTO project_members (project_id, user_id) VALUES (3, 6);
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Define Workflow';
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES departments(id);
UPDATE users SET department_id = 1 WHERE username = 'dev_one';
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'projects');
UPDATE project_tasks SET estimated_hours = 25 WHERE title = 'Setup VPC';
UPDATE projects SET status = 'archived' WHERE status = 'completed';
INSERT INTO users (username, email) VALUES ('finance_user', 'fin@example.com');
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
UPDATE projects SET estimated_cost = 5000.00 WHERE name = 'Cloud Migration';
UPDATE projects SET estimated_cost = 2000.00 WHERE name = 'Brand Refresh';
UPDATE projects SET estimated_cost = 1000.00 WHERE name = 'Onboarding Portal';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
REVOKE ALL ON audit_log FROM data_analyst;
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'audit_log');
UPDATE users SET role = 'manager' WHERE username = 'manager_one';
UPDATE project_tasks SET title = 'Security Audit' WHERE title = 'Security Review';
UPDATE project_tasks SET description = 'Review access tokens' WHERE title = 'Security Audit';
INSERT INTO users (username, email) VALUES ('intern', 'intern@example.com');
UPDATE project_members SET user_id = 7 WHERE user_id = 3;
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'users');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'project_tasks');
UPDATE departments SET name = 'Engineering Dept' WHERE name = 'Engineering';
UPDATE projects SET name = 'Cloud Migration Phase 1' WHERE name = 'Cloud Migration';
UPDATE projects SET priority = 1 WHERE priority > 10;
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'projects');
UPDATE project_tasks SET is_completed = FALSE WHERE title = 'Security Audit';
UPDATE users SET is_active = TRUE WHERE username = 'dev_two';
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'users');
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Marketing';
UPDATE projects SET status = 'in-progress' WHERE name = 'Onboarding Portal';
UPDATE project_tasks SET estimated_hours = 12 WHERE title = 'Define Workflow';
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'departments');
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'project_tasks');
UPDATE users SET role = 'admin' WHERE username = 'backup_admin';
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Review Content', 8);
UPDATE project_tasks SET description = 'Peer review content' WHERE title = 'Review Content';
INSERT INTO audit_log (action_type, table_name) VALUES ('INSERT', 'project_tasks');
UPDATE projects SET status = 'pending' WHERE name = 'Cloud Migration Phase 1';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'manager_one';
INSERT INTO audit_log (action_type, table_name) VALUES ('UPDATE', 'users');