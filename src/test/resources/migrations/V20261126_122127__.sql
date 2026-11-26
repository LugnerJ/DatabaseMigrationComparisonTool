DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name TEXT NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_mgr', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_dev', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie_dev', 'charlie@company.com', 1);

INSERT INTO projects (title, budget, start_date, end_date, manager_id) VALUES ('Database Migration', 50000.00, '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (title, budget, start_date, end_date, manager_id) VALUES ('Cloud Infrastructure', 75000.00, '2024-02-01', '2024-11-30', 1);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'QA Engineer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (1, 2, 'Setup Postgres', 'IN_PROGRESS', 1, '2024-03-01', 'Initial configuration of PostgreSQL 16 server clusters');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (1, 3, 'Write Tests', 'PENDING', 2, '2024-03-15', 'Create automated unit tests for migration scripts');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (2, 2, 'Network Config', 'PLANNED', 3, '2024-04-01', 'Configure virtual private clouds and security groups');

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (1, 2, 'Backup Validation', 'PENDING', 1, '2024-05-01', 'Ensure all snapshots are valid');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (1, 2, 'Schema Validation', 'PENDING', 1, '2024-05-15', 'Check constraints');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (1, 3, 'Data Sync', 'PENDING', 1, '2024-06-01', 'Perform primary data migration');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (2, 2, 'Security Audit', 'PLANNED', 2, '2024-06-15', 'Full security review');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority, due_date, description) VALUES (2, 3, 'Documentation', 'PLANNED', 3, '2024-07-01', 'Draft technical architecture documents');

UPDATE project_tasks SET status = 'COMPLETED' WHERE id = 1;
UPDATE projects SET status = 'ACTIVE' WHERE id = 1;
UPDATE departments SET budget_limit = 1000000.00 WHERE code = 'ENG';
UPDATE user_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_mgr';
UPDATE project_members SET hours_allocated = 40 WHERE user_id = 2;

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO project_logs (project_id, log_message) VALUES (1, 'Project initialized');
INSERT INTO project_logs (project_id, log_message) VALUES (1, 'Initial milestone reached');
INSERT INTO project_logs (project_id, log_message) VALUES (2, 'Infrastructure requirements defined');
INSERT INTO project_logs (project_id, log_message) VALUES (2, 'Vendor selection completed');

DELETE FROM project_logs WHERE id = 1;
DELETE FROM project_logs WHERE id = 3;

ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;

UPDATE projects SET location = 'New York' WHERE id = 1;
UPDATE user_profiles SET employee_id = 'EMP001' WHERE username = 'alice_mgr';
UPDATE departments SET head_of_department = 'Dr. Smith' WHERE code = 'ENG';
UPDATE project_tasks SET severity_level = 'CRITICAL' WHERE status = 'COMPLETED';
UPDATE project_members SET security_clearance_level = 5 WHERE user_id = 2;