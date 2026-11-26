DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status_code VARCHAR(20) DEFAULT 'todo',
    priority_order INTEGER,
    tags VARCHAR(100)
);

INSERT INTO users_profiles (username, email, account_status) VALUES ('admin', 'admin@sys.local', 'superuser');
INSERT INTO users_profiles (username, email, account_status) VALUES ('dev_one', 'dev1@sys.local', 'active');
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Infrastructure Migration', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, owner_id) VALUES ('Cloud Deployment', 75000.00, '2023-06-01', 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Schema Setup', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Auth Implementation', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Networking configuration', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Load Balancer setup', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Monitoring Dashboard', 50);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT developer_role TO app_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN preferences TEXT;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);

UPDATE project_tasks SET difficulty_rating = 5 WHERE estimated_hours > 30;
UPDATE project_tasks SET difficulty_rating = 2 WHERE estimated_hours <= 30;
UPDATE projects SET department_code = 'IT-DEPT' WHERE project_name LIKE '%Migration%';
UPDATE projects SET classification = 'CONFIDENTIAL' WHERE budget > 60000;
UPDATE projects SET classification = 'INTERNAL' WHERE budget <= 60000;

GRANT SELECT ON users_profiles TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_tasks TO app_user;
GRANT SELECT ON project_members TO app_user;

INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Cleanup', 1, 'done');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Audit', 2, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Backup', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Testing', 10, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'Docs', 5, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'Scaling', 20, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'API', 10, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'Fix', 5, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'Review', 2, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Verify', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Login', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'Proxy', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Logs', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'Cache', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Rules', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'SSL', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'Keys', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'CORS', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'ENV', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'DNS', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'GIT', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'NPM', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'SQL', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'DBA', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'WEB', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'APP', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'IO', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'CPU', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'RAM', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'DISK', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'NET', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'PWR', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'UPS', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'SEC', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'RACK', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'FAN', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'TEMP', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'SHLD', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (1, 'CAB', 1, 'pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status_code) VALUES (2, 'PLUG', 1, 'pending')